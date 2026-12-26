"""Exact verifier for three-shell bounds on unrestricted packings.

No numerical optimization package is needed. Arithmetic is over rationals and integers.
The only additional proof module is cube.py, used in dimension 51.
"""

import argparse, csv, hashlib, json, math, sys
from pathlib import Path
from itertools import combinations, combinations_with_replacement
from fractions import Fraction as F
from concurrent.futures import ProcessPoolExecutor
from flint import fmpz as Z, fmpq as Q, fmpz_poly as ZP, fmpq_poly as P
from flint import fmpz_mpoly_ctx, fmpq_mat as Matrix

if not __debug__:
    raise RuntimeError("Enable Python assertions")
sys.set_int_max_str_digits(0)
ROOT = Path(__file__).resolve().parent
D = 10**65
X = P([0, 1])
ctx2 = fmpz_mpoly_ctx.get(("x", "y"))
x, y = ctx2.gens()


def unique(pairs):
    d = dict(pairs)
    assert len(d) == len(pairs)
    return d


def load(path):
    return json.loads(path.read_bytes(), object_pairs_hook=unique)


def atan_inv(q):
    # Alternating series through j=103 inclusive yields a lower bound.
    m = 104
    a = sum(F((-1) ** j, (2 * j + 1) * q ** (2 * j + 1)) for j in range(m))
    return a, a + F(1, (2 * m + 1) * q ** (2 * m + 1))


a, b = atan_inv(5)
c, d = atan_inv(239)
lo, hi = 16 * a - 4 * d, 16 * b - 4 * c
assert F(31415, 10000) < lo < hi < F(31416, 10000)


def cell(n, s, price):
    """Returns L with L/10^65 < objective < (L+1)/10^65 (strict)."""
    assert isinstance(n, int) and n > 1 and s > 0 and price > 0
    m = n // 2
    if not n % 2:
        x = D * price * (s / 8) ** m / math.factorial(m)
        r = math.floor(x)
        assert r < x < r + 1
        return r
    g = F(math.factorial(2 * m + 2), 4 ** (m + 1) * math.factorial(m + 1))
    x = (D * price / g) ** 2 * (s / 8) ** n
    r = math.isqrt(math.floor(x / hi))
    assert r * r * hi < x < (r + 1) ** 2 * lo
    return r


def cost(w):
    z = list(map(F, w["laguerre"]))
    a0 = sum(F(p["linear"]) ** 2 / F(p["diagonal"]) for p in w["parts"])
    return cell(w["dimension"], F(w["s0"]), (sum(z) + a0) / (sum(z[::2]) - sum(z[1::2]))) + 1


# Univariate positivity, Fourier and angular polynomials.
def flip(a, n):
    """Homogenized reflection, retaining the intended degree."""
    return ZP([a[k] for k in range(n, -1, -1)])


def positive(f, start, end=None):
    """Prove strictly positive on a closed interval, possibly a half-line.
    Transform to the positive ray, split by dyadic bisection of its compactification."""
    n = f.degree()
    assert n >= 0
    step = end - start if end is not None else 256
    assert step > 0
    r = f(start + step * X).numer()
    if end is not None:
        r = flip(flip(r, n)(ZP([1, 1])), n)
    assert r[0] > 0 and r[n] > 0, ("bad boundary", start, end)
    stack = [(r, 0)]
    leaves = dep = 0
    t = ZP([1, 2])
    while stack:
        h, k = stack.pop()
        if min(h.coeffs()) >= 0:
            leaves += 1
            dep = max(dep, k)
        else:
            assert k < 82 and h(1) > 0, ("sign", start, end, k)
            stack.extend([(h(t), k + 1), (flip(flip(h, n)(t), n), k + 1)])
    return leaves, dep


