"""Independent rational endpoint comparison only. No assertion about feasibility of the witnesses."""
from pathlib import Path as Path
from fractions import Fraction as F
from functools import cache
import math,csv,json,hashlib,sys
if not __debug__:raise RuntimeError('Enable assertions')
ROOT=Path(__file__).resolve().parent.parent
D=10**65
def atan_inv(q):
    # Alternating series through j=103 inclusive yields a lower bound.
    m=104
    a=sum(F((-1)**j,(2*j+1)*q**(2*j+1))for j in range(m))
    return a,a+F(1,(2*m+1)*q**(2*m+1))
a,b=atan_inv(5);c,d=atan_inv(239)
lo,hi=16*a-4*d,16*b-4*c
assert F(31415,10000)<lo<hi<F(31416,10000)
def cell(n,s,price):
    """Returns L with L/10^65 < objective < (L+1)/10^65 (strict)."""
    assert isinstance(n,int)and n>1 and s>0 and price>0
    m=n//2
    if not n%2:
        x=D*price*(s/8)**m/math.factorial(m)
        r=math.floor(x)
        assert r<x<r+1
        return r
    g=F(math.factorial(2*m+2),4**(m+1)*math.factorial(m+1))
    x=(D*price/g)**2*(s/8)**n
    r=math.isqrt(math.floor(x/hi))
    assert r*r*hi<x<(r+1)**2*lo
    return r
def pole(w):
    if 'C'in w:
        assert F(w['count_cost'])==0 and 'linear'not in w and 'diagonal' not in w
        return F(w['C'])
    a,b=map(F,(w['linear'],w['diagonal']))
    assert a>0 and b>0
    return a*a/b
def endpoint(w):
    z=list(map(F,w['laguerre']))
    p,h=sum(z),sum(z[::2])-sum(z[1::2])
    assert p>0 and h>0
    return cell(w['dimension'],F(w['s0']),(p+pole(w))/h)
