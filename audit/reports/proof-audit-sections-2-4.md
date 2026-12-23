# Proof audit (Stage 2, adversarial): matrix-completion-phase-transition, items A–E

Numbering follows build/main.pdf: Prop 2.1, Lemma 2.2 (index rules), Remark 2.3 (uniform subsets), Lemma 2.4 (no triple marks), Lemma 2.6 (orthonormality), 2.7 (multiplication), 2.8 (Gaussian calculus), 2.9 (coupling), §2.7 (clipping), Remark 2.10; Prop 4.1 (thinning), Lemmas 4.2–4.5.

## Headline
I found no step that fails. I rebuilt each item before reading the paper's proof, and each one holds. Your suspicion does not show up in the steps I checked. For (i), the mask and a Haar projection agree on everything the threshold proof computes. For (ii), the order of quantifiers in the thinning is correct. Three items need wording fixes only (see Errata). This is not a blind exam: I saw the brief, including your hypothesis.

## 1. Per-claim table

| ID | claim | outcome | evidence | must-fix? |
|---|---|---|---|---|
| L2.2 r2, paths.tex l.74 | identification-only sums on one cycle factor into normalized traces | CONFIRMED | An innermost loop with free interior gives a matrix O Ã Oᵀ with Ã deterministic, because interior frame products collapse. Its diagonal is uniformly within O(√(log n/n)) of tr Ã, since Ūᵀe_x is a uniform unit vector. The nesting is diag(·) inside products of bounded matrices. diag is an operator-norm contraction, so replacing diag(Y) by tr(Y)·I costs at most ‖diag Y − tr Y‖ times a product of norms. | no |
| L2.2 r2, l.76 | passage to exact partitions by Möbius subtraction | CONFIRMED | Take π' ≥ π noncrossing with base class {x₁, x_m}. A non-base class meeting both arcs would interlace the base class, so π' is a disjoint union of classes in C₁, classes in C₂ and the enlarged base. Conversely, a glued pair is noncrossing on the full cycle, because a C₁-class crosses the base exactly when it crosses base∩C₁ on the cut cycle. So the bijection holds. Coarsenings that cross or join cycles are o(1) by rule 1. Downward induction on the lattice then gives S_exact(π) ≈ S_exact(π₁)·S_exact(π₂). | no |
| L2.2 r2 | factorization over separate cycles | CONFIRMED | Each cycle's constrained sum converges in every L^p, and coarsenings that join cycles are o(1). The Möbius function of the product lattice factors. | no |
| L2.2 r3 + Rem 2.3 | Bernoulli weights 0/1; hypergeometric differs by o(1) | CONFIRMED | With p_n standardization, E ξ_c = 0 exactly, and t singleton cells give weight O(N^{-t/2}) or smaller. Frame sums are O(1) and the number of partitions is fixed. | no |
| L2.4 | no cell carries ≥3 marks at leading order | CONFIRMED (given rule 1) | Each mark's arc lies on its own simple path, so it spans exactly one A–B' gap. A and B' are contiguous runs, so there are exactly two such gaps. | no |
| L2.6 (anchor argument) | simple-path realizations of basis strings are asymptotically orthonormal | CONFIRMED | Every vertex of a basis-string path is an endpoint or a mark endpoint, because two deterministic edges can meet only at a mark boundary. Marks pair across the two paths and preserve order, since reversed order would cross. So the vertex sequences are in order-preserving bijection, and distinctness rules out extra coincidences. The typed algebra has exactly one nonidentity basis edge per (type, type) pair: P°, Q°, S/√a, Sᵀ/√a. So the strings coincide, and the leading partition is unique with value Π tr(DᵀD)·Π Eξ² → 1. | no |
| L2.6 second part (two-edge gap) | gap D D' can be replaced by the nonidentity part of DD' | CONFIRMED in outline | Checked P°P° = c₀I + c₁P° and SSᵀ/a = I − (√(a(1−a))/a)P°, which shows closure of the six-element typed algebra. Removing the diagonal kills the scalar part. Middle-label restrictions cost diag(P°) = O(n^{-1/2}) in sup norm. I did not redo the full squared-difference expansion. | no |
| L2.8 | Gaussian words → vacuum coefficient of the Fock action | CONFIRMED | Real Wick: an opposite orientation splits off tr A·tr B, and the same orientation gives n^{-1} tr(AᵀB). The model is the standard creation/annihilation representation with variance map tr(·)·I, so the generators are free circular over scalars. The coordinate return Σ_c y_ac² A_cc → tr A uses the concentration of diag A. Its simple-path diagonal is zero, which matches vacuum coefficient 0. | no |
| L2.9 | coupling of a Haar projection with fresh Gaussian letters | CONFIRMED | Given an exposed invariant space W, M on W⊥ is uniform of the remaining rank. For e ⊥ W, Me = te + √(t(1−t))f with f uniform on (W+e)⊥ and independent of t. ŷ := Π_{W+e}(g_aux) + λf with λ ~ χ_{N−dim} is standard Gaussian and independent of the past and of the frames, as Lemma 2.8 requires. Reuse of M is consistent: its action on W is known exactly, and new inputs are asymptotically ⊥ W by the orthonormality of distinct strings. | no |
| §2.7 + Prop 2.1 proof | clipping passes to the limit through odd polynomials | CONFIRMED | Limit laws are compactly supported (Gaussian sphere nets), and moment convergence holds in probability (variance via rule 1). That gives uniform integrability of the tails. Clipping is a metric projection and M is a projection, so both are 1-Lipschitz in \|·\|₂. Approximants are planned first, so the coupling list is finite. | no |
| Prop 2.1, "either side" | right multiplication by the deterministic algebra | IMPRECISE | Lemma 2.7 states and proves only left multiplication. Right multiplication follows by transposition (transpose reverses strings and commutes with the typed M action), but the paper never says so. | yes (one sentence) |
| Rem 2.10 | polynomial iterations with a reused mask | IMPRECISE, not load-bearing for Thm 1 | Lemma 3.8 gets its polynomial computations from Lemma 4.2 operator bounds plus Lemma 3.6. It does not use this remark. | optional |
| L4.2 | odd outputs bounded uniformly over frames and binary masks | CONFIRMED | The truncated computation is uniformly Frobenius-Lipschitz in O, since S is a linear isometry of O and A ↦ A(AᵀA)^j is Lipschitz on operator balls. Each component has mean 0: oddness plus flipping an unused row maps SO(k) to SO⁻(k) and fixes each monomial of degree < k. Concentration on SO(k), 9ⁿ×9ⁿ nets and a union over n² cells give (3). | no |
| L4.3 | Var f = O(1/h) for a bounded symmetric polynomial of fixed degree | CONFIRMED | β_a(ε) = F_j(e_a, ε², …, ε^j) satisfies E Σ_a\|β_a\| ≤ C, using polarization and the cube bound. Its L² norm is √((j−1)!)/j · s_a, where s_a is the slice norm. Bonami gives L¹ ≥ 3^{-(j−1)} L². Orbit invariance gives s_a ≤ C/h, so Σ s_a² ≤ C/h, which is at least Var f. This is a valid symmetric case of an Aaronson–Ambainis-type bound. | no |
| L4.4 | max_{i∈I} n E_O r_i² ≤ η²/p₀ + o_P(1) | CONFIRMED | Gradient bound: \|∂_h w_i\| ≤ 2n√(E r_i²·E(∂_h r_i)²) = O(1). Component means coincide (flip a complementary column). The orbits of the stabilizer of cell (a,b) have sizes n−1, n−1 and (n−1)². The 8th-moment union over n² cells gives O(n^{-2}). The identity nE(r_i² \| i∈I) = E\|r\|₂²/p₀ holds. | no |
| L4.5 | ‖W − E_O W‖ → 0 | CONFIRMED | Σ_u H_u² ≤ 4‖J‖² Σ r_i² D_i² ≤ (4/g)‖J‖² W. E K² = O(n²·(log n/n)²). Σ_u‖NH_u + H_uN‖_F² ≤ 4K Tr N². Solving y ≤ A + B√y with A = O(log²n/n) and B = O(log n/√n) gives y = O(log²n/n). The full-group Poincaré inequality holds because component means are equal. | no |
| repair.tex l.93–96 | ‖L‖² ≤ 1/g, Σ D_i ≤ (n/g)I, ‖E_O W‖ ≤ η²/(p₀g) | CONFIRMED | LᵀL = G⁻¹GG⁻¹ = G⁻¹, and the partial-trace bound gives the sum bound. | no |
| repair.tex l.127–131 | symmetrization constant √(π/2)/(1−θ) | CONFIRMED | Jensen with an independent copy of τ, then (τ−τ') equals ε\|τ−τ'\| in law, then Kahane contraction, then E\|γ\| = √(2/π). | no |
| repair.tex l.133–137 | BBvH Cor 2.2 + Lemma 2.5, with parameters | CONFIRMED against the source | Checked in a local copy of arXiv:2108.06312v2. Cor 2.2: "For the model (2.1) with A₀,…,A_n ∈ M_d(C) … E‖X‖ ≤ ‖X_free‖ + C ṽ(X)(log d)^{3/4}", with ṽ² = vσ. It covers non-self-adjoint matrices, real g_i, d = n. Lemma 2.5: ‖X_free‖ ≤ ‖A₀‖ + ‖ΣA*A‖^{1/2} + ‖ΣAA*‖^{1/2} ≤ 2σ when A₀ = 0. Here v(X)² = sup Σ_i r_i²⟨F_i, M⟩² ≤ max r_i²‖L‖², and σ² is the larger of the two norms in L4.5. So the error is O((log n/n)^{1/4}(log n)^{3/4}) → 0. | no |
| Prop 4.1 proof | order of quantifiers | CONFIRMED | Fixed first: c' (Lemma 3.9), then p₀, g (Blanchi on the initial mask), then θ and ε. For each fixed η, Lemma 3.8 picks the computation (depth j(η), polynomial degrees). Then n → ∞, giving limsup P(no certificate) ≤ 2√(π/2)η/((1−θ)ε√(p₀g)). The event depends only on the final Bernoulli(θp₀) mask, so η → 0 last. Nothing is chosen after n or after seeing τ: τ is drawn last, and Δ is allowed to depend on it. | no |
| paths.tex l.64 | elementary proof that pair indicators span the O(n) invariants | CONFIRMED | Rotating label 1 by 45° toward an unused u expands over subsets C of its 2h slots. C = ∅ and C = all give the same pattern, so their coefficient is 2·2^{-h}. Odd \|C\| vanishes by sign flips, and the other even C give strictly more labels. Since 1 − 2^{1−h} ≥ 1/2, induct downward to exact pair patterns, where T' = 0. This needs n ≥ r (an unused coordinate, and exact pair patterns must exist). The paper leaves that implicit. | state n ≥ r (minor) |
| paths.tex l.64 | "Haar integral = orthogonal projection onto invariants" | UNCITED, true | Collins–Śniady Prop 3.2 + Thm 3.1 (below). | add citation |

## 2. Coverage
- **A:** 8 load-bearing steps (rule-2 diagonal step, tree recursion, multi-cycle factorization, Möbius passage, coarsening bijection, Bernoulli weights, hypergeometric weights, Lemma 2.4). All 8 checked.
- **B:** 8 steps. 7 checked in full; the two-edge-gap squared-difference expansion only in outline.
- **C:** Lemma 2.8 (4 steps), Lemma 2.9 (5), §2.7 and the Prop 2.1 proof (4). All checked. Not redone: Lemma 2.7's return classification (verified elsewhere; I only did magnitude spot checks).
- **D:** Lemma 4.2 (5 steps), derivative paragraph, frame concentration, Lemma 4.3, moment upgrade, Lemma 4.4, variance-matrix bounds, Lemma 4.5, symmetrization, BBvH parameters, quantifiers. 15/15 checked.
  - Not checked against source: Meckes Thms 5.16/5.17. Their numbering and constants affect only the C/n Poincaré constant.
  - Not audited (outside scope): Blanchi Thm 7.1. Its hypotheses as restated in Lemma 3.7 do match the use: d = 2, m_j = n, k_j/n → 1−a, p' < q, interlacing.
- **E:** proof complete; citation verified from source (arXiv v1).
- **Not reached:** rule 1 (excluded by the brief), Lemma 3.4 (Gordon step), Sections 5–6 beyond tracing Theorem 1's use of Lemmas 5.2–5.3 (both checked and fine).

## 3. Transcription (working notes in audit/inputs → .tex)
No mathematical content lost for paths.md → paths.tex or repair.md → repair.tex.
- The notes' sketch of rule 1 ("every switch splits a loop into contiguous pieces") became an Euler-characteristic argument in the .tex.
- The .tex adds Remark 2.3, Lemma 2.4 and the constant c in Lemma 2.7's return term.
- repair.md cited ../checks.md for the Poincaré inequality on the full group. The .tex replaces that with Meckes Thm 5.16 plus the equal-means argument, which I checked.
- Otherwise only renamings: V→W, A→N, X_i→F_i, T_i→τ_i.

## 4. Your suspicion, tested directly
**(i) Mask versus Haar projection.**
- *Fourth moment:* the standardized mask and the standardized Haar projection satisfy the same exact identity ξ² = 1 + κξ, so φ(ξ⁴) = 1 + κ² = E ξ⁴ in both models. The paper uses only this identity (paths.tex l.51, l.128).
- *Cells with ≥3 marks:* Lemma 2.4, verified.
- *Repeated cells / diagonal-type edges:* B_cc = P_ii Q_jj → q uniformly. I computed the first nontrivial reuse, M B M S, by hand. The coefficient of S/√a is q in both models: the coordinate model gets it from Σ_c ξ_c² B_cc S_c, the Haar model from ⟨y, By⟩ = q. Correlations between S_ij² and B_cc are O(1/n).
- *Same-row entries:* entries of B = P⊗Q sharing a row or column are of size n^{-1/2}, against the generic 1/n. I checked that crossing (4-cycle) cell contributions still vanish (O(1/n)).
- *Hypergeometric singletons:* O(N^{-1}).

I found no fixed computation where the two models differ.

**(ii) Thinning.** The depth j(η) grows only as η → 0, and that limit is taken after n → ∞. The main-term constant is free of η and n, and the BBvH error goes to 0 for each fixed computation. No failure.

**Tanner–Wei (my inference, not proved).** The proof gives no rate. Its error terms decay slowly, e.g. the n^{-1/2} diagonal fluctuations and the (log n)·n^{-1/4} BBvH error, and these are not small at n = 80. So a finite-size gap is consistent with Theorem 1, but nothing here measures it.

## 5. Errata
Defects (wording only):
1. Prop 2.1 / Lemma 2.7: add that right multiplication follows by transposition.
2. paths.tex l.64: state n ≥ r, and cite Collins–Śniady for "integral = orthogonal projection onto invariants". Their Lemma 3.5 and Thm 3.13 also give the Gram matrix and the O(n^{-r-dist}) bound directly.
3. Rule 3 wording, "any cell occurring once kills the term": this is exact only for Bernoulli; for a uniform subset it is O(1/N) (already covered by Remark 2.3).

Optional: give the Poincaré constant convention for Meckes Thm 5.16, and check that it matches the author's copy.

## 6. Citation (item E)
B. Collins and P. Śniady, Integration with respect to the Haar measure on unitary, orthogonal and symplectic group, *Comm. Math. Phys.* **264** (2006), no. 3, 773–795, doi:10.1007/s00220-006-1554-3; arXiv:math-ph/0402073.
- The journal reference and DOI come from the arXiv abs page. I did not see the published version, so its page and theorem numbers are unconfirmed.
- In arXiv v1:
  - Theorem 3.1 (p. 9): "The commutant of ρⁿ_{O(d)}(O(d)) is equal to ρ_B C[P₂ₙ]".
  - Proposition 3.2 (p. 9): for E(A) = ∫ O^{⊗n} A (Oᵗ)^{⊗n} dO, "E is an orthogonal projection onto ρ_B C[P₂ₙ]".
  - Corollary 3.4, eq. (21), p. 10: entrywise Weingarten formula with δ_{p}(i).
  - eq. (22), p. 11: odd moments vanish.
  - Lemma 3.5, eq. (23), p. 11: Gram matrix Tr ρ_B(p₁)ρ_B(p₂)ᵗ = d^{n−l(p₁,p₂)}.
  - Theorem 3.13, eq. (31), p. 16: Wg = d^{−n−l} Moeb + O(d^{−n−l−1}).
- Dictionary: End((C^d)^{⊗n}) ≅ (C^d)^{⊗2n}, conjugation = O^{⊗2n}, ρ_B(p) = the pair-indicator tensor δ_p, their n = the paper's r, l = |p₁p₂|/2 = the paper's switch distance.

```
STAGE: PROOF-AUDIT
VERDICT: A VERIFIED (given rule 1) | B VERIFIED (2nd assertion in outline) | C VERIFIED (right-multiplication sentence missing) | D VERIFIED (Meckes constants unverified; Blanchi external) | E VERIFIED + citation located | OVERALL: VERIFIED for items A–E; no GAP or REFUTED finding
CLAIM: Lemma 2.2 rules 2–3, Remark 2.3, Lemma 2.4, Lemma 2.6, Lemmas 2.8–2.9, §2.7, Prop 2.1 proof, Remark 2.10 (scope only); Prop 4.1 and Lemmas 4.2–4.5 incl. BBvH hypotheses and quantifier order; paths.tex l.64 elementary proof; Collins–Śniady citation
EVIDENCE: table above
COVERAGE: A 8/8, B 7/8 + 1 outline, C 13/13 (Lemma 2.7 not redone), D 15/15, E complete
DEPENDENCIES: discharged — BBvH Cor 2.2 / Lemma 2.5 (source checked), Collins–Śniady Prop 3.2 / Thm 3.1 (source checked). Remaining — rule 1 and Lemma 2.7 (verified elsewhere, not by me), Blanchi Thm 7.1, Meckes Thms 5.16/5.17 numbering and constants, Lemma 3.4 Gordon step, published-version page numbers for Collins–Śniady
ERRATA: three wording defects (section 5); no mathematical defect found
EXPOSURE: paper/main.tex, the section files {paths,repair,threshold,geometry}.tex, build/main.pdf (via pdftotext), the working notes {paths,repair}.md (read after reconstruction), local BBvH txt, arXiv math-ph/0402073 PDF + abs page. Not read: dimension.tex, forbidden files, the earlier examination reports
RESOURCES: no Python run, 0 CPU-min of computation; two arXiv fetches; one session
```
