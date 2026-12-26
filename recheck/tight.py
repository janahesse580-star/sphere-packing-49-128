"""Independent 51D matrix proof: interval gradients of the normalized cyclic sum."""

from radials import *
from flint import arb_poly as BallPoly
from itertools import product


def kernel(blocks):
    G = harmonics(51, len(blocks) - 1)
    g = [
        [sum((v * M[i, j] for v, M in zip(G, blocks, strict=True)), Poly([])) for j in range(3)]
        for i in range(3)
    ]
    counts = []
    for i, j in product(range(3), repeat=2):
        b = Poly([])
        for a in range(i + 1):
            for c in range(j + 1):
                b += g[a][c] * R(comb(i, a) * comb(j, c), comb(2, a) * comb(2, c))
        counts.append(positive(-b, -1, R(1, 2)))
    return g, counts


ij = [(i, j) for i in range(3) for j in range(i, 3)]


def make(g):
    # Shift both feature variables to either 0 or 1 before interval evaluation.
    H = []
    for t in (0, 1):
        h = []
        for i, j in ij:
            p = Poly([])
            for u in range(i, 3):
                for v in range(j, 3):
                    p += g[u][v] * (comb(u, i) * comb(v, j) * t ** (u - i + v - j))
            h.append(BallPoly([arb(z) for z in p.coeffs()]))
        H.append(h)

    def surface(t, u, v, exact=False):
        shift = int(u.mid() > R(1, 2) and v.mid() > R(1, 2))
        a = u - shift
        b = v - shift
        if exact:
            h = [p(t) for p in H[shift]]
        else:
            center = t.mid()
            z = BallPoly([center, 1])
            G = [f(z) for f in H[shift]]
            dx = t - center
            # Center the two feature variables as well as the angular variable.
            p, q = a.mid(), b.mid()
            delta = a - p
            eps = b - q
            w0, w1, w2, w3, w4, w5 = G
            # coefficients as polynomials in (v-q) in each power of (u-p)
            D2 = w2 + w4 * p + w5 * (p * p)
            E2 = w4 + w5 * (2 * p)
            A1 = w1 + w3 * p + w4 * (p * p)
            B1 = w3 + w4 * (2 * p)
            D = (D2, E2, w5)
            B = (A1 + 2 * q * D2, B1 + 2 * q * E2, w4 + 2 * q * w5)
            A = (
                w0 + p * w1 + (p * p) * w2 + q * A1 + (q * q) * D2,
                w1 + 2 * p * w2 + q * B1 + (q * q) * E2,
                w2 + q * w4 + (q * q) * w5,
            )

            def at(u):
                return tuple(m(dx) for m in u)

            def horner(u):
                return u[0] + delta * (u[1] + delta * u[2])

            def dev(u):
                return u[1] + 2 * delta * u[2]

            AA, BB, DD = map(at, (A, B, D))
            z0, z1, z2 = map(horner, (AA, BB, DD))
            c0, c1, c2 = map(dev, (AA, BB, DD))
            y0, y1, y2 = [horner([h.derivative()(dx) for h in P]) for P in (A, B, D)]
            return (
                z0 + eps * (z1 + eps * z2),
                c0 + eps * (c1 + eps * c2),
                z1 + 2 * eps * z2,
                y0 + eps * (y1 + eps * y2),
            )
        aa = a * a
        bb = b * b
        s = a + b
        ab = a * b

        def form(h):
            return h[0] + s * h[1] + (aa + bb) * h[2] + ab * h[3] + s * ab * h[4] + aa * bb * h[5]

        f = form(h)
        if exact:
            return f

    kap = arb(6) / 13

    def value(x, y, z, grad):
        u = x
        v = x * y
        w = v * z
        A = 1 + kap * (1 - u)
        B = 1 + kap * (1 - v)
        C = 1 + kap * (1 - w)
        U, V, W = u**4, v**4, w**4
        ra, rb, rc = A.sqrt(), B.sqrt(), C.sqrt()
        a, b, c = 1 / ra, 1 / rb, 1 / rc
        k, h, j = a * b / 2, a * c / 2, b * c / 2
        X = kap * x
        Y = 1 - y
        Z = y * (1 - z)
        # 2(A+B-C)-2sqrt(AB)=A+B-2C+(sqrt(A)-sqrt(B))^2.
        t = (1 + X * k * (-Y - 2 * Z + X * (Y / (ra + rb)) ** 2)) / 2
        i = (1 + X * h * (-Y + Z + X * ((Y + Z) / (ra + rc)) ** 2)) / 2
        o = (1 + X * j * (2 * Y + Z + X * (Z / (rb + rc)) ** 2)) / 2
        y6 = y**6
        z6 = z**6
        if not grad:
            return surface(t, U, V, True) + z6 * (
                surface(i, U, W, True) + y6 * surface(o, V, W, True)
            )
        f, fu, fv, ft = surface(t, U, V)
        g, gu, gw, gi = surface(i, U, W)
        m, mv, mw, mo = surface(o, V, W)
        total = f + z6 * (g + y6 * m)
        if total < 0:
            return total, None
        # First derivatives in squared lengths at fixed feature variables.
        da = ft * (k - t / (2 * A)) + z6 * (gi * (h - i / (2 * A)) - y6 * mo * j)
        db = ft * (k - t / (2 * B)) + z6 * (-gi * h + y6 * mo * (j - o / (2 * B)))
        dc = -ft * k + z6 * (gi * (h - i / (2 * C)) + y6 * mo * (j - o / (2 * C)))
        du = 4 * u**3 * (fu + z6 * gu) - kap * da
        dv = 4 * v**3 * (fv + z6 * y6 * mv) - kap * db
        dw = 4 * w**3 * z6 * (gw + y6 * mw) - kap * dc
        return total, [
            du + y * (dv + z * dw),
            x * (dv + z * dw) + 6 * y**5 * z6 * m,
            v * dw + 6 * z**5 * (g + y6 * m),
        ]

    return value


