Saved by the coordinator from the auditor's hand-back (process-separated AI auditor, fresh context, not blind). 2026-12-23.

Coordinator's note (2026-12-23): copied from the auditor's hand-back with local paths removed. Section numbers in this report follow the Lean comments of the audited commit, which were off by one: the report's §6.4 is the printed paper's Section 6.5 (Exact tilted certificate) and its §6.5 is Section 6.6 (Design constants). The Lean comments were corrected in commit 9449eaf; no Lean statement changed.

**Verdict: PASS.** I found nothing to fix: no false or unfaithful statement. I checked all 26 declarations: 10 definitions and 16 theorems. Each theorem is true as stated, which I showed with a short proof sketch. Where Lean goes beyond the paper (σ ≥ 0 instead of positive, t real, θ < 1, any F with the interpolation properties, any A), the theorem is stronger and still true.

**Method.** I ran no Lean build, as instructed, and did not use Python because every check was short enough to do by hand. Paper sources read: `sections/threshold.tex` lines 1–52, `sections/dimension.tex` lines 1–31 and 186–258, and the opening of `sections/geometry.tex`. I checked the printed numbering with pdftotext: 5.1, 5.3 and 6.8–6.10 match the labels. There is no local Mathlib, so I fetched Mathlib master's `Mathlib/Analysis/InnerProductSpace/SingularValues.lean` from GitHub to check the `singularValues` convention. The scratch copy was not kept. The pinned Mathlib may differ slightly; whether the statements compile is for CI to confirm.

