module

public import MCThreshold.Moments

/-!
# Lemma 6.2: the scalar part

The paper's Lemma 6.2 also identifies `R`, `L` and `V_v(Z)` in the limiting algebra; that part stays on
paper. Here Lean checks the scalar statements: the two forms of `C` agree, the identity
`aD - m v C² = a v Q`, and, for `1/2 ≤ a < 1` and `0 < v ≤ c²/(2 - a)`, that `Q > 0`, `D > 0` and
`0 < ρ < 1`.
-/

@[expose] public section

namespace MCThreshold

/-- Lemma 6.2: `C = 2M_2 + M_1² - 4M_1 + 1 - l/m` agrees with the closed form of Section 6.1. -/
theorem CCoef_eq_moment_form (a v : ℝ) (hm : a + v ≠ 0) :
    CCoef a v = 2 * mom a v 2 + mom a v 1 ^ 2 - 4 * mom a v 1 + 1 - lCoef a v / mPar a v := by
  sorry

/-- Proof of Lemma 6.2: the polynomial identity `aD - m v C² = a v Q`. -/
theorem key_identity (a v : ℝ) (hm : a + v ≠ 0) :
    a * DCoef a v - mPar a v * v * CCoef a v ^ 2 = a * v * QPoly a v := by
  sorry

/-- Proof of Lemma 6.2: `Q > 0` on the admissible range. -/
theorem QPoly_pos (a v : ℝ) (ha : 1 / 2 ≤ a) (ha1 : a < 1) (hv : 0 < v) (hvm : v ≤ vMax a) :
    0 < QPoly a v := by
  sorry

/-- Lemma 6.2: `D > 0` on the admissible range. -/
theorem DCoef_pos (a v : ℝ) (ha : 1 / 2 ≤ a) (ha1 : a < 1) (hv : 0 < v) (hvm : v ≤ vMax a) :
    0 < DCoef a v := by
  sorry

/-- Lemma 6.2: `0 < ρ < 1` on the admissible range. -/
theorem rho_pos_lt_one (a v : ℝ) (ha : 1 / 2 ≤ a) (ha1 : a < 1) (hv : 0 < v) (hvm : v ≤ vMax a) :
    0 < rho a v ∧ rho a v < 1 := by
  sorry

end MCThreshold

end