def review(limit=1000000):
    t = time.monotonic()
    blocks, _, _ = matrices()
    G, counts = kernel(blocks)
    print("Outside:", counts, flush=True)
    ctx.prec = 190
    test = make(G)
    zero = arb(0)
    one = arb(1)
    cells = [(((zero, one),) * 3, 0)]
    nodes = deep = direct = mean = 0
    while cells:
        box, depth = cells.pop()
        nodes += 1
        assert nodes < limit and depth < 96
        if not nodes % 5000:
            print(
                "progress",
                nodes,
                len(cells),
                deep,
                direct,
                mean,
                round(time.monotonic() - t, 2),
                [round(float(l), 4) for l, r in box],
                flush=True,
            )
        sides = [l.union(r) for l, r in box]
        total, grad = test(*sides, True)
        deep = max(depth, deep)
        if total < 0:
            direct += 1
            continue
        where = []
        err = []
        for (l, r), g in zip(box, grad, strict=True):
            where.append(r if g > 0 else l if g < 0 else (l + r) / 2)
            err.append(zero if (g > 0 or g < 0) else abs(g) * (r - l) / 2)
        z = test(*where, False)
        if z + sum(err) < 0:
            mean += 1
            continue
        assert z < 0, (box, z)
        # Use the derivative estimate only to pick a split, never as a proof.
        axis = max(range(3), key=lambda i: float(err[i].abs_upper()))
        if depth % 6 == 0:
            axis = max(range(3), key=lambda i: float(box[i][1] - box[i][0]))
        l, r = box[axis]
        mid = (l + r) / 2
        assert l < mid < r
        for edge in [(mid, r), (l, mid)]:
            cells.append((box[:axis] + (edge,) + box[axis + 1 :], depth + 1))
    assert nodes == 2 * (direct + mean) - 1
    return dict(exterior=counts, visits=nodes, depth=deep, direct=direct, mean=mean)