def radial(n, z):
    M = len(z) - 1
    assert M > 0 and M % 2 == 1
    # The coefficient at index j of the translated polynomial is the binomial transform.
    p = P(z)(X + 1)
    h = P(z)(-X - 1)
    k = Q(1)
    f = []
    g = []
    for j in range(M + 1):
        f.append(k * p[j])
        g.append(k * h[j])
        k *= -Q(2, n + 2 * j)
    assert f[0] == sum(z) > 0 and g[0] == sum(z[::2]) - sum(z[1::2]) > 0
    return P(f), P(g)


def angular(n, c):
    assert len(c) > 1 and c[0] == 1 and min(c) >= 0
    a, b = P([1]), X
    R = a + c[1] * b
    for j in range(2, len(c)):
        a, b = b, ((n + 2 * j - 4) * X * b - (j - 1) * a) / (n + j - 3)
        R += c[j] * b
    assert R(1) == sum(c)
    cnt = positive(-R, Q(-1), Q(1, 2))
    inc = positive(R.derivative(), Q(1, 2), Q(1))
    return R, cnt, inc


def taylor(q, k):
    a = Q(1)
    seq = [a]
    for i in range(1, k + 1):
        a *= q / i
        seq.append(a)
    return P(seq)


def formula(q):
    residual = q(Q(1, 2))
    assert residual <= 0
    v = q - residual
    a, b = divmod(v, 2 * X - 1)
    assert b == 0
    a = P(a.numer())
    g = 2 * a(X / 2)
    f = (X + 1) * a(1 - X * X / 2)
    r = g.denom().lcm(f.denom())
    g *= r
    f *= r
    assert f(1) == g(1) > 0
    return v.numer(), g.numer(), f.numer()


def single(N, D, L):
    assert 1 < L and L * L < 2
    g, d = P(N), P(D)
    den = g * d
    num = X * (g.derivative() * d - d.derivative() * g)
    tests = [
        positive(p, 1, L) for p in (g, d, num, num.derivative() * den - den.derivative() * num)
    ]
    return tests


def homogenize(co, a, b):
    # b^deg co(a/b).
    m = co.degree()
    p = ctx2.constant(co[m])
    t = b
    for i in range(m - 1, -1, -1):
        p = p * a + t * co[i]
        t *= b
    return p


def varpol(p, k):
    return ctx2.from_dict(
        {(i if k == 0 else 0, i if k else 0): v for i, v in enumerate(p.coeffs()) if v}
    )


def transpose(W):
    return [ZP([p[j] for p in W]) for j in range(len(W))]


def angular_poly(n, c):
    a, b = P([1]), X
    p = a * c[0] + b * c[1]
    for j in range(2, len(c)):
        a, b = b, ((n + 2 * j - 4) * X * b - (j - 1) * a) / (n + j - 3)
        p += c[j] * b
    assert p(1) == sum(c)
    return p


def as_integers(pp):
    k = Z(1)
    for p in pp:
        k = k.lcm(p.denom())
    return [ZP([Z((q * k).numerator) for q in p.coeffs()]) for p in pp]


def length_polys(p, T, m):
    return ZP([p[i] * T ** (m - i) for i in range(p.degree() + 1)])


def corner(p, l, r, n):
    # (1+z)^n p((l+r*z)/(1+z))
    a = p(ZP([l, r - l]))
    return flip(flip(a, n)(ZP([1, 1])), n)


def signs(E, box, limit=20):
    (l, r), (a, b) = box
    m, n = map(int, E.degrees())
    assert m >= 0 and n >= 0
    h = max(m, n)
    W = [[Z(0)] * (h + 1) for j in range(h + 1)]
    for (i, j), z in E.to_dict().items():
        W[int(i)][int(j)] = z
    w = transpose([corner(ZP(row), a, b, h) for row in W])
    w = [corner(row, l, r, h) for row in w]
    st = [(w, 0, 0)]
    count = 0
    high = 0
    shift = ZP([1, 2])
    while st:
        w, dep, loc = st.pop()
        if all(min(row.coeffs() or [0]) >= 0 for row in w):
            count += 1
            high = max(high, dep)
            continue
        assert dep < limit and min(w[0][0], w[0][h], w[h][0], w[h][h]) >= 0, ("corner", dep, loc, h)
        # split current inner variable at its projective midpoint
        a = transpose([row(shift) for row in w])
        b = transpose([flip(flip(row, h)(shift), h) for row in w])
        st.extend([(a, dep + 1, 2 * loc + 1), (b, dep + 1, 2 * loc)])
    return [h, count, high]


