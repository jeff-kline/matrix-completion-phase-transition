module

public import MCThreshold.Growth
public import MCThreshold.Certificate

/-!
# Section 6.5 assembled: the tilted certificate gives sharp growth and exact recovery

Deterministic form of Lemma 6.10 with the certificate of Section 6.5. The probabilistic inputs are
hypotheses: the gap event of Lemma 6.8 (`hgap`), the bound `‖Δ‖ ≤ 1/2` of Lemma 6.9 (`hΔ`), and the coupling
that puts the actual erasures `E` inside the retained pilot erasures (`hE`).
-/

@[expose] public section

namespace MCThreshold

open Matrix

variable {N K : Type*} [Fintype N] [DecidableEq N] [Fintype K] [DecidableEq K]

/-- Lemma 6.10 with the tilted certificate: growth `(√g/2)‖H‖_F` for every `H` vanishing on the
observations, and `X` the unique minimizer of the tilted objective under the observation constraints. -/
theorem tilted_recovery (U V : Matrix N K ℝ) (σ : K → ℝ) (hU : Uᵀ * U = 1) (hV : Vᵀ * V = 1)
    (hσ : ∀ k, 0 ≤ σ k) (A : Matrix N N ℝ) (I : Finset (N × N)) (t : N × N → ℝ) (θ : ℝ)
    (hθ : θ < 1) (r : Matrix N N ℝ) (hr : ∀ q ∈ I, r q.1 q.2 = (polarFactor U V - A) q.1 q.2)
    (g : ℝ) (hg : 0 < g)
    (hgap : ∀ H, SupportedOn (↑I) H → g * frobNorm H ^ 2 ≤ frobInner H (normalProj U V H))
    (F : N × N → Matrix N N ℝ) (hFB : ∀ p ∈ I, normalProj U V (F p) = F p)
    (hF : ∀ p ∈ I, ∀ q ∈ I, F p q.1 q.2 = if p = q then 1 else 0)
    (hΔ : opNorm (tiltRepair I t θ r F) ≤ 1 / 2)
    (E : Set (N × N)) (hE : ∀ q ∈ E, q ∈ I ∧ t q = 1) :
    (∀ H, SupportedOn E H →
      Real.sqrt g / 2 * frobNorm H ≤ tiltObj A (lowRank U V σ + H) - tiltObj A (lowRank U V σ)) ∧
    (∀ Y, SupportedOn E (Y - lowRank U V σ) → tiltObj A Y ≤ tiltObj A (lowRank U V σ) →
      Y = lowRank U V σ) := by
  have hΔB := normalProj_tiltRepair U V I t θ r F hFB
  have hcert : ∀ q ∈ E, (polarFactor U V - A + tiltRepair I t θ r F) q.1 q.2 = 0 :=
    fun q hq => tiltRepair_cancel U V A I t θ hθ r F hF hr q (hE q hq).1 (hE q hq).2
  have hgapE : ∀ H, SupportedOn E H → g * frobNorm H ^ 2 ≤ frobInner H (normalProj U V H) := by
    intro H hH
    refine hgap H (fun i j hij => hH i j (fun h => hij ?_))
    exact Finset.mem_coe.mpr (hE _ h).1
  refine ⟨fun H hH => ?_, fun Y hY hmin => ?_⟩
  · exact tiltObj_growth_half U V σ hU hV hσ A _ E g hΔB hΔ hcert hg.le hgapE H hH
  · exact tiltObj_unique U V σ hU hV hσ A _ E (1 / 2) g hΔB hΔ (by norm_num) hcert hg hgapE Y hY hmin

