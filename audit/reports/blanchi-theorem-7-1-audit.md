# Audit: Blanchi hexagon:2612.06537v1, Theorem 7.1 (d=2, lower edge, zero multiplicity)

Target use: B = P_2 ⊗ P_1, P_a independent real Haar projections of rank n−k in R^n, k/n → a ∈ (0,1),
N = n², q = (1−a)², S uniform of size ⌊pN⌋ independent of (P_1,P_2), 0 < p < q.
Claim used: a.s. eventually B_S has no zero eigenvalue and λ_min(B_S) → b_−(p,q) > 0.

## 1. Stage 1 (statements only: Thm 1.1, Thm 7.1, conventions p.1)

Statement-level match of the use to Theorem 7.1 / Theorem 1.1:

- Notation. Blanchi's k_a is the rank and α_a = k_a/m_a; in the use the rank is n−k, so α_1 = α_2 = 1−a and
  q = Π α_a = (1−a)², r_B = (n−k)². N = n² ≥ N^γ for min m_a = n = N^{1/2}, so γ = 1/2. Matches.
- Entry hypothesis of Thm 1.1 for B. Entries B_{(i,j),(i',j')} = (P_2)_{ii'}(P_1)_{jj'}; q_N = r_B/N = Π (k_a/m_a).
  If each |(P_a)_{ij} − α_{a,N} δ_ij| ≤ δ_a with δ_a = O(√(log n / n)), then
  * diagonal: |(α_2+e_2)(α_1+e_1) − α_2α_1| ≤ δ_1 + δ_2 + δ_1δ_2 = O(√(log n/n));
  * one shared index (i=i', j≠j'): |(P_2)_ii (P_1)_jj'| ≤ (1)·δ_1 = O(√(log n/n));
  * no shared index: O(log n/n).
  So η_N = O(√(log n/n)) = O(N^{-1/4} (log N)^{1/2}), polynomially small, far inside the hypothesis
  η_N = O((log N)^{-1-ε}) of Thm 1.1. Note that the tensor is NOT delocalized at the N^{-1/2} scale
  (row-sharing entries are N^{-1/4}); Thm 1.1 only asks for logarithmic decay, so this is harmless. NOT-BROKEN.
- Haar entry bound itself. P_a = U D U^T, U Haar on O(n); the law of P_a is the same under SO(n) Haar
  (right multiplication by diag(−1,1,…,1) commutes with D). U ↦ (UDU^T)_{ij} is 2-Lipschitz in Hilbert–Schmidt
  norm, E(P_a)_{ij} = α δ_ij, and SO(n) concentration (Meckes, Thm 5.17 type: exp(−c n t²/L²)) with t = C√(log n/n)
  and a union bound over n² entries gives failure probability ≤ n^{-D}, summable over the distinct n. The rate
  √(log m/m) claimed in the proof of Thm 7.1 is what Haar concentration supplies. NOT-BROKEN.
- Sampling model. Thm 1.1: S uniform of deterministic size pN + O(1). ⌊pN⌋ = pN + O(1). Matches.
  Thm 1.1 states independence of random inputs from the mask and "no independence across dimensions is needed";
  the use has S independent of (P_1,P_2). Matches.
- Real vs complex. Thm 1.1 is for Hermitian projections; real symmetric qualifies. NOT-BROKEN.
- Quantifiers. Thm 1.1 is for deterministic sequences with O(·) bound; for the random B, the entry bound holds
  eventually a.s. with a deterministic constant, so on a probability-one event of factor sequences the
  hypothesis holds for that realization, and Thm 1.1 applied conditionally (masks independent of factors) plus
  Fubini gives the a.s. conclusion, provided Thm 1.1 holds for every deterministic sequence and every
  cross-dimension coupling of the masks, as its conventions claim. (Blanchi's extra two-Borel–Cantelli
  transfer is then not even needed; it is valid if the per-N laws are fixed and the coupling is varied.)
- Zero multiplicity. Thm 1.1 gives multiplicity (|S| − N q_N)_+ at zero for p ≠ q. With p < q,
  |S| − r_B = ⌊pN⌋ − (n−k)² → −∞ linearly, so eventually zero has multiplicity 0. Then λ_min(B_S) =
  min(least nontrivial eigenvalue, 1 if eigenvalue 1 is present) → b_−, and b_− = 0 iff q(1−p) = p(1−q) iff p = q,
  so b_− > 0. NOT-BROKEN.
