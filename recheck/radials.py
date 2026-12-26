"""Matrix radial terms in dimension 51."""

from foundation import *
from flint import fmpq_mat
from itertools import combinations

pub = Path(__file__).resolve().parent.parent / "proof"


def read(p):
    return json.loads(p.read_bytes())


def matrices():
    # Rebuild all symmetric matrices and test every principal minor.
    geom = read(pub / "angular.json")
    radial = read(pub / "radial.json")
    mats = []
    for den, a, b, c, d, e, f in geom["blocks"]:
        assert den > 0
        M = fmpq_mat([[a, b, c], [b, d, e], [c, e, f]]) / den
        for m in range(1, 4):
            for J in combinations(range(3), m):
                assert fmpq_mat([[M[u, v] for v in J] for u in J]).det() >= 0
        mats.append(M)
    assert len(mats) == 30 and mats[0].det() > 0
    fact, *row = radial["seed"]
    z = fmpq_mat([row]) * (R(radial["shrink"]) / (fact * R(geom["q"])))
    cost = (z * mats[0].inv() * z.transpose())[0, 0]
    assert cost > 0
    return mats, z, cost


def matrix_reward(a, b):
    mats, z, S = matrices()
    T = sum(mats[1:], mats[0])
    u = 1 - R(13, 6) * (x - 1)
    q = [u**p for p in (6, 10, 14)]
    v = sum((q[j] * z[0, j] for j in range(3)), Poly([]))
    t = sum((q[i] * q[j] * T[i, j] for i in range(3) for j in range(3)), Poly([]))
    g = -(2 * a * v + b * t) / S
    without, rem = divmod(g, u**6)
    assert rem == 0
    positive(without, 1, R(19, 13))
    return g
