"""Independent check for kernels on an arbitrary number of distance classes.
The 51-dimensional matrix term also needs the separate tight.py proof.
"""

import sys
from pathlib import Path
root=Path(__file__).resolve().parents[1]
base=root.parent
sys.path[:0]=[str(root/'H372'),str(base/'recheck')]
from interpolation import *
import radials
radials.pub=base/'proof'
from radials import matrices
from itertools import combinations_with_replacement


def energy(M, v):
    # Successive exact completions of the square in the quadratic form.
    v = list(v)
    y = R(0)
    assert len(v) == len(M) and v
    while v:
        a, *b = M[0]
        assert a > 0 and len(b)+1==len(v)
        t = v.pop(0)
        y += t*t/a
        v = [q-t*c/a for q,c in zip(v,b,strict=True)]
        M = [[r-c*d/a for r,c in zip(row[1:],b,strict=True)] for row,d in zip(M[1:],b,strict=True)]
    return y


def matrix_reward(a, b):
    mats, z, S = matrices()
    T = sum(mats[1:], mats[0])
    u = 1 - R(13, 6) * (x - 1)
    q = [u**p for p in (6, 10, 14)]
    v = sum((q[j] * a[j] for j in range(3)), Poly([]))
    t = sum((q[i] * q[j] * T[i, j] for i in range(3) for j in range(3)), Poly([]))
    g = 2 * v - b * t / S
    without, rem = divmod(g, u**6)
    assert rem == 0
    positive(without, 1, R(19, 13))
    return g, energy((mats[0]/S).tolist(), a) / b



def col(i, j):
    a = max(i, j)
    return a * (a + 1) // 2 + min(i, j)


def gram(k, data):
    assert len(data) == k * (k + 1) // 2
    assert data[0][0] == 1 and all(data[col(0, j)][0] > 0 for j in range(k))
    for row in zip(*data, strict=True):
        # An exact Schur test; handle a zero pivot separately.
        S = [[row[col(i, j)] for i in range(k)] for j in range(k)]
        while S:
            a = S[0][0]
            assert a >= 0
            if a == 0:
                assert all(t == 0 for t in S[0])
            S = [
                [S[i][j] - (S[i][0] * S[0][j] / a if a else 0) for j in range(1, len(S))]
                for i in range(1, len(S))
            ]


def region(P, N, D, H, debug=False):
    """Fix one shell at its left end and vary every unordered pair of other shells."""
    k = len(H) - 1
    m = max(p.degree() for p in P)
    q = 1 + max(2 * m + D.degree(), 3 * m + N.degree())
    V, W = sample(integers(P), m, q)
    tests = {}
    for f, constant in enumerate(H[:-1]):
        n, d = scaled_values(N, D, constant, q)
        matrices = [interp(q, l / constant, r / constant) for l, r in zip(H, H[1:])]
        for a, b in combinations_with_replacement(range(k), 2):
            short = (f, a, b).count(0)
            if short == 0:
                continue
            L = V[col(f, a)]
            Rb = V[col(f, b)]
            J = W[col(a, b)]
            # Resolve three contributions by the two adjacent shell labels.
            full = Mat(q, q)
            rest = Mat(q, q) if short == 1 else None
            for i in range(q):
                for j in range(q):
                    left = L[i, j] * n[j] * d[i] * d[0]
                    right = Rb[j, i] * n[i] * d[j] * d[0]
                    front = J[i, j] * n[0] * d[i] * d[j]
                    full[i, j] = -left - right - front
                    if rest is not None:
                        rest[i, j] = full[i, j] + (front if f == 0 else right if a == 0 else left)
            for label, S in [("total", full), ("two", rest)]:
                if S is None:
                    continue
                key = f"{f}/{a}{b}/{label}"
                tests[key] = allpositive(matrices[a] * S * matrices[b].transpose())
                if debug:
                    print("PASS", key, tests[key], flush=True)
    assert len(tests) == 3 * k * (k - 1) + 1
    return {"grid": q, "boxes": tests}