- Degenerate/obstruction attempts.
  (a) Exact zero via sparse kernel vectors: ker P_2 (dim k) meets every coordinate subspace of dimension > n−k,
      so x⊗e_j ∈ ker B is supported in S iff the column slice S_j = {i : (i,j) ∈ S} has |S_j| > n−k = √q·n.
      |S_j| is hypergeometric with mean pn < q n < √q n; deviation probability exp(−c n) per column, n columns:
      → 0 and summable. No contradiction.
  (b) Rayleigh test vectors x⊗e_j, x supported in S_j: give λ_min(B_S) ≲ √q · b_−(p, √q) (min over columns
      of compressions of density ≈ p of a rank-√q n projection). Consistency requires
      √q · b_−(p,√q) ≥ b_−(p,q) for 0 < p < q. Proof (s = √q): the difference equals
      √(p(1−s)) · [2s√(1−p)(√(1+s) − √s) − √(p(1−s))], decreasing in p; at p = s² the bracket's sign is that of
      2(1+s) − 2√(s(1+s)) − 1, i.e. (1+2s)² − 4s(1+s) = 1 > 0. So the inequality holds strictly; no contradiction.
      (Exact algebra checked by hand; see also checks/blanchi/check_stage1.py.)
  (c) Logarithmic obstruction (Section 5 type: kernel vectors supported on fully sampled blocks of size
      L ≈ log N/log(1/p)) needs entries of size ≍ 1/log N; B has entries N^{-1/4+o(1)}. Not applicable.

Stage-1 verdict: NOT-BROKEN. The d=2 Haar case sits deep inside the hypothesis of Theorem 1.1
(polynomial vs required logarithmic decay), so the use stands or falls with Theorem 1.1 itself (Sections 2–4).

## 2. Stage 2: proof audit of the chain used

Chain: Thm 7.1 proof (p.14) → Thm 1.1 (p.2) via §4 (moving-centre trace, pp.9–11) → Prop 3.1 (gap mass
o(1/L), pp.7–9) → Prop 2.1 (entrywise resolvent along characteristics, pp.3–6) → free-compression maps (2).

### 2.1 Thm 7.1 → Thm 1.1 (p.14)
- Entry bound for each factor: verified independently of Meckes [13]: for a Haar rank-k projection P and a unit
  vector x, ‖Px‖² ~ Beta(k/2,(m−k)/2); P_ii = ‖Pe_i‖², and P_ij = (‖P(e_i+e_j)‖² − ‖P(e_i−e_j)‖²)/4 is half a
  difference of two Beta(k/2,(m−k)/2) variables. χ² (Laurent–Massart) tails give |·−k/m| = O(√(log m/m)) with
  failure m^{-D}; union over m² entries; summable over distinct m. CONFIRMED.
- Tensor telescoping: η_N = O(√(log n/n)) (section 1). CONFIRMED.
- Reduction to the form η_N ≤ L^{-1-ε_N}, ε_N → 0, ε_N² log L → ∞ (p.3): take ε_N = (log L)^{-1/3}. CONFIRMED.
- Conditional application: all failure probabilities in Thm 1.1's proof are deterministic functions of N
  (N^{-D}, N^{-3}, C N^{2−Kρ/4}) given the entry bound, so Borel–Cantelli works for any cross-N coupling;
  Fubini over the factor sequence suffices. Blanchi's "two Borel–Cantelli lemmas" transfer is also valid
  (under independent sampling across N the per-N failure events are independent, so a.s.-eventual success
  forces Σ P < ∞). CONFIRMED.

### 2.2 Free-compression maps (2), quadratic, law μ_{p,q} (p.2–3)
- sympy (checks/blanchi/check_formulas.py): eliminating w from z = w + (1−s)/g0(w), sg = g0(w) gives
  q s (q−1) × [s z(z−1)g² + (q−s+(2s−1)z)g − (1−s)]; discriminant = (z−b_+)(z−b_−) with b_± = b_±(s,q);
  atom at 0 = (s−q)/s. CONFIRMED.
- (3): z_{n−1}−z_n = 1/(n g_n), g_{n−1}−g_n = g_n/(n−1): by hand from z_n = w + (1−n/N)/g0(w). CONFIRMED.

### 2.3 Prop 2.1 (pp.3–6)
- (5) Schur-complement increment, (6) exact drift (b_ij counts the excluded labels): rederived. CONFIRMED.
- nD = R²/g − gI + O(λ³/n); (7) n|E Y_ij| ≤ C(M+λ³/n), row bound C(λM+λ³/n): rederived; C depends only on the
  constants in (4) (|g|≍1, |T_ll|≫1, Ward-identity row norms Σ_j|R_ij|² = ℑR_ii/ℑz_n ≤ C + λM = O(1),
  which is where |ℑg_n| ≪ |ℑz_n| and λM0 = o(1) enter). CONFIRMED.