# Build the 19 boundary tests from shell indices and verify all principal minors.
def pairs(n):
    return [(i, j) for j in range(n) for i in range(j + 1)]


def faces(n):
    # Only triples containing shell zero require the cyclic estimate.
    for i, j in combinations_with_replacement(range(n), 2):
        group = (0, i, j)
        for fixed, t in enumerate(group):
            if fixed and group[fixed - 1] == t:
                continue
            yield group, fixed, False
            if i:
                yield group, fixed, True


def cap(B, i, j, half):
    if not i:
        return half
    x, y = B[i + 1], B[j + 1]
    return half * (x * x + y * y - B[1] * B[1]) / (x * y)


def coefficient(labels, a):
    return tuple(g for i, g in enumerate(labels) if i != a)


def positive_semidefinite(n, co):
    # For each harmonic, all principal minors of the symmetric coefficient matrix.
    rev = {v: k for k, v in enumerate(pairs(n))}
    assert len(co) == len(rev) and len(co[0]) >= 3
    assert all(len(v) == len(co[0]) for v in co)
    assert co[0][0] == 1 and all(co[rev[(0, j)]][0] > 0 for j in range(1, n))
    for k, v in enumerate(zip(*co, strict=True)):

        def at(i, j):
            return v[rev[(min(i, j), max(i, j))]]

        for r in range(1, n + 1):
            for subset in combinations(range(n), r):
                assert Matrix([[at(i, j) for j in subset] for i in subset]).det() >= 0, (
                    "PSD",
                    k,
                    subset,
                )


def surface(N, D, poly, B, group, fixed, drop):
    T = Z(1)
    for a in B:
        T = T.lcm(a.denominator)
    bounds = [(b * T).numerator for b in B]
    h = max(N.degree(), D.degree())

    def at(p):
        f = length_polys(p, T, h)
        return lambda z: varpol(f, 0) if z is x else varpol(f, 1) if z is y else f(z)

    top = at(N)
    bot = at(D)
    d = max(t.degree() for t in poly.values())
    sides = [x, y]
    sides.insert(fixed, bounds[group[fixed]])
    box = [(bounds[j], bounds[j + 1]) for k, j in enumerate(group) if k != fixed]
    E = ctx2.constant(0)
    for k, c in enumerate(sides):
        if not k and drop:
            continue
        i, j = coefficient(group, k)
        p = poly[(i, j)]
        a, b = coefficient(sides, k)
        Z0 = a * a + b * b - c * c
        W0 = 2 * a * b
        # Both Z0 and W0 have a variable because exactly one side is fixed.
        value = homogenize(p, Z0, W0) * W0 ** (d - p.degree())
        E -= value * c**d * top(c) * bot(a) * bot(b)
    return signs(E, box, limit=32)


