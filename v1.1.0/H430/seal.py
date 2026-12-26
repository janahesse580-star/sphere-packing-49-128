"""Bind the full arithmetic and interval proofs of a mixed angular-radial witness."""
from pathlib import Path
import sys,importlib.util,json,csv,hashlib
base=Path(__file__).resolve().parent;root=base.parent
if not __debug__:raise RuntimeError('enable assertions')
def load(rel,key):
    spec=importlib.util.spec_from_file_location(key,root/rel)
    mod=importlib.util.module_from_spec(spec)
    spec.loader.exec_module(mod)
    return mod
regular=load('H414/compare.py','pure')
paid=load('H370/compare.py','compact')
def sha(p):return hashlib.sha256(p.read_bytes()).hexdigest()
def parse(p):return json.loads(p.read_bytes(),object_pairs_hook=regular.unique)
def attach(f):
    v=parse(f)
    n=v['dimension']
    assert v['kind']=='algebraic-v1' and type(n)==int and 129<=n<=279
    price=(regular if n>=161 else paid).compare(f)
    a=f.with_suffix('.passed')
    b=root/f'H372/verified/d{n}'/f.name
    x=parse(a);y=parse(b)
    for r in [x,y]:
        for key in ('upper_e65','sha256','n'):assert r[key]==price[key],(key,f)
    assert x['radial']['pair'][0]>0 and x['shape']['size']>1 and len(x['shape']['checks'])==4
    assert len(y['geometry'])==1 and len(y['geometry'][0]['boxes'])==1
    assert len(y['audit'])==1 and 'tail_taylor' in y and 'spectrum_taylor' in y
    assert 0<price['upper_e65']<price['public_lower_e65']
    return dict(file=f.relative_to(root).as_posix(),**price,
                primary=sha(a),alternate=sha(b),scale=v['s0'],radius=v['cutoff'],linear=v['linear'],diagonal=v['diagonal'])
if __name__=='__main__':
    dest=Path(sys.argv[1])
    rows=[attach((root/f).resolve())for f in sys.argv[2:]]
    assert len(rows)==len({r['n']for r in rows})>0
    with dest.open('w',encoding='utf8',newline='')as f:
        w=csv.DictWriter(f,fieldnames=list(rows[0]));w.writeheader()
        for r in sorted(rows,key=lambda t:t['n']):
            w.writerow(r)
            print('PASS',r['n'],r['public_lower_e65'],r['upper_e65'],r['reduction_pct_floor_e12'],flush=True)
