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
  sorry

/-- Lemma 6.1, recurrence: `dM_j/dv = j ∑_{i<j} M_i M_{j-1-i}` for `1 ≤ j ≤ 5`. -/
theorem mom_hasDerivAt (a v : ℝ) (j : ℕ) (hj1 : 1 ≤ j) (hj5 : j ≤ 5) :
    HasDerivAt (fun w => mom a w j)
      ((j : ℝ) * ∑ i ∈ range j, mom a v i * mom a v (j - 1 - i)) v := by
  sorry

/-- Lemma 6.1, uniqueness: any functions `f_0, …, f_5` with `f_0 = 1`, `f_j(0) = a` and the recurrence
are the displayed polynomials. -/
theorem mom_unique (a : ℝ) (f : ℕ → ℝ → ℝ) (h0 : ∀ v, f 0 v = 1)
    (hz : ∀ j, 1 ≤ j → j ≤ 5 → f j 0 = a)
    (hd : ∀ j, 1 ≤ j → j ≤ 5 → ∀ v,
      HasDerivAt (f j) ((j : ℝ) * ∑ i ∈ range j, f i v * f (j - 1 - i) v) v) :
    ∀ j, j ≤ 5 → ∀ v, f j v = mom a v j := by
  sorry

end MCThreshold

end
