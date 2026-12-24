Saved by the coordinator from the auditor's hand-back (process-separated AI auditor, fresh context, not blind). 2026-12-23.

Coordinator's note (2026-12-23): copied from the auditor's hand-back with local paths removed. Section numbers in this report follow the Lean comments of the audited commit, which were off by one: the report's §6.4 is the printed paper's Section 6.5 (Exact tilted certificate) and its §6.5 is Section 6.6 (Design constants). The Lean comments were corrected in commit 9449eaf; no Lean statement changed.

## Cold statement-fidelity audit: Lean Section 6 scalar statements against dimension.tex

Nothing was written to disk except a scratch script, `check_dim.py` (not kept), which runs exact sympy 1.14 checks in an isolated Python environment. I made no repository edits, ran no git and did no Lean build. I read only `Basic.lean`, `Defs.lean`, `Moments.lean`, `Filter.lean`, `Scalar.lean` and `Pilot.lean`, and nothing else in the Lean worktree.

**Overall: every statement is true and faithful, with no must-fix items.**

### 1. Definitions (`Defs.lean`, 11 defs)

| def | Paper | Match | Edge cases |
|---|---|---|---|
| `mom` | Lemma 6.1, M₀…M₅ as displayed | EQUAL, coefficient by coefficient | It returns 0 for j > 5. That is harmless: every use (`lCoef`, `DCoef`, the recurrence sums) needs indices ≤ 5. In the recurrence, i ∈ range j means i ≤ j−1, so the ℕ subtraction `j - 1 - i` is exact once j ≥ 1. |
| `mPar` | m = a + v | EQUAL | — |
| `lCoef` | l = M₃ − 2M₂ + M₁ | EQUAL | — |
| `DCoef` | D = M₅ − 4M₄ + 6M₃ − 4M₂ + M₁ − l²/m | EQUAL | When m = 0, Lean's /0 = 0 applies. It never matters, because m > 0 on the admissible range and the identity theorems assume m ≠ 0. |
| `CCoef` | C = a(c² + 4(2a−1)v)/m, c = 1−a (§6.1) | EQUAL | Same remark about /m. |
| `rho` | ρ = v/m + vC²/D | EQUAL | D = 0 would give 0, but `DCoef_pos` rules that out on the range. |
| `QPoly` | Q in the proof of Lemma 6.2 | EQUAL, term by term | — |
| `vMax` | c²/(2−a) | EQUAL | 2−a > 0 because a < 1. |
| `omegaSq` | ω² = (1−β)/β | EQUAL | β > a(2−a) ≥ 3/4 > 0 in every use. |
| `vSeq` | v₀ = ω²a and v_{i+1} = ω²v_i(1/ρ_i − 1) (§6.1, eq. at line 28) | EQUAL | 1/ρ with ρ = 0 can't arise, since ρ > 0 is proved on the range. |
| `betaDesign` | β = (b + a(2−a))/2 (§6.5) | EQUAL | — |

### 2. Per-theorem table

The sympy check is exact for every identity and every univariate sign claim. Sign claims were checked by exact root counting on [1/2, 1]; no numerical sweeps were run.

