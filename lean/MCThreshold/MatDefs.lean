module

public import MCThreshold.Basic

/-!
# Definitions for Section 6.5: norms, the normal projection and the tilted certificate

* `frobInner A B = tr(Aᵀ B)`, the trace inner product, and `frobNorm A = (∑ A_{ij}²)^{1/2}`.
* `opNorm A`, the ℓ² operator norm (as in Mathlib's `Matrix.l2_opNorm_def`).
* `nucNorm A = ∑_i √λ_i(Aᴴ A)`, the nuclear norm (sum of singular values; see
  `nucNorm_eq_sum_singularValues` for Mathlib's singular values).
* For `U V : Matrix N K ℝ` with orthonormal columns and `σ : K → ℝ`: `lowRank U V σ = U diag(σ) Vᵀ` (the
  matrix `X`), `polarFactor U V = U Vᵀ` (the matrix `S`), and the normal projection
  `normalProj U V H = (1 - U Uᵀ) H (1 - V Vᵀ)` (the operator `B`).
* `tiltObj A Y = ‖Y‖_* - ⟨A, Y⟩`, the tilted objective of Lemma 6.10.
* `SupportedOn E H`: `H` vanishes outside the set of cells `E`.
* `tiltRepair I t θ r F = -∑_{p ∈ I} (t_p - θ) r_p F_p / (1 - θ)`, the matrix `Δ` of Section 6.5.
-/

@[expose] public section

namespace MCThreshold

open Matrix

noncomputable section

variable {m n : Type*} [Fintype m] [Fintype n] [DecidableEq m] [DecidableEq n]

/-- The trace inner product `⟨A, B⟩ = tr(Aᵀ B)`. -/
def frobInner (A B : Matrix m n ℝ) : ℝ := (Aᵀ * B).trace

/-- The Frobenius norm `‖A‖_F`. -/
def frobNorm (A : Matrix m n ℝ) : ℝ := Real.sqrt (∑ i, ∑ j, A i j ^ 2)

/-- The ℓ² operator norm `‖A‖`. -/
def opNorm (A : Matrix m n ℝ) : ℝ :=
  ‖(Matrix.toEuclideanLin (𝕜 := ℝ) (m := m) (n := n)).trans LinearMap.toContinuousLinearMap A‖

/-- The nuclear norm `‖A‖_*`: the sum of the square roots of the eigenvalues of `Aᴴ A`. -/
def nucNorm (A : Matrix m n ℝ) : ℝ :=
  ∑ i, Real.sqrt ((Matrix.isHermitian_conjTranspose_mul_self A).eigenvalues i)

variable {N K : Type*} [Fintype N] [DecidableEq N] [Fintype K] [DecidableEq K]

/-- The matrix `X = U diag(σ) Vᵀ`. -/
def lowRank (U V : Matrix N K ℝ) (σ : K → ℝ) : Matrix N N ℝ := U * diagonal σ * Vᵀ

/-- The polar factor `S = U Vᵀ`. -/
def polarFactor (U V : Matrix N K ℝ) : Matrix N N ℝ := U * Vᵀ

/-- The normal projection `B H = (1 - U Uᵀ) H (1 - V Vᵀ)`. -/
def normalProj (U V : Matrix N K ℝ) (H : Matrix N N ℝ) : Matrix N N ℝ :=
  (1 - U * Uᵀ) * H * (1 - V * Vᵀ)

/-- The tilted objective `‖Y‖_* - ⟨A, Y⟩`. -/
def tiltObj (A Y : Matrix N N ℝ) : ℝ := nucNorm Y - frobInner A Y

/-- `H` vanishes outside the set of cells `E`. -/
def SupportedOn (E : Set (N × N)) (H : Matrix N N ℝ) : Prop := ∀ i j, (i, j) ∉ E → H i j = 0

/-- The repair matrix `Δ = -∑_{p ∈ I} (t_p - θ) r_p F_p / (1 - θ)` of Section 6.5. -/
def tiltRepair (I : Finset (N × N)) (t : N × N → ℝ) (θ : ℝ) (r : Matrix N N ℝ)
    (F : N × N → Matrix N N ℝ) : Matrix N N ℝ :=
  -∑ p ∈ I, ((t p - θ) * r p.1 p.2 / (1 - θ)) • F p

end

end MCThreshold

end
