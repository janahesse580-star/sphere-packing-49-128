"""Restore and verify comparison inputs that remain with their respective authors.
This script never downloads code. It accepts raw source files in a flat directory, plus far/dNN.json for six harmonic vectors.
"""
from pathlib import Path
import argparse, hashlib, json, sys
from concurrent.futures import ThreadPoolExecutor
here = Path(__file__).resolve().parent
root = here.parent
sys.path.insert(0, str(root / 'scripts'))
import fetch

def rebuild(options):
    pins=json.loads((here/'far-pins.json').read_bytes())
    recipes=json.loads((here/'recipes.json').read_bytes())
    assert len(pins)==len(recipes)==6
    for rel,item in recipes.items():
        w=item['frame']
        n=w['dimension']
        assert n in (150,152,153,155,156,157) and rel==f'H436/d{n}/profileA.json'
        pin=pins[str(n)]
        assert pin['ref']==fetch.A18 and pin['repo']=='JUrban/sp2' and pin['file']==f'far/certificates/d{n}.json'
        name='d'+str(n)+'.json'
        target=here/'H434/source'/name
        if not options.check:target.parent.mkdir(parents=True,exist_ok=True)
        def load():
            if options.from_dir:return (options.from_dir/'far'/name).read_bytes()
            return fetch.fetch(options,f'JUrban/sp2/{fetch.A18}/'+pin['file'],pin['sha256'])
        b=fetch.provide(options,target,pin['sha256'],load)
        assert hashlib.sha1(('blob %d\0'%len(b)).encode('ascii')+b).hexdigest()==pin['git']
        assert item['fields']=={'gegenbauer':'far','laguerre':'a18'}
        assert w['gegenbauer'] is w['laguerre'] is None
        w['gegenbauer']=json.loads(b)['gegenbauer']
        w['laguerre']=json.loads((here/'H370/price'/name).read_bytes())['laguerre']
        text=json.dumps(w,indent=1)+'\n'
        if item['crlf']:text=text.replace('\n','\r\n')
        dest=here/rel
        if not options.check:dest.parent.mkdir(parents=True,exist_ok=True)
        raw=text.encode('ascii')
        fetch.checked(raw,item['sha256'],rel)
        fetch.provide(options,dest,item['sha256'],lambda:raw)
    print('PASS 6 profile witnesses from two locked inputs each',flush=True)

def main():
    if not __debug__:
        raise RuntimeError("Use a normal Python interpreter with assertions")
    p = argparse.ArgumentParser(description=__doc__)
    g = p.add_mutually_exclusive_group()
    g.add_argument("--check",action="store_true")
    g.add_argument("--from-dir",type=Path)
    p.add_argument("--previous",action="store_true",help="restore the same angular input via the pinned 51d archive")
    p.add_argument("--only-high",action="store_true")
    p.add_argument("--jobs",type=int,default=4)
    options = p.parse_args()
    assert 1<=options.jobs<=8
    pins = json.loads((here/'source-pins.json').read_bytes())
    assert fetch.A18=="fcd7f658e7b1b15bf1811608e59fe8775300dc1a"
    if not options.only_high:
        fetch.provide(options, "proof/angular.json", fetch.B_HASH, lambda:fetch.angular(options))
        print("PASS angular input, d51", fetch.B_HASH,flush=True)
        fetch.historical(options)
    # Create each destination once before the worker pool. The directories
    # are also checked serially in offline mode.
    for subdir in ("H359/intake", "H370/price", "H414/price", "H434/source", "H436"):
        loc=here
        for part in subdir.split('/'):
            loc=loc/part
            if not options.check:
                loc.mkdir(exist_ok=True)
            assert loc.is_dir() and loc.resolve(strict=True).is_relative_to(here),loc
    def one(pair):
        key, r=pair
        n=int(key)
        assert 129<=n<=279 and r["repo"]=="JUrban/sp2" and r["ref"]==fetch.A18
        name=f"d{n}.json"
        assert r["file"]=="sprint/a18/certificates/"+name
        sub="H359/intake" if n==129 else "H370/price" if n<=160 else "H414/price"
        target=here/sub/name
        assert not target.is_symlink()
        if target.exists():assert target.resolve(strict=True).is_relative_to(here),target
        b=fetch.provide(options, target, r["sha256"], lambda:fetch.fetch(options, f"JUrban/sp2/{fetch.A18}/"+r["file"], r['sha256']))
        blob=hashlib.sha1(("blob %d\0"%len(b)).encode("ascii")+b).hexdigest()
        assert blob==r["sha"] and json.loads(b)["dimension"]==n, n
        return n
    with ThreadPoolExecutor(max_workers=options.jobs) as pool:
        for i,n in enumerate(pool.map(one,pins.items()),1):
            if not i%10: print("checked",i, "through",n,flush=True)
    print("PASS",len(pins),"historical upper objectives, Git blob and SHA-256",flush=True)
    rebuild(options)
if __name__=="__main__":main()
