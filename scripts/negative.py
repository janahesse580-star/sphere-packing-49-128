"""Try false endpoint, percentage and Gram data on private temporary copies."""
from pathlib import Path
from tempfile import TemporaryDirectory
import csv, io, json, sys, shutil, subprocess

if not __debug__:
    raise RuntimeError("enable assertions")

root = Path(__file__).resolve().parents[1]


def trial(dir, script, line=None):
    cmd = [sys.executable, "-B", "-I", "-S", str(dir / "scripts" / script)]
    r = subprocess.run(cmd, capture_output=True, encoding="utf-8", errors="replace")
    if line is None:
        assert r.returncode == 0, r.stderr
    else:
        assert r.returncode and "AssertionError" in r.stderr and line in r.stderr, r.stderr


def edit(original, n, delta):
    tab = list(csv.DictReader(io.StringIO(original)))
    for row in tab:
        if int(row["n"]) == n:
            for k, v in delta.items():
                row[k] = str(int(row[k]) + v)
            if "reduction_pct_floor_e12" in delta:
                q = int(row["reduction_pct_floor_e12"])
                row["reduction_pct_floor"] = f"{q//10**12}.{q%10**12:012d}"
    f = io.StringIO()
    w = csv.DictWriter(f, fieldnames=list(tab[0]), lineterminator="\n")
    w.writeheader()
    w.writerows(tab)
    return f.getvalue().encode("ascii")


def main():
    with TemporaryDirectory(dir=root.parent) as tmp:
        d = Path(tmp)
        for name in ("price", "witness"):
            shutil.copytree(root / name, d / name)
        for name in ("scripts/rational.py", "scripts/endpoints.py", "bounds.csv",
                     "evidence/coverage.csv", "evidence/rational.csv", "proof/angular.json"):
            (d / name).parent.mkdir(parents=True, exist_ok=True)
            shutil.copyfile(root / name, d / name)
        trial(d, "rational.py")
        trial(d, "endpoints.py")
        f = d / "bounds.csv"
        original = f.read_text("ascii")
        for n, col, delta in [(72, "upper_e65", -1), (97, "public_lower_e65", 1)]:
            f.write_bytes(edit(original, n, {col: delta}))
            trial(d, "endpoints.py", "lower**2 * b < y")
        f.write_bytes(edit(original, 51, {"reduction_pct_floor_e12": 1}))
        trial(d, "rational.py", "assert q == int(row")
        shutil.copyfile(root/"bounds.csv", f)
        witness = d/"witness/d49.json"
        w = json.loads(witness.read_bytes())
        w["data"][0][1] = "0"
        w["data"][1][1] = "1"
        witness.write_text(json.dumps(w), encoding="ascii")
        trial(d, "rational.py", "min(*one, *two, three)")
        trial(d, "endpoints.py", "hashlib.sha256(new)")
        print("PASS two valid runs and five targeted rejections on temporary copies")


if __name__ == "__main__":
    main()
