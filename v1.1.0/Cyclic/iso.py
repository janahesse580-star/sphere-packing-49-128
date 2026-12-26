"""Isosceles saturation via two polynomials and a global bivariate coefficient check."""
import sys,json,time,math
from pathlib import Path
from flint import fmpz as Z, fmpz_mpoly_ctx,fmpq as Q, fmpz_poly as ZP,fmpq_poly as P
from certify import X,angular,positive,flip
if not __debug__:raise RuntimeError('assertions required')
ctx2=fmpz_mpoly_ctx.get(('x','y'))
x,y=ctx2.gens()
def formula(q):
    residual=q(Q(1,2))
    assert residual<=0
    v=q-residual
    a,b=divmod(v,2*X-1)
    assert b==0
    a=P(a.numer())
    g=2*a(X/2)
    f=(X+1)*a(1-X*X/2)
    r=g.denom().lcm(f.denom())
    g*=r;f*=r
    assert f(1)==g(1)>0
    return v.numer(),g.numer(),f.numer()
def single(N,D,L):
    assert 1<L and L*L<2
    g,d=P(N),P(D)
    den=g*d
    num=X*(g.derivative()*d-d.derivative()*g)
    tests=[positive(p,1,L)for p in (g,d,num,num.derivative()*den-den.derivative()*num)]
    return tests
def homogenize(co,a,b):
    # b^deg co(a/b).
    m=co.degree()
    p=ctx2.constant(co[m])
    t=b
    for i in range(m-1,-1,-1):
        p=p*a+t*co[i]
        t*=b
    return p
def varpol(p,k):
    return ctx2.from_dict({(i if k==0 else 0, i if k else 0):v for i,v in enumerate(p.coeffs())if v})
def cyclic_tensor(v,N,D):
    m=v.degree()
    B=varpol(D,0)
    C=varpol(D,1)
    f=homogenize(v,1+x*x-y*y,2*x)*y**m*B*varpol(N,1)
    s=ctx2.from_dict({(j,i):v for (i,j),v in f.to_dict().items()})
    h=homogenize(v,x*x+y*y-1,2*x*y)*B*C
    whole=-f-s-h
    t=(x-1)*(y-1)
    p=whole//t
    assert p*t==whole
    m,n=map(int,p.degrees())
    assert m==n
    W=[[Z(0)]*(m+1) for _ in range(m+1)]
    for (i,j),v in p.to_dict().items():W[int(i)][int(j)]=v
    assert all(W[j][i]==v for i,row in enumerate(W) for j,v in enumerate(row))
    return list(map(ZP,W))
def transform(p,L,m):
    # (1+t)^m * p((b+a*t)/(b+b*t))*b^m for L=a/b.
    a,b=L.numerator,L.denominator
    u=p(ZP([1,1]))
    r=ZP([u[j]*(a-b)**j*b**(m-j)for j in range(m+1)])
    return flip(flip(r,m)(ZP([1,1])),m)
def transpose(W):
    return [ZP([p[j] for p in W])for j in range(len(W))]
def full_square(tensor,L):
    n=len(tensor)-1
    p=transpose([transform(q,L,n)for q in tensor])
    z=[transform(q,L,n)for q in p]
    return z
def tally(w):
    bad=[(i,j)for i,p in enumerate(w)for j in range(len(w))if p[j]<0]
    zeros=sum(1 for p in w for j in range(len(w))if p[j]==0)
    return len(w),len(bad),zeros,bad[:4],bad[-4:]