def assemble(p, debug=False):
    n = p["dimension"]
    if p["kind"] == "joint-v1":
        H = [R(1), R(p["split"]), R(p["cutoff"])]
        rows = [exact(p[key]) for key in ("gegenbauer", "cross", "outer")]
    else:
        assert p["kind"] == "nested-v1"
        H = exact(p["edges"])
        rows = list(map(exact, p["data"]))
    k = len(H) - 1
    assert 1 <= k <= 8 and H[0] == 1 and H[-1] ** 2 < 2 and sorted(set(H)) == H
    gram(k, rows)
    G = polys(n, exact(p["profile"]))[0]
    N, D = cancel(G)
    tests = ratio(N, D, H[-1])
    F = polys(n, *rows)
    sign = []
    for i, j in combinations_with_replacement(range(k), 2):
        q = F[col(i, j)]
        z = R(1, 2)
        if i:
            a, b = H[i + 1], H[j + 1]
            z = (a * a + b * b - H[1] ** 2) / (2 * a * b)
            assert z >= R(1, 2)
        sign.append(positive(-q, R(-1), z))
        if not i:
            sign.append(positive(q.derivative(), R(1, 2), 1 - R(1, 2) / H[-1] ** 2))
    geo = region(F, N, D, H, debug)
    geo["shape"] = tests
    geo["signs"] = sign
    B = sum(rows[0])
    a, b = exact(p["origin"]), R(p["diagonal"])
    gain = []
    for i in range(k):
        pair = 2 * a[i] * N - b * sum(rows[col(i, i)]) * D / B
        gain.append(pair * D / B)
    return geo, (H, N**2, gain)


def check(w, debug=False):
    n = w["dimension"]
    assert type(n) == int and 49 <= n <= 279
    assert w["kind"]=="free-origin-v1" and R(w["s0"])>0
    parts=w["parts"]
    geometry = []
    special = Poly([])
    total = R(0)
    active = []
    T = {R(1)}
    matrix = False
    for p in parts:
        a, b = exact(p["origin"]), R(p["diagonal"])
        assert len(a)>0 and b > 0 and p["dimension"] == n
        if p["kind"] == "matrix51":
            assert n == 51 and not matrix
            gain, fee = matrix_reward(a, b)
            special += gain
            total += fee
            matrix = True
        else:
            assert p["kind"]=="nested-v1"
            g, x0 = assemble(p, debug)
            k=len(p["edges"])-1
            M=[[R(p["data"][col(i,j)][0])for j in range(k)]for i in range(k)]
            total += energy(M,a)/b
            geometry.append(g)
            active.append(x0)
            T.update(x0[0])
    assert active
    z = exact(w["laguerre"])
    s = R(w["s0"])
    p, h = transform(n, z)
    upper = price(n, s, z, total) + 1
    lim = R(19, 13) if matrix else max(T) ** 2
    a = positive(h, 0)
    b = positive(-p, s * lim)
    trace = dict(
        n=n, upper_e65=upper, fee=str(total), spectral=a, tail=b, geometry=geometry, matrix51=matrix, audit=[]
    )
    E = exp_lower(s)
    if matrix:
        assert max(T) ** 2 < lim
        trace["last"] = positive_box(special * E - p(s * x), max(T) ** 2, lim)
    cuts = sorted(T)
    for l, r in zip(cuts, cuts[1:]):
        y = special(x * x)
        den = Poly([1])
        for H, t, vals in active:
            if l >= H[-1]:
                continue
            (i,) = [j for j, v in enumerate(H[:-1]) if v <= l and H[j + 1] >= r]
            y = y * t + den * vals[i]
            den *= t
        lo = positive_box(y, l, r)
        sign = positive_box(E(x * x) * y - p(s * x * x) * den, l, r)
        trace["audit"].append([str(l), str(r), lo, sign])
    return trace