## 1. Definitions (`lean/MCThreshold/MatDefs.lean`)
- **frobInner** = tr(AᵀB) = Σ A_ij B_ij, the paper's pairing. Correct.
- **frobNorm** = √(Σ A_ij²). Correct.
- **opNorm**: the norm of the continuous linear map `toEuclideanLin A` between Euclidean spaces. That is the ℓ²→ℓ² operator norm, and it matches the shape of `Matrix.l2_opNorm_def`. Correct.
- **nucNorm** = Σ_i √(eigenvalue_i of AᴴA), over all `card n` eigenvalues, zeros included. Over ℝ, Aᴴ = Aᵀ. The eigenvalues are ≥ 0, so `Real.sqrt` causes no clipping. This is the sum of singular values. Mathlib's `singularValues` is √ of the eigenvalues of T†T on the domain, as an ℕ →₀ ℝ that is 0 from index finrank on. So `nucNorm_eq_sum_singularValues` is consistent. Correct.
- **lowRank** = U diag(σ) Vᵀ (the paper's X), **polarFactor** = UVᵀ (S), **normalProj** = (1−UUᵀ)H(1−VVᵀ) (B, the tensor product of the two complement projections). Correct. B is idempotent and self-adjoint for the trace pairing only under hU and hV, and every theorem that needs this assumes both.
- **tiltObj** = ‖Y‖_* − ⟨A,Y⟩. Correct.
- **SupportedOn E H** means H vanishes off E. "P_Ω Y = P_Ω X" is therefore `SupportedOn E (Y − X)` with E the erasures. Correct.
- **tiltRepair** = −Σ_{p∈I} ((t_p−θ) r_p/(1−θ)) F_p, matching the paper's Δ. At θ = 1, Lean's x/0 = 0 gives Δ = 0. This is harmless: `tiltRepair_cancel` and `tilted_recovery` assume θ < 1, and `normalProj_tiltRepair` holds for every θ.
- **Empty types.** With K empty, UᵀU = 1 holds trivially, S = 0, B = id and X = 0. All statements still hold; for example the subgradient inequality becomes ‖H‖_* ≥ ‖H‖_*. If N is empty, everything is trivial. If card K > card N, hU cannot hold, so the statements are vacuous rather than false.

## 2. Per-theorem table
| ID | Paper sentence | Relation | True? | Notes |
|---|---|---|---|---|
| nucNorm_eq_sum_singularValues | defines ‖·‖_* (geometry) | EQUAL | yes | Bridge to Mathlib |
| frobInner_le_opNorm_mul_nucNorm | 5.1 proof: ‖Y‖_* = max_{‖W‖≤1}⟨W,Y⟩, the ≥ direction | EQUAL (one direction) | yes | Holds for rectangular matrices |
| exists_norming | 5.1 proof: a maximizing contraction exists | STRONGER (adds kernel and left-factor properties) | yes | Take W = U_r V_rᵀ from the compact SVD (W = 0 when Y = 0). If PY = Y then PU_r = U_r, because Σ_r is invertible |
| frobNorm_le_nucNorm | 6.10 proof: ‖BH‖_* ≥ ‖BH‖_F | EQUAL | yes | |
| nucNorm_lowRank | ‖X‖_* = tr Σ | STRONGER (σ ≥ 0) | yes | |
| opNorm_polarFactor_add_le | 5.1: S + D_1 is made of contractions | EQUAL | yes | Split x into its parts in range V and its complement; the two images are orthogonal |
| nucNorm_subgradient | 5.1, as used in 5.3 and 6.10: increase ≥ ⟨S,H⟩ + ‖BH‖_* | WEAKER than 5.1, as the stated scope intends (inequality half only) | yes, including σ with zeros | Use W = S + W', where W' is a norming matrix for BH in the normal space. Then ⟨S,X⟩ = Σσ, ⟨W',X⟩ = 0 and ⟨W',H⟩ = ‖BH‖_* |
| exists_interpolants | §6.4: F_i = BR₀ᵀG⁻¹e_i is normal with (F_i)_l = δ_il | WEAKER (existence only, no formula or norm bound) | yes | The quadratic-form gap is equivalent to λ_min(R₀BR₀ᵀ) ≥ g, because xᵀGx = ⟨R₀ᵀx, BR₀ᵀx⟩. It is genuinely needed: if G is singular, F cannot exist |
| normalProj_tiltRepair | "BΔ = Δ" | EQUAL | yes | Linearity; needs neither hU nor θ ≠ 1 |
| tiltRepair_cancel | "S−A+Δ vanishes on the retained set" | STRONGER (t real, θ < 1) | yes | At a retained q: Δ_q = −(1−θ)r_q/(1−θ) = −r_q = −(S−A)_q. Only r on I matters, so hr is the same as r = M₀(S−A) |
| tiltObj_growth | 6.10 proof chain with ‖Δ‖ ≤ δ | STRONGER (general δ ≤ 1, any normal Δ) | yes | δ ≥ ‖Δ‖ ≥ 0 makes 1−δ ≥ 0. ‖BH‖_F² = ⟨H,BH⟩ uses hU and hV |
| tiltObj_growth_half | 6.10 growth, (√g/2)‖H‖_F | EQUAL | yes | |
| tiltObj_unique | 6.10 uniqueness | EQUAL | yes | Take H = Y−X: growth ≤ 0 forces ‖H‖_F = 0 |
| nucNorm_unique | Lemma 5.3 | EQUAL (hypotheses equivalent) | yes | Paper: C_n ≤ c iff 0 ∈ M(S+D_c). So C_n < 1 iff some normal Z with ‖Z‖ < 1 has S+Z = 0 on the erasures, which is Lean's hZB/hZ/hcert, whether C_n is a min or an inf. The gap is again equivalent to λ_min(RBRᵀ) ≥ g > 0 |
| tilted_recovery | Lemma 6.10 with the §6.4 certificate | STRONGER (any F meeting hFB/hF; any A, θ < 1, real t; σ ≥ 0) | yes | See below |
| tilted_recovery_nonvacuous | — | — | yes | See §3 |

**tilted_recovery is Lemma 6.10 with the certificate, and its only probabilistic inputs are the three named ones:**
- `hgap` on I is the event of Lemma 6.8.
- `hΔ`, ‖tiltRepair‖ ≤ 1/2, is the event of Lemma 6.9.
- `hE`, E ⊆ {q ∈ I : t_q = 1}, is the nested-sample coupling.

Every other hypothesis is deterministic:
- hU, hV, hσ describe the model.
- hr is r = M₀(S−A).
- θ < 1 and g > 0 are design constants.
- hFB and hF are the interpolation properties, which `exists_interpolants` supplies.

Taking F as a hypothesis is the right form. hΔ is about one particular F, and the paper's F satisfies hFB and hF, so the theorem applies to it. The conclusions match the paper: growth for every H vanishing on the observations, and uniqueness under P_Ω Y = P_Ω X.

**Degenerate sizes.** With I = E = ∅, H = 0 and Y = X, so both conclusions hold. With K = ∅ or σ containing zeros, the statements are still true by the proofs sketched above.

## 3. Non-vacuity
I checked the instance by hand. N = Fin 2, K = Fin 1, U = V = e₀, A = S = e₀e₀ᵀ, I = E = {(1,1)}, t ≡ 1, θ = 0, r = 0, g = 1, F ≡ e₁e₁ᵀ.
- **hU / hV:** e₀ᵀe₀ = 1.
- **hr:** r = 0 and S − A = 0.
- **hgap:** B H = e₁e₁ᵀ H e₁e₁ᵀ. For H = h e₁e₁ᵀ this gives ⟨H,BH⟩ = h² = ‖H‖_F².
- **hFB:** B F = F.
- **hF:** F(1,1) = 1, and p = q = (1,1).
- **hΔ:** Δ = −1·0/1·F = 0, so ‖Δ‖ = 0 ≤ 1/2.
- **hE:** holds.
- **Not in the conjunction but trivially true:** hσ (σ is not bound in the `let`s; the docstring says σ = 1), hθ (0 < 1), hg (0 < 1), and hV (identical to hU since V = U).

The conclusion also holds in this instance: the increase is |h| ≥ |h|/2. The same instance, with Z = 0 or δ = 0, satisfies the hypotheses of `nucNorm_unique`, `tiltObj_unique`, `exists_interpolants` and `tiltRepair_cancel` together, since S(1,1) = 0. Hypotheses of the NucNorm and Subgradient theorems are trivially satisfiable.

## Must-fix
None.

## Cosmetic
1. `tilted_recovery_nonvacuous` leaves out hσ, hθ, hg and hV, and does not bind σ. All are trivial, but list them, or bind σ, so the theorem literally covers every hypothesis.
2. The witness has r = 0 and Δ = 0, so the repair term is never exercised. An instance with r ≠ 0, θ ∈ (0,1) and a mixed t would show more, though it is not required.
3. Status prose should say the gap is stated as the Frobenius quadratic form, not as λ_min(RBRᵀ). They are equivalent (a one-line argument that is not formalized). For empty I or E the Lean hypothesis is vacuously true, while the paper's eigenvalue is undefined.
4. Lemma 5.3's C_n is not defined in Lean, and the hypothesis is the existential form. Say so in the status table.
5. Note the deliberate generalizations so nobody reads them as mismatches: σ ≥ 0, t ∈ ℝ, θ < 1, any F, any A, and r constrained only on I.

## 4. Paper claims with no Lean statement
- **Lemma 5.1:** the equality "subdifferential = S + D₁" (both inclusions) and the equality of the directional derivative. Lean has only the global lower bound. The upper bound is used only by Lemma 5.2 (failure below threshold), so it does not matter for the recovery results here. The Lean status row for 5.1 should read "partial (inequality half)".
- **Lemma 5.3:** the deterministic content is fully covered. What is missing is the equivalence of the C_n and eigenvalue phrasings with the Lean phrasing, and the claim that some Z₀ attains C_n, which Lean's form does not need. Minor.
- **§6.4:**
  - Lemma 6.8 is probabilistic and enters as a hypothesis.
  - The explicit F_i = BR₀ᵀG⁻¹e_i and its deterministic bounds are not stated: LᵀL = G⁻¹, ‖L‖² ≤ 1/g, 0 ≤ F_iF_iᵀ ≤ g⁻¹I, and ΣF_iF_iᵀ ≤ (n/g)I. These feed only Lemma 6.9, which is a hypothesis, so they do not affect the soundness of `tilted_recovery`. But they are deterministic §6.4 content, so prose must not say "all deterministic content of §6.4 is formalized". **This is the one omission that matters for how the Lean work is described.**
  - The repair estimates on r (max|r_i| = o_P(1), the variance bound) and Lemma 6.9 are probabilistic and enter as the hypothesis hΔ.
  - The nested-sample drawing, the overflow probability and "extra observations only shrink the feasible set" appear only as the hypothesis hE. That is acceptable.
- **Lemma 6.10:** fully covered (growth and uniqueness), including the intermediate step (1−‖Δ‖)‖BH‖_*, generalized to δ.

**Coverage:** 26/26 declarations checked (10 definitions, 16 theorems).

VERDICT: PASS