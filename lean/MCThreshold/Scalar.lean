module

public import MCThreshold.Filter

/-!
# Lemma 6.4: the scalar inequality `ρ > c²`
-/

@[expose] public section

namespace MCThreshold

/-- `m D = v P` with `P` an explicit quintic in `v`. -/
theorem mPar_mul_DCoef (a v : ℝ) (hm : a + v ≠ 0) :
    mPar a v * DCoef a v = v * (a * (1 - a) ^ 2 + 2 * a * (3 * a ^ 3 - 5 * a ^ 2 + 7 * a - 3) * v
      + 7 * a * (15 * a ^ 2 - 6 * a + 1) * v ^ 2 + (135 * a ^ 2 - 20 * a + 4) * v ^ 3
      + (102 * a - 16) * v ^ 4 + 17 * v ^ 5) := by
  simp only [DCoef, lCoef, mPar, mom]
  field_simp
  ring

/-- Positivity of the bracket in the proof of Lemma 6.4. -/
theorem bracket_pos (a v : ℝ) (ha : 1 / 2 ≤ a) (ha1 : a < 1) (hv : 0 < v) (hv6 : v ≤ 1 / 6) :
    0 < (a ^ 2 * (1 - a) ^ 2 * (1 + 10 * a - 6 * a ^ 2))
      + (16 * a * (2 * a - 1) ^ 2 + (2 - a) * (2 * a * (3 * a ^ 3 - 5 * a ^ 2 + 7 * a - 3)) - (1 - a) ^ 2 * (7 * a * (15 * a ^ 2 - 6 * a + 1))) * v
      + ((2 - a) * (7 * a * (15 * a ^ 2 - 6 * a + 1)) - (1 - a) ^ 2 * (135 * a ^ 2 - 20 * a + 4)) * v ^ 2
      + ((2 - a) * (135 * a ^ 2 - 20 * a + 4) - (1 - a) ^ 2 * (102 * a - 16)) * v ^ 3
      + ((2 - a) * (102 * a - 16) - 17 * (1 - a) ^ 2) * v ^ 4
      + (17 * (2 - a)) * v ^ 5 := by
  have ha0 : 0 < a := by linarith
  obtain ⟨z, hz⟩ : ∃ z : ℝ, z = 2 * a - 1 := ⟨_, rfl⟩
  have haz : a = (z + 1) / 2 := by linarith
  have hz0 : 0 ≤ z := by linarith
  have hz1 : z ≤ 1 := by linarith
  have z2 : 0 ≤ z ^ 2 := pow_nonneg hz0 2
  have z3 : 0 ≤ z ^ 3 := pow_nonneg hz0 3
  have z21 : z ^ 2 ≤ z := by nlinarith
  have z32 : z ^ 3 ≤ z ^ 2 := pow_le_pow_of_le_one hz0 hz1 (by norm_num)
  have z42 : z ^ 4 ≤ z ^ 2 := pow_le_pow_of_le_one hz0 hz1 (by norm_num)
  have z53 : z ^ 5 ≤ z ^ 3 := pow_le_pow_of_le_one hz0 hz1 (by norm_num)
  have hF : 0 < 1 + 10 * a - 6 * a ^ 2 := by nlinarith
  have hF' : 1 + 10 * a - 6 * a ^ 2 ≤ 31 / 6 := by nlinarith [sq_nonneg (6 * a - 5)]
  have hac : 0 ≤ a * (1 - a) := mul_nonneg ha0.le (by linarith)
  have hac' : a * (1 - a) ≤ 1 / 4 := by nlinarith [sq_nonneg (2 * a - 1)]
  have hac2 : (a * (1 - a)) ^ 2 ≤ 1 / 16 := by nlinarith
  have hA0 : 0 ≤ (a ^ 2 * (1 - a) ^ 2 * (1 + 10 * a - 6 * a ^ 2)) :=
    mul_nonneg (mul_nonneg (sq_nonneg _) (sq_nonneg _)) hF.le
  have hA1 : (a ^ 2 * (1 - a) ^ 2 * (1 + 10 * a - 6 * a ^ 2)) ≤ 31 / 96 := by
    have h := mul_le_mul hac2 hF' hF.le (by norm_num : (0 : ℝ) ≤ 1 / 16)
    nlinarith [h]
  have hB : -8 * (a ^ 2 * (1 - a) ^ 2 * (1 + 10 * a - 6 * a ^ 2))
      ≤ (16 * a * (2 * a - 1) ^ 2 + (2 - a) * (2 * a * (3 * a ^ 3 - 5 * a ^ 2 + 7 * a - 3)) - (1 - a) ^ 2 * (7 * a * (15 * a ^ 2 - 6 * a + 1))) := by
    have h1 : 16 * ((16 * a * (2 * a - 1) ^ 2 + (2 - a) * (2 * a * (3 * a ^ 3 - 5 * a ^ 2 + 7 * a - 3)) - (1 - a) ^ 2 * (7 * a * (15 * a ^ 2 - 6 * a + 1)))
        + 8 * (a ^ 2 * (1 - a) ^ 2 * (1 + 10 * a - 6 * a ^ 2)))
        = a * (5 + 40 * z + 186 * z ^ 2 + 168 * z ^ 3 - 55 * z ^ 4 - 24 * z ^ 5) := by
      rw [hz]
      ring
    have h2 : 0 ≤ a * (5 + 40 * z + 186 * z ^ 2 + 168 * z ^ 3 - 55 * z ^ 4 - 24 * z ^ 5) :=
      mul_nonneg ha0.le (by linarith)
    linarith
  have hG : 2 ≤ ((2 - a) * (7 * a * (15 * a ^ 2 - 6 * a + 1)) - (1 - a) ^ 2 * (135 * a ^ 2 - 20 * a + 4)) := by
    have h1 : ((2 - a) * (7 * a * (15 * a ^ 2 - 6 * a + 1)) - (1 - a) ^ 2 * (135 * a ^ 2 - 20 * a + 4)) - 2
        = 1 / 4 + 117 / 4 * z + 183 / 4 * z ^ 2 + 31 / 4 * z ^ 3 - 15 * z ^ 4 := by
      rw [haz]
      ring
    linarith
  have hH : 32 ≤ ((2 - a) * (135 * a ^ 2 - 20 * a + 4) - (1 - a) ^ 2 * (102 * a - 16)) := by
    have h1 : ((2 - a) * (135 * a ^ 2 - 20 * a + 4) - (1 - a) ^ 2 * (102 * a - 16)) - 32
        = 7 / 8 + 617 / 8 * z + 309 / 8 * z ^ 2 - 237 / 8 * z ^ 3 := by
      rw [haz]
      ring
    linarith
  have hI : 0 ≤ ((2 - a) * (102 * a - 16) - 17 * (1 - a) ^ 2) := by
    have h1 : ((2 - a) * (102 * a - 16) - 17 * (1 - a) ^ 2)
        = 193 / 4 + 135 / 2 * z - 119 / 4 * z ^ 2 := by
      rw [haz]
      ring
    linarith
  have hK : 0 ≤ (17 * (2 - a)) := by linarith
  have key : 0 < (a ^ 2 * (1 - a) ^ 2 * (1 + 10 * a - 6 * a ^ 2)) * (1 - 8 * v) + 2 * v ^ 2 + 32 * v ^ 3 := by
    have hv2 : 0 < v ^ 2 := pow_pos hv 2
    have hv3 : 0 < v ^ 3 := pow_pos hv 3
    by_cases h8 : v ≤ 1 / 8
    · have h := mul_nonneg hA0 (by linarith : 0 ≤ 1 - 8 * v)
      linarith
    · have h8' : 1 / 8 < v := not_le.mp h8
      have h1 := mul_le_mul_of_nonneg_right hA1 (by linarith : 0 ≤ 8 * v - 1)
      have h2 : 0 ≤ (1 - 6 * v) * (1 - 2 * v) := mul_nonneg (by linarith) (by linarith)
      have h3 : 4 * v ^ 2 ≤ 32 * v ^ 3 := by
        have h := mul_nonneg hv2.le (by linarith : 0 ≤ 8 * v - 1)
        nlinarith [h]
      nlinarith [h1, h2, h3]
  have t1 := mul_le_mul_of_nonneg_right hB hv.le
  have t2 := mul_le_mul_of_nonneg_right hG (pow_nonneg hv.le 2)
  have t3 := mul_le_mul_of_nonneg_right hH (pow_nonneg hv.le 3)
  have t4 := mul_nonneg hI (pow_nonneg hv.le 4)
  have t5 := mul_nonneg hK (pow_nonneg hv.le 5)
  linarith

