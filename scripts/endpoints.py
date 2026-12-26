"""Verify the 160 absolute objective intervals with the Python standard library.

This checks numerical values and their provenance, not analytic feasibility.
For independent relative comparisons and Gram blocks see rational.py.
"""
from pathlib import Path
from fractions import Fraction as Q
import csv
import hashlib
import json

if not __debug__:
    raise RuntimeError("assertions are required")
root = Path(__file__).resolve().parents[1]
scale = 10**65


def atan(q):
    # The alternating series truncated just after a negative or a positive term.
    y = Q(1, q)
    power = y
    lower = Q(0)
    for i in range(128):
        lower += power / (2*i + 1)
        power *= -y**2
    assert power > 0
    return lower, lower + power / 257


# arctan(1/2)+arctan(1/3) is in (0,pi/2), with tangent equal to 1.
a, b = atan(2)
c, d = atan(3)
lo, hi = 4*(a+c), 4*(b+d)
assert 3 < lo < hi < 4 and (hi-lo)*10**77 < 1


def read(p):
    def unique(fields):
        x = dict(fields)
        assert len(fields) == len(x)
        return x

    return json.loads(p, object_pairs_hook=unique, parse_float=Q)


def bracket(n, f, charge, lower):
    # Use Gamma(1 + n/2) = (n/2)(n/2-1)... Gamma(1 or 1/2).
    # After squaring, the residual gamma factor is either 1 or pi.
    s = Q(f["s0"])
    z = tuple(map(Q, f["laguerre"]))
    alt = Q(0)
    for v in reversed(z):
        alt = v - alt
    assert n == f["dimension"] and min(alt, s, charge, sum(z)+charge, lower) > 0
    w = (sum(z)+charge)*scale/alt
    for j in range(n, 0, -2):
        w *= Q(2, j)
    y = w*w * (s/8)**n
    a, b = (lo, hi) if n % 2 else (1, 1)
    assert lower**2 * b < y < (lower+1)**2 * a, n


def table(file):
    with (root/file).open(newline="", encoding="ascii") as f:
        return list(csv.DictReader(f))


def main():
    info = read((root/"price/pin.json").read_bytes())
    assert info["head"][0] == "fcd7f658e7b1b15bf1811608e59fe8775300dc1a"
    for n, row, source, blob in zip(range(49, 129), table("bounds.csv"),
                                   table("price/sp2_49_128.csv"), info["rows"], strict=True):
        assert n == int(row["n"]) == int(source["dimension"]) == blob["n"]
        L = int(row["public_lower_e65"])
        E = int(row["upper_e65"])
        old = (root/f"price/d{n}.json").read_bytes()
        obj = hashlib.sha1(b"blob %d\0" % len(old) + old).hexdigest()
        assert obj == row["public_blob"] == blob["sha"] and len(old) == blob["bytes"]
        assert blob["rel"] == source["witness"] == f"a18/certificates/d{n}.json"
        before = read(old)
        assert before["density_upper"] == row["public_upper"] == source["density_strict_upper"]
        bracket(n, before, Q(before["C"]), L)

        new = (root/f"witness/d{n}.json").read_bytes()
        assert hashlib.sha256(new).hexdigest() == row["sha256"]
        after = read(new)
        charge = Q(0)
        for p in after.get("parts", [after]):
            x, y = Q(p["linear"]), Q(p["diagonal"])
            assert x > 0 and y > 0
            charge += x*x/y
        bracket(n, after, charge, E-1)
        assert E <= Q(row["display_upper"])*scale < L < L+1 <= Q(row["public_upper"])*scale
        assert E*10**14 < L * (10**14 - int(row["reduction_pct_floor_e12"]))
    print("PASS 80 original blobs, 80 proposed hashes and 160 absolute objective intervals")
    print("PASS strict margins and upward display bounds")


if __name__ == "__main__":
    main()
