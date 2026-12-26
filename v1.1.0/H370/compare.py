"""Integer brackets for the unrounded radial objective. No feasibility claims from this file."""
from pathlib import Path
from fractions import Fraction as Q
from math import isqrt, factorial, floor
import json,sys,hashlib
base=Path(__file__).resolve().parent
root=base.parent
unit=10**65
if not __debug__:raise ValueError("Enable assertions")
def inverse(q,m):
    z=sum(Q((-1)**k,(2*k+1)*q**(2*k+1))for k in range(m))
    assert m%2==0
    return z,z+Q(1,(2*m+1)*q**(2*m+1))
# atan(1/2)+atan(1/3)=pi/4 by the addition formula and principal arguments.
a,b=inverse(2,210)
c,d=inverse(3,210)
lo=4*(a+c)
hi=4*(b+d)
def bracket(n,s,q):
    assert n>=2 and s>0 and q>0
    m=n//2
    if n%2:
        # Gamma(m+3/2)/sqrt(pi) by its successive factors.
        g=Q(1)
        for j in range(m+1):g*=Q(2*j+1,2)
        y=(q*unit/g)**2*(s/8)**n
        k=isqrt(floor(y/hi))
        assert k*k*hi<y<(k+1)**2*lo
    else:
        y=q*unit*(s/8)**m/factorial(m)
        k=floor(y)
        assert k<y<k+1
    return k
def unique(rows):
    z=dict(rows)
    assert len(z)==len(rows)
    return z
def cell(w):
    n=w['dimension']
    v=list(map(Q,w['laguerre']))
    f=sum(v)
    h=sum(v[::2])-sum(v[1::2])
    assert f>0 and h>0
    if 'C' in w:
        assert 'linear' not in w
        C=Q(w['C'])
    else:
        C=sum(Q(t['linear'])**2/Q(t['diagonal'])for t in w.get('parts',[w]))
    assert C>=0
    return bracket(n,Q(w['s0']),(f+C)/h)
def raw(n):
    p=root/'H359/intake/d129.json' if n==129 else base/f'price/d{n}.json'
    b=p.read_bytes()
    sha=hashlib.sha256(b).hexdigest()
    if n==129:assert sha=='6d8f5300c4f50959f7ddcaeabfe3fbe2c76dfc42fb7e34b7d9aedb39fed23410'
    else:assert sha==json.loads((base/'pins.json').read_bytes())[str(n)]['sha256']
    w=json.loads(b,object_pairs_hook=unique)
    assert w['dimension']==n
    r=cell(w)
    assert r+1<=Q(w['density_upper'])*unit
    return r
def compare(p):
    src=p.read_bytes()
    w=json.loads(src,object_pairs_hook=unique)
    n=w['dimension']
    u=cell(w)+1
    y=raw(n)
    return dict(n=n,public_lower_e65=y,upper_e65=u,reduction_pct_floor_e12=(y-u)*10**14//y,
                sha256=hashlib.sha256(src).hexdigest())
if __name__=='__main__':
    print('public raw objective floor 129',raw(129))
    for v in sys.argv[1:]:
        p=Path(v)
        for f in (sorted(p.glob('*.json')) if p.is_dir() else [p]):
            print(f.name,compare(f))