/-- Lemma 6.4: for `1/2 ≤ a < 1` and `0 < v ≤ c²/(2 - a)`, `ρ > c²`, where `c = 1 - a`. -/
theorem rho_gt (a v : ℝ) (ha : 1 / 2 ≤ a) (ha1 : a < 1) (hv : 0 < v) (hvm : v ≤ vMax a) :
    (1 - a) ^ 2 < rho a v := by
  have ha0 : 0 < a := by linarith
  have h2a : 0 < 2 - a := by linarith
  have hk : v * (2 - a) ≤ (1 - a) ^ 2 := (le_div_iff₀ h2a).mp hvm
  have hv6 : v ≤ 1 / 6 := by
    have h1 : 0 ≤ (2 * a - 1) * (4 - 3 * a) := mul_nonneg (by linarith) (by linarith)
    have h2 : 6 * (1 - a) ^ 2 ≤ 2 - a := by nlinarith [h1]
    by_contra h
    have h3 := mul_lt_mul_of_pos_right (not_le.mp h) h2a
    linarith
  have hm : 0 < mPar a v := by
    unfold mPar
    linarith
  have hm0 : a + v ≠ 0 := by linarith
  have hD := DCoef_pos a v ha ha1 hv hvm
  have hP : mPar a v * DCoef a v / v
      = (a * (1 - a) ^ 2 + 2 * a * (3 * a ^ 3 - 5 * a ^ 2 + 7 * a - 3) * v
      + 7 * a * (15 * a ^ 2 - 6 * a + 1) * v ^ 2 + (135 * a ^ 2 - 20 * a + 4) * v ^ 3
      + (102 * a - 16) * v ^ 4 + 17 * v ^ 5) := by
    rw [mPar_mul_DCoef a v hm0, mul_div_cancel_left₀ _ hv.ne']
  have hid : rho a v - (1 - a) ^ 2
      = v * a * (a * ((1 - a) ^ 2 + 4 * (2 * a - 1) * v) ^ 2
          - ((1 - a) ^ 2 - (2 - a) * v) * (mPar a v * DCoef a v / v))
        / (mPar a v ^ 2 * DCoef a v) := by
    have hD' := hD.ne'
    have hv' := hv.ne'
    unfold rho CCoef mPar
    field_simp
    ring
  have hbr : a * ((1 - a) ^ 2 + 4 * (2 * a - 1) * v) ^ 2
        - ((1 - a) ^ 2 - (2 - a) * v) * (a * (1 - a) ^ 2 + 2 * a * (3 * a ^ 3 - 5 * a ^ 2 + 7 * a - 3) * v
      + 7 * a * (15 * a ^ 2 - 6 * a + 1) * v ^ 2 + (135 * a ^ 2 - 20 * a + 4) * v ^ 3
      + (102 * a - 16) * v ^ 4 + 17 * v ^ 5)
      = v * ((a ^ 2 * (1 - a) ^ 2 * (1 + 10 * a - 6 * a ^ 2))
        + (16 * a * (2 * a - 1) ^ 2 + (2 - a) * (2 * a * (3 * a ^ 3 - 5 * a ^ 2 + 7 * a - 3)) - (1 - a) ^ 2 * (7 * a * (15 * a ^ 2 - 6 * a + 1))) * v
        + ((2 - a) * (7 * a * (15 * a ^ 2 - 6 * a + 1)) - (1 - a) ^ 2 * (135 * a ^ 2 - 20 * a + 4)) * v ^ 2
        + ((2 - a) * (135 * a ^ 2 - 20 * a + 4) - (1 - a) ^ 2 * (102 * a - 16)) * v ^ 3
        + ((2 - a) * (102 * a - 16) - 17 * (1 - a) ^ 2) * v ^ 4
        + (17 * (2 - a)) * v ^ 5) := by
    ring
  rw [hP, hbr] at hid
  have hpos := bracket_pos a v ha ha1 hv hv6
  rw [← sub_pos, hid]
  exact div_pos (mul_pos (mul_pos hv ha0) (mul_pos hv hpos)) (mul_pos (pow_pos hm 2) hD)

end MCThreshold

end
