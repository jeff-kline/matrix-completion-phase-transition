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
  simp only [CCoef, lCoef, mPar, mom]
  field_simp
  ring

/-- Proof of Lemma 6.2: the polynomial identity `aD - m v C² = a v Q`. -/
theorem key_identity (a v : ℝ) (hm : a + v ≠ 0) :
    a * DCoef a v - mPar a v * v * CCoef a v ^ 2 = a * v * QPoly a v := by
  simp only [CCoef, DCoef, lCoef, mPar, QPoly, mom]
  field_simp
  ring

/-- Proof of Lemma 6.2: `Q > 0` on the admissible range. -/
theorem QPoly_pos (a v : ℝ) (ha : 1 / 2 ≤ a) (ha1 : a < 1) (hv : 0 < v) (hvm : v ≤ vMax a) :
    0 < QPoly a v := by
  have ha0 : 0 < a := by linarith
  have h2a : 0 < 2 - a := by linarith
  have hk : v * (2 - a) ≤ (1 - a) ^ 2 := (le_div_iff₀ h2a).mp hvm
  have hc : 0 < (1 - a) ^ 2 := by
    have : 0 < 1 - a := by linarith
    positivity
  have hR : 0 < (50 * a ^ 2 - 4 * a + 4) * v ^ 2 + (85 * a - 16) * v ^ 3 + 17 * v ^ 4 := by
    have h1 : 0 < 50 * a ^ 2 - 4 * a + 4 := by nlinarith
    have h2 : 0 < 85 * a - 16 := by linarith
    positivity
  have hL : 0 ≤ a * (2 - a) * (1 - a) ^ 2 - a * (9 * a ^ 2 - 26 * a + 13) * v := by
    by_cases h : 9 * a ^ 2 - 26 * a + 13 ≤ 0
    · have h1 : 0 ≤ a * v * -(9 * a ^ 2 - 26 * a + 13) :=
        mul_nonneg (mul_nonneg ha0.le hv.le) (neg_nonneg.mpr h)
      have h2 : 0 ≤ a * (2 - a) * (1 - a) ^ 2 := mul_nonneg (mul_nonneg ha0.le h2a.le) hc.le
      linarith
    · have h1 : 0 ≤ a * (9 * a ^ 2 - 26 * a + 13) * ((1 - a) ^ 2 - v * (2 - a)) :=
        mul_nonneg (mul_nonneg ha0.le (not_le.mp h).le) (sub_nonneg.mpr hk)
      have h2 : 0 ≤ a * (1 - a) ^ 2 * ((2 * a - 1) * (9 - 4 * a)) :=
        mul_nonneg (mul_nonneg ha0.le hc.le) (mul_nonneg (by linarith) (by linarith))
      have h3 : 0 ≤ (2 - a) * (a * (2 - a) * (1 - a) ^ 2 - a * (9 * a ^ 2 - 26 * a + 13) * v) := by
        nlinarith [h1, h2]
      by_contra hneg
      have h4 := mul_neg_of_pos_of_neg h2a (not_le.mp hneg)
      linarith
  unfold QPoly
  linarith

/-- Lemma 6.2: `D > 0` on the admissible range. -/
theorem DCoef_pos (a v : ℝ) (ha : 1 / 2 ≤ a) (ha1 : a < 1) (hv : 0 < v) (hvm : v ≤ vMax a) :
    0 < DCoef a v := by
  have ha0 : 0 < a := by linarith
  have hm : 0 < mPar a v := by
    unfold mPar
    linarith
  have hQ := QPoly_pos a v ha ha1 hv hvm
  have key := key_identity a v (show a + v ≠ 0 by linarith)
  have h1 : 0 < a * v * QPoly a v := mul_pos (mul_pos ha0 hv) hQ
  have h2 : 0 ≤ mPar a v * v * CCoef a v ^ 2 :=
    mul_nonneg (mul_nonneg hm.le hv.le) (sq_nonneg _)
  have h3 : 0 < a * DCoef a v := by linarith
  exact pos_of_mul_pos_right h3 ha0.le

/-- Lemma 6.2: `0 < ρ < 1` on the admissible range. -/
theorem rho_pos_lt_one (a v : ℝ) (ha : 1 / 2 ≤ a) (ha1 : a < 1) (hv : 0 < v) (hvm : v ≤ vMax a) :
    0 < rho a v ∧ rho a v < 1 := by
  have ha0 : 0 < a := by linarith
  have hm : 0 < mPar a v := by
    unfold mPar
    linarith
  have hD := DCoef_pos a v ha ha1 hv hvm
  have hQ := QPoly_pos a v ha ha1 hv hvm
  have key := key_identity a v (show a + v ≠ 0 by linarith)
  unfold rho
  refine ⟨add_pos_of_pos_of_nonneg (div_pos hv hm)
    (div_nonneg (mul_nonneg hv.le (sq_nonneg _)) hD.le), ?_⟩
  have h1 : 1 - (v / mPar a v + v * CCoef a v ^ 2 / DCoef a v)
      = ((mPar a v - v) * DCoef a v - mPar a v * v * CCoef a v ^ 2) / (mPar a v * DCoef a v) := by
    have hm' := hm.ne'
    have hD' := hD.ne'
    field_simp
    ring
  have h2 : mPar a v - v = a := by
    unfold mPar
    ring
  rw [h2, key] at h1
  have h3 : 0 < a * v * QPoly a v / (mPar a v * DCoef a v) :=
    div_pos (mul_pos (mul_pos ha0 hv) hQ) (mul_pos hm hD)
  linarith

end MCThreshold

end
