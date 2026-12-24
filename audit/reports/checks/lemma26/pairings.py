# Exact combinatorial check of the leading-order structure claimed in Lemma 2.6,
# GIVEN Lemma 2.2 (noncrossing on the cycle, no class joins cycles) and Rule 3
# (every mark cell must occur at least twice).  Not a check of Lemma 2.2 itself.
import itertools, sys
from functools import lru_cache
K = int(sys.argv[1]) if len(sys.argv) > 1 else 5
T = ('L', 'R')

@lru_cache(None)
def nonbare(t0, t1, e, allow_D_first=True):
    """strings of e expanded edges that are not a single bare letter (empty allowed)."""
    if e == 0:
        return (((),) if t0 == t1 else ())
    out = []
    if allow_D_first:
        for tm in T:
            for rest in strings(tm, t1, e-1, False):
                out.append((('D', t0, tm),) + rest)
    tm = 'R' if t0 == 'L' else 'L'
    for f in range(1, e):            # letter first, nonempty rest
        for inner in nonbare(t0, tm, f, True):
            if inner == (): continue
            for rest in strings(tm, t1, e-f, True):
                if rest == (): continue
                out.append((('X', inner),) + rest)
    return tuple(out)

@lru_cache(None)
def strings(t0, t1, e, allow_D_first=True):
    out = list(nonbare(t0, t1, e, allow_D_first))
    if e > 0 and t0 != t1:
        for inner in nonbare(t0, t1, e, True):   # bare letter, inside not a bare letter
            out.append((('X', inner),))
    return tuple(out)

def expand(s, t0):
    """vertex types and marks (pos pairs) of the expanded path."""
    types = [t0]; marks = []; edges = []
    def go(items):
        for it in items:
            if it[0] == 'D':
                types.append(it[2]); edges.append((it[1], it[2]))
            else:
                i = len(types)-1; go(it[1]); marks.append((i, len(types)-1))
    go(s)
    return types, marks, edges

def all_basis(K):
    res = []
    for t0 in T:
        for t1 in T:
            for e in range(0, K+1):
                for s in strings(t0, t1, e):
                    res.append((t0, t1, s))
    return res

def cross(pairs_on_cycle):
    """pairs_on_cycle: list of classes, each a set of cycle positions; True if some two classes interlace."""
    cls = [sorted(c) for c in pairs_on_cycle if len(c) >= 1]
    for A, B in itertools.combinations(cls, 2):
        seq = sorted([(p, 0) for p in A] + [(p, 1) for p in B])
        lab = [l for _, l in seq]
        # count alternations: interlace iff pattern ABAB appears as a subsequence
        changes = sum(1 for i in range(len(lab)) if lab[i] != lab[i-1])  # cyclic
        if changes >= 4:
            return True
    return False

def check_inner(K):
    B = all_basis(K)
    exp = {b: expand(b[2], b[0]) for b in B}
    bad = []; npairs = 0
    for b1 in B:
        for b2 in B:
            if (b1[0], b1[1]) != (b2[0], b2[1]):
                continue
            ty1, mk1, _ = exp[b1]; ty2, mk2, _ = exp[b2]
            N1, N2 = len(ty1)-1, len(ty2)-1
            if len(mk1) != len(mk2): continue  # rule 3: marks pair bijectively
            if N1 == 0 or N2 == 0:
                continue  # identity vs nonempty: exactly zero by distinctness
            npairs += 1
            # monotone injective partial matchings between interior positions 1..N1-1 and 1..N2-1
            I1 = list(range(1, N1)); I2 = list(range(1, N2))
            found = []
            for r in range(0, min(len(I1), len(I2))+1):
                for A in itertools.combinations(I1, r):
                    for Bq in itertools.combinations(I2, r):
                        if any(ty1[i] != ty2[j] for i, j in zip(A, Bq)):
                            continue
                        m = {0: 0, N1: N2}; m.update(zip(A, Bq))
                        # every mark must be matched to a mark with the same cell, both ways
                        S2 = set(frozenset(x) for x in mk2)
                        ok = all(i in m and j in m and frozenset((m[i], m[j])) in S2 for i, j in mk1)
                        if ok:
                            inv = {v: k for k, v in m.items()}; S1 = set(frozenset(x) for x in mk1)
                            ok = all(i in inv and j in inv and frozenset((inv[i], inv[j])) in S1 for i, j in mk2)
                        if ok:
                            found.append(m)
            for m in found:
                full = (N1 == N2 and all(m.get(i) == i for i in range(N1+1)))
                if not (b1 == b2 and full):
                    bad.append((b1, b2, m))
    return len(B), npairs, bad

