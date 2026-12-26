"""Verifier A for two-point witnesses. Integer lower polynomials on the positive ray."""
from pathlib import Path
import sys,time,hashlib,json,traceback
base=Path(__file__).resolve().parent;root=base.parent
sys.path[:0]=[str(root/'H374'),str(root/'H414')]
from primary import Q,P,ZP,X,radial,positive
from compare import unique,cell
if not __debug__:raise ValueError('assertions required')
def flip(p,d):
    assert p.degree()==d and p[0]!=0
    return ZP(p.coeffs()[::-1])
def round_down(p,d,bits):
    # The pointwise inequality follows term by term for a nonnegative variable.
    k=min(p.height_bits()-bits,p[0].bit_length()-6,p[d].bit_length()-6)
    if k<48:return p
    b=1<<k
    h=p//b
    assert min((p-h*b).coeffs()or[0])>=0
    return h
def nonnegative(f,a,bits):
    d=f.degree();assert a>=0 and f(a)>0 and f[d]>0
    q=f(a+256*X).numer()
    assert q.degree()==d and q[0]>0
    stack=[(q,0)]
    S=ZP([1,2])
    done=0;depth=0
    while stack:
        h,j=stack.pop()
        assert h[0]>0 and h[d]>0
        if min(h.coeffs())>=0:
            done+=1;depth=max(depth,j)
            continue
        v=round_down(h,d,bits)
        if j>82 or v(1)<=0:raise ArithmeticError((j,bits))
        # Arguments x>=1 and 0<x<=1. At zero use h[0].
        t=flip(v,d)
        # h(1/x) x^d maps [1,+infty) to (0,1].
        stack.extend([(v(S),j+1),(t(S),j+1)])
    return [done,depth,bits]
def ray(f,a):
    for k in (680,1200,2600):
        try:return nonnegative(f,a,k)
        except ArithmeticError as e:print('AGAIN',e,flush=True)
    return list(positive(f,a))+['full']
def validate(p):
    start=time.monotonic()
    b=p.read_bytes()
    w=json.loads(b,object_pairs_hook=unique)
    assert set(w)==set('C dimension laguerre amplitude s0'.split())
    assert Q(w['C'])==0 and Q(w['amplitude'])==1 and type(w['dimension'])==int
    n=w['dimension'];assert 120<=n<=400
    s=Q(w['s0']);v=list(map(Q,w['laguerre']))
    assert s>0 and len(v)>=4
    p0,r=radial(n,v)
    assert p0(s)<0 and p0(0)>0 and r(0)>0
    upper=cell(w)+1
    cut=int(s.__floor__())+1
    first=positive(-p0,s,cut)
    tail=ray(-p0,cut)
    print('HALF',n,p.name,first,tail,round(time.monotonic()-start,2),flush=True)
    spec=ray(r,0)
    out=dict(n=n,sha256=hashlib.sha256(b).hexdigest(),upper_e65=upper,inner=first,tail=tail,spectrum=spec)
    p.with_suffix('.alpha').write_text(json.dumps(out,indent=1)+'\n','ascii')
    print('A-CERT',n,p.name,upper,spec,round(time.monotonic()-start,2),flush=True)
    return out
if __name__=='__main__':
    for arg in sys.argv[1:]:validate(Path(arg))
