"""Bind a fresh 51-dimensional direct sum to the two public proof engines, in a clean tree."""
from pathlib import Path
import sys,json,hashlib,csv,time,os
here=Path(__file__).resolve().parent;root=here.parent
base=root.parent
sys.path[:0]=[str(base),str(base/'recheck')]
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
def audit(file,tag):
    t=time.monotonic()
    p=read(file);assert p['dimension']==51 and p['kind']=='sum-v1'
    assert [w['kind']for w in p['parts']]==['matrix51','nested-v1','nested-v1']
    out=file.with_suffix('.'+tag)
    if tag=='first':
        import verify
        q=verify.replay(p)
        assert q['matrix51']and len(q['shapes'])==2 and all(len(r['surfaces'])==19 for r in q['shapes'])
    elif tag=='second':
        import bins,tight
        q=bins.check(p)
        assert q['matrix51']and len(q['geometry'])==2 and all(len(r['boxes'])==19 for r in q['geometry'])
        print('RAYS AND RECTANGLES',q['upper_e65'],flush=True)
        q['matrix_audit']=tight.review()
        assert q['matrix_audit']['visits']>0
    else:
        assert tag=='join'
        a=read(file.with_suffix('.first'));b=read(file.with_suffix('.second'))
        sys.path.insert(0,str(root/'H370'))
        from compare import cell
        old=base/'witness/d51.json'
        row=list(csv.DictReader((base/'bounds.csv').read_text('utf8').splitlines()))[2]
        assert sha(old)==row['sha256']and row['n']=='51'
        prior=read(old);L=cell(prior);U=cell(p)+1
        def angular(q):return [{k:v for k,v in s.items()if k not in ('linear','diagonal')} for s in q['parts']]
        assert angular(prior)==angular(p)
        assert L+1==int(row['upper_e65']) and 0<U<L
        assert a['upper_e65']==b['upper_e65']==U and a['sha256']==b['sha256']==sha(file)
        assert a['matrix51'] and b['matrix51'] and b['matrix_audit']['visits']>0
        q=dict(n=51,public_sha=sha(old),old_lower_e65=L,upper_e65=U,reduction_pct_floor_e12=(L-U)*10**14//L,first=sha(file.with_suffix('.first')),second=sha(file.with_suffix('.second')))
    q['sha256']=sha(file)
    store(out,q)
    print(tag,'PASS',q['upper_e65'],q.get('reduction_pct_floor_e12'),round(time.monotonic()-t,2),flush=True)
if __name__=='__main__':audit(Path(sys.argv[1]),sys.argv[2])
