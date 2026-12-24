# Deterministic quadrature check of b_c(a) (paper eq. (1)) against ALMT Prop 4.7 eq (4.8) at nu=1.
import mpmath as mp
mp.mp.dps = 30

def EpT(t):
    # E (T-t)_+^2, T quarter-circle density sqrt(4-x^2)/pi on [0,2]
    if t >= 2: return mp.mpf(0)
    return mp.quad(lambda x: (x-t)**2*mp.sqrt(4-x**2)/mp.pi, [t, 2])

def phi(a, c, t):
    return a*(1-a)*t**2/c**2 + (1-a)**2*EpT(t)

def bc(a, c):
    # unique minimizer: derivative 2a(1-a)t/c^2 - 2(1-a)^2 E(T-t)_+ = 0
    def dphi(t):
        return 2*a*(1-a)*t/c**2 - 2*(1-a)**2*mp.quad(lambda x: (x-t)*mp.sqrt(4-x**2)/mp.pi, [t, 2])
    t = mp.findroot(dphi, (mp.mpf('1e-12'), mp.mpf(2)), solver='bisect')
    return a*(2-a) + phi(a, c, t), t

def almt(rho):
    # psi(rho,1) = inf_tau rho + (1-rho)[rho(1+tau^2) + (1-rho) int_{0 v tau}^2 (u-tau)^2 phi_1(u) du]
    # phi_1(u) = sqrt((u^2-0)(4-u^2))/(pi*u) = sqrt(4-u^2)/pi
    f = lambda tau: rho + (1-rho)*(rho*(1+tau**2) + (1-rho)*mp.quad(lambda u: (u-tau)**2*mp.sqrt(u**2*(4-u**2))/(mp.pi*u), [tau, 2]))
    # golden-section style minimization on [0,2]
    lo, hi = mp.mpf(0), mp.mpf(2)
    g = (mp.sqrt(5)-1)/2
    for _ in range(200):
        x1 = hi - g*(hi-lo); x2 = lo + g*(hi-lo)
        if f(x1) < f(x2): hi = x2
        else: lo = x1
    return f((lo+hi)/2), (lo+hi)/2

print("E T^2 =", EpT(0))
for a in [mp.mpf(1)/4, mp.mpf(1)/2]:
    b, t = bc(a, 1)
    A, tau = almt(a)
    print("a=%s b_1=%s t_1=%s  ALMT psi=%s tau=%s  diff=%s  a(2-a)=%s" % (a, mp.nstr(b,12), mp.nstr(t,8), mp.nstr(A,12), mp.nstr(tau,8), mp.nstr(b-A,3), a*(2-a)))
# monotonicity in c and limits at a=1/2
a = mp.mpf(1)/2
for c in [mp.mpf('0.01'), mp.mpf('0.5'), 1, 2, 10, 100]:
    b, t = bc(a, c)
    print("a=1/2 c=%s b_c=%s t_c=%s" % (c, mp.nstr(b,10), mp.nstr(t,8)))
