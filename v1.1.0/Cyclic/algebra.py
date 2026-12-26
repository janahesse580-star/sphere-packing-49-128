"""Check a profile without transcendental interval arithmetic, using finite integer sign calculations."""
from iso import *
from certify import radial
import hashlib
from prices import endpoint
def geometry(p,L):
    v,N,D=formula(p)
    bounds=single(N,D,L)
    assert v(Q(1,2))==0
    M=cyclic_tensor(v,N,D)
    H=full_square(M,L)
    assert all(w[0]>=0 and min(w.coeffs() or [0])>=0 for w in H),tally(H)
    return N,D,dict(checks=bounds,size=len(H),zeros=sum(len(H)-sum(k>0 for k in w.coeffs())for w in H))
def taylor(q,k):
    a=Q(1)
    seq=[a]
    for i in range(1,k+1):
        a*=q/i
        seq.append(a)
    return P(seq)
def pair_check(w,N,D):
    n=w['dimension']
    s=Q(w['s0'])
    a=Q(w['linear']); b=Q(w['diagonal'])
    L=Q(w['cutoff'])
    assert s>0 and a>0 and 0<b<2*a
    B=sum(map(Q,w['gegenbauer']))
    assert N(1)==D(1)>0
    f,h=radial(n,list(map(Q,w['laguerre'])))
    ray1=positive(h,0)
    ray2=positive(-f,s*L*L)
    # N / D denotes the reciprocal weight. N>=D>0 by the shape tests.
    C=P(D)*(P(N)*(2*a)-P(D)*b)
    d0=taylor(s/2,218)(Q(1))
    m=taylor(s/2,98)(X*X-1)
    R=C*d0*m-(P(N)**2)*B*f(s*X*X)
    count=positive(R,1,L)
    return dict(freq=ray1,tail=ray2,pair=count,degree=R.degree())
