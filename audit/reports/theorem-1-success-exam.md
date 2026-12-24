# Exam: Theorem 1(i), Theorem 3, Theorem 2 upper bound — "Matrix completion at the Gaussian threshold"

## 1. Stage 1 (statements and definitions only; no proofs of Sections 3, 5 read)

(a) b_1 vs ALMT Prop 4.7. ALMT arXiv:1303.6672 eq (4.8) at nu=1: y=1, a_-=0, a_+=2, phi_1(u)=sqrt(4-u^2)/pi,
psi(rho,1)=inf_tau rho+(1-rho)[rho(1+tau^2)+(1-rho)E(T-tau)_+^2] = rho(2-rho)+min[rho(1-rho)tau^2+(1-rho)^2E(T-tau)_+^2] = b_1(rho) identically.
Quadrature (scripts/bc_check.py, mpmath 30 digits): b_1(1/4)=0.655245018864, b_1(1/2)=0.905417333232, agreeing with ALMT psi to 1e-31 and with the paper's 0.6552..., 0.9054.... Independent derivation from E inf_tau dist^2(G, tau dP) also gives formula (1); the c-family is the same computation with subdifferential S+D_c replaced by S+(c-ball), i.e. tau^2 r/c^2. CONFIRMED.

(b) Limits: c->0 gives b_c->a(2-a)+(1-a)^2 E T^2 = 1 (E T^2=1 checked); c->inf gives a(2-a). b_c decreasing in c (a=1/2: c=.01,.5,1,2,10,100 -> .99998,.9637,.9054,.8327,.7574,.75010). t_c in (0,2). Ordering C_n -> c(b), recovery iff c(b)<1 iff b>b_1 is consistent. Rows: each row has ~bn observed entries > k~an, no trivial row obstruction. NOT-BROKEN.

(c) Certificate logic: RBR^T >= g>0 on erased coordinates <=> no nonzero erased H with BH=0 <=> P_Omega injective on T. With Y=S+Z, Z in D, supported on Omega, ||Z||<1: for erased H, ||X+H||_* - ||X||_* >= <S,H>+||BH||_* = -<Z,BH>+||BH||_* >= (1-||Z||)||BH||_* >0. Note C_n is a min (attained, compact feasible set) so C_n<1 gives ||Z||<1. CONFIRMED (exact, deterministic).

(d) Approx -> exact: the thinning step must control the correction in OPERATOR norm while the residual is only controlled in |.|_2=||.||_F/sqrt n. A Frobenius-only bound gives operator norm up to eta*sqrt(n). So the step necessarily needs delocalization of the residual (max entry ~ sqrt(log n/n)) and a matrix-concentration argument; flagged for Stage 2 (hypothesis matching of Prop repair-thinning).

(e) Uniform vs Bernoulli; Sigma deterministic n-dependent: the dual certificate and C_n depend only on (U,V,Omega), not on Sigma; Theorem 1 is Sigma-free. Multiplicities matter only in Theorem 3.

(f) Scope counterexample (aligned u_1 ~ P_U e_1, v_1 ~ P_V e_1, a>1/2): verified directly: S_11=||P_Ue_1|| ||P_Ve_1|| -> a (other columns orthogonal to P_Ue_1), ||B E_11||_* = ||(I-P_U)e_1|| ||(I-P_V)e_1|| -> 1-a, derivative of lowering = 1-2a. Normalized Frobenius statistics (f(Z_j), min f) are insensitive to one O(1) entry (contributes O(1/n) to |.|_2^2), so the comparison/transfer steps would NOT see the difference; the Haar-dependent step that must fail is the delocalization of the residual in the thinning (max_i |r_i| = O(sqrt(log n/n)), eq. repair-entry), and S_11 itself being O(n^{-1/2}). Prediction for Stage 2: Haar frames must enter Prop repair-thinning via Lemma repair-moments.

Stage-1 verdict: NOT-BROKEN.

