"""Create the v1.1.0 archive from the two checked manifests. No downloaded inputs are included."""
import hashlib,sys,zipfile
from pathlib import Path
if not __debug__:raise RuntimeError("Please enable assertions")
root=Path(__file__).resolve().parents[1]
version="sphere-packing-49-128-v1.1.0"
def sha(b):return hashlib.sha256(b).hexdigest()
def files():
    written={}
    for prefix in ("","v1.1.0/"):
        name=prefix+"SHA256SUMS.txt"
        manifest=(root/name).read_bytes()
        assert name not in written
        written[name]=sha(manifest)
        for line in manifest.decode('ascii').splitlines():
            digest,part=line.split('  ',1)
            key=prefix+part
            assert key not in written and '\\' not in key and '..' not in key.split('/')
            path=root/key
            assert path.resolve().is_relative_to(root) and path.is_file() and not path.is_symlink()
            assert sha(path.read_bytes())==digest,key
            written[key]=digest
    return written
def package(dest):
    names=files()
    assert not dest.exists(),dest
    with zipfile.ZipFile(dest,'x')as z:
        for k,h in sorted(names.items()):
            entry=zipfile.ZipInfo(version+'/'+k,(2026,12,26,0,0,0))
            entry.create_system=3
            entry.external_attr=0o100644<<16
            body=(root/k).read_bytes()
            assert sha(body)==h
            z.writestr(entry,body,compress_type=zipfile.ZIP_DEFLATED,compresslevel=8)
    with zipfile.ZipFile(dest)as z:
        assert z.testzip()is None and len(z.namelist())==len(names)
        for k,h in names.items():assert sha(z.read(version+'/'+k))==h
    print('PASS',len(names),'files',dest.stat().st_size,'bytes',sha(dest.read_bytes()),dest.name)
if __name__=='__main__':
    if len(sys.argv)!=2:raise SystemExit("Usage: python -B v1.1.0/package.py OUTPUT.zip")
    package(Path(sys.argv[1]))
