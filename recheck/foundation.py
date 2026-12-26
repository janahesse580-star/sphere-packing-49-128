"""Alternative exact primitives for the dimensionless certificates.

No import from the discovery code or primary verifier is permitted here.
"""

from flint import (
    fmpz as Z,
    fmpq as R,
    fmpz_poly as ZPoly,
    fmpq_poly as Poly,
    fmpz_mat as Mat,
    ctx,
    arb,
)
from functools import lru_cache
from math import factorial, comb
import sys, json, hashlib, time
from pathlib import Path

if not __debug__:
    raise RuntimeError("Turn on asserts")
sys.set_int_max_str_digits(0)
ctx.prec = 384
x = Poly([0, 1])


def exact(seq):
    assert all(isinstance(v, str) for v in seq)
    return [R(t) for t in seq]


def positive(f, a, b=None):
    """Root exclusion by disjoint complex disks and a single sign evaluation."""
    assert f.degree() >= 0 and f(a) > 0
    if b is not None:
        assert b >= a and f(b) > 0
    roots = f.numer().complex_roots()
    assert sum(m for _, m in roots) == f.degree()
    for z, m in roots:
        if z.imag.contains(0):
            assert z.real < a or (b is not None and z.real > b), ("real root", a, b, z)
    return len(roots)


def positive_box(f, a, b):
    """A local power-series bound on each closed interval, by shifts only."""
    assert a < b and f(a) > 0 and f(b) > 0
    g = f((a + b) / R(2) + (b - a) * x / 2).numer()
    todo = [(g, 0)]
    count = depth = 0
    while todo:
        u, level = todo.pop()
        assert u[0] > 0 and level < 62
        if 2 * u[0] > sum(map(abs, u.coeffs())):
            depth = max(depth, level)
            count += 1
            continue
        d = u.degree()
        v = ZPoly([u[j] << (d - j) for j in range(d + 1)])
        for k in [-1, 1]:
            todo.append((v(ZPoly([k, 1])), level + 1))
    return [count, depth]


def rise(a, m):
    z = [R(1)]
    for k in range(m):
        z.append(z[-1] * (a + k))
    return z


@lru_cache(maxsize=8)
def harmonics(n, m):
    alpha = R(n - 2, 2)
    r = rise(alpha, m)
    den = rise(2 * alpha, m)
    out = []
    for j in range(m + 1):
        v = [R(0)] * (j + 1)
        for u in range(0, j // 2 + 1):
            p = j - 2 * u
            v[p] = ((-1) ** u * 2**p * factorial(j) * r[j - u]) / (
                factorial(p) * factorial(u) * den[j]
            )
        g = Poly(v)
        assert g(1) == 1 and g(-1) == (-1) ** j
        out.append(g)
    return out


def polys(n, *seqs):
    base = harmonics(n, max(map(len, seqs)) - 1)
    return [sum((base[k] * v for k, v in enumerate(c)), Poly([])) for c in seqs]


def cancel(profile):
    """Recover the isosceles ratio by direct synthetic division at r=1."""
    c = profile(R(1, 2))
    rawtop = 2 * (profile(x / 2) - c)
    rawbottom = c - profile(1 - x * x / 2)
    N = Poly([])
    total = []
    for f in [rawtop, rawbottom]:
        vals = [f.leading_coefficient()]
        for j in range(f.degree() - 1, 0, -1):
            vals.append(vals[-1] + f[j])
        q = Poly(vals[::-1])
        assert q * (x - 1) == f
        total.append(q)
    n, d = total
    assert n(1) == d(1) > 0
    return n / n(1), d / d(1)


def ratio(n, d, l):
    assert 1 < l and l * l < 2
    V = n * d
    U = (n.derivative() * d - n * d.derivative()) * x
    return [positive_box(f, R(1), l) for f in (n, d, U, U.derivative() * V - U * V.derivative())]


def transform(n, z):
    """Three-term recurrence for normalized Laguerre functions."""
    assert len(z) > 2
    base = R(n, 2)
    f = Poly([1])
    g = f - x / base
    p = f * z[0] + g * z[1]
    h = f * z[0] - g * z[1]
    for j in range(1, len(z) - 1):
        f, g = g, ((base + 2 * j - x) * g - j * f) / (base + j)
        p += g * z[j + 1]
        h += g * (z[j + 1] * (-1) ** (j + 1))
    assert p(0) > 0 and h(0) > 0
    return p, h


def price(n, s, z, extra):
    assert n > 1 and s > 0 and extra > 0
    den = sum(z[k] * (-1) ** k for k in range(len(z)))
    assert den > 0
    v = arb((sum(z) + extra) / den) * (arb(s / 8).sqrt() ** n) / arb(R(n + 2, 2)).gamma() * 10**65
    q = v.floor().unique_fmpz()
    assert q is not None and q < v < q + 1
    return int(q)


def exp_lower(s):
    """Lower bound with an exact positive Taylor sum and a rounded constant."""
    c = arb(s / 2).exp() * 2**280
    lo = c.floor().unique_fmpz()
    assert lo and 0 < lo < c
    a = R(lo, 2**280)
    z = [a]
    for j in range(1, 88):
        z.append(z[-1] * s / (2 * j))
    return Poly(z)(x - 1)