/-- Non-vacuity: an instance (`N = Fin 2`, `K = Fin 1`, `U = V = e₀`, `σ = 1`, `A = S`, `I = E = {(1,1)}`,
`t = 1`, `θ = 0`, `r = 0`, `g = 1`, `F = e₁e₁ᵀ`) satisfying every hypothesis of `tilted_recovery`. -/
theorem tilted_recovery_nonvacuous :
    let U : Matrix (Fin 2) (Fin 1) ℝ := fun i _ => if i = 0 then 1 else 0
    let I : Finset (Fin 2 × Fin 2) := {(1, 1)}
    let F : Fin 2 × Fin 2 → Matrix (Fin 2) (Fin 2) ℝ := fun _ i j => if i = 1 ∧ j = 1 then 1 else 0
    Uᵀ * U = 1 ∧
      (∀ q ∈ I, (0 : Matrix (Fin 2) (Fin 2) ℝ) q.1 q.2 = (polarFactor U U - polarFactor U U) q.1 q.2) ∧
      (∀ H, SupportedOn (↑I) H → 1 * frobNorm H ^ 2 ≤ frobInner H (normalProj U U H)) ∧
      (∀ p ∈ I, normalProj U U (F p) = F p) ∧
      (∀ p ∈ I, ∀ q ∈ I, F p q.1 q.2 = if p = q then 1 else 0) ∧
      opNorm (tiltRepair I (fun _ => 1) 0 0 F) ≤ 1 / 2 ∧
      (∀ q ∈ (↑I : Set (Fin 2 × Fin 2)), q ∈ I ∧ (fun _ => (1 : ℝ)) q = 1) := by
  intro U I F
  have hU0 : ∀ k, U 0 k = 1 := fun _ => rfl
  have hU1 : ∀ k, U 1 k = 0 := fun _ => rfl
  have key : ∀ H : Matrix (Fin 2) (Fin 2) ℝ, SupportedOn (↑I) H → normalProj U U H = H := by
    intro H hH
    have h00 : H 0 0 = 0 := hH 0 0 (by simp [I])
    have h01 : H 0 1 = 0 := hH 0 1 (by simp [I])
    have h10 : H 1 0 = 0 := hH 1 0 (by simp [I])
    have hUH : Uᵀ * H = 0 := by
      ext k j
      rw [Matrix.mul_apply, Fin.sum_univ_two, Matrix.transpose_apply, Matrix.transpose_apply,
        hU0 k, hU1 k]
      fin_cases j <;> simp [h00, h01]
    have hHU : H * U = 0 := by
      ext i k
      rw [Matrix.mul_apply, Fin.sum_univ_two, hU0 k, hU1 k]
      fin_cases i <;> simp [h00, h10]
    unfold normalProj
    rw [Matrix.sub_mul, Matrix.one_mul, Matrix.mul_assoc U, hUH, Matrix.mul_zero, sub_zero,
      Matrix.mul_sub, Matrix.mul_one, ← Matrix.mul_assoc, hHU, Matrix.zero_mul, sub_zero]
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_⟩
  · ext i j
    fin_cases i
    fin_cases j
    change (Uᵀ * U) 0 0 = (1 : Matrix (Fin 1) (Fin 1) ℝ) 0 0
    rw [Matrix.mul_apply, Fin.sum_univ_two, Matrix.transpose_apply, Matrix.transpose_apply, hU0 0,
      hU1 0, Matrix.one_apply_eq, mul_one, mul_zero, add_zero]
  · intro q _
    simp
  · intro H hH
    rw [key H hH, gr_frobInner_self, one_mul]
  · intro p _
    refine key _ (fun i j hij => ?_)
    have h : ¬(i = 1 ∧ j = 1) := fun h => hij (by simp [I, h.1, h.2])
    simp [F, h]
  · intro p hp q hq
    obtain rfl : p = (1, 1) := Finset.mem_singleton.mp hp
    obtain rfl : q = (1, 1) := Finset.mem_singleton.mp hq
    simp [F]
  · have h : tiltRepair I (fun _ => 1) 0 0 F = 0 := by
      unfold tiltRepair
      simp
    rw [h, gr_opNorm_zero]
    norm_num
  · exact fun q hq => ⟨hq, rfl⟩

/-- Non-vacuity, applied: `tilted_recovery` holds on the instance of `tilted_recovery_nonvacuous` with
`σ = 1`, `θ = 0`, `g = 1`, so all of its hypotheses are met together. -/
theorem tilted_recovery_instance :
    let U : Matrix (Fin 2) (Fin 1) ℝ := fun i _ => if i = 0 then 1 else 0
    let I : Finset (Fin 2 × Fin 2) := {(1, 1)}
    (∀ H, SupportedOn (↑I) H →
      Real.sqrt 1 / 2 * frobNorm H ≤ tiltObj (polarFactor U U) (lowRank U U (fun _ => 1) + H) -
        tiltObj (polarFactor U U) (lowRank U U (fun _ => 1))) ∧
    (∀ Y, SupportedOn (↑I) (Y - lowRank U U (fun _ => 1)) →
      tiltObj (polarFactor U U) Y ≤ tiltObj (polarFactor U U) (lowRank U U (fun _ => 1)) →
        Y = lowRank U U (fun _ => 1)) := by
  intro U I
  have h := tilted_recovery_nonvacuous
  dsimp only at h
  obtain ⟨hU, hr, hgap, hFB, hF, hΔ, hE⟩ := h
  exact tilted_recovery U U (fun _ => 1) hU hU (fun _ => zero_le_one) (polarFactor U U) I (fun _ => 1) 0
    zero_lt_one 0 hr 1 zero_lt_one hgap _ hFB hF hΔ (↑I) hE

end MCThreshold

end
