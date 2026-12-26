"""Independent checker B for pure two-point witnesses. Consumes the exact JSON, does not solve the discovery equations."""
from pathlib import Path
import sys,json,hashlib,traceback,time
home=Path(__file__).resolve().parent;root=home.parent
sys.path[:0]=[str(root/'H372'),str(root/'H415')]
from foundation import transform,R,arb,ctx
from bounded import rays
from second import price,distinct
if not __debug__:raise ValueError('requires assertions')
def validate(p):
    t=time.monotonic()
    raw=p.read_bytes()
    a=json.loads(raw,object_pairs_hook=distinct)
    n=a['dimension']
    assert type(n)==int and 120<=n<=400 and set(a)=={'C','dimension','amplitude','laguerre','s0'}
    assert R(a['C'])==0 and R(a['amplitude'])==1
    s=R(a['s0'])
    z=list(map(R,a['laguerre']))
    assert s>0 and len(z)%2==0 and z[-1]>0
    f,h=transform(n,z)
    assert f(0)==sum(z)>0 and h(0)==sum((-1)**j*c for j,c in enumerate(z))>0
    u=price(n,f(0),h(0),s)+1
    assert f(s)<0
    tail=rays(-f,s)
    spectrum=rays(h,0)
    stamp=dict(n=n,upper_e65=u,sha256=hashlib.sha256(raw).hexdigest(),tail=tail,spectrum=spectrum)
    save=p.with_suffix('.beta')
    save.write_text(json.dumps(stamp,indent=1)+'\n','ascii')
    print('B-CERT',n,p.name,u,tail,spectrum,round(time.monotonic()-t,3),flush=True)
    return stamp
if __name__=='__main__':
    for s in sys.argv[1:]:
        try:validate(Path(s))
        except Exception as e:
            print('REJECT',s,repr(e)[:103],flush=True)
            traceback.print_exc(limit=3)
            raise SystemExit(1)
