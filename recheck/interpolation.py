"""Integer interpolation with homogeneous Lagrange coefficients."""

from foundation import *


def integers(pp):
    d = Z(1)
    for p in pp:
        d = d.lcm(p.denom())
    return [Poly(p * d) for p in pp]


def sample(polys, m, k):
    """V(a,b) has variable opposite side b. W(a,b) has fixed opposite side 1."""
    V = [Mat(k, k) for _ in polys]
    W = [Mat(k, k) for _ in polys]
    for a in range(1, k + 1):
        aa = a * a
        for b in range(1, k + 1):
            bb = b * b
            scale = Z(2 * a * b) ** m
            u = R(1 + aa - bb, 2 * a)
            for i, p in enumerate(polys):
                w = p(u) * scale
                assert w.denominator == 1
                V[i][a - 1, b - 1] = w.numerator
            if a > b:
                continue
            u = R(aa + bb - 1, 2 * a * b)
            for i, p in enumerate(polys):
                w = p(u) * scale
                assert w.denominator == 1
                W[i][a - 1, b - 1] = W[i][b - 1, a - 1] = w.numerator
    return V, W


@lru_cache(maxsize=5)
def interp(k, lo, hi):
    """Scaled Lagrange evaluation on [lo,hi], expressed directly in positive-ray coordinates."""
    assert 0 < lo < hi
    den = lo.denominator.lcm(hi.denominator)
    a, b = [(z * den).numerator for z in [lo, hi]]
    terms = [ZPoly([a - j * den, b - j * den]) for j in range(1, k + 1)]
    product = ZPoly([1])
    for h in terms:
        product *= h
    cols = []
    for j, h in enumerate(terms):
        poly, r = divmod(product, h)
        assert r == 0
        poly *= (-1) ** (k - 1 - j) * comb(k - 1, j)
        cols.append([poly[i] for i in range(k)])
    M = Mat(cols).transpose()
    row = M * Mat(k, 1, [1] * k)
    f = Z(factorial(k - 1)) * den ** (k - 1)
    assert all(row[i, 0] == f * comb(k - 1, i) for i in range(k))
    return M


def split(M, axis):
    # De Casteljau at 1/2 on the coefficients carrying binomial factors.
    k = M.nrows()
    left = Mat(k, k)
    for i in range(k):
        for j in range(i + 1):
            left[i, j] = comb(k - 1 - j, i - j) * 2 ** (k - 1 - i)
    right = Mat([r[::-1] for r in left.tolist()[::-1]])
    if axis:
        return [M * U.transpose() for U in [left, right]]
    return [U * M for U in [left, right]]


def allpositive(M):
    todo = [(M, 0)]
    cnt = maxlevel = 0
    while todo:
        u, d = todo.pop()
        if all(t >= 0 for row in u.tolist() for t in row):
            maxlevel = max(maxlevel, d)
            cnt += 1
            continue
        assert d < 30
        k = u.nrows() - 1
        assert min(u[0, 0], u[k, 0], u[0, k], u[k, k]) >= 0
        todo.extend((n, d + 1) for n in split(u, d % 2))
    return cnt, maxlevel


def scaled_values(n, d, c, k):
    seq = [h(c * i) for h in [n, d] for i in range(1, k + 1)]
    z = Z(1)
    for w in seq:
        z = z.lcm(w.denominator)
    y = [(w * z).numerator for w in seq]
    return y[:k], y[k:]
