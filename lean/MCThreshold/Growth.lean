module

public import MCThreshold.Subgradient

/-!
# Lemma 6.10: sharp growth and uniqueness for the tilted objective (deterministic part)
-/

@[expose] public section

namespace MCThreshold

open Matrix

variable {N K : Type*} [Fintype N] [DecidableEq N] [Fintype K] [DecidableEq K]

omit [DecidableEq N] in
theorem gr_frobInner_eq_sum (A B : Matrix N N ℝ) : frobInner A B = ∑ i, ∑ j, A i j * B i j := by
  unfold frobInner
  simp only [trace, diag_apply, Matrix.mul_apply, transpose_apply]
  rw [Finset.sum_comm]

omit [DecidableEq N] in
theorem gr_frobInner_self (A : Matrix N N ℝ) : frobInner A A = frobNorm A ^ 2 := by
  rw [gr_frobInner_eq_sum]
  unfold frobNorm
  rw [Real.sq_sqrt (by positivity)]
  simp only [sq]

omit [DecidableEq N] in
theorem gr_frobNorm_eq_zero (A : Matrix N N ℝ) (h : frobNorm A = 0) : A = 0 := by
  unfold frobNorm at h
  rw [Real.sqrt_eq_zero (by positivity)] at h
  ext i j
  have h1 := (Finset.sum_eq_zero_iff_of_nonneg
    (fun i _ => Finset.sum_nonneg (fun j _ => sq_nonneg (A i j)))).mp h i (Finset.mem_univ i)
  have h2 := (Finset.sum_eq_zero_iff_of_nonneg
    (fun j _ => sq_nonneg (A i j))).mp h1 j (Finset.mem_univ j)
  exact (pow_eq_zero_iff two_ne_zero).mp h2

/-- Sharp growth with a repair of operator norm at most `δ ≤ 1`. -/
theorem tiltObj_growth (U V : Matrix N K ℝ) (σ : K → ℝ) (hU : Uᵀ * U = 1) (hV : Vᵀ * V = 1)
    (hσ : ∀ k, 0 ≤ σ k) (A Δ : Matrix N N ℝ) (E : Set (N × N)) (δ g : ℝ)
    (hΔB : normalProj U V Δ = Δ) (hΔ : opNorm Δ ≤ δ) (hδ : δ ≤ 1)
    (hcert : ∀ q ∈ E, (polarFactor U V - A + Δ) q.1 q.2 = 0) (hg : 0 ≤ g)
    (hgap : ∀ H, SupportedOn E H → g * frobNorm H ^ 2 ≤ frobInner H (normalProj U V H))
    (H : Matrix N N ℝ) (hH : SupportedOn E H) :
    (1 - δ) * Real.sqrt g * frobNorm H ≤
      tiltObj A (lowRank U V σ + H) - tiltObj A (lowRank U V σ) := by
  have h3 := nucNorm_subgradient U V σ hU hV hσ H
  have h0 : frobInner (polarFactor U V - A + Δ) H = 0 := by
    rw [gr_frobInner_eq_sum]
    refine Finset.sum_eq_zero (fun i _ => Finset.sum_eq_zero (fun j _ => ?_))
    by_cases hij : (i, j) ∈ E
    · rw [hcert _ hij, zero_mul]
    · rw [hH i j hij, mul_zero]
  have hsplit : frobInner (polarFactor U V - A + Δ) H
      = frobInner (polarFactor U V) H - frobInner A H + frobInner Δ H := by
    unfold frobInner
    rw [transpose_add, transpose_sub, Matrix.add_mul, Matrix.sub_mul, trace_add, trace_sub]
  have hΔH : frobInner Δ H ≤ δ * nucNorm (normalProj U V H) := by
    have e : frobInner Δ H = frobInner Δ (normalProj U V H) := by
      conv_lhs => rw [← hΔB]
      rw [gr_frobInner_proj]
    rw [e]
    exact (frobInner_le_opNorm_mul_nucNorm _ _).trans
      (mul_le_mul_of_nonneg_right hΔ (Finset.sum_nonneg (fun _ _ => Real.sqrt_nonneg _)))
  have hF : Real.sqrt g * frobNorm H ≤ nucNorm (normalProj U V H) := by
    refine le_trans ?_ (frobNorm_le_nucNorm _)
    have h1 := hgap H hH
    have e : frobInner H (normalProj U V H) = frobNorm (normalProj U V H) ^ 2 := by
      rw [← gr_frobInner_self, gr_frobInner_proj, gr_normalProj_idem U V hU hV]
    rw [e] at h1
    have h2 := Real.sqrt_le_sqrt h1
    have n1 : 0 ≤ frobNorm H := Real.sqrt_nonneg _
    have n2 : 0 ≤ frobNorm (normalProj U V H) := Real.sqrt_nonneg _
    rwa [Real.sqrt_mul hg, Real.sqrt_sq n1, Real.sqrt_sq n2] at h2
  have hmain : (1 - δ) * Real.sqrt g * frobNorm H ≤ (1 - δ) * nucNorm (normalProj U V H) := by
    rw [mul_assoc]
    exact mul_le_mul_of_nonneg_left hF (by linarith)
  have hA : frobInner A (lowRank U V σ + H) = frobInner A (lowRank U V σ) + frobInner A H :=
    gr_frobInner_add_right _ _ _
  unfold tiltObj
  rw [hA]
  linarith