- Truncated power H, f, F: 2f/P0 ≤ F ≤ f and ∂_{log b}F = −2(f−F) checked in sympy on both branches;
  (f−F)/b² nonincreasing in b, so over [b_n, b_{n−1}] the decrease is ≥ 2e^{−2C1P0/n}(C1P0/n)(f−F)(b_{n−1}).
  CONFIRMED.
- Scalar inequalities H(x)y² ≤ 16f(x)+CF(y), xH(x)y ≤ C(f(x)+F(y)); Hessian of F(|z|) ≤ CP0 H; H(|v|+|Y|) ≤
  2H(max(|v|,t)) using P0‖Y‖∞/t = L^{−ε/10+o(ε)} → 0. CONFIRMED.
- (8) ∆_i + E J_l ≤ CP0W/n: the absorption of the +4S_i/n drift (from nE Y_ij ≈ 2A_ij) needs
  C1P0(S_i − Q'_i) ≥ CP0 S_i − C1P0 W, which uses Q'_i ≤ Q ≤ W. True but not stated. IMPRECISE (not a defect).
- Variance/jump bounds and scale arithmetic: r²λ²L/V = O(ε^{-2}L^{-ε/8}), rL = L^{-ε/2}, VL = L^{-3ε/4},
  V/b_N = L^{-3ε/20}, M0²/h² = o(V), b_m ≤ r eventually, initial Q ≤ C(CL^{-2ε/5})^{P0−2} = L^{-16+o(1)}:
  all rechecked. e^{O(1/ε)} = L^{o(ε)} uses ε² log L → ∞. CONFIRMED.
- Freedman [17, Thm 1.1]: checked against arXiv:1101.3039: scalar, one-sided X_k ≤ R, predictable W_k,
  P(∃k: Y_k ≥ t, W_k ≤ σ²) ≤ exp(−(t²/2)/(σ²+Rt/3)). One-sided use and uniformity in k match. CONFIRMED.
- Conclusion: large products (a factor > 2r) bounded by C(F(|A_il|)+F(|A_lj|)) with C absolute since F(x) ≥ 5x²/9
  for x ≥ 3b/2; realised and compensator sums O(BV) = o(M0) via stored half-contributions; small products:
  jumps C(a+r²), variance O(a²+r²/n), Freedman at t = C_D r√L = C_D M0; Gronwall with fixed factor (N/m)^C.
  CONFIRMED.

### 2.4 Prop 3.1 (pp.7–9)
- Gap geometry: for x < b_− (our case) g^{(p)}(x) > 0, g^{(p)'}(x) > 0, so ω_p(x) < x real, ω_p' > 1,
  Φ'_p(w0) ∈ (0,1); w0 ∉ {0,1} since g0(w0) = p g^{(p)}(x) is finite. Φ'_s increasing in s because g0' > 0 on R.
  Image-in-gap via uniqueness of the fixed point of w ↦ z − (1−s)/g0(w) on C^+ (Schwarz/Denjoy–Wolff): valid.
  Edge case checked: Φ_s(w0) crosses 0 exactly at s* = q/(1−w0) < q, where 0 is not an atom, consistent.
  CONFIRMED.
- Positive filter: divided difference of 1/(y−ζ) over the 2k nodes, (k!)²h/k^{2k}·[0,d] = Π_l l²(h/k)²/((y−v)²+l²(h/k)²)
  checked in sympy for k = 2, 3 (general identity [nodes]1/(y−·) = 1/Π(y−ζ_j) is standard). Lower bound
  e^{−π²/6} within h/k, ≤ (Ch)^{2k} on the comparison support, coefficient sum ≤ (2k)^j/j! ≤ e^{2k}.
  (9) and (2k−1)ε/16 > 12 (k = ⌈100/ε⌉ gives ≈ 12.5). CONFIRMED.
- (11): split T into the spectral part on Φ_{n/N}(J) (row norm ≤ λ√D0 = k√D0/h = ρ by the mass bound) and the
  complement (analytic on a disk of radius ≍ 1/b*², Cauchy gives (θ/2)^j with θ = 2C3 b*² h, sup bounded
  uniformly in k, b*). Reciprocals by subtraction at nodes. CONFIRMED (constants c', c'' not tracked numerically).
- Drift identity nE Y_ii = X_i + Σ_l T_il T_li X_l/(gT_ll) + O(λ³/n): rederived from (6) via
  1/T_ll = 1/g − (T_ll−g)/(gT_ll). Weighted product rule: θ^{d−j}θ^{−(d−j0)}(θ/2)^{j−j0} = 2^{−(j−j0)},
  Σ C(a'+2,2)2^{−a'} = 8; drift constant independent of k, so Gronwall factor is fixed. CONFIRMED.
- Fluctuations: one factor of order ≥ j/3; weighted ℓ² bound e^{Ck}r(θ^{d/3}+ρ); θ^{d/3} ≤ L^{−2.08} ≤ V;
  Freedman needs jump ≤ t/L, guaranteed by Lr² ≤ V. CONFIRMED. Large-label exclusion reuses Q ≤ BV
  pathwise at all nodes: accepted on the same mechanism as Prop 2.1 (not re-derived line by line).
- Iteration: β_{j+1} = min(1+3ε/4, 1/2+7ε/16+β_j/2), fixed point 1+7ε/8, start 1/2+ε/2;
  (1/2+3ε/8)2^{−b*} < ε/8 when 2^{−b*} ≤ ε/16; constant C' ≥ 2C closes. Final e^{O(1/ε)}V = o(1/L).
  The extracted text of (10) is ambiguous between M0√D0/h and M0√(D0/h); the recurrence matches
  M0ρ/k = M0√D0/h, and either reading closes. CONFIRMED (IMPRECISE typesetting only).

### 2.5 §4 lower edge (pp.9–11)
- c_{n−1} − c_n = a_n/n with a_n = 1/g^{(n/N)}(c_n): from g0(w0) = (n/N)g^{(n/N)}(c_n). CONFIRMED.
- (12) inertia identity: rederived. With e_i = u + u', K_c = (H−y)|_{ker E} invertible, decompose
  x = s K_c^{-1}u' + x⊥; the constraint gives s = −⟨u,v⟩/b_i(y), so
  neg(H'−y) = neg(B−y+uu*/b_i) + neg(K_c) − 1{b_i<0}. CONFIRMED. Needs u' ≠ 0, true since E_ii ≤ μ = o(1).
- b_i(c_n) = 1/a_n + o(1) from uniform diagonal weak convergence; derivative ≤ R0^{-2}. CONFIRMED.
- Localized trace: |f'| ≤ kf, |f''| ≤ 2k²f for sech; divided-difference bounds Ck(f(y)+f(z)), Ck²(f(y)+f(z))
  (log-Lipschitz with constant k); Daleckii–Krein derivative; |F'| ≤ CkμF so F ≤ 2F(0) since kμ = K·L·o(1/L) = o(1).
  This is exactly where Prop 3.1's o(1/L) is load-bearing. Cancellation of a_n Tr f'(H)/n against the centre
  shift; relative Taylor error O(k²/n²). CONFIRMED.
- Propagation: stopped nonnegative process, E X ≤ CN e^{−3kρ/4}, eigenvalue within ρ/2 ⇒ X ≥ e^{−kρ/2},
  union CN² e^{−kρ/4} = CN^{2−Kρ/4}, finitely many halvings. CONFIRMED.
- For p < q, 0 ∉ supp μ_{p,q}, so finitely many gap points cover [0, b_− − δ]; Hausdorff exclusion gives
  liminf λ_min(B_S) ≥ b_− and zero multiplicity 0 eventually; weak convergence (mass just above b_−) gives
  limsup ≤ b_−. The "endpoint atoms" paragraph is not needed for p < q. CONFIRMED.

## 3. Per-claim table

| ID (Blanchi, page) | claim | outcome | evidence | must-fix for use? |
|---|---|---|---|---|
| Thm 7.1 proof, p.14 | Haar factor entries O(√(log m/m)), summable | CONFIRMED | Beta/χ² argument (independent of [13]) | no |
| Thm 7.1 proof, p.14 | tensor gives polynomial η_N; Thm 1.1 applies conditionally | CONFIRMED | §2.1 | no |
| Thm 7.1 proof, p.14 | two-Borel–Cantelli coupling transfer | CONFIRMED (unnecessary) | §2.1 | no |
| (2),(3), p.3 | free-compression maps, quadratic, edges, atoms | CONFIRMED | sympy | no |
| (4), p.4 | trajectory conditions on compacts of C^+ | CONFIRMED | ℑz_n interpolates linearly in s | no |
| (5)–(7), p.4 | Schur increment, exact drift, drift bounds | CONFIRMED | rederived | no |
| §2.3, p.5 | truncated-power identities, radius-change bound | CONFIRMED | sympy + hand | no |
| (8), p.6 | one-sided drift bound | CONFIRMED / IMPRECISE | uses unstated Q'_i ≤ W | no |
| §2.4, p.6 | variance, jump, scale arithmetic | CONFIRMED | rechecked exponents | no |
| [17, Thm 1.1] | one-sided Freedman | CONFIRMED | arXiv:1101.3039 p.2 | no |
| Prop 2.1, p.4/6 | entrywise bound C_D M0, failure N^{-D} | CONFIRMED | §2.3 | no |
| §3 gap geometry, p.7 | w0 real, Φ' > 0, images in gaps | CONFIRMED | Schwarz fixed-point argument; s* < q check | no |
| filter, (9), p.7–8 | positive kernel, coefficient bound, mass ≤ CkE + o(V) | CONFIRMED | sympy k = 2, 3 | no |
| (11), p.8 | split of row differences, (θ/2)^j + e^{2k}ρ | CONFIRMED | Ward + Cauchy | no (constants not tracked numerically) |
| drift/fluct., p.8–9 | weighted Gronwall with k-free constant | CONFIRMED | product rule, Σ = 8 | no |
| (10) + iteration, p.8–9 | mass e^{O(1/ε)}V = o(1/L) | CONFIRMED / IMPRECISE | recurrence; typesetting of (10) | no |
| Prop 3.1, p.7 | gap mass o(1/L) | CONFIRMED | above | no |
| (12), p.10 | inertia under deletion | CONFIRMED | rederived | no |
| §4 trace recurrence, p.10–11 | E X_{n−1} ≤ (1+(C0ρ+o(1))k/n)X_n + Ce^{−kρ} | CONFIRMED | rederived | no |
| §4 propagation, p.11 | empty neighbourhood a.s. eventually, Hausdorff | CONFIRMED | rederived | no |
| Thm 1.1, p.2 | lower edge → b_−, zero multiplicity (|S|−Nq_N)_+ | CONFIRMED for p < q | §2.5 | no |
| [13, Thm 5.17] | Haar concentration on SO(n) | UNVERIFIABLE (book; not in allowed sources) | bypassed by the Beta argument | no |

## 4. Coverage

Checked: Thm 7.1 statement and proof (d=2, first assertion and zero multiplicity); reduction to ε_N; (2),(3),(4);
Prop 2.1 in full ((5)–(8), truncated power, Taylor and variance bounds, Freedman, conclusion); end-of-§2 weak
convergence (outline); §3 gap geometry, filter, (9), (11), drift, fluctuations, iteration; §4 moving centre,
b_i, (12), localized trace, recurrence, propagation, Hausdorff conclusion; reference [17].
Accepted in outline, not re-derived line by line: Section 3 large-label exclusion (the same mechanism as Prop 2.1);
the numerical values of the disk radii c', c'' in (11); the uniform weak convergence of the diagonal spectral
measures (density of resolvents plus a union bound).
Not reached (not needed): (13), upper edge, multiplicity at one, endpoint-atom paragraph, §5, §6, Thm 7.2,
Cor 7.3, Appendix A.

## Final block
STAGE: INITIAL + PROOF-AUDIT
VERDICT: VERIFIED (d=2 lower edge λ_min(B_S) → b_−(p,q) > 0 and eventually no zero eigenvalue, a.s., for 0 < p < q),
  with the outline-level items in Coverage as residual risk; single auditor, not blind to the use.
WEAKER STATEMENT (λ_min ≥ g > 0 w.p. → 1): VERIFIED. It follows from the a.s. statement. It needs only the
  exclusion half (Hausdorff on [0, b_− − δ]), not the weak-convergence upper bound on λ_min. If the sharp
  value b_− had a gap, the weaker statement would still need the same chain (Props 2.1, 3.1, §4); no shortcut
  was found or verified.
DEPENDENCIES: Tropp [17, Thm 1.1] (scalar Freedman) checked against arXiv:1101.3039; Meckes [13, Thm 5.17]
  unverifiable here and bypassed by a Beta/χ² argument; free-compression formulas [14, 5] verified directly
  (sympy); Schwarz/Denjoy–Wolff uniqueness and Daleckii–Krein first-derivative formula are standard, used as stated.
ERRATA: correctness defects: none found. Presentation: (8) uses Q'_i ≤ W without saying so; (10) typesetting is
  ambiguous (√D0/h vs √(D0/h), both close); Thm 7.1's "Haar concentration" is uncited at that point (the [13]
  citation appears only in §5).
EXPOSURE: b.txt, bl.txt (Blanchi, local copy, §§1–4, §7 statement and proof, references); arXiv:1101.3039 (Tropp).
  Nothing else in the workspace was read.
RESOURCES: two sympy scripts (now in checks/blanchi/), a few CPU-seconds; one web fetch.