| ID | Paper sentence | Rel. | True? | Notes |
|---|---|---|---|---|
| `mom_zero` | L6.1: "M_j(0)=a for j>0" | EQUAL (for j ≤ 5) | yes | All 5 cases pass in sympy. |
| `mom_hasDerivAt` | L6.1: dM_j/dv = j Σ_{i<j} M_i M_{j−1−i} | EQUAL (1 ≤ j ≤ 5, every real v) | yes | All 5 recurrences pass in sympy. The j = 0 case (empty sum, M₀ ≡ 1) is not stated; it is trivial. |
| `mom_unique` | L6.1: "Consequently M₁…M₅ = [display]" | EQUAL | yes | Proof is induction on j: f_j′ depends only on f_i with i < j, plus the mean value theorem. The hypotheses are met by f = `mom`. Its derivative hypothesis covers all v ∈ ℝ, while the paper has v ≥ 0. That slightly weakens uniqueness, but it is harmless for the "consequently" step (cosmetic). |
| `CCoef_eq_moment_form` | L6.2: C = 2M₂ + M₁² − 4M₁ + 1 − l/m "agrees with closed form" | EQUAL | yes | `hm : a+v ≠ 0` is necessary. At a = 1/3, v = −1/3 the Lean LHS is 0 but the RHS is 11/9. |
| `key_identity` | Proof of L6.2: aD − mvC² = avQ | EQUAL | yes | `hm` is needed because of the /m inside D and C. |
| `QPoly_pos` | Proof of L6.2: Q > 0 on 0 < v ≤ c²/(2−a) | EQUAL | yes | Checked: the linear part at v = vMax equals ac²(2a−1)(9−4a)/(2−a). Also 50a²−4a+4 has discriminant −784, and 85a − 16 > 0. |
| `DCoef_pos` | L6.2: "For 1/2≤a<1 and 0<v≤c²/(2−a) we have D>0" | EQUAL | yes | — |
| `rho_pos_lt_one` | L6.2: "0<ρ<1" | EQUAL | yes | Checked 1−ρ = (aD − mvC²)/(mD). The proof's ρ ≥ v/m is not stated (see coverage). |
| `rho_gt` | L6.4: "For 1/2≤a<1 and 0<v≤c²/(2−a), ρ>c²" | EQUAL | yes | Checked all of the following:<br>• the D_j coefficients and that mD/v has degree 5;<br>• the bracket identity and (ρ−c²)·m²D/(va) = LHS;<br>• 16(B+8A)/a equals the stated z-quintic, which has no root in [0,1] (values 5 and 320 at the ends);<br>• 0 ≤ A ≤ 31/96, G ≥ 2, H ≥ 32 and I > 0 on [1/2,1] (no roots of G−2, H−32 or I; A's only root is at a = 1);<br>• vMax(1/2) = 1/6 and vMax is decreasing;<br>• the final case split (6v²/(8v−1) is decreasing on (1/8, 1/6] and equals 1/2 at 1/6).<br>The proof is sound. |
| `vSeq_zero_lt` | L6.5: "0<v₀<c²/(2−a)"; proof: "equivalent to β>a(2−a)" | EQUAL | yes | vMax − v₀ = (β − a(2−a))/(β(2−a)). The hypothesis β < 1 replaces the paper's β < b; it is weaker since b ≤ 1, so the theorem is slightly stronger. `ha : 1/2 ≤ a` is superfluous here (a > 0 suffices); cosmetic. |
| `multiplier_lt_one` | L6.5: "ω²(c⁻²−1)<1" | EQUAL (and adds > 0) | yes | 1 − mult = (β − a(2−a))/(βc²). `ha` is superfluous here too; cosmetic. |
| `vSeq_bounds` | L6.5: "0<v_i≤v₀ for all i, and v_{i+1}≤ω²(c⁻²−1)v_i" | EQUAL | yes | Proof is induction using `rho_gt` and `rho_pos_lt_one`. |
| `sqErr_lt` | L6.5: "…equals v_i(1/ρ_i−1) < v_i(c⁻²−1)" | EQUAL (scalar part) | yes | The "equals" is limiting algebra, out of scope. |
| `termination` | §6.5: β = (b+a(2−a))/2; output the first i with v_i[(1−a)⁻²−1] < η²/16; "this suffices because ρ_i>(1−a)²"; "multiplier bound proves finite termination". Also L6.5: "for any fixed accuracy…finite pilot length" | STRONGER (any ε > 0 instead of η²/16) | yes | (1−a)⁻² = 1/(1−a)². Existence of some i is equivalent to existence of a first one (well-ordering), and `sqErr_lt` holds at every i. The hypotheses a(2−a) < b ≤ 1 match the paper's standing "b > a(2−a)" plus b being a fraction (main.tex uses b ∈ (0,1); Lean also allows b = 1, which is fine). They give a(2−a) < β < 1: β − a(2−a) = (b − a(2−a))/2 and 1 − β = (2 − b − a(2−a))/2 > 0. `b ≤ 1` is not superfluous: without it β ≥ 1 and ω² ≤ 0. |
| `nonvacuous` | — | — | yes | 1/8 ≤ vMax(1/2) = 1/6, and 3/4 < 1. |
| `setup_check` (`Basic.lean`) | — | — | yes | Already proved (`norm_num`). |

### 3. Termination against §6.5

It matches. The pilot rate is `betaDesign`, the stopping quantity is `vSeq·(1/(1−a)² − 1) < ε`, and the second conjunct is the paper's "flat limiting squared error below the tolerance". The tolerance is general rather than η²/16, which is the acceptance criterion "every positive tolerance". The hypotheses a ∈ [1/2,1) and a(2−a) < b ≤ 1 agree with Theorem 1 ("Fix 1/2≤a<1 and b>a(2−a)") and §6's opening paragraph.

### 4. Non-vacuity

All hypotheses can be met at once with a = 1/2, v = 1/8, b = 1, β = `betaDesign`(1/2, 1) = 7/8 ∈ (3/4, 1), ε = 1 and j = 1. Also m = 5/8 ≠ 0, and f = `mom` satisfies the hypotheses of `mom_unique`. No hypothesis makes a statement vacuous.

### Must-fix

None. Every pinned statement is true (all identities and sign claims checked exactly) and is a faithful rendering of the paper's scalar claim.

### Cosmetic / optional

1. `nonvacuous` does not witness the β hypotheses of the Pilot lemmas (3/4 < β < 1), ε > 0, or `hm`. Adding `betaDesign (1/2) 1 = 7/8` with 3/4 < 7/8 < 1 would close this.
2. `ha : 1/2 ≤ a` is superfluous in `vSeq_zero_lt` and `multiplier_lt_one`. It is harmless and matches the paper's standing assumption.
3. `mom_unique` requires derivatives on all of ℝ; the paper's v ≥ 0 domain would also do.

### Coverage gaps (scalar claims in §6.1–6.3 and §6.5 with no Lean statement)

- **ρ ≥ v/m.** This is in the proof of Lemma 6.2, not its statement, and nothing downstream needs it. It does not matter.
- **The error-norm algebra v − 2v + v/ρ = v(1/ρ − 1).** This scalar arithmetic sits inside limiting-algebra content. It does not matter.
- **The "in particular" pairings (v/j)dM_j/dv = v, 2vM₁, v(2M₂+M₁²).** sympy confirms them. They are the scalar link between Lemma 6.1 and the moment form of C, so they would be a cheap optional addition. Minor.
- **Lemma 6.4 proof internals** (the D_j, A–K, the z-quintic). These are proof steps, not claims; fine to leave out.
- **"v_i decreases geometrically" (v_i ≤ r^i v₀).** It is implied by `vSeq_bounds` and appears only inside the `termination` proof.
- **The other §6.5 design-constant facts:** 1−b < θp₀ < p₀ < p′ < q, η > 0, and 2√(π/2)/32 < 1/4. These are outside the agreed scope. Note, though, that applying `termination` at ε = η²/16 needs η > 0, which in turn needs θ < 1 and g > 0 (p′ < q). That is a natural small follow-on, not required by the acceptance table.
- **Remark 6.x (half-rank filter at a = 1/2)** and Lemmas 6.3 and 6.6 onward are out of scope.

### Coverage count

27 of 27 declarations checked: 11 defs and 16 theorems (3 in Moments, 5 in Filter, 1 in Scalar, 6 in Pilot, and `setup_check`).

VERDICT: PASS