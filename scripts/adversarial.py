"""A rejected shell example and small, deliberately invalid inputs."""

import sys, json
from pathlib import Path
from fractions import Fraction as F
from itertools import combinations_with_replacement

root = Path(__file__).resolve().parents[1]
if not __debug__:
    raise RuntimeError("enable assertions")
sys.path[:0] = [str(root), str(root / "recheck")]
import verify as main
import foundation as alt
import bins


def series(n, coeff, t):
    # Pure rational recurrence at this one exact angle.
    a, b = F(1), t
    v = F(coeff[0]) + F(coeff[1]) * t
    for j, c in enumerate(coeff[2:], 2):
        a, b = b, ((n + 2 * j - 4) * t * b - (j - 1) * a) / (n + j - 3)
        v += F(c) * b
    return v


def rejects(op, *args):
    try:
        op(*args)
    except AssertionError:
        return
    raise ValueError("failed to reject input", op.__name__)


def test():
    t = F(-6475963073, 10**10)
    old = json.loads((root / "proof/rejected97.json").read_bytes())
    new = json.loads((root / "witness/d97.json").read_bytes())
    assert new["dimension"] == old["dimension"] == 97
    one, b, c, L = map(F, old["edges"])
    assert one == 1 < b < c < L and -1 < t < F(1, 2)
    assert 1 + b * b - 2 * b * t > L * L
    h = series(97, old["cross01"], t)
    assert F(16054759102519, 10**10) < h < F(16054759102520, 10**10)
    u = series(97, new["data"][1], t)
    assert u < 0
    bad = main.angular_poly(97, list(map(main.Q, old["cross01"])))
    assert F(str(bad(main.Q(str(t))))) == h
    rejects(main.positive, -bad, -1, main.Q(1, 2))
    rejects(alt.positive, -bad, -1, alt.R(1, 2))
    print("PASS rejected d97 outside-support triangle and checked selected value")
    x = main.X
    # Roots on the boundary, a double root, and a very narrow negative interval.
    for p in [x, 1 - x, (x - main.Q(1, 3)) ** 2, (x - main.Q(1, 3)) ** 2 - main.Q(1, 10**38)]:
        rejects(main.positive, p, 0, 1)
        rejects(alt.positive, p, 0, 1)
    rejects(main.positive, 3 - x, 0)
    rejects(alt.positive, 3 - x, 0)
    print("PASS polynomial rejection tests")
    # First harmonic is a valid rank-one block. A later one has
    # a zero diagonal but a nonzero off-diagonal entry.
    data = [[main.Q(1), main.Q(a), main.Q(1)] for a in [0, 1, 1, 0, 0, 1]]
    rejects(main.positive_semidefinite, 3, data)
    rejects(bins.gram, 3, data)
    for k in range(1, 11):
        a = set(main.faces(k))
        b = set()
        for i, j in combinations_with_replacement(range(k), 2):
            t = (0, i, j)
            for label in set(t):
                b.add((t, t.index(label), False))
                if i:
                    b.add((t, t.index(label), True))
        assert a == b and len(a) == 3 * k * (k - 1) + 1
    print("PASS singular Gram rejection and face counts for k=1,...,10")


if __name__ == "__main__":
    test()
