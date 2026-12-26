"""Check all stored reports and optionally compare two fresh full-run reports."""

from pathlib import Path
import sys, json, csv, hashlib, argparse

if not __debug__:
    raise RuntimeError("assertions are required")
root = Path(__file__).resolve().parents[1]


def read(f):
    return json.loads(f.read_bytes())


def tab(f):
    with f.open(encoding="ascii") as fp:
        return list(csv.DictReader(fp))


def check():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--primary", type=Path)
    parser.add_argument("--secondary", type=Path)
    opt = parser.parse_args()
    p = read(root / "evidence/primary.json")
    s = read(root / "evidence/secondary.json")
    if opt.primary:
        assert read(opt.primary) == p
    if opt.secondary:
        assert read(opt.secondary) == s
    rows = tab(root / "bounds.csv")
    led = tab(root / "evidence/coverage.csv")
    sc = tab(root / "proof/scalars.csv")
    assert len(rows) == len(p) == len(s["rows"]) == len(sc) == len(led) == 80
    for n, (a, b, t, l, q) in enumerate(zip(p, s["rows"], rows, led, sc, strict=True), 49):
        assert n == a["n"] == b["n"] == int(t["n"]) == int(l["n"]) == int(q["n"])
        f = f"witness/d{n}.json"
        assert f == q["path"]
        digest = hashlib.sha256((root / f).read_bytes()).hexdigest()
        assert digest == t["sha256"] == b["sha256"] == l["sha256"] == q["sha256"]
        assert (
            int(t["upper_e65"])
            == a["upper_e65"]
            == b["upper_e65"]
            == int(l["upper_e65"])
            == int(q["upper_e65"])
        )
        assert q["public_lower_e65"] == t["public_lower_e65"]
        assert 0 < a["upper_e65"] < int(q["midpoint_e65"]) < int(q["public_lower_e65"])
        assert a["matrix51"] == b["matrix51"] == (n == 51)
        assert len(a["segments"]) == len(b["audit"]) == 3 + int(n == 51)
        assert int(l["pieces"]) == len(b["audit"]) + int("last" in b)
        assert len(a["shapes"]) == len(b["geometry"]) == int(l["kernels"]) == 1 + int(n == 51)
        first = [w for sh in a["shapes"] for w in sh["surfaces"].values()]
        second = [w for sh in b["geometry"] for w in sh["boxes"].values()]
        assert len(first) == len(second) == int(l["faces"]) == 19 * int(l["kernels"])
        assert sum(d["blocks"] for d in a["shapes"]) == int(l["blocks"])
        assert sum(d[1] for d in first) == int(l["primary_leaves"])
        assert sum(d[0] for d in second) == int(l["second_leaves"])
        assert max(d[2] for d in first) == int(l["primary_depth"])
        assert max(d[1] for d in second) == int(l["second_depth"])
        assert max(d["grid"] for d in b["geometry"]) == int(l["grid"])
    assert s["matrix"] == dict(visits=205243, direct=5264, mean=97358, depth=34, exterior=[29] * 9)
    print("PASS 80 stored rows and witness hashes")
    if opt.primary:
        print("PASS repeated primary run agrees")
    if opt.secondary:
        print("PASS repeated secondary run agrees")


if __name__ == "__main__":
    check()
