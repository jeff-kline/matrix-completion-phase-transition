module

public import MCThreshold.MatDefs

/-!
# The tilted certificate of Section 6.4 (deterministic part)

On the gap event of Lemma 6.8 (`⟨H, B H⟩ ≥ g ‖H‖_F²` for every `H` supported on the pilot erasures `I`),
there are normal matrices `F_p`, `p ∈ I`, with `(F_p)_q = δ_{pq}` for `q ∈ I`; and the repair matrix
`Δ = -∑_{p ∈ I} (t_p - θ) r_p F_p / (1 - θ)` lies in the normal space and makes `S - A + Δ` vanish on the
retained cells (`t_q = 1`) when `r` agrees with `S - A` on `I`.
-/

@[expose] public section

namespace MCThreshold

open Matrix

variable {N K : Type*} [Fintype N] [DecidableEq N] [Fintype K] [DecidableEq K]

/-- Existence of the interpolating normal matrices `F_p` on the gap event. -/
theorem exists_interpolants (U V : Matrix N K ℝ) (hU : Uᵀ * U = 1) (hV : Vᵀ * V = 1)
    (I : Finset (N × N)) (g : ℝ) (hg : 0 < g)
    (hgap : ∀ H, SupportedOn (↑I) H → g * frobNorm H ^ 2 ≤ frobInner H (normalProj U V H)) :
    ∃ F : N × N → Matrix N N ℝ, ∀ p ∈ I,
      normalProj U V (F p) = F p ∧ ∀ q ∈ I, F p q.1 q.2 = if p = q then 1 else 0 := by
  sorry

/-- `B Δ = Δ`. -/
theorem normalProj_tiltRepair (U V : Matrix N K ℝ) (I : Finset (N × N)) (t : N × N → ℝ) (θ : ℝ)
    (r : Matrix N N ℝ) (F : N × N → Matrix N N ℝ) (hF : ∀ p ∈ I, normalProj U V (F p) = F p) :
    normalProj U V (tiltRepair I t θ r F) = tiltRepair I t θ r F := by
  sorry

/-- `S - A + Δ` vanishes on the retained cells. -/
theorem tiltRepair_cancel (U V : Matrix N K ℝ) (A : Matrix N N ℝ) (I : Finset (N × N))
    (t : N × N → ℝ) (θ : ℝ) (hθ : θ < 1) (r : Matrix N N ℝ) (F : N × N → Matrix N N ℝ)
    (hF : ∀ p ∈ I, ∀ q ∈ I, F p q.1 q.2 = if p = q then 1 else 0)
    (hr : ∀ q ∈ I, r q.1 q.2 = (polarFactor U V - A) q.1 q.2) :
    ∀ q ∈ I, t q = 1 → (polarFactor U V - A + tiltRepair I t θ r F) q.1 q.2 = 0 := by
  sorry

end MCThreshold

end