def check_gap(K):
    """strings with exactly one deterministic gap D,D' (two consecutive D items, anywhere,
    including inside letters); pinch the middle vertex z to another same-type vertex v,
    on both copies of the squared norm; list partitions surviving noncrossing + marks."""
    # build gap strings: take a basis string and split one D item into two D items via a middle type
    B = all_basis(K-1)
    gaps = set()
    def splits(items):
        for idx, it in enumerate(items):
            if it[0] == 'D':
                for tm in T:
                    yield items[:idx] + (('D', it[1], tm), ('D', tm, it[2])) + items[idx+1:]
            else:
                for ni in splits(it[1]):
                    yield items[:idx] + (('X', ni),) + items[idx+1:]
    for t0, t1, s in B:
        for g in splits(s):
            gaps.add((t0, t1, g))
    survivors = []; total = 0
    for t0, t1, g in sorted(gaps, key=str):
        ty, mk, edges = expand(g, t0)
        N = len(ty)-1
        # locate gap middle vertex z: a vertex whose incoming and outgoing edges are both 'D' at
        # the same nesting level and which is not a mark endpoint
        endpoints = set(i for m in mk for i in m) | {0, N}
        zs = [i for i in range(1, N) if i not in endpoints]
        assert len(zs) == 1, (g, zs)
        z = zs[0]
        for v in range(N+1):
            if v == z or ty[v] != ty[z]:
                continue
            total += 1
            # forward copy positions 0..N with z~v; backward copy positions N..0 (cycle positions N+1..2N+1)
            # labels: forward vertex i -> f(i) = v if i==z else i ; backward vertex j -> b(j)
            fwd = [v if i == z else i for i in range(N+1)]
            cyc_f = list(range(N+1)); cyc_b = [2*N+1-j for j in range(N+1)]  # backward j at cycle pos 2N+1-j
            Fl = sorted(set(fwd) - {0, N});
            # matchings: forward distinct labels (interior) <-> backward distinct labels (interior), monotonicity not assumed
            for r in range(0, len(Fl)+1):
                for A in itertools.combinations(Fl, r):
                    for Bq in itertools.permutations(Fl, r):
                        if any(ty[i] != ty[j] for i, j in zip(A, Bq)):
                            continue
                        m = {0: 0, N: N}; m.update(zip(A, Bq))
                        # classes on the cycle
                        cls = {}
                        for i in range(N+1):
                            cls.setdefault(('f', fwd[i]), set()).add(cyc_f[i])
                        for j in range(N+1):
                            lab = fwd[j]  # backward copy also pinched z~v
                            cls.setdefault(('b', lab), set()).add(cyc_b[j])
                        # merge matched classes
                        merged = []
                        used_b = set()
                        for fl, cs in list(cls.items()):
                            if fl[0] != 'f': continue
                            c = set(cs)
                            if fl[1] in m:
                                c |= cls[('b', m[fl[1]])]; used_b.add(m[fl[1]])
                            merged.append(c)
                        for fl, cs in cls.items():
                            if fl[0] == 'b' and fl[1] not in used_b:
                                merged.append(set(cs))
                        if cross(merged):
                            continue
                        # mark condition: forward mark cells (labels) must match backward mark cells
                        Ff = [frozenset((fwd[i], fwd[j])) for i, j in mk]
                        Fb = set(frozenset((fwd[i], fwd[j])) for i, j in mk)
                        ok = all(len(c) == 2 and frozenset(m.get(x, None) for x in c) in Fb for c in Ff)
                        if not ok:
                            continue
                        survivors.append((g, t0, z, v, m))
    return len(gaps), total, survivors

nB, npairs, bad = check_inner(K)
print('basis strings with <=%d edges:' % K, nB, ' same-type nonempty pairs:', npairs, ' extra leading pairings:', len(bad))
for b in bad[:5]: print('  BAD', b)
ng, tot, surv = check_gap(K)
print('gap strings with <=%d edges:' % K, ng, ' pinch cases (z~v):', tot, ' surviving leading partitions:', len(surv))
adj = 0
for g, t0, z, v, m in surv:
    if abs(z - v) == 1: adj += 1
    else: print('  NONADJACENT SURVIVOR', g, t0, z, v, m)
print('  survivors with v adjacent to z (single diagonal-edge loop, factor tr D = 0):', adj)
