"""Exact and outward-rounded certification for compact cyclic kernels. Does not read search logs."""
import sys,os,math,json,hashlib,time,traceback
from pathlib import Path
from flint import fmpq as Q,fmpz_poly as ZP,fmpq_poly as P,arb as I,arb_poly as IP,ctx
if not __debug__:raise RuntimeError('Use normal Python, assertions essential.')
from prices import endpoint,D
sys.set_int_max_str_digits(0)
X=P([0,1])
def flip(a,n):
    """Homogenized reflection, retaining the intended degree."""
    return ZP([a[k]for k in range(n,-1,-1)])
def positive(f,start,end=None):
    """Prove strictly positive on a closed interval, possibly a half-line.
    Transform to the positive ray, split by dyadic bisection of its compactification."""
    n=f.degree()
    assert n>=0
    step=end-start if end is not None else 256
    assert step>0
    r=f(start+step*X).numer()
    if end is not None:r=flip(flip(r,n)(ZP([1,1])),n)
    assert r[0]>0 and r[n]>0,('bad boundary',start,end)
    stack=[(r,0)]
    leaves=dep=0
    t=ZP([1,2])
    while stack:
        h,k=stack.pop()
        if min(h.coeffs())>=0:
            leaves+=1
            dep=max(dep,k)
        else:
            assert k<82 and h(1)>0,('sign',start,end,k)
            stack.extend([(h(t),k+1),(flip(flip(h,n)(t),n),k+1)])
    return leaves,dep
def radial(n,z):
    M=len(z)-1
    assert M>0 and M%2==1
    # The coefficient at index j of the translated polynomial is the binomial transform.
    p=P(z)(X+1)
    h=P(z)(-X-1)
    k=Q(1);f=[];g=[]
    for j in range(M+1):
        f.append(k*p[j])
        g.append(k*h[j])
        k*=-Q(2,n+2*j)
    assert f[0]==sum(z)>0 and g[0]==sum(z[::2])-sum(z[1::2])>0
    return P(f),P(g)
def angular(n,c):
    assert len(c)>1 and c[0]==1 and min(c)>=0
    a,b=P([1]),X
    R=a+c[1]*b
    for j in range(2,len(c)):
        a,b=b,((n+2*j-4)*X*b-(j-1)*a)/(n+j-3)
        R+=c[j]*b
    assert R(1)==sum(c)
    cnt=positive(-R,Q(-1),Q(1,2))
    inc=positive(R.derivative(),Q(1,2),Q(1))
    return R,cnt,inc
