"""Primary checking of two or more bands with the published exact verifier for a variable band count."""
from pathlib import Path
import sys,json,time,hashlib,traceback
from primary import replay,load
here=Path(__file__).resolve().parent
root=here.parent
sys.path.insert(0,str(root/'H370'))
from compare import compare
assert __debug__
def unpack(w):
    if w['kind']=='sum-v1':
        assert set(w)==set('kind dimension s0 parts laguerre'.split()) and all(p['kind']=='nested-v1'for p in w['parts'])
        return w
    p=w.copy()
    if p['kind']=='joint-v1':
        p['edges']=['1',p.pop('split'),p.pop('cutoff')]
        p['data']=[p.pop(t) for t in ('gegenbauer','cross','outer')]
        p['kind']='nested-v1'
    assert p['kind']=='nested-v1'
    return dict(kind='sum-v1',dimension=p['dimension'],s0=p.pop('s0'),laguerre=p.pop('laguerre'),parts=[p])
def examine(path):
    t=time.monotonic()
    w=unpack(load(path))
    k=w['dimension']
    r=replay(w)
    r['sha256']=hashlib.sha256(path.read_bytes()).hexdigest()
    (path.with_suffix('.passed')).write_text(json.dumps(r,indent=1)+'\n','ascii')
    print('PASS',path,k,r['upper_e65'],[len(q['surfaces'])for q in r['shapes']],round(time.monotonic()-t,1),flush=True)
    if 129<=k<=160:
        v=compare(path)
        assert r['upper_e65']==v['upper_e65']
        print('decrease',k,v['reduction_pct_floor_e12'],flush=True)
    return r
if __name__=='__main__':
    bad=[]
    for k in sys.argv[1:]:
        p=Path(k)
        for f in sorted(p.glob('*.json'))if p.is_dir()else[p]:
            try:examine(f)
            except Exception as e:
                print('EXCLUDE',f,repr(e)[:144],flush=True)
                traceback.print_exc()
                bad.append(f.name)
    if bad:raise SystemExit(1)
