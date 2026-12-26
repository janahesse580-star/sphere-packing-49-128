"""No FLINT or analytic constants. Check price ratios, percentages and Gram ranks.

Run from an untouched copy with Python 3.12. Supply --write once to create
evidence/rational.csv. Otherwise verify that file. No other local imports.
"""
import csv
import json
import math
import sys
from fractions import Fraction as F
from pathlib import Path

if not __debug__:
    raise RuntimeError("assertions are required")
base = Path(__file__).resolve().parents[1]
unit = 10**14  # one unit of the ratio is 10^-12 percent


def gram(entries):
    """The six upper triangle entries by columns, arbitrary positive common scale."""
    a, b, c, d, e, f = entries
    one = (a, c, f)
    two = (a * c - b * b, a * f - d * d, c * f - e * e)
    three = a * c * f + 2 * b * d * e - a * e**2 - c * d**2 - f * b**2
    assert min(*one, *two, three) >= 0
    rank = 3 if three else 2 if any(two) else 1 if any(one) else 0

    # Independently reconstruct each matrix as a sum of positive rank-one
    # forms. A zero pivot is permissible only for an identically zero row.
    m = [list(map(F, row)) for row in [[a,b,d],[b,c,e],[d,e,f]]]
    pivots = 0
    for j in range(3):
        v = m[j][:]
        if not v[j]:
            assert not any(v)
            continue
        assert v[j] > 0
        pivots += 1
        m = [[m[i][k] - v[i] * v[k] / v[j] for k in range(3)] for i in range(3)]
    assert all(not any(row) for row in m) and pivots == rank
    return rank


def ranks(n, parts):
    # The matrix51 blocks use a different order in the historical source.
    shell, extra, singular = [], [], []
    for p in parts:
        assert p["dimension"] == n
        if p["kind"] == "matrix51":
            assert n == 51
            raw = json.loads((base / "proof/angular.json").read_bytes())
            for den, a, b, d, c, e, f in raw["blocks"]:
                assert den > 0
                extra.append(gram([a, b, c, d, e, f]))
        else:
            assert p["kind"] == "nested-v1" and len(p["data"]) == 6
            for degree, block in enumerate(zip(*p["data"], strict=True)):
                rank = gram(list(map(F, block)))
                shell.append(rank)
                if rank < 3:
                    singular.append(f"{degree}:rank{rank}")
    assert len(extra) == (30 if n == 51 else 0)
    return shell, extra, ' '.join(singular) or '-'


def value(record, charge):
    s = F(record["s0"])
    z = tuple(map(F, record["laguerre"]))
    a = sum(z) + charge
    b = sum((-1) ** i * v for i, v in enumerate(z))
    assert min(s, a, b, charge) > 0 and z[-1] != 0
    return s, z, a / b


def check(n, row, coverage):
    old, new = (json.loads((base / folder / f"d{n}.json").read_bytes())
                for folder in ("price", "witness"))
    assert n == int(row["n"]) == int(coverage["n"]) == old["dimension"] == new["dimension"]
    parts = new.get("parts", [new])
    assert all(F(p["linear"]) > 0 and F(p["diagonal"]) > 0 for p in parts)
    charge = sum(F(p["linear"])**2 / F(p["diagonal"]) for p in parts)
    s, z, t = value(new, charge)
    s0, z0, t0 = value(old, F(old["C"]))

    # (B_new/B_old)^2. Equal dimension, hence both gamma and 8^n cancel.
    r = (t / t0)**2 * (s / s0)**n
    assert 0 < r < 1
    # q = floor(unit * (1 - sqrt(r))). Check the strict lower claim
    # by squaring, independently of the integer square root used to get q.
    w = r.numerator * unit**2
    u = 1 + math.isqrt((w - 1) // r.denominator)
    q = unit - u
    assert 0 < q < unit
    assert (u - 1)**2 * r.denominator < w < u**2 * r.denominator
    assert q == int(row["reduction_pct_floor_e12"])
    assert q == F(row["reduction_pct_floor"]) * 10**12

    # Check compatibility with the endpoints. No claim that these alone
    # determine the absolute scale, which is checked elsewhere.
    U, L = int(row["upper_e65"]), int(row["public_lower_e65"])
    assert 0 < U < L and F(U - 1, L + 1)**2 < r < F(U, L)**2
    shell, extra, singular = ranks(n, parts)
    assert len(shell) == int(coverage["blocks"])
    return dict(n=n, shell_components=len(parts) - int(bool(extra)),
                fixed_s0=int(s == s0), laguerre_changed=int(z != z0),
                old_degree=len(z0)-1, new_degree=len(z)-1,
                rank0=shell.count(0), rank1=shell.count(1),
                rank2=shell.count(2), rank3=shell.count(3), singular_degrees=singular,
                extra_blocks=len(extra), extra_rank3=extra.count(3),
                reduction_pct_floor_e12=q)


def read_csv(path):
    with (base / path).open(encoding="ascii", newline="") as f:
        return list(csv.DictReader(f))


def main():
    assert sys.argv[1:] in ([], ["--write"])
    d = [check(n, b, c) for n, b, c in zip(range(49, 129), read_csv("bounds.csv"),
        read_csv("evidence/coverage.csv"), strict=True)]
    dest = base / "evidence/rational.csv"
    if "--write" in sys.argv:
        with dest.open("x", encoding="ascii", newline="") as f:
            out = csv.DictWriter(f, fieldnames=list(d[0]), lineterminator="\n")
            out.writeheader()
            out.writerows(d)
    assert read_csv(dest) == [{k: str(v) for k, v in row.items()} for row in d]
    for k in ("fixed_s0", "laguerre_changed", "shell_components", "rank0", "rank1",
              "rank2", "rank3", "extra_blocks", "extra_rank3"):
        print(k, sum(r[k] for r in d))
    print("degree changes", sum(r["old_degree"] != r["new_degree"] for r in d))
    for l, h in [(49,128), (65,71), (93,96), (97,103)]:
        group = [(r["reduction_pct_floor_e12"], r["n"]) for r in d if l <= r["n"] <= h]
        print(l, h, min(group), max(group))
    print("PASS strict comparisons, exact percentage floors and Gram ranks")


if __name__ == "__main__":
    main()
