"""Validate a one-band witness with the algebraic profile, including the whole square."""
from pathlib import Path
import sys, os, math, hashlib, json, time, traceback
root=Path(__file__).resolve().parent.parent
sys.path.insert(0,str(root/'Cyclic'))
import algebra
from algebra import Q, angular, geometry, endpoint, radial, P, X, taylor, positive
sys.path.insert(0,str(root/"H423"))
from checkA import ray

def pair_check(w,N,D):
    n=w['dimension']
    s=Q(w['s0'])
    a=Q(w['linear']); b=Q(w['diagonal'])
    L=Q(w['cutoff'])
    assert s>0 and a>0 and 0<b<2*a
    B=sum(map(Q,w['gegenbauer']))
    assert N(1)==D(1)>0
    f,h=radial(n,list(map(Q,w['laguerre'])))
    ray1=ray(h,0)
    cut=int((s*L*L).__floor__())+1
    stub=positive(-f,s*L*L,cut)
    ray2=ray(-f,cut)
    # N / D denotes the reciprocal weight. N>=D>0 by the shape tests.
    C=P(D)*(P(N)*(2*a)-P(D)*b)
    d0=taylor(s/2,218)(Q(1))
    m=taylor(s/2,98)(X*X-1)
    R=C*d0*m-(P(N)**2)*B*f(s*X*X)
    count=positive(R,1,L)
    return dict(bridge=stub,freq=ray1,tail=ray2,pair=count,degree=R.degree())

assert __debug__
def unique(pairs):
    d=dict(pairs)
    assert len(d)==len(pairs)
    return d
def check(path):
    raw=path.read_bytes()
    w=json.loads(raw,object_pairs_hook=unique)
    assert set(w)==set("kind dimension cutoff s0 linear diagonal gegenbauer laguerre".split())
    assert w['kind']=='algebraic-v1'
    n=w['dimension']
    assert type(n)==int and 120<=n<=400
    c=list(map(Q,w['gegenbauer']))
    assert c[0]==1 and min(c)>=0
    p,far,inc=angular(n,c)
    L=Q(w['cutoff'])
    assert 1<L and L*L<2
    N,D,g=geometry(p,L)
    stats=pair_check(w,N,D)
    res=dict(n=n,far=far,der=inc,shape=g,radial=stats,upper_e65=endpoint(w)+1,sha256=hashlib.sha256(raw).hexdigest())
    print('EXACT',n,path.name,res,flush=True)
    return res
if __name__=='__main__':
    fail=[]
    for f in sys.argv[1:]:
        p=Path(f)
        for path in (sorted(p.glob('iso*.json')) if p.is_dir() else [p]):
            try:
                t=time.monotonic()
                r=check(path)
                path.with_suffix('.passed').write_text(json.dumps(r,indent=1)+'\n','ascii')
                print('sec %.3f'%(time.monotonic()-t),flush=True)
            except Exception as e:
                print('REJECT',path.name,repr(e)[:280],flush=True)
                traceback.print_exc()
                fail.append(path.name)
    if fail:raise SystemExit(1)
