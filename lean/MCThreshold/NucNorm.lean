module

public import MCThreshold.MatDefs

/-!
# Nuclear-norm facts: duality, a norming matrix, comparison with the Frobenius norm

These are the matrix facts behind the subgradient inequality used in Lemma 6.10.
-/

@[expose] public section

namespace MCThreshold

open Matrix

variable {m n : Type*} [Fintype m] [Fintype n] [DecidableEq m] [DecidableEq n]

/-- The nuclear norm is the sum of Mathlib's singular values of the linear map of `A`. -/
theorem nucNorm_eq_sum_singularValues (A : Matrix m n ℝ) :
    nucNorm A = ∑ k ∈ Finset.range (Fintype.card n), (Matrix.toEuclideanLin A).singularValues k := by
  sorry

/-- Trace duality: `⟨Z, Y⟩ ≤ ‖Z‖ ‖Y‖_*`. -/
theorem frobInner_le_opNorm_mul_nucNorm (Z Y : Matrix m n ℝ) :
    frobInner Z Y ≤ opNorm Z * nucNorm Y := by
  sorry

/-- A norming matrix (polar factor) for `Y`: operator norm at most one, pairing with `Y` equal to `‖Y‖_*`,
killing the kernel of `Y`, and fixed by every left factor that fixes `Y`. -/
theorem exists_norming (Y : Matrix m n ℝ) :
    ∃ W : Matrix m n ℝ, opNorm W ≤ 1 ∧ frobInner W Y = nucNorm Y ∧
      (∀ v : n → ℝ, Y *ᵥ v = 0 → W *ᵥ v = 0) ∧ (∀ P : Matrix m m ℝ, P * Y = Y → P * W = W) := by
  sorry

/-- `‖Y‖_F ≤ ‖Y‖_*`. -/
theorem frobNorm_le_nucNorm (Y : Matrix m n ℝ) : frobNorm Y ≤ nucNorm Y := by
  sorry

end MCThreshold

end
