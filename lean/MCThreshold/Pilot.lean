module

public import MCThreshold.Scalar

/-!
# Lemma 6.5 (scalar part) and finite termination with the design constants of Section 6.6

The paper's Lemma 6.5 also transfers the limiting statement to finite `n`; that part stays on paper.
Here Lean checks the scalar recursion `v_0 = ω² a`, `v_{i+1} = ω² v_i (1/ρ_i - 1)` for a pilot rate
`a(2 - a) < β < 1`, and finite termination for every positive tolerance with `β = (b + a(2 - a))/2`.
-/

@[expose] public section

namespace MCThreshold

/-- Lemma 6.5: the initial variance lies strictly inside the admissible interval. -/
theorem vSeq_zero_lt (a β : ℝ) (ha : 1 / 2 ≤ a) (ha1 : a < 1) (hβ : a * (2 - a) < β) (hβ1 : β < 1) :
    0 < vSeq a β 0 ∧ vSeq a β 0 < vMax a := by
  have ha0 : 0 < a := by linarith
  have h2a : 0 < 2 - a := by linarith
  have hβ0 : 0 < β := lt_trans (mul_pos ha0 h2a) hβ
  simp only [vSeq, omegaSq, vMax]
  refine ⟨mul_pos (div_pos (by linarith) hβ0) ha0, ?_⟩
  rw [div_mul_eq_mul_div, div_lt_div_iff₀ hβ0 h2a]
  nlinarith [hβ]

/-- Lemma 6.5: the geometric multiplier `ω²(c⁻² - 1)` is in `(0, 1)`. -/
theorem multiplier_lt_one (a β : ℝ) (ha : 1 / 2 ≤ a) (ha1 : a < 1) (hβ : a * (2 - a) < β)
    (hβ1 : β < 1) :
    0 < omegaSq β * (1 / (1 - a) ^ 2 - 1) ∧ omegaSq β * (1 / (1 - a) ^ 2 - 1) < 1 := by
  have ha0 : 0 < a := by linarith
  have h2a : 0 < 2 - a := by linarith
  have hβ0 : 0 < β := lt_trans (mul_pos ha0 h2a) hβ
  have hc : 0 < 1 - a := by linarith
  have hc2 : 0 < (1 - a) ^ 2 := pow_pos hc 2
  have hc21 : (1 - a) ^ 2 < 1 := by nlinarith
  have hω : 0 < omegaSq β := div_pos (by linarith) hβ0
  have ht : 0 < 1 / (1 - a) ^ 2 - 1 := sub_pos.mpr (one_lt_one_div hc2 hc21)
  refine ⟨mul_pos hω ht, ?_⟩
  have h : omegaSq β * (1 / (1 - a) ^ 2 - 1)
      = (1 - β) * (a * (2 - a)) / (β * (1 - a) ^ 2) := by
    have h1 := hβ0.ne'
    have h2 := hc.ne'
    unfold omegaSq
    field_simp
    ring
  rw [h, div_lt_one (mul_pos hβ0 hc2)]
  nlinarith [hβ]

/-- One step of the recursion from a variance in the admissible interval. -/
theorem vSeq_step (a β : ℝ) (ha : 1 / 2 ≤ a) (ha1 : a < 1) (hβ : a * (2 - a) < β) (hβ1 : β < 1)
    (i : ℕ) (hv : 0 < vSeq a β i) (hvm : vSeq a β i ≤ vMax a) :
    0 < vSeq a β (i + 1) ∧
      vSeq a β (i + 1) ≤ omegaSq β * (1 / (1 - a) ^ 2 - 1) * vSeq a β i ∧
      1 / rho a (vSeq a β i) - 1 < 1 / (1 - a) ^ 2 - 1 := by
  have ha0 : 0 < a := by linarith
  have h2a : 0 < 2 - a := by linarith
  have hβ0 : 0 < β := lt_trans (mul_pos ha0 h2a) hβ
  have hc2 : 0 < (1 - a) ^ 2 := pow_pos (by linarith) 2
  have hω : 0 < omegaSq β := div_pos (by linarith) hβ0
  have h1 := rho_gt a (vSeq a β i) ha ha1 hv hvm
  have h2 := rho_pos_lt_one a (vSeq a β i) ha ha1 hv hvm
  have hs : 0 < 1 / rho a (vSeq a β i) - 1 := sub_pos.mpr (one_lt_one_div h2.1 h2.2)
  have hst : 1 / rho a (vSeq a β i) - 1 < 1 / (1 - a) ^ 2 - 1 :=
    sub_lt_sub_right (one_div_lt_one_div_of_lt hc2 h1) 1
  have hdef : vSeq a β (i + 1)
      = omegaSq β * vSeq a β i * (1 / rho a (vSeq a β i) - 1) := by
    simp only [vSeq]
  refine ⟨?_, ?_, hst⟩
  · rw [hdef]
    exact mul_pos (mul_pos hω hv) hs
  · rw [hdef]
    calc omegaSq β * vSeq a β i * (1 / rho a (vSeq a β i) - 1)
        ≤ omegaSq β * vSeq a β i * (1 / (1 - a) ^ 2 - 1) :=
          mul_le_mul_of_nonneg_left hst.le (mul_pos hω hv).le
      _ = omegaSq β * (1 / (1 - a) ^ 2 - 1) * vSeq a β i := by ring

/-- Lemma 6.5: every `v_i` lies in `(0, v_0]`, and `v_{i+1} ≤ ω²(c⁻² - 1) v_i`. -/
theorem vSeq_bounds (a β : ℝ) (ha : 1 / 2 ≤ a) (ha1 : a < 1) (hβ : a * (2 - a) < β) (hβ1 : β < 1)
    (i : ℕ) :
    0 < vSeq a β i ∧ vSeq a β i ≤ vSeq a β 0 ∧
      vSeq a β (i + 1) ≤ omegaSq β * (1 / (1 - a) ^ 2 - 1) * vSeq a β i := by
  have h0 := vSeq_zero_lt a β ha ha1 hβ hβ1
  have hr := multiplier_lt_one a β ha ha1 hβ hβ1
  have hind : ∀ n, 0 < vSeq a β n ∧ vSeq a β n ≤ vSeq a β 0 := by
    intro n
    induction n with
    | zero => exact ⟨h0.1, le_refl _⟩
    | succ n ih =>
      have hs := vSeq_step a β ha ha1 hβ hβ1 n ih.1 (le_trans ih.2 h0.2.le)
      have h1 := mul_le_mul_of_nonneg_right hr.2.le ih.1.le
      rw [one_mul] at h1
      exact ⟨hs.1, le_trans hs.2.1 (le_trans h1 ih.2)⟩
  have hi := hind i
  have hs := vSeq_step a β ha ha1 hβ hβ1 i hi.1 (le_trans hi.2 h0.2.le)
  exact ⟨hi.1, hi.2, hs.2.1⟩

/-- Lemma 6.5: the flat limiting squared error `v_i (1/ρ_i - 1)` is below `v_i (c⁻² - 1)`. -/
theorem sqErr_lt (a β : ℝ) (ha : 1 / 2 ≤ a) (ha1 : a < 1) (hβ : a * (2 - a) < β) (hβ1 : β < 1)
    (i : ℕ) :
    vSeq a β i * (1 / rho a (vSeq a β i) - 1) < vSeq a β i * (1 / (1 - a) ^ 2 - 1) := by
  have h0 := vSeq_zero_lt a β ha ha1 hβ hβ1
  have hi := vSeq_bounds a β ha ha1 hβ hβ1 i
  have hs := vSeq_step a β ha ha1 hβ hβ1 i hi.1 (le_trans hi.2.1 h0.2.le)
  exact mul_lt_mul_of_pos_left hs.2.2 hi.1

