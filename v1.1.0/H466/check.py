"""Bind a fresh 51-dimensional direct sum to the two public proof engines, in a clean tree."""
from pathlib import Path
import sys,json,hashlib,csv,time,os
here=Path(__file__).resolve().parent;root=here.parent
base=root.parent
sys.set_int_max_str_digits(0)
if not __debug__:raise RuntimeError('Assertions required')
def sha(f):return hashlib.sha256(f.read_bytes()).hexdigest()
def read(f):
    def unique(p):
        d=dict(p);assert len(p)==len(d);return d
    return json.loads(f.read_bytes(),object_pairs_hook=unique)
def store(file,obj):
    raw=(json.dumps(obj,indent=1)+'\n').encode()
    if file.exists():assert json.loads(file.read_bytes())==json.loads(raw)
    else:file.write_bytes(raw)
def run(file,tag):
    now=time.monotonic()
    p=read(file)
    n=p['dimension']
    print('START',tag,n,sha(file),flush=True)
    if tag=='a':
        import freeA
        q=freeA.replay(p)
    else:
        assert tag=='b'
        import freeB
        q=freeB.check(p)
        if q['matrix51']:
            print('B all except cube',n,q['upper_e65'],flush=True)
            import tight
            q['matrix_audit']=tight.review()
            assert q['matrix_audit']['visits']>0
    q['sha256']=sha(file)
    store(file.with_suffix('.'+tag),q)
    print('PASS',tag,n,q['upper_e65'],round(time.monotonic()-now,2),flush=True)
if __name__=='__main__':
    import traceback
    failures=[]
    for file in sys.argv[2:]:
        try:run(Path(file),sys.argv[1])
        except Exception:
            traceback.print_exc(limit=5)
            failures.append(file)
    if failures:
        print('INCOMPLETE',failures,flush=True)
        sys.exit(1)
