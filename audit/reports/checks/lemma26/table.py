# Exact product table of the normalized deterministic edges (rotated frame):
# L-L operators are diag(on E-block, on (I-E)-block); a = k/n.
import sympy as sp
a = sp.symbols('a', positive=True)
al = 1 - a; be = a*(1-a)
# block-diagonal L-L/R-R ops as pairs (value on E block, value on I-E block)
def tr(x): return sp.simplify(a*x[0] + (1-a)*x[1])
I = (1, 1)
Pc = ((0 - al)/sp.sqrt(be), (1 - al)/sp.sqrt(be))   # P = I-E -> 0 on E, 1 on I-E
Sc = (1/sp.sqrt(a), 0)                                # S = E/sqrt(a): E-block -> E-block
mul = lambda x, y: (sp.simplify(x[0]*y[0]), sp.simplify(x[1]*y[1]))
def decompose(x, basis):
    # x = c*I + c2*basis, solve
    c, c2 = sp.symbols('c c2')
    sol = sp.solve([sp.Eq(x[0], c + c2*basis[0]), sp.Eq(x[1], c + c2*basis[1])], [c, c2], dict=True)
    return {k: sp.simplify(v) for k, v in sol[0].items()}
print('tr P° =', tr(Pc), ' tr P°^2 =', tr(mul(Pc, Pc)), ' tr S°S°^T =', tr(mul(Sc, Sc)))
print('P°P° = ', decompose(mul(Pc, Pc), Pc))
print('S°S°^T (L-L) =', decompose(mul(Sc, Sc), Pc))
# P°S° (L->R): S maps into E block only, P° acts on E block by Pc[0]
print('P°S° = coefficient times S°:', sp.simplify(Pc[0]), ' (should be -(1-a)/sqrt(a(1-a)) )')
print('tr P°^3 =', sp.simplify(tr(mul(Pc, mul(Pc, Pc)))))
# standardized mask identity xi^2 = 1 + kappa xi on {0,1}
p = sp.symbols('p', positive=True)
for m in (0, 1):
    xi = (m - p)/sp.sqrt(p*(1-p)); kap = (1-2*p)/sp.sqrt(p*(1-p))
    print('xi^2-1-kappa*xi at m=%d:' % m, sp.simplify(xi**2 - 1 - kap*xi))