/-- Section 6.6: with `β = (b + a(2 - a))/2` and `a(2 - a) < b ≤ 1`, for every tolerance `ε > 0` some
step `i` has `v_i (c⁻² - 1) < ε`, and then the flat limiting squared error `v_i (1/ρ_i - 1)` is below `ε`. -/
theorem termination (a b ε : ℝ) (ha : 1 / 2 ≤ a) (ha1 : a < 1) (hb : a * (2 - a) < b) (hb1 : b ≤ 1)
    (hε : 0 < ε) :
    ∃ i, vSeq a (betaDesign a b) i * (1 / (1 - a) ^ 2 - 1) < ε ∧
      vSeq a (betaDesign a b) i * (1 / rho a (vSeq a (betaDesign a b) i) - 1) < ε := by
  have h1a : a * (2 - a) < 1 := by
    have h : 0 < (1 - a) ^ 2 := pow_pos (by linarith) 2
    nlinarith [h]
  have hβ : a * (2 - a) < betaDesign a b := by
    unfold betaDesign
    linarith
  have hβ1 : betaDesign a b < 1 := by
    unfold betaDesign
    linarith
  have h0 := vSeq_zero_lt a (betaDesign a b) ha ha1 hβ hβ1
  have hr := multiplier_lt_one a (betaDesign a b) ha ha1 hβ hβ1
  have hc2 : 0 < (1 - a) ^ 2 := pow_pos (by linarith) 2
  have hc21 : (1 - a) ^ 2 < 1 := by nlinarith
  have ht : 0 < 1 / (1 - a) ^ 2 - 1 := sub_pos.mpr (one_lt_one_div hc2 hc21)
  have hpow : ∀ n, vSeq a (betaDesign a b) n
      ≤ (omegaSq (betaDesign a b) * (1 / (1 - a) ^ 2 - 1)) ^ n * vSeq a (betaDesign a b) 0 := by
    intro n
    induction n with
    | zero => simp
    | succ n ih =>
      have hb' := vSeq_bounds a (betaDesign a b) ha ha1 hβ hβ1 n
      refine le_trans hb'.2.2 (le_trans (mul_le_mul_of_nonneg_left ih hr.1.le) (le_of_eq ?_))
      rw [pow_succ]
      ring
  have hvt := mul_pos h0.1 ht
  obtain ⟨i, hi⟩ := exists_pow_lt_of_lt_one (div_pos hε hvt) hr.2
  have h2 := (lt_div_iff₀ hvt).mp hi
  have h3 : vSeq a (betaDesign a b) i * (1 / (1 - a) ^ 2 - 1) < ε := by
    refine lt_of_le_of_lt (mul_le_mul_of_nonneg_right (hpow i) ht.le) ?_
    rw [mul_assoc]
    exact h2
  exact ⟨i, h3, lt_trans (sqErr_lt a (betaDesign a b) ha ha1 hβ hβ1 i) h3⟩

/-- Non-vacuity: the hypotheses of the statements above can all be met (`a = 1/2`, `v = 1/8`, `b = 1`). -/
theorem nonvacuous :
    (1 / 2 : ℝ) ≤ 1 / 2 ∧ (1 / 2 : ℝ) < 1 ∧ (0 : ℝ) < 1 / 8 ∧ (1 / 8 : ℝ) ≤ vMax (1 / 2) ∧
      (1 / 2 : ℝ) * (2 - 1 / 2) < 1 ∧ (1 : ℝ) ≤ 1 := by
  norm_num [vMax]

/-- Non-vacuity for the pilot statements: at `a = 1/2`, `b = 1` the design rate is `β = 7/8`, which satisfies
`a(2 - a) < β < 1`; the tolerance `ε = 1` is positive and `m = 1/2 + 1/8` is nonzero. -/
theorem nonvacuous_pilot :
    betaDesign (1 / 2) 1 = 7 / 8 ∧ (1 / 2 : ℝ) * (2 - 1 / 2) < betaDesign (1 / 2) 1 ∧
      betaDesign (1 / 2) 1 < 1 ∧ (0 : ℝ) < 1 ∧ (1 / 2 : ℝ) + 1 / 8 ≠ 0 := by
  norm_num [betaDesign]

end MCThreshold

end
