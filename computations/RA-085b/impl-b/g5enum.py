"""g5enum.py — the prefix-tree enumerator (seat P0-B), generic in q in {4, 5}.

Depth-first over all sequences (a_1..a_k), a_i in 1..q-1, k = 1..K, in lexicographic
preorder; at each node ONE exact 2x2 product M_child = M_parent * (R^a S) (inline
generic Z[w] arithmetic, w^2 = c0 + c1 w), det asserted EXACTLY = 1 at every node.

Per distinct trace value (packed integer key) one packed integer:
  bits 0..11   mask of syllable counts k at which the value occurs (bit k-1)
  bits 12..15  mask of orders of the mod-2 image seen (1,2,3,5 -> bits 12,13,14,15)
               (meaningful at q = 5 only)
  bits 16..19  witness k (least k realizing the value)
  bits 20..    witness code (base-(q-1) digits a_i - 1, first syllable most significant;
               lexicographically least sequence at the least k, by preorder)
Also per k: a 256-bin count of the mod-2 reduced matrices (code), and the float
pre-candidates for the minimal hyperbolic |trace| (settled exactly afterwards).
"""
from g5lib import syllables, RING, PHI_F, SQRT2_F, f4_order_table

M40 = (1 << 40) - 1
H39 = 1 << 39


def enc(x, y):
    return (x << 40) | (y & M40)


def dec(key):
    x = key >> 40
    y = key & M40
    if y >= H39:
        y -= 1 << 40
    return x, y


def enumerate_traces(q, K, alt=False):
    """alt=True (q = 5 only): the alternative lift R^{a-5} = -R^a for a in {3, 4}."""
    syl, _ = syllables(q)
    if alt:
        assert q == 5
        syl = {a: (tuple(-v for v in syl[a]) if a >= 3 else syl[a]) for a in syl}
    C0, C1 = RING[q]
    n = q - 1
    W = PHI_F if q == 5 else SQRT2_F
    X = [None] + [syl[a] for a in range(1, q)]
    ordtab = f4_order_table()
    ORDBIT = {1: 1 << 12, 2: 1 << 13, 3: 1 << 14, 5: 1 << 15}
    ordbit = [None] * 256
    if q == 5:
        for code, o in ordtab.items():
            ordbit[code] = ORDBIT[o]
    else:
        for code in range(256):
            ordbit[code] = 0
    D = {}
    cnt = [[0] * 256 for _ in range(K + 1)]
    best = [float("inf")] * (K + 1)
    cands = [[] for _ in range(K + 1)]
    allmax = [0] + [n ** k - 1 for k in range(1, K + 1)]   # code of the all-(q-1) word
    stats = {"nodes": 0, "det_checked": 0}

    def rec(M, k, code):
        a0, a1, b0, b1, c0, c1, d0, d1 = M
        nk = k + 1
        kbit = 1 << k
        cntk = cnt[nk]
        for a in range(1, q):
            e0, e1, f0, f1, g0, g1, h0, h1 = X[a]
            # A = a*e + b*g
            A0 = a0 * e0 + C0 * a1 * e1 + b0 * g0 + C0 * b1 * g1
            A1 = a0 * e1 + a1 * e0 + C1 * a1 * e1 + b0 * g1 + b1 * g0 + C1 * b1 * g1
            B0 = a0 * f0 + C0 * a1 * f1 + b0 * h0 + C0 * b1 * h1
            B1 = a0 * f1 + a1 * f0 + C1 * a1 * f1 + b0 * h1 + b1 * h0 + C1 * b1 * h1
            Cc0 = c0 * e0 + C0 * c1 * e1 + d0 * g0 + C0 * d1 * g1
            Cc1 = c0 * e1 + c1 * e0 + C1 * c1 * e1 + d0 * g1 + d1 * g0 + C1 * d1 * g1
            D0 = c0 * f0 + C0 * c1 * f1 + d0 * h0 + C0 * d1 * h1
            D1 = c0 * f1 + c1 * f0 + C1 * c1 * f1 + d0 * h1 + d1 * h0 + C1 * d1 * h1
            # det = A*D - B*C must be exactly (1, 0)
            if (A0 * D0 + C0 * A1 * D1 - B0 * Cc0 - C0 * B1 * Cc1 != 1 or
                    A0 * D1 + A1 * D0 + C1 * A1 * D1 - B0 * Cc1 - B1 * Cc0 - C1 * B1 * Cc1 != 0):
                raise AssertionError(("det != 1", k, code, a))
            ncode = code * n + (a - 1)
            tx = A0 + D0
            ty = A1 + D1
            mc = ((A0 & 1) | (A1 & 1) << 1 | (B0 & 1) << 2 | (B1 & 1) << 3 |
                  (Cc0 & 1) << 4 | (Cc1 & 1) << 5 | (D0 & 1) << 6 | (D1 & 1) << 7)
            cntk[mc] += 1
            key = (tx << 40) | (ty & M40)
            bits = kbit | ordbit[mc]
            v = D.get(key)
            if v is None:
                D[key] = bits | (nk << 16) | (ncode << 20)
            else:
                nv = v | bits
                if nk < ((v >> 16) & 15):
                    nv = (nv & 0xFFFF) | (nk << 16) | (ncode << 20)
                if nv != v:
                    D[key] = nv
            # hyperbolic ladder candidates (exclude the two constant words)
            if ncode != 0 and ncode != allmax[nk]:
                tf = abs(tx + ty * W)
                bk = best[nk]
                if tf < bk - 1e-6:
                    best[nk] = tf
                    cands[nk] = [ncode]
                elif tf <= bk + 1e-6:
                    cands[nk].append(ncode)
            if nk < K:
                rec((A0, A1, B0, B1, Cc0, Cc1, D0, D1), nk, ncode)

    rec((1, 0, 0, 0, 0, 0, 1, 0), 0, 0)
    stats["nodes"] = sum(n ** k for k in range(1, K + 1))
    stats["det_checked"] = stats["nodes"]   # every node passed the inline assertion
    return D, cnt, cands, stats


def decode_word(code, k, q):
    n = q - 1
    out = []
    for _ in range(k):
        out.append(code % n + 1)
        code //= n
    return tuple(reversed(out))
