module

public import MCThreshold.Defs

/-!
# Lemma 6.1: the moment polynomials

The paper derives the recurrence `dM_j/dv = j ∑_{i<j} M_i M_{j-1-i}` with `M_0 = 1` and `M_j(0) = a`
from the Gaussian calculation of Section 2; that derivation stays on paper. Here Lean checks that the
displayed polynomials `M_1, …, M_5` satisfy the recurrence and the initial values, and that they are the
only functions that do.
-/

@[expose] public section

namespace MCThreshold

open Finset

/-- Lemma 6.1, initial values: `M_j(0) = a` for `1 ≤ j ≤ 5`. -/
theorem mom_zero (a : ℝ) (j : ℕ) (hj1 : 1 ≤ j) (hj5 : j ≤ 5) : mom a 0 j = a := by
  interval_cases j <;> simp [mom]

/-- Lemma 6.1, recurrence: `dM_j/dv = j ∑_{i<j} M_i M_{j-1-i}` for `1 ≤ j ≤ 5`. -/
theorem mom_hasDerivAt (a v : ℝ) (j : ℕ) (hj1 : 1 ≤ j) (hj5 : j ≤ 5) :
    HasDerivAt (fun w => mom a w j)
      ((j : ℝ) * ∑ i ∈ range j, mom a v i * mom a v (j - 1 - i)) v := by
  interval_cases j
  · show HasDerivAt (fun w => mom a w 1) _ v
    simp only [mom]
    refine HasDerivAt.congr_deriv ((hasDerivAt_id v).const_add a) ?_
    simp [mom, Finset.sum_range_succ]
    ring
  · show HasDerivAt (fun w => mom a w 2) _ v
    simp only [mom]
    refine HasDerivAt.congr_deriv ((((hasDerivAt_id v).const_mul (4 * a)).const_add a).add
        ((hasDerivAt_pow 2 v).const_mul 2)) ?_
    simp [mom, Finset.sum_range_succ]
    ring
  · show HasDerivAt (fun w => mom a w 3) _ v
    simp only [mom]
    refine HasDerivAt.congr_deriv (((((hasDerivAt_id v).const_mul (6 * a + 3 * a ^ 2)).const_add a).add
        ((hasDerivAt_pow 2 v).const_mul (15 * a))).add ((hasDerivAt_pow 3 v).const_mul 5)) ?_
    simp [mom, Finset.sum_range_succ]
    ring
  · show HasDerivAt (fun w => mom a w 4) _ v
    simp only [mom]
    refine HasDerivAt.congr_deriv ((((((hasDerivAt_id v).const_mul (8 * a + 8 * a ^ 2)).const_add a).add
        ((hasDerivAt_pow 2 v).const_mul (28 * a + 28 * a ^ 2))).add
        ((hasDerivAt_pow 3 v).const_mul (56 * a))).add ((hasDerivAt_pow 4 v).const_mul 14)) ?_
    simp [mom, Finset.sum_range_succ]
    ring
  · show HasDerivAt (fun w => mom a w 5) _ v
    simp only [mom]
    refine HasDerivAt.congr_deriv (((((((hasDerivAt_id v).const_mul (10 * a + 15 * a ^ 2)).const_add a).add
        ((hasDerivAt_pow 2 v).const_mul (45 * a + 90 * a ^ 2 + 15 * a ^ 3))).add
        ((hasDerivAt_pow 3 v).const_mul (120 * a + 180 * a ^ 2))).add
        ((hasDerivAt_pow 4 v).const_mul (210 * a))).add ((hasDerivAt_pow 5 v).const_mul 42)) ?_
    simp [mom, Finset.sum_range_succ]
    ring

/-- Lemma 6.1, uniqueness: any functions `f_0, …, f_5` with `f_0 = 1`, `f_j(0) = a` and the recurrence
are the displayed polynomials. -/
theorem mom_unique (a : ℝ) (f : ℕ → ℝ → ℝ) (h0 : ∀ v, f 0 v = 1)
    (hz : ∀ j, 1 ≤ j → j ≤ 5 → f j 0 = a)
    (hd : ∀ j, 1 ≤ j → j ≤ 5 → ∀ v,
      HasDerivAt (f j) ((j : ℝ) * ∑ i ∈ range j, f i v * f (j - 1 - i) v) v) :
    ∀ j, j ≤ 5 → ∀ v, f j v = mom a v j := by
  intro j
  induction j using Nat.strong_induction_on with
  | _ j ih =>
    intro hj5 v
    rcases Nat.eq_zero_or_pos j with rfl | hj1
    · rw [h0 v]
      simp [mom]
    have hg : ∀ w, HasDerivAt (fun x => f j x - mom a x j) 0 w := by
      intro w
      refine HasDerivAt.congr_deriv ((hd j hj1 hj5 w).sub (mom_hasDerivAt a w j hj1 hj5)) ?_
      have hsum : ∑ i ∈ range j, f i w * f (j - 1 - i) w
          = ∑ i ∈ range j, mom a w i * mom a w (j - 1 - i) := by
        refine Finset.sum_congr rfl fun i hi => ?_
        have hij : i < j := Finset.mem_range.mp hi
        rw [ih i hij (by omega) w, ih (j - 1 - i) (by omega) (by omega) w]
      rw [hsum, sub_self]
    have hconst := is_const_of_deriv_eq_zero (fun w => (hg w).differentiableAt)
      (fun w => (hg w).deriv) v 0
    rw [hz j hj1 hj5, mom_zero a j hj1 hj5, sub_self] at hconst
    exact sub_eq_zero.mp hconst

end MCThreshold

end
