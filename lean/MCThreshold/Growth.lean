module

public import MCThreshold.Subgradient

/-!
# Lemma 6.10: sharp growth and uniqueness for the tilted objective (deterministic part)
-/

@[expose] public section

namespace MCThreshold

open Matrix

variable {N K : Type*} [Fintype N] [DecidableEq N] [Fintype K] [DecidableEq K]

/-- Sharp growth with a repair of operator norm at most `δ ≤ 1`. -/
theorem tiltObj_growth (U V : Matrix N K ℝ) (σ : K → ℝ) (hU : Uᵀ * U = 1) (hV : Vᵀ * V = 1)
    (hσ : ∀ k, 0 ≤ σ k) (A Δ : Matrix N N ℝ) (E : Set (N × N)) (δ g : ℝ)
    (hΔB : normalProj U V Δ = Δ) (hΔ : opNorm Δ ≤ δ) (hδ : δ ≤ 1)
    (hcert : ∀ q ∈ E, (polarFactor U V - A + Δ) q.1 q.2 = 0) (hg : 0 ≤ g)
    (hgap : ∀ H, SupportedOn E H → g * frobNorm H ^ 2 ≤ frobInner H (normalProj U V H))
    (H : Matrix N N ℝ) (hH : SupportedOn E H) :
    (1 - δ) * Real.sqrt g * frobNorm H ≤
      tiltObj A (lowRank U V σ + H) - tiltObj A (lowRank U V σ) := by
  sorry

/-- Lemma 6.10, growth: with `‖Δ‖ ≤ 1/2` the objective increases by at least `(√g/2) ‖H‖_F`. -/
theorem tiltObj_growth_half (U V : Matrix N K ℝ) (σ : K → ℝ) (hU : Uᵀ * U = 1) (hV : Vᵀ * V = 1)
    (hσ : ∀ k, 0 ≤ σ k) (A Δ : Matrix N N ℝ) (E : Set (N × N)) (g : ℝ)
    (hΔB : normalProj U V Δ = Δ) (hΔ : opNorm Δ ≤ 1 / 2)
    (hcert : ∀ q ∈ E, (polarFactor U V - A + Δ) q.1 q.2 = 0) (hg : 0 ≤ g)
    (hgap : ∀ H, SupportedOn E H → g * frobNorm H ^ 2 ≤ frobInner H (normalProj U V H))
    (H : Matrix N N ℝ) (hH : SupportedOn E H) :
    Real.sqrt g / 2 * frobNorm H ≤ tiltObj A (lowRank U V σ + H) - tiltObj A (lowRank U V σ) := by
  sorry

/-- Lemma 6.10, uniqueness: `X` is the unique minimizer of `‖Y‖_* - ⟨A, Y⟩` among `Y` that agree with `X`
outside `E`. -/
theorem tiltObj_unique (U V : Matrix N K ℝ) (σ : K → ℝ) (hU : Uᵀ * U = 1) (hV : Vᵀ * V = 1)
    (hσ : ∀ k, 0 ≤ σ k) (A Δ : Matrix N N ℝ) (E : Set (N × N)) (δ g : ℝ)
    (hΔB : normalProj U V Δ = Δ) (hΔ : opNorm Δ ≤ δ) (hδ : δ < 1)
    (hcert : ∀ q ∈ E, (polarFactor U V - A + Δ) q.1 q.2 = 0) (hg : 0 < g)
    (hgap : ∀ H, SupportedOn E H → g * frobNorm H ^ 2 ≤ frobInner H (normalProj U V H))
    (Y : Matrix N N ℝ) (hY : SupportedOn E (Y - lowRank U V σ))
    (hmin : tiltObj A Y ≤ tiltObj A (lowRank U V σ)) : Y = lowRank U V σ := by
  sorry

/-- Lemma 5.3 (deterministic part): if a normal matrix `Z` with `‖Z‖ < 1` makes `S + Z` vanish on the
erased cells `E`, and the gap `⟨H, B H⟩ ≥ g ‖H‖_F²` holds with `g > 0` for `H` supported on `E`, then `X` is the
unique minimizer of `‖Y‖_*` among `Y` that agree with `X` outside `E`. -/
theorem nucNorm_unique (U V : Matrix N K ℝ) (σ : K → ℝ) (hU : Uᵀ * U = 1) (hV : Vᵀ * V = 1)
    (hσ : ∀ k, 0 ≤ σ k) (Z : Matrix N N ℝ) (E : Set (N × N)) (g : ℝ)
    (hZB : normalProj U V Z = Z) (hZ : opNorm Z < 1)
    (hcert : ∀ q ∈ E, (polarFactor U V + Z) q.1 q.2 = 0) (hg : 0 < g)
    (hgap : ∀ H, SupportedOn E H → g * frobNorm H ^ 2 ≤ frobInner H (normalProj U V H))
    (Y : Matrix N N ℝ) (hY : SupportedOn E (Y - lowRank U V σ))
    (hmin : nucNorm Y ≤ nucNorm (lowRank U V σ)) : Y = lowRank U V σ := by
  sorry

end MCThreshold

end
