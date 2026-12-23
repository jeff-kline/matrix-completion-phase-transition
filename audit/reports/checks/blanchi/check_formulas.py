import sympy as sp
w,z,s,q,g,y,x,b,P0=sp.symbols('w z s q g y x b P0')
g0=-(1-q)/w+q/(1-w)
# (2): z = w + (1-s)/g0(w), g = g0(w)/s ; eliminate w
# from g0(w)=s*g solve for w-relation: use resultant
e1=sp.numer(sp.together(z-(w+(1-s)/g0)))
e2=sp.numer(sp.together(s*g-g0))
res=sp.factor(sp.resultant(e1,e2,w))
quad=s*z*(z-1)*g**2+(q-s+(2*s-1)*z)*g-(1-s)
print("resultant/quad:",sp.factor(sp.cancel(res/quad)))
# discriminant in g, zeros in z should be b_pm
disc=sp.expand((q-s+(2*s-1)*z)**2+4*s*z*(z-1)*(1-s))
bp=(sp.sqrt(q*(1-s))+sp.sqrt(s*(1-q)))**2; bm=(sp.sqrt(q*(1-s))-sp.sqrt(s*(1-q)))**2
lead=sp.Poly(disc,z).LC()
print("lead:",sp.factor(lead))
print("disc - lead*(z-b+)(z-b-):",sp.simplify(sp.expand(disc-lead*(z-bp)*(z-bm))))
# atom at 0: residue of -g at z=0 equals weight; g ~ -c/z  (g=int (y-z)^-1 dmu => g ~ -mass/(z-y0))
# solve quad near z=0 : g = A/z + ..., leading terms
A=sp.symbols('A')
lead0=sp.expand(quad.subs(g,A/z)*z)
print("z->0 balance:",sp.factor(sp.limit(lead0,z,0)))  # gives equation for A
# edges at 1: substitute z=1+e
# divided difference of 1/(y-zeta) over nodes = 1/prod(y-zeta_j), check k=2 (4 nodes)
h,v,kk=sp.symbols('h v k',positive=True)
k=2
us=[sp.I*l/sp.Integer(k) for l in range(1,k+1)]+[-sp.I*l/sp.Integer(k) for l in range(1,k+1)]
def dd(fun,nodes):
    return sum(fun(ni)/sp.prod([ni-nj for nj in nodes if nj!=ni]) for ni in nodes)
f=lambda u:1/(y-v-h*u)
D=sp.simplify(dd(f,us))
kern=sp.factorial(k)**2*h/sp.Integer(k)**(2*k)*D
target=sp.prod([l**2*(h/k)**2/((y-v)**2+l**2*(h/k)**2) for l in range(1,k+1)])
print("kernel identity k=2:",sp.simplify(kern-target))
k=3
us=[sp.I*l/sp.Integer(k) for l in range(1,k+1)]+[-sp.I*l/sp.Integer(k) for l in range(1,k+1)]
D=sp.simplify(dd(f,us)); kern=sp.factorial(k)**2*h/sp.Integer(k)**(2*k)*D
target=sp.prod([l**2*(h/k)**2/((y-v)**2+l**2*(h/k)**2) for l in range(1,k+1)])
print("kernel identity k=3:",sp.simplify(kern-target))
# truncated power: x<b and x>=b branches
xp,bp_,t=sp.symbols('x b t',positive=True); P=sp.symbols('P',positive=True)
Hlow=(t/bp_)**(P-2)
F_low=2*sp.integrate(t*Hlow,(t,0,xp))
f_low=xp**2*(xp/bp_)**(P-2)
print("x<b: F/f =",sp.simplify(F_low/f_low))
print("x<b: dlogb F + 2(f-F) =",sp.simplify(bp_*sp.diff(F_low,bp_)+2*(f_low-F_low)))
F_high=2*sp.integrate(t*Hlow,(t,0,bp_))+ (xp**2-bp_**2)
f_high=xp**2
print("x>=b: dlogb F + 2(f-F) =",sp.simplify(bp_*sp.diff(F_high,bp_)+2*(f_high-F_high)))
print("x>=b: f-F =",sp.simplify(f_high-F_high))
