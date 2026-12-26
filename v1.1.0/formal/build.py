"""Incremental independent Lean builds for the extension, using a checked public tree."""
import re, os, sys, time, argparse, hashlib, json, subprocess
from pathlib import Path
from concurrent.futures import ThreadPoolExecutor, wait, FIRST_COMPLETED
here=Path(__file__).resolve().parent
root=here.parent
public=root.parent/'formal'
if not __debug__:raise RuntimeError('Run without -O')
def sha(b): return hashlib.sha256(b).hexdigest()
def main():
    p=argparse.ArgumentParser(description=__doc__)
    p.add_argument('--deps',type=Path,required=True)
    p.add_argument('--lean',type=Path,required=True)
    p.add_argument('--public',type=Path,default=public)
    p.add_argument('--old',type=Path,default=root/'old-build')
    p.add_argument('--src',type=Path,default=here/'src')
    p.add_argument('--out',type=Path,default=here/'out')
    p.add_argument('-j',type=int,default=2)
    p.add_argument('--threads',type=int,default=2)
    p.add_argument('--fresh',action='store_true')
    p.add_argument('--retry',action='store_true',help='recompile even if local build artifacts exist')
    p.add_argument('targets',nargs='*')
    opts=p.parse_args()
    sys.path.insert(0,str(opts.public.resolve()))
    import rebuild
    lean=opts.lean.resolve()
    old=opts.old.resolve()
    src=opts.src.resolve()
    out=opts.out.resolve()
    out.mkdir(parents=True,exist_ok=True)
    t=time.monotonic()
    graph,manifest=rebuild.scan(True)
    for m in manifest: assert (old/Path(manifest[m]['file']).with_suffix('.olean')).is_file(),m
    # Explicit package imports from the older angular theorem, with the same pinned tree.
    pin=Path(rebuild.__file__).resolve().parent
    locked=(pin/'lake-manifest.json').read_bytes()+b'\0'+(pin/'lean-toolchain').read_bytes()
    for mod in ('Mathlib.Analysis.Real.Sqrt', 'Mathlib.Tactic.FieldSimp', 'Mathlib.Tactic.Linarith', 'Mathlib.Tactic.Positivity', 'Mathlib.Tactic.Ring', 'Mathlib.Tactic.GCongr'):
        assert mod not in graph and mod not in manifest
        graph[mod]=[]
        manifest[mod]={'sha256':sha(locked+b'\0'+mod.encode())}
    env=rebuild.environment(opts.deps.resolve(),str(lean),old)
    env['LEAN_PATH']=str(out)+os.pathsep+env['LEAN_PATH']
    env['LEAN_NUM_THREADS']=str(opts.threads)
    files={x.stem:x for x in src.glob('*.lean')}
    assert files and not (set(files)&set(graph))
    hashes,edges,sizes={},{},{}
    def scan(k,stack=()):
        if k in graph: return manifest[k]['sha256']
        if k in hashes: return hashes[k]
        assert k not in stack and k in files,(k,stack)
        raw=files[k].read_bytes()
        sizes[k]=len(raw)
        body=raw.decode('utf8')
        assert not rebuild.disallowed.search(body),k
        imports=rebuild.dep_re.findall(body)
        edges[k]=set(imports)-set(graph)
        hashes[k]=sha(raw+b'\0'+''.join(scan(v,stack+(k,)) for v in imports).encode())
        return hashes[k]
    for k in opts.targets or files: scan(k)
    def one(k):
        log=out/(k+'.log')
        obj=out/(k+'.olean')
        stamp=out/(k+'.stamp')
        key=hashes[k]
        if not opts.retry and stamp.exists() and obj.exists() and log.exists():
            if stamp.read_text().strip()==key+' '+sha(obj.read_bytes())+' '+sha(log.read_bytes()):
                return k,0,None
        at=time.monotonic()
        cmd=[str(lean),'-j',str(opts.threads),'-R','.',files[k].name,'-o',str(obj)]
        proc=subprocess.run(cmd,cwd=src,env=env,stdout=subprocess.PIPE,stderr=subprocess.STDOUT)
        log.write_bytes(proc.stdout)
        z=proc.stdout.decode('utf8','replace')
        if proc.returncode or re.search(r'error:|warning:|sorryAx',z):
            return k,time.monotonic()-at,(proc.returncode,z[-1750:])
        assert obj.is_file(),k
        for a in re.findall(r"depends on axioms: \[([^]]*)\]",z):
            assert set(a.split(', '))<=rebuild.allowed,k
        if re.fullmatch('Sharp[0-9]+',k):
            n=k[5:]
            for nm in ('density','packing'):
                assert f"'Shells.Example{n}.{nm}_{n}_exact' depends on axioms: [propext, Classical.choice, Quot.sound]" in z,k
        stamp.write_text(key+' '+sha(obj.read_bytes())+' '+sha(log.read_bytes()))
        return k,time.monotonic()-at,None
    done=set()
    todo=set(hashes)
    failures=[]
    workers=set()
    new=0
    with ThreadPoolExecutor(opts.j) as pool:
        while todo or workers:
            ready=[k for k in todo if edges[k]<=done]
            for k in sorted(ready,key=lambda k:(-sizes[k],k))[:opts.j-len(workers)]:
                todo.remove(k)
                workers.add(pool.submit(one,k))
            if not workers:break
            finished,workers=wait(workers,return_when=FIRST_COMPLETED)
            for f in finished:
                k,d,e=f.result()
                if e is not None:
                    failures.append(k)
                    print(k,'FAILED',e[0],e[1],flush=True)
                else:
                    done.add(k)
                    if d:
                        new+=1
                        print(k,'OK',round(d,1),'s',len(done),'/',len(hashes),flush=True)
    if failures or todo:
        print('errors',failures,'blocked',len(todo))
        sys.exit(1)
    print('PASS extension modules',len(done),'compiled',new,'elapsed',round(time.monotonic()-t,2),flush=True)
    if opts.fresh:
        assert opts.targets
        env['LEAN_NUM_THREADS']='1'
        checker=lean.with_name('leanchecker'+lean.suffix)
        print('Fresh replay',opts.targets,flush=True)
        subprocess.run([str(checker),'--fresh','-v',*opts.targets],cwd=src,env=env,check=True)
        print('PASS kernel replay',opts.targets)
if __name__=='__main__':main()
