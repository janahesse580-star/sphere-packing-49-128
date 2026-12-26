"""Independent Laguerre recurrence, rigorous ray test, and Arb Gamma valuation."""
from pathlib import Path
import hashlib,sys,time,json,traceback
home=Path(__file__).resolve().parent
sys.path.insert(0,str(home.parent/'H372'))
from foundation import transform,positive,arb,R,ctx
from intervals import rays
if not __debug__:raise RuntimeError('Need assertions')
def distinct(pairs):
    x={}
    for k,v in pairs:
        if k in x:raise ValueError('duplicate')
        x[k]=v
    return x
def price(n,f,g,s):
    assert n>1 and f>0 and g>0 and s>0 and ctx.prec>=360
    x=arb(s/8).sqrt()**n*arb(f/g)*10**65/arb(R(n+2,2)).gamma()
    h=x.floor().unique_fmpz()
    assert h is not None and h<x<h+1
    return int(h)