/-- Lemma 6.10, growth: with `‖Δ‖ ≤ 1/2` the objective increases by at least `(√g/2) ‖H‖_F`. -/
theorem tiltObj_growth_half (U V : Matrix N K ℝ) (σ : K → ℝ) (hU : Uᵀ * U = 1) (hV : Vᵀ * V = 1)
    (hσ : ∀ k, 0 ≤ σ k) (A Δ : Matrix N N ℝ) (E : Set (N × N)) (g : ℝ)
    (hΔB : normalProj U V Δ = Δ) (hΔ : opNorm Δ ≤ 1 / 2)
    (hcert : ∀ q ∈ E, (polarFactor U V - A + Δ) q.1 q.2 = 0) (hg : 0 ≤ g)
    (hgap : ∀ H, SupportedOn E H → g * frobNorm H ^ 2 ≤ frobInner H (normalProj U V H))
    (H : Matrix N N ℝ) (hH : SupportedOn E H) :
    Real.sqrt g / 2 * frobNorm H ≤ tiltObj A (lowRank U V σ + H) - tiltObj A (lowRank U V σ) := by
  have h := tiltObj_growth U V σ hU hV hσ A Δ E (1 / 2) g hΔB hΔ (by norm_num) hcert hg hgap H hH
  calc Real.sqrt g / 2 * frobNorm H = (1 - 1 / 2) * Real.sqrt g * frobNorm H := by ring
    _ ≤ _ := h

/-- Lemma 6.10, uniqueness: `X` is the unique minimizer of `‖Y‖_* - ⟨A, Y⟩` among `Y` that agree with `X`
outside `E`. -/
theorem tiltObj_unique (U V : Matrix N K ℝ) (σ : K → ℝ) (hU : Uᵀ * U = 1) (hV : Vᵀ * V = 1)
    (hσ : ∀ k, 0 ≤ σ k) (A Δ : Matrix N N ℝ) (E : Set (N × N)) (δ g : ℝ)
    (hΔB : normalProj U V Δ = Δ) (hΔ : opNorm Δ ≤ δ) (hδ : δ < 1)
    (hcert : ∀ q ∈ E, (polarFactor U V - A + Δ) q.1 q.2 = 0) (hg : 0 < g)
    (hgap : ∀ H, SupportedOn E H → g * frobNorm H ^ 2 ≤ frobInner H (normalProj U V H))
    (Y : Matrix N N ℝ) (hY : SupportedOn E (Y - lowRank U V σ))
    (hmin : tiltObj A Y ≤ tiltObj A (lowRank U V σ)) : Y = lowRank U V σ := by
  have h := tiltObj_growth U V σ hU hV hσ A Δ E δ g hΔB hΔ hδ.le hcert hg.le hgap _ hY
  rw [add_sub_cancel] at h
  by_contra hne
  have hpos : 0 < frobNorm (Y - lowRank U V σ) := by
    have n1 : 0 ≤ frobNorm (Y - lowRank U V σ) := Real.sqrt_nonneg _
    refine lt_of_le_of_ne n1 (fun h0 => hne ?_)
    exact sub_eq_zero.mp (gr_frobNorm_eq_zero _ h0.symm)
  have h1 : 0 < (1 - δ) * Real.sqrt g * frobNorm (Y - lowRank U V σ) :=
    mul_pos (mul_pos (by linarith) (Real.sqrt_pos.mpr hg)) hpos
  linarith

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
  have h0 : ∀ M : Matrix N N ℝ, tiltObj 0 M = nucNorm M := by
    intro M
    simp [tiltObj, frobInner]
  refine tiltObj_unique U V σ hU hV hσ 0 Z E (opNorm Z) g hZB le_rfl hZ ?_ hg hgap Y hY ?_
  · intro q hq
    rw [sub_zero]
    exact hcert q hq
  · rw [h0, h0]
    exact hmin

end MCThreshold

end
