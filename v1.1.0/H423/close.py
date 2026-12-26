"""Bind a globally checked two-point witness to a frozen unrounded price."""
from pathlib import Path
import hashlib,sys,json,csv
home=Path(__file__).resolve().parent
root=home.parent
sys.path.insert(0,str(root/'H414'))
from compare import cell,unique,raw
if not __debug__:raise RuntimeError('Enable assertions')
def sha(f):return hashlib.sha256(f.read_bytes()).hexdigest()
def record(p):
    z=json.loads(p.read_bytes(),object_pairs_hook=unique)
    n=z['dimension']
    old=raw(n)
    value=cell(z)+1
    assert value<old and value>0
    info=dict(n=n,file=p.relative_to(root).as_posix(),sha256=sha(p),old_floor_e65=old,
              upper_e65=value,reduction_pct_floor_e12=(old-value)*10**14//old)
    for k in ('alpha','beta'):
        f=p.with_suffix('.'+k)
        row=json.loads(f.read_bytes(),object_pairs_hook=unique)
        for a in ('n','sha256','upper_e65'):assert row[a]==info[a]
        for b in ('spectrum','tail'):assert row[b] and row[b][0]
        info['hash_'+k]=sha(f)
    return info
if __name__=='__main__':
    dst=Path(sys.argv[1])
    data=[record((root/q).resolve())for q in sys.argv[2:]]
    assert 0<len(data)==len(set(x['n'] for x in data))
    with dst.open('w',encoding='utf8',newline='')as f:
        w=csv.DictWriter(f,fieldnames=list(data[0]))
        w.writeheader();w.writerows(sorted(data,key=lambda x:x['n']))
    for a in data:print('MATCH',a['n'],a['upper_e65'],a['reduction_pct_floor_e12'])
