module

public import MCThreshold.Filter

/-!
# Lemma 6.4: the scalar inequality `ρ > c²`
-/

@[expose] public section

namespace MCThreshold

/-- Lemma 6.4: for `1/2 ≤ a < 1` and `0 < v ≤ c²/(2 - a)`, `ρ > c²`, where `c = 1 - a`. -/
theorem rho_gt (a v : ℝ) (ha : 1 / 2 ≤ a) (ha1 : a < 1) (hv : 0 < v) (hvm : v ≤ vMax a) :
    (1 - a) ^ 2 < rho a v := by
  sorry

end MCThreshold

end
