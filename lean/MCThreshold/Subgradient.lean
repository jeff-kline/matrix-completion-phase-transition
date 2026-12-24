module

public import MCThreshold.NucNorm

/-!
# The subgradient inequality for the nuclear norm at `X = U diag(σ) Vᵀ`

For `U, V` with orthonormal columns and `σ ≥ 0`:
`‖X + H‖_* ≥ ‖X‖_* + ⟨S, H⟩ + ‖B H‖_*` with `S = U Vᵀ` and `B` the normal projection
(the inequality used in the proof of Lemma 6.10, Lemma 5.x of the paper).
-/

@[expose] public section

namespace MCThreshold

open Matrix

variable {N K : Type*} [Fintype N] [DecidableEq N] [Fintype K] [DecidableEq K]

/-- `‖U diag(σ) Vᵀ‖_* = ∑ σ_k` for orthonormal columns and `σ ≥ 0`. -/
theorem nucNorm_lowRank (U V : Matrix N K ℝ) (σ : K → ℝ) (hU : Uᵀ * U = 1) (hV : Vᵀ * V = 1)
    (hσ : ∀ k, 0 ≤ σ k) : nucNorm (lowRank U V σ) = ∑ k, σ k := by
  sorry

/-- `‖S + W‖ ≤ 1` when `W` lies in the normal space and `‖W‖ ≤ 1`. -/
theorem opNorm_polarFactor_add_le (U V : Matrix N K ℝ) (hU : Uᵀ * U = 1) (hV : Vᵀ * V = 1)
    (W : Matrix N N ℝ) (hW : opNorm W ≤ 1) (hWB : normalProj U V W = W) :
    opNorm (polarFactor U V + W) ≤ 1 := by
  sorry

/-- The subgradient inequality `‖X‖_* + ⟨S, H⟩ + ‖B H‖_* ≤ ‖X + H‖_*`. -/
theorem nucNorm_subgradient (U V : Matrix N K ℝ) (σ : K → ℝ) (hU : Uᵀ * U = 1) (hV : Vᵀ * V = 1)
    (hσ : ∀ k, 0 ≤ σ k) (H : Matrix N N ℝ) :
    nucNorm (lowRank U V σ) + frobInner (polarFactor U V) H + nucNorm (normalProj U V H) ≤
      nucNorm (lowRank U V σ + H) := by
  sorry

end MCThreshold

end
