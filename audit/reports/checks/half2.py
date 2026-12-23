import sympy as sp
t=sp.symbols('t',positive=True); x=1-t
D=1-3*x**3+4*x**4-x**5-x**6
rho=t*(1+x**6/D)
print(sp.factor(sp.together(1-rho)))
q=3-5*t+7*t**2-6*t**3+2*t**4
print('claim diff:', sp.simplify(1-rho - x*q/(4-10*t+17*t**2-16*t**3+7*t**4-t**5)))
print('q real roots:', sp.real_roots(sp.Poly(q,t)), ' min of q on grid', min(q.subs(t,sp.Rational(i,400)) for i in range(0,101)))
