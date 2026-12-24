module

public import MCThreshold.Scalar

/-!
# Lemma 6.5 (scalar part) and finite termination with the design constants of Section 6.5

The paper's Lemma 6.5 also transfers the limiting statement to finite `n`; that part stays on paper.
Here Lean checks the scalar recursion `v_0 = ω² a`, `v_{i+1} = ω² v_i (1/ρ_i - 1)` for a pilot rate
`a(2 - a) < β < 1`, and finite termination for every positive tolerance with `β = (b + a(2 - a))/2`.
-/

@[expose] public section

namespace MCThreshold

/-- Lemma 6.5: the initial variance lies strictly inside the admissible interval. -/
theorem vSeq_zero_lt (a β : ℝ) (ha : 1 / 2 ≤ a) (ha1 : a < 1) (hβ : a * (2 - a) < β) (hβ1 : β < 1) :
    0 < vSeq a β 0 ∧ vSeq a β 0 < vMax a := by
  sorry

/-- Lemma 6.5: the geometric multiplier `ω²(c⁻² - 1)` is in `(0, 1)`. -/
theorem multiplier_lt_one (a β : ℝ) (ha : 1 / 2 ≤ a) (ha1 : a < 1) (hβ : a * (2 - a) < β)
    (hβ1 : β < 1) :
    0 < omegaSq β * (1 / (1 - a) ^ 2 - 1) ∧ omegaSq β * (1 / (1 - a) ^ 2 - 1) < 1 := by
  sorry

/-- Lemma 6.5: every `v_i` lies in `(0, v_0]`, and `v_{i+1} ≤ ω²(c⁻² - 1) v_i`. -/
theorem vSeq_bounds (a β : ℝ) (ha : 1 / 2 ≤ a) (ha1 : a < 1) (hβ : a * (2 - a) < β) (hβ1 : β < 1)
    (i : ℕ) :
    0 < vSeq a β i ∧ vSeq a β i ≤ vSeq a β 0 ∧
      vSeq a β (i + 1) ≤ omegaSq β * (1 / (1 - a) ^ 2 - 1) * vSeq a β i := by
  sorry

/-- Lemma 6.5: the flat limiting squared error `v_i (1/ρ_i - 1)` is below `v_i (c⁻² - 1)`. -/
theorem sqErr_lt (a β : ℝ) (ha : 1 / 2 ≤ a) (ha1 : a < 1) (hβ : a * (2 - a) < β) (hβ1 : β < 1)
    (i : ℕ) :
    vSeq a β i * (1 / rho a (vSeq a β i) - 1) < vSeq a β i * (1 / (1 - a) ^ 2 - 1) := by
  sorry

/-- Section 6.5: with `β = (b + a(2 - a))/2` and `a(2 - a) < b ≤ 1`, for every tolerance `ε > 0` some
step `i` has `v_i (c⁻² - 1) < ε`, and then the flat limiting squared error `v_i (1/ρ_i - 1)` is below `ε`. -/
theorem termination (a b ε : ℝ) (ha : 1 / 2 ≤ a) (ha1 : a < 1) (hb : a * (2 - a) < b) (hb1 : b ≤ 1)
    (hε : 0 < ε) :
    ∃ i, vSeq a (betaDesign a b) i * (1 / (1 - a) ^ 2 - 1) < ε ∧
      vSeq a (betaDesign a b) i * (1 / rho a (vSeq a (betaDesign a b) i) - 1) < ε := by
  sorry

/-- Non-vacuity: the hypotheses of the statements above can all be met (`a = 1/2`, `v = 1/8`, `b = 1`). -/
theorem nonvacuous :
    (1 / 2 : ℝ) ≤ 1 / 2 ∧ (1 / 2 : ℝ) < 1 ∧ (0 : ℝ) < 1 / 8 ∧ (1 / 8 : ℝ) ≤ vMax (1 / 2) ∧
      (1 / 2 : ℝ) * (2 - 1 / 2) < 1 ∧ (1 : ℝ) ≤ 1 := by
  sorry

end MCThreshold

end