## 2. Stage 2 (proof audit) — see final report for full table; summary
All target steps reconstructed; no WRONG step found. Two IMPRECISE items (Lemma 5.5 operator-norm witness; Lemma 4.2 invoked outside Section 4's stated p0<q setting, proof is mask-uniform). Blanchi Thm 7.1 hypotheses match (d=2, Haar factors of rank n-k in dim n, min m_a = N^{1/2}, alpha=1-a, mask independent, p<q => no zero eigenvalue, least eigenvalue -> b_->0). CRPW Thm 3.2 (Gordon) statement verified from arXiv v3.
VERDICT: VERIFIED (conditional on Sections 2, 4 and Blanchi Thm 7.1).

## 3. Per-claim table
| ID | claim | status | evidence | must-fix? |
|---|---|---|---|---|
| eq (1) / main.tex:79-83 | b_1 = ALMT sdim/N | CONFIRMED | ALMT (4.8) at nu=1 reduces identically; quadrature agrees to 1e-31 (bc_check.py) | no |
| main.tex:92 | b_1(1/2)=.9054, b_1(1/4)=.6552 | CONFIRMED | .905417333232, .655245018864 | no |
| lem:geom-bc / L3.1, geometry.tex:22-32 | t_c unique in (0,2], b_c continuous, strictly decreasing, limits | CONFIRMED | reconstructed; numerics agree | no |
| lem:geom-dist / L3.2, :38-47 | distance formula | CONFIRMED | (I-B) and B orthogonal, S in range(I-B), op-ball projection in range(B) = clip | no |
| lem:geom-sdim / L3.3, :49-59 | sdim limits | CONFIRMED | term-by-term limits; tightness; UI via ||Y||_F^2/N | no |
| lem:geom-haar / L3.4, :63-80 | Haar projection: gap if b<b_c, feasible if b>b_c | CONFIRMED | width <= sqrt(sdim); CRPW Thm 3.2 checked (E min ||Phi z|| >= lambda_n - w); ||Mx|| >= ||Ax||/||A||; polar/separation argument in (2) correct | no |
| lem:geom-rate / L3.5, :94-107 | f(Z_j)-min f <= c^2/(2j) | CONFIRMED | grad = M(S+Z) in normalized pairing, L=1; projection onto D_c = clip∘B; |Z*|_2^2 <= c^2 | no |
| lem:geom-transfer / L3.6, :111-121 | same limit f_inf in both models; C_n>c if b<b_c | CONFIRMED (cond. Prop 2.1) | sandwich f(Z_j)-c^2/2j <= min f <= f(Z_j); j->inf after n->inf legitimate since bound is uniform | no |
| lem:geom-gap / L3.7, :133-140 | RBR^T >= g for erased rate p<q | CONFIRMED (cond. Blanchi 7.1) | hypotheses match bl.txt:677-690; containment coupling + Cauchy interlacing | no |
| lem:geom-poly / L3.8, :144-152 | polynomial computation: ||Z~||<=c', residual <=eta | CONFIRMED (cond. Lemma 4.2) | chronological choice of polynomials; error j*eps via nonexpansive exact step; last output <= c0+eps | no |
| lem:geom-exact / L3.9, :154-164 | C_n<c whp if b>b_c | CONFIRMED (cond. Prop 4.1) | parameter choice valid (p0<q, theta p0 in (1-b,p0)); coupling: one label u per cell, M0={u<p0}, retained={u<theta p0} is an independent theta-thinning of M0, actual erasures={u<1-b} or m smallest | no |
| Thm 2 proof, :170-176 | C_n -> c_* | CONFIRMED | | no |
| lem:thr-subgrad / L5.1, threshold.tex:8-17 | subdifferential S+D_1, derivative <S,H>+||BH||_* | CONFIRMED | standard | no |
| lem:thr-unique / L5.3, :33-39 | C_n<1 + gap => unique | CONFIRMED | derivative >= (1-C_n)||BH||_*; gap <=> injectivity of P_Omega on T | no |
| Thm 1(i) proof, :46 | | CONFIRMED (cond.) | L3.9 at c=1; L3.7 at p=1-b<q | no |
| lem:thr-witness / L5.5, :59-76 | witness with <S,r>-||Br||_* >= gamma^2 n/2, ||r||<=C_j | CONFIRMED with IMPRECISE wording | inequality chain and 1-Lipschitz bounds correct; but the clipped r=M(S+Z_j) has NO proved operator-norm bound; only the polynomial residual does, and its bound cites Lemma 4.2, whose Section 4 setting assumes p0<q and a gap event, while here the erasure rate 1-b' can exceed q. The proof of 4.2 is uniform over binary masks and does not use the gap, so the use is valid; state that, and drop "In either case" | presentation |
| lem:thr-pd / L5.6, :78-86 | PD on all equal-sigma blocks | CONFIRMED | conditional Haar H on O(k) independent of r (law of (U,V) is invariant under (UG,VG)); sphere concentration at scale Tr D/k ~ gamma^2/(2a); nets exp(o(n)); <= n blocks | no |
| lem:thr-kyfan / L5.7, :88-96 | all Ky Fan sums decrease | CONFIRMED | cluster derivatives = eigenvalues of -sym block; s_i for k<i<n bounded by s_n; common t from finitely many intervals | no |
| Thm 3 proof, :98-104 | one competitor for all invariant norms | CONFIRMED | von Neumann alignment + summation by parts | no |
| Prop 4.1 / Lemma 4.2 hypothesis use | inputs to L3.8, L3.9, L5.5 | CONFIRMED except the L5.5 scope note | L3.9: Bernoulli p0<q, c' fixed independent of eta, g fixed, odd polynomial computation in S,B,M0 | no |
| Prop 2.1 hypothesis use | inputs to L3.6, L3.8 | CONFIRMED | models: coordinate (uniform/Bernoulli) vs uniform rank-m projection, independent of Haar frames; clip at a fixed level; same |.|_2 normalization | no |
