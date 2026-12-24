module

public import Mathlib

/-!
# Shared imports for the formalization of Section 6 of
"Matrix completion at the Gaussian threshold".

Every file of the project is a module: it starts with `module`, imports with `public import`, and wraps
its declarations in `@[expose] public section` … `end`.
-/

@[expose] public section

namespace MCThreshold

/-- Setup check: a trivial statement so the axiom report has an entry. -/
theorem setup_check : (1 : ℝ) + 1 = 2 := by norm_num

end MCThreshold

end
