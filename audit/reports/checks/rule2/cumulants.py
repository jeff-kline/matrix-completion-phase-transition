# Exact leading contributions of exact vertex partitions on one cycle of
# Haar-conjugated deterministic edges (paper Sec 2 model), via the
# non-exact factorization (paths.tex proof of rule 2, para 1) + Moebius inversion.
import sympy as sp
from functools import lru_cache
from itertools import product
a = sp.symbols('a', positive=True)
s = sp.sqrt(a*(1-a))
# edge: (name, start_type, end_type, value on E block, value off E block)
EDGES = {
 'P':  ('L','L', -(1-a)/s, a/s),      # P^o
 'Q':  ('R','R', -(1-a)/s, a/s),      # Q^o
 'S':  ('L','R', 1/sp.sqrt(a), 0),    # S/sqrt(a)
 'St': ('R','L', 1/sp.sqrt(a), 0),    # its transpose
}
def tau(word):
    e = sp.Integer(1); f = sp.Integer(1)
    for w in word:
        e *= EDGES[w][2]; f *= EDGES[w][3]
    return sp.simplify(a*e + (1-a)*f)
def check(word):
    d = len(word)
    for i in range(d):
        assert EDGES[word[i]][1] == EDGES[word[(i+1)%d]][0], word
def set_partitions(lst):
    if not lst:
        yield []; return
    first, rest = lst[0], lst[1:]
    for p in set_partitions(rest):
        yield [[first]] + p
        for i in range(len(p)):
            yield p[:i] + [[first]+p[i]] + p[i+1:]
def noncrossing(blocks):
    lab = {}
    for bi,b in enumerate(blocks):
        for x in b: lab[x]=bi
    pos = sorted(lab)
    for i,j,k,l in [(i,j,k,l) for i in pos for j in pos for k in pos for l in pos if i<j<k<l]:
        if lab[i]==lab[k] and lab[j]==lab[l] and lab[i]!=lab[j]: return False
    return True
def partitions(word):
    d = len(word); vt = [EDGES[word[i]][0] for i in range(d)]  # type of v_i = start of edge i
    for p in set_partitions(list(range(d))):
        if all(len({vt[x] for x in b})==1 for b in p) and noncrossing(p):
            yield p
def segments(word, p):
    d = len(word); cls = {}
    for b in p:
        b = sorted(b)
        for idx,x in enumerate(b): cls[x] = b[idx-1]  # previous in cyclic class order
    nxt = {i: cls[(i+1)%d] for i in range(d)}
    seen=set(); segs=[]
    for i in range(d):
        if i in seen: continue
        seg=[]; j=i
        while j not in seen:
            seen.add(j); seg.append(word[j]); j=nxt[j]
        segs.append(tuple(seg))
    return segs
@lru_cache(None)
def kappa(word):
    """leading contribution of the all-distinct exact partition of the cycle `word`"""
    check(word)
    tot = tau(word)
    for p in partitions(word):
        if all(len(b)==1 for b in p): continue
        segs = segments(word,p)
        assert len(segs) == 1 + sum(len(b)-1 for b in p)
        tot -= sp.prod([kappa(sg) for sg in segs])
    return sp.factor(sp.simplify(tot))
def exact_value(word, p):
    return sp.factor(sp.simplify(sp.prod([kappa(sg) for sg in segments(word,p)])))
if __name__ == '__main__':
    tests = [('P',),('P','P'),('P','P','P'),('P','P','P','P'),
             ('S','St'),('S','St','P'),('P','S','Q','St'),('S','St','S','St'),
             ('P','S','St','P'),('S','Q','St','P'),('S','St','P','P'),
             ('P','S','Q','Q','St'),('P','P','P','P','P')]
    for w in tests:
        k = kappa(w); t = tau(w)
        print(w, ' all-distinct =', k, ' | plain tau =', sp.factor(t), ' | diff =', sp.factor(sp.simplify(t-k)))
    print('\n-- Lemma 2.6 gap-2 checks: <simple(DD1), simple(DD1)> = kappa4 + kappa2^2 (middles distinct / equal)')
    kap3 = (2*a-1)/s
    # D=D'=P^o: (PoPo)o = kappa3 P^o, squared norm kappa3^2
    val = kappa(('P','P','P','P')) + kappa(('P','P'))**2
    print('PP gap: correct =', sp.factor(val), ' target |kappa3 P|^2 =', sp.factor(kap3**2), ' equal:', sp.simplify(val-kap3**2)==0,
          ' plain-trace reading =', sp.factor(tau(('P','P','P','P'))+1))
    # cross pair: (S S^T/a) = I - (s/a) P^o  -> nonidentity part squared norm (1-a)/a
    val = kappa(('S','St','S','St')) + kappa(('St','S'))*kappa(('S','St'))
    print('S St gap: correct =', sp.factor(val), ' target =', sp.factor((1-a)/a), ' equal:', sp.simplify(val-(1-a)/a)==0,
          ' plain =', sp.factor(tau(('S','St','S','St'))+1))
    # unlike ends P^o S^o = -sqrt((1-a)/a) S^o ; middle L vertices equal or distinct
    val = kappa(('P','S','St','P')) + kappa(('S','St'))*kappa(('P','P'))
    print('P S gap: correct =', sp.factor(val), ' target =', sp.factor((1-a)/a), ' equal:', sp.simplify(val-(1-a)/a)==0,
          ' plain =', sp.factor(tau(('P','S','St','P'))+1))
    # cross inner product <simple(P S), (P S)^o edge> : 3-edge all-distinct loop P,S,(c S)^T
    c = -sp.sqrt((1-a)/a)
    print('3-loop <simple(PS), cS>: ', sp.simplify(c*kappa(('P','S','St'))), ' target |cS|^2 =', sp.simplify(c**2))
    print('3-loop <simple(PP), k3 P>:', sp.simplify(kap3*kappa(('P','P','P'))), ' target =', sp.simplify(kap3**2))
