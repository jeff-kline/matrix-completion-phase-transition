import sympy as sp
p,s=sp.symbols('p s',positive=True)
bm=lambda P,Q:(sp.sqrt(Q*(1-P))-sp.sqrt(P*(1-Q)))**2
diff=s*bm(p,s)-bm(p,s**2)
claim=sp.sqrt(p*(1-s))*(2*s*sp.sqrt(1-p)*(sp.sqrt(1+s)-sp.sqrt(s))-sp.sqrt(p*(1-s)))
print(sp.simplify(sp.expand(diff-claim)))
# endpoint p=s^2 bracket sign
br=(2*s*sp.sqrt(1-s**2)*(sp.sqrt(1+s)-sp.sqrt(s))-s*sp.sqrt(1-s))/(s*sp.sqrt(1-s))
print(sp.simplify(br-(2*(1+s)-2*sp.sqrt(s*(1+s))-1)))
print(sp.expand((1+2*s)**2-4*s*(1+s)))