def geometry(w, verbose=False):
    n = w["dimension"]
    B = list(map(Q, w["edges"]))
    K = len(B) - 1
    assert type(n) == int and 49 <= n <= 128 and w["kind"] == "nested-v1"
    assert 2 <= K <= 8 and B[0] == 1 and B[-1] ** 2 < 2 and all(a < b for a, b in zip(B, B[1:]))
    co = [list(map(Q, t)) for t in w["data"]]
    positive_semidefinite(K, co)
    G = angular(n, list(map(Q, w["profile"])))[0]
    _, N, D = formula(G)
    trace = dict(shape=single(N, D, B[-1]), blocks=len(co[0]), angles={}, surfaces={})
    polys = [angular_poly(n, c) for c in co]
    upper = 1 - Q(1, 2) / B[-1] ** 2
    for (i, j), p in zip(pairs(K), polys, strict=True):
        q = cap(B, i, j, Q(1, 2))
        assert Q(1, 2) <= q <= upper
        g = [positive(-p, -1, q)]
        if i == 0:
            g.append(positive(p.derivative(), Q(1, 2), upper))
        trace["angles"][f"{i}{j}"] = g
        if verbose:
            print("angle", i, j, g, flush=True)
    A = dict(zip(pairs(K), as_integers(polys), strict=True))
    for group, fixed, drop in faces(K):
        tag = "".join(map(str, group)) + "_" + str(fixed) + ("_drop" if drop else "")
        if verbose:
            print("surface", tag, flush=True)
        trace["surfaces"][tag] = surface(N, D, A, B, group, fixed, drop)
    assert len(trace["surfaces"]) == 1 + 6 * (K - 1) + 3 * (K - 1) * (K - 2)
    return trace, N, D


def matrix_credit(a, b):
    """Independent matrix component retained from the 51-dimensional proof."""
    import cube

    geom = load(ROOT / "proof/angular.json")
    seed = load(ROOT / "proof/radial.json")
    mats = []
    for den, u, v, w, i, j, k in geom["blocks"]:
        assert den > 0
        M = Matrix([[u, v, w], [v, i, j], [w, j, k]]) / den
        for size in [1, 2, 3]:
            for J in combinations(range(3), size):
                assert Matrix([[M[i, j] for j in J] for i in J]).det() >= 0
        mats.append(M)
    assert len(mats) == 30 and mats[0].det() > 0
    den, *row = seed["seed"]
    assert den > 0 and len(row) == 3
    z = Matrix([row]) * (Q(seed["shrink"]) / (den * Q(geom["q"])))
    S = (z * mats[0].inv() * z.transpose())[0, 0]
    assert S > 0
    G = [[angular_poly(51, [M[i, j] for M in mats]) for j in range(3)] for i in range(3)]
    for u in range(3):
        for v in range(u, 3):
            h = P([])
            for i in range(u + 1):
                for j in range(v + 1):
                    h += G[i][j] * Q(
                        math.comb(u, i) * math.comb(v, j), math.comb(2, i) * math.comb(2, j)
                    )
            positive(-h, -1, Q(1, 2))
    cube.prove([[[F(str(g[t])) for t in range(30)] for g in row] for row in G])
    T = sum(mats[1:], mats[0])
    p = [X**k for k in (6, 10, 14)]
    first = sum((p[i] * z[0, i] for i in range(3)), P([]))
    second = sum((p[i] * p[j] * T[i, j] for i in range(3) for j in range(3)), P([]))
    V = -(2 * a * first + b * second) / S
    assert all(V[i] == 0 for i in range(6))
    positive(V.right_shift(6), 0, 1)
    return V(1 - Q(13, 6) * (X - 1))


