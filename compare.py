"""Compare exact objectives. Feasibility of the new witnesses is checked by verify.py."""

import csv, hashlib, sys
from fractions import Fraction as F
from decimal import Decimal, localcontext, ROUND_CEILING
from verify import ROOT, cell, cost, load, as_sum

if not __debug__:
    raise RuntimeError()


def scientific(U, digits=15):
    with localcontext() as ctx:
        ctx.prec = digits
        ctx.rounding = ROUND_CEILING
        return format(Decimal(U).scaleb(-65), "E")


def rows():
    base = ROOT / "price"
    pin = load(base / "pin.json")
    assert pin["url"] == "https://github.com/JUrban/sp2"
    assert pin["head"][0] == "fcd7f658e7b1b15bf1811608e59fe8775300dc1a"
    with (base / "sp2_49_128.csv").open(encoding="ascii") as f:
        table = list(csv.DictReader(f))
    out = []
    for n, p, t in zip(range(49, 129), pin["rows"], table, strict=True):
        assert n == p["n"] == int(t["dimension"])
        f = base / f"d{n}.json"
        blob = f.read_bytes()
        digest = hashlib.sha1(("blob %d\0" % len(blob)).encode() + blob).hexdigest()
        assert digest == p["sha"] and p["bytes"] == len(blob)
        assert t["witness"] == p["rel"] == f"a18/certificates/d{n}.json"
        old = load(f)
        assert (
            old["dimension"] == n
            and old["density_upper"] == p["upper"] == t["density_strict_upper"]
        )
        z = list(map(F, old["laguerre"]))
        ratio = (sum(z) + F(old["C"])) / (sum(z[::2]) - sum(z[1::2]))
        L = cell(n, F(old["s0"]), ratio)
        f = ROOT / "witness" / f"d{n}.json"
        w = as_sum(load(f))
        assert w["dimension"] == n
        U = cost(w)
        assert 0 < U < L and L + 1 <= F(p["upper"]) * 10**65
        printed = scientific(U)
        assert U <= F(printed) * 10**65 < L
        p12 = (L - U) * 10**14 // L
        out.append(
            dict(
                n=n,
                public_upper=p["upper"],
                display_upper=printed,
                reduction_pct_floor=f"{p12 // 10**12}.{p12 % 10**12:012d}",
                public_lower_e65=L,
                upper_e65=U,
                reduction_pct_floor_e12=p12,
                public_blob=digest,
                sha256=hashlib.sha256(f.read_bytes()).hexdigest(),
            )
        )
    return out


def run():
    dest = ROOT / "bounds.csv"
    data = rows()
    if "--generate" in sys.argv:
        with dest.open("x", encoding="ascii", newline="") as f:
            w = csv.DictWriter(f, list(data[0]), lineterminator="\n")
            w.writeheader()
            w.writerows(data)
    with dest.open(encoding="ascii") as f:
        assert list(csv.DictReader(f)) == [{k: str(v) for k, v in r.items()} for r in data]
    for lo, hi in [(49, 128), (49, 96), (97, 128), (97, 103)]:
        z = [(r["reduction_pct_floor_e12"], r["n"]) for r in data if lo <= r["n"] <= hi]
        print(lo, hi, "min", min(z), "max", max(z), "in 1e-12 percent")
    print("PASS", len(data), "objective comparisons")


if __name__ == "__main__":
    run()
