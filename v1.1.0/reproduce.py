"""Audit release v1.1.0 and optionally regenerate proof receipts in an isolated directory."""
from pathlib import Path
import argparse,csv,hashlib,json,os,shutil,subprocess,sys,tempfile
if not __debug__:raise RuntimeError("Enable Python assertions.")
here=Path(__file__).resolve().parent
base=here.parent
def sha(p):return hashlib.sha256(p.read_bytes()).hexdigest()
def run(*cmd,wd=base):
    subprocess.run([sys.executable,'-B','-X','utf8','-u',*map(str,cmd)],cwd=wd,check=True,
                   env={**os.environ,'OPENBLAS_NUM_THREADS':'1'})
def csvrows(name):return list(csv.DictReader((here/name).read_text('utf8').splitlines()))
def manifest():
    paths=set()
    for line in (here/'SHA256SUMS.txt').read_text('ascii').splitlines():
        digest,name=line.split('  ',1)
        f=(here/name).resolve()
        assert f.is_relative_to(here)and name not in paths and f.is_file()and sha(f)==digest,name
        paths.add(name)
    assert {'bounds.csv','formal/targets.csv','paper/supplement.pdf','inputs.py','reproduce.py'}<=paths
    print('PASS',len(paths),'v1.1.0 file hashes',flush=True)
    return paths
def actions(row):
    p=row['file'];kind=row['method'];n=int(row['n'])
    if kind=='free-origin':
        return [('H466/check.py',key,p)for key in ('a','b')]
    if kind=='direct-sum':
        return [('H463/audit.py',p,key)for key in ('first','second')]
    if kind=='motion':
        return [('H423/checkA.py',p),('H423/checkB.py',p)]
    if kind=='combined':
        alt='H453/verify.py' if p.startswith(('H456/','H457/'))or (p.startswith('H450/')and n>=183)else 'H421/verify.py'
        return [('H430/front.py',p),(alt,p)]
    assert kind in ('compact','nested')
    return [('H371/exact.py' if row['shells']=='1'else 'H374/examine.py',p),('H372/check.py',p)]
def ledger(rows):
    report=csvrows('replay.csv')
    assert len(report)==len(rows)==165
    for rec,row in zip(report,rows,strict=True):
        assert all(rec[k]==row[k]for k in ('n','sha256','upper_e65'))
        assert rec['replayed_utc_date']=='2026-12-26' and rec['status']=='PASS'
        for key,cmd in zip('AB',actions(row),strict=True):
            assert rec['check_'+key]==' '.join(cmd)
            assert rec['receipt_'+key+'_sha256']==row['proof_'+key+'_sha256']
    print('PASS replay index and commands for',len(report),'selected witnesses',flush=True)
def replay(rows,paths):
    # Never overwrite packaged receipts. Rebuild in an empty location without any receipts.
    with tempfile.TemporaryDirectory(prefix='proof-',dir=here)as tmp:
        dest=Path(tmp);w=dest/'v1.1.0'
        def put(src,p):
            p.parent.mkdir(exist_ok=True,parents=True)
            shutil.copyfile(src,p)
        for name in sorted(paths):
            if name.endswith('.py')or name in ('H370/pins.json','H414/pins.json'):
                put(here/name,w/name)
        if any(r['n']=='51' for r in rows):
            for name in ['cube.py','verify.py','proof/angular.json','proof/radial.json']:
                put(base/name,dest/name)
            for py in (base/'recheck').glob('*.py'):
                put(py,dest/'recheck'/py.name)
        for r in rows:
            item=r['file']
            put(here/item,w/item)
            if int(r['n'])>128:put(here/r['source'],w/r['source'])
            for name in ('proof_A','proof_B'):
                assert not (w/r[name]).exists()
            for cmd in actions(r):
                print('PROVE',r['n'],*cmd,flush=True)
                run(*cmd,wd=w)
            for name in ('proof_A','proof_B'):
                ref=here/r[name]
                assert sha(ref)==r[name+'_sha256']
                obj=json.loads((w/r[name]).read_bytes())
                assert obj==json.loads(ref.read_bytes()),(item,name)
                assert obj['n']==int(r['n'])and obj['sha256']==r['sha256']==sha(w/item)
                assert obj['upper_e65']==int(r['upper_e65'])
            print('PASS regenerated A+B',item,flush=True)
def main():
    p=argparse.ArgumentParser(description=__doc__)
    g=p.add_mutually_exclusive_group()
    g.add_argument('--replay',nargs='+',type=int,metavar='N',help='repeat both computations for selected dimensions')
    g.add_argument('--all',action='store_true',help='repeat both computations for every selected endpoint')
    p.add_argument('--alternatives',action='store_true',help='include the 15 secondary low-dimensional witnesses in replay')
    p.add_argument('--skip-audit',action='store_true',help='replay only after a separate completed audit')
    opts=p.parse_args()
    paths=manifest()
    run('scripts/integrity.py')
    run('v1.1.0/inputs.py','--check')
    rows=csvrows('bounds.csv')
    ledger(rows)
    if not opts.skip_audit:
        run('v1.1.0/H467/review.py','v1.1.0/high.json')
        for name in ('low','alternatives'):
            run('v1.1.0/H469/low.py','v1.1.0/'+name+'.json')
        run('v1.1.0/tables.py')
        run('v1.1.0/negative.py')
        run('v1.1.0/origin_check.py')
        run('v1.1.0/formal/verify.py')
        print('PASS stored evidence and exact comparison for',len(rows),'selected endpoints',flush=True)
    if opts.replay or opts.all:
        if opts.alternatives:rows+=csvrows('alternatives.csv')
        if opts.replay:
            keep=set(opts.replay)
            assert keep<={int(t['n'])for t in rows},'Choose dimensions in bounds.csv'
            rows=[t for t in rows if int(t['n'])in keep]
        replay(rows,paths)
        print('PASS fresh A+B replay of',len(rows),'witnesses',flush=True)
    else:
        assert not opts.skip_audit and not opts.alternatives,'Select --replay N ... or --all'
if __name__=='__main__':main()