def replay(w):
    assert w["kind"] == "sum-v1" and set(w) == set("dimension kind laguerre parts s0".split())
    n = w["dimension"]
    assert type(n) == int and 49 <= n <= 128
    s = Q(w["s0"])
    assert s > 0 and w["parts"]
    matrix = P([])
    seen = False
    S = {Q(1)}
    records = []
    shapes = []
    for u in w["parts"]:
        assert u["dimension"] == n
        a, d = Q(u["linear"]), Q(u["diagonal"])
        assert a > 0 and d > 0
        if u["kind"] == "matrix51":
            assert n == 51 and not seen
            assert set(u) == set("kind dimension linear diagonal".split())
            matrix += matrix_credit(a, d)
            seen = True
            continue
        assert u["kind"] == "nested-v1" and len(u["edges"]) == 4
        assert set(u) == set("kind dimension linear diagonal edges data profile".split())
        v = u
        g, N, D = geometry(v)
        records.append(g)
        E = list(map(Q, v["edges"]))
        S.update(E)
        co = list(map(lambda z: list(map(Q, z)), v["data"]))
        B = sum(co[0])
        N = P(N)
        D = P(D)
        V = []
        for i in range(len(E) - 1):
            h = i * (i + 1) // 2
            t = co[h][0]
            b = sum(co[h + i]) / B
            V.append((2 * a * t * N - d * b * D) * D / B)
        shapes.append((E, tuple(N.coeffs()), V))
    assert shapes and (not seen or max(S) ** 2 < Q(19, 13))
    f, h = radial(n, list(map(Q, w["laguerre"])))
    stats = dict(
        frequency=positive(h, 0), tail=positive(-f, s * (Q(19, 13) if seen else max(S) ** 2))
    )
    exp = taylor(s / 2, 218)(Q(1)) * taylor(s / 2, 115)(X - 1)
    if seen:
        stats["last"] = positive(exp * matrix - f(s * X), max(S) ** 2, Q(19, 13))
    grid = sorted(S)
    segments = []
    for l, r in zip(grid, grid[1:]):
        by = {}
        for E, key, V in shapes:
            if l >= E[-1]:
                continue
            j = sum(t <= l for t in E) - 1
            assert E[j] <= l < r <= E[j + 1]
            by[key] = by.get(key, P([])) + V[j]
        A = matrix(X * X)
        B = P([1])
        for key, g in by.items():
            d = P(list(key)) ** 2
            A = A * d + B * g
            B = B * d
        segments.append(
            [str(l), str(r), positive(A, l, r), positive(exp(X * X) * A - f(s * X * X) * B, l, r)]
        )
    return dict(
        n=n, upper_e65=cost(w), matrix51=seen, shapes=records, stats=stats, segments=segments
    )


def as_sum(w):
    if w["kind"] == "sum-v1":
        assert w["dimension"] == 51 and len(w["parts"]) == 3
        assert [p["kind"] for p in w["parts"]] == ["matrix51", "nested-v1", "nested-v1"]
        return w
    assert w["kind"] == "nested-v1" and w["dimension"] != 51
    p = w.copy()
    s = p.pop("s0")
    coeff = p.pop("laguerre")
    return dict(kind="sum-v1", dimension=p["dimension"], s0=s, laguerre=coeff, parts=[p])


def one(row):
    n = int(row["n"])
    file = ROOT / "witness" / f"d{n}.json"
    assert hashlib.sha256(file.read_bytes()).hexdigest() == row["sha256"]
    w = load(file)
    assert w["dimension"] == n
    result = replay(as_sum(w))
    assert result["upper_e65"] == int(row["upper_e65"])
    assert result["matrix51"] == (n == 51)
    assert len(result["shapes"]) == 1 + (n == 51)
    assert all(len(s["surfaces"]) == 19 for s in result["shapes"])
    print("PASS", n, result["upper_e65"], flush=True)
    return result


def main():
    p = argparse.ArgumentParser(description=__doc__)
    p.add_argument("dimensions", type=int, nargs="*")
    p.add_argument("-j", type=int, default=4, help="simultaneous workers")
    p.add_argument("--report", type=Path)
    o = p.parse_args()
    with (ROOT / "bounds.csv").open(encoding="ascii") as f:
        rows = list(csv.DictReader(f))
    assert [int(row["n"]) for row in rows] == list(range(49, 129))
    if o.dimensions:
        wanted = set(o.dimensions)
        assert wanted <= set(range(49, 129))
        rows = [r for r in rows if int(r["n"]) in wanted]
    with ProcessPoolExecutor(o.j) as pool:
        results = list(pool.map(one, reversed(rows)))[::-1]
    print("PASS", len(results), "dimensions,", sum(len(r["shapes"]) * 19 for r in results), "faces")
    if o.report:
        with o.report.open("x", encoding="ascii") as f:
            json.dump(results, f, indent=1)
            f.write("\n")


if __name__ == "__main__":
    main()
