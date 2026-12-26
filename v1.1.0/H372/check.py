"""Independent Laguerre and harmonic reconstruction, interpolation, complex roots, and prices."""
import sys,hashlib,json,time
from pathlib import Path
from bins import check,R
here=Path(__file__).resolve().parent
if not __debug__:raise ValueError('need assertions')
def checked(p):
    raw=p.read_bytes()
    def unique(a):
        d=dict(a)
        assert len(a)==len(d)
        return d
    w=json.loads(raw,object_pairs_hook=unique)
    if w['kind']=='algebraic-v1':
        assert set(w)==set("kind dimension cutoff s0 linear diagonal gegenbauer laguerre".split())
        w['kind']='nested-v1'
        w['edges']=['1',w.pop('cutoff')]
        w['profile']=w.pop('gegenbauer')
        w['data']=[w['profile']]
    assert w['kind'] in ('nested-v1','sum-v1','joint-v1')
    assert R(w['s0'])>0
    t=time.monotonic()
    r=check(w)
    r['sha256']=hashlib.sha256(raw).hexdigest()
    dest=here/'verified'/('d'+str(r['n']))
    dest.mkdir(exist_ok=True,parents=True)
    (dest/p.name).write_text(json.dumps(r,indent=1)+'\n','utf8')
    print('RECONSTRUCTED',r['n'],p.name,r['upper_e65'],r['sha256'][:12],r['spectral'],r['tail'],len(r['geometry'][0]['boxes']),round(time.monotonic()-t,2),flush=True)
    return r
if __name__=='__main__':
    for k in sys.argv[1:]:
        path=Path(k)
        for f in (sorted(path.glob('*.json')) if path.is_dir() else [path]):checked(f)
