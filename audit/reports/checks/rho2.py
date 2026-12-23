import sympy as sp
a,v=sp.symbols('a v',positive=True)
M1=a+v; M2=a+4*a*v+2*v**2; M3=a+(6*a+3*a**2)*v+15*a*v**2+5*v**3
M4=a+(8*a+8*a**2)*v+(28*a+28*a**2)*v**2+56*a*v**3+14*v**4
M5=a+(10*a+15*a**2)*v+(45*a+90*a**2+15*a**3)*v**2+(120*a+180*a**2)*v**3+210*a*v**4+42*v**5
m=M1; l=M3-2*M2+M1; D=M5-4*M4+6*M3-4*M2+M1-l**2/m; C=2*M2+M1**2-4*M1+1-l/m
c=1-a
Q=a*(2-a)*c**2-a*(9*a**2-26*a+13)*v+(50*a**2-4*a+4)*v**2+(85*a-16)*v**3+17*v**4
print('identity aD - m v C^2 - a v Q =', sp.simplify(a*D-m*v*C**2-a*v*Q))
print('C matches closed-form check skipped; rho=v/m+vC^2/D; 1-rho - (aD-mvC^2)/(mD) =', sp.simplify(1-(v/m+v*C**2/D)-(a*D-m*v*C**2)/(m*D)))
