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

omit [DecidableEq K] in
/-- `normalProj` commutes with addition. -/
theorem cert_normalProj_add (U V : Matrix N K ℝ) (A B : Matrix N N ℝ) :
    normalProj U V (A + B) = normalProj U V A + normalProj U V B := by
  unfold normalProj
  rw [Matrix.mul_add, Matrix.add_mul]

omit [DecidableEq K] in
/-- `normalProj` commutes with scalar multiplication. -/
theorem cert_normalProj_smul (U V : Matrix N K ℝ) (c : ℝ) (A : Matrix N N ℝ) :
    normalProj U V (c • A) = c • normalProj U V A := by
  unfold normalProj
  rw [Matrix.mul_smul, Matrix.smul_mul]

/-- `1 - U Uᵀ` is idempotent when `U` has orthonormal columns. -/
theorem cert_proj_idem (U : Matrix N K ℝ) (hU : Uᵀ * U = 1) :
    (1 - U * Uᵀ) * (1 - U * Uᵀ) = 1 - U * Uᵀ := by
  have hA : (U * Uᵀ) * (U * Uᵀ) = U * Uᵀ := by
    rw [Matrix.mul_assoc, ← Matrix.mul_assoc Uᵀ, hU, Matrix.one_mul]
  rw [Matrix.sub_mul, Matrix.one_mul, Matrix.mul_sub (U * Uᵀ), Matrix.mul_one, hA, sub_self,
    sub_zero]

/-- `normalProj` is idempotent. -/
theorem cert_normalProj_idem (U V : Matrix N K ℝ) (hU : Uᵀ * U = 1) (hV : Vᵀ * V = 1)
    (H : Matrix N N ℝ) : normalProj U V (normalProj U V H) = normalProj U V H := by
  have hP := cert_proj_idem U hU
  have hQ := cert_proj_idem V hV
  unfold normalProj
  calc (1 - U * Uᵀ) * ((1 - U * Uᵀ) * H * (1 - V * Vᵀ)) * (1 - V * Vᵀ)
      = ((1 - U * Uᵀ) * (1 - U * Uᵀ)) * H * ((1 - V * Vᵀ) * (1 - V * Vᵀ)) := by
        simp only [Matrix.mul_assoc]
    _ = (1 - U * Uᵀ) * H * (1 - V * Vᵀ) := by rw [hP, hQ]

omit [DecidableEq N] in
/-- The trace inner product is the entrywise sum. -/
theorem cert_frobInner_eq (A B : Matrix N N ℝ) : frobInner A B = ∑ i, ∑ j, A i j * B i j := by
  unfold frobInner
  simp only [Matrix.trace, Matrix.diag_apply, Matrix.mul_apply, Matrix.transpose_apply]
  exact Finset.sum_comm

omit [Fintype N] in
/-- The entries on `I` of the combination of the matrix units of `I` are the coefficients. -/
theorem cert_emb_apply (I : Finset (N × N)) (c : ↥I → ℝ) (q : ↥I) :
    (∑ p : ↥I, c p • Matrix.single p.1.1 p.1.2 (1 : ℝ)) q.1.1 q.1.2 = c q := by
  rw [Matrix.sum_apply, Finset.sum_eq_single q]
  · rw [Matrix.smul_apply, Matrix.single_apply_same, smul_eq_mul, mul_one]
  · intro p _ hpq
    rw [Matrix.smul_apply,
      Matrix.single_apply_of_ne _ _ _ _ _ (fun h => hpq (Subtype.ext (Prod.ext h.1 h.2))),
      smul_zero]
  · intro h
    exact absurd (Finset.mem_univ q) h

omit [Fintype N] in
/-- The combination of the matrix units of `I` is supported on `I`. -/
theorem cert_emb_supported (I : Finset (N × N)) (c : ↥I → ℝ) :
    SupportedOn (↑I) (∑ p : ↥I, c p • Matrix.single p.1.1 p.1.2 (1 : ℝ)) := by
  intro i j hij
  rw [Matrix.sum_apply]
  refine Finset.sum_eq_zero fun p _ => ?_
  have hne : ¬(p.1.1 = i ∧ p.1.2 = j) := by
    intro h
    apply hij
    rw [← h.1, ← h.2]
    exact p.2
  rw [Matrix.smul_apply, Matrix.single_apply_of_ne _ _ _ _ _ hne, smul_zero]

/-- Existence of the interpolating normal matrices `F_p` on the gap event. -/
theorem exists_interpolants (U V : Matrix N K ℝ) (hU : Uᵀ * U = 1) (hV : Vᵀ * V = 1)
    (I : Finset (N × N)) (g : ℝ) (hg : 0 < g)
    (hgap : ∀ H, SupportedOn (↑I) H → g * frobNorm H ^ 2 ≤ frobInner H (normalProj U V H)) :
    ∃ F : N × N → Matrix N N ℝ, ∀ p ∈ I,
      normalProj U V (F p) = F p ∧ ∀ q ∈ I, F p q.1 q.2 = if p = q then 1 else 0 := by
  classical
  let emb : (↥I → ℝ) →ₗ[ℝ] Matrix N N ℝ :=
    Fintype.linearCombination ℝ (fun p : ↥I => Matrix.single p.1.1 p.1.2 (1 : ℝ))
  have hemb : ∀ c, emb c = ∑ p : ↥I, c p • Matrix.single p.1.1 p.1.2 (1 : ℝ) := fun c => rfl
  let Φ : (↥I → ℝ) →ₗ[ℝ] (↥I → ℝ) :=
    { toFun := fun c q => normalProj U V (emb c) q.1.1 q.1.2
      map_add' := fun a b => by
        funext q
        simp only [map_add, cert_normalProj_add, Matrix.add_apply, Pi.add_apply]
      map_smul' := fun a b => by
        funext q
        simp only [map_smul, cert_normalProj_smul, Matrix.smul_apply, Pi.smul_apply,
          RingHom.id_apply] }
  have hinj : Function.Injective Φ := by
    rw [injective_iff_map_eq_zero]
    intro c hc
    have hsupp : SupportedOn (↑I) (emb c) := by
      rw [hemb]
      exact cert_emb_supported I c
    have hinner : frobInner (emb c) (normalProj U V (emb c)) = 0 := by
      rw [cert_frobInner_eq]
      refine Finset.sum_eq_zero fun i _ => Finset.sum_eq_zero fun j _ => ?_
      by_cases hij : (i, j) ∈ I
      · have h0 : normalProj U V (emb c) i j = 0 := congrFun hc ⟨(i, j), hij⟩
        rw [h0, mul_zero]
      · rw [hsupp i j hij, zero_mul]
    have hle := hgap (emb c) hsupp
    rw [hinner] at hle
    have hsq : frobNorm (emb c) ^ 2 = ∑ i, ∑ j, emb c i j ^ 2 :=
      Real.sq_sqrt (Finset.sum_nonneg fun i _ => Finset.sum_nonneg fun j _ => sq_nonneg _)
    rw [hsq] at hle
    have hsum : ∑ i, ∑ j, emb c i j ^ 2 = 0 :=
      le_antisymm (nonpos_of_mul_nonpos_right hle hg)
        (Finset.sum_nonneg fun i _ => Finset.sum_nonneg fun j _ => sq_nonneg _)
    funext q
    have h1 := (Finset.sum_eq_zero_iff_of_nonneg
      (fun i _ => Finset.sum_nonneg fun j _ => sq_nonneg (emb c i j))).mp hsum q.1.1
        (Finset.mem_univ _)
    have h2 := (Finset.sum_eq_zero_iff_of_nonneg
      (fun j _ => sq_nonneg (emb c q.1.1 j))).mp h1 q.1.2 (Finset.mem_univ _)
    have h3 : emb c q.1.1 q.1.2 = c q := by
      rw [hemb]
      exact cert_emb_apply I c q
    rw [h3] at h2
    exact pow_eq_zero_iff two_ne_zero |>.mp h2
  have hsurj : Function.Surjective Φ := LinearMap.injective_iff_surjective.mp hinj
  choose c hc using fun p : ↥I => hsurj (Pi.single p 1)
  refine ⟨fun p => if h : p ∈ I then normalProj U V (emb (c ⟨p, h⟩)) else 0, fun p hp => ?_⟩
  simp only [hp, ↓reduceDIte]
  refine ⟨cert_normalProj_idem U V hU hV _, fun q hq => ?_⟩
  have h : normalProj U V (emb (c ⟨p, hp⟩)) q.1 q.2
      = (Pi.single ⟨p, hp⟩ 1 : ↥I → ℝ) ⟨q, hq⟩ := congrFun (hc ⟨p, hp⟩) ⟨q, hq⟩
  rw [h, Pi.single_apply]
  by_cases hpq : p = q
  · subst hpq
    simp
  · have hne : (⟨q, hq⟩ : ↥I) ≠ ⟨p, hp⟩ := fun e => hpq (congrArg Subtype.val e).symm
    simp [hpq, hne]

set_option linter.unusedSectionVars false in
/-- `B Δ = Δ`. -/
theorem normalProj_tiltRepair (U V : Matrix N K ℝ) (I : Finset (N × N)) (t : N × N → ℝ) (θ : ℝ)
    (r : Matrix N N ℝ) (F : N × N → Matrix N N ℝ) (hF : ∀ p ∈ I, normalProj U V (F p) = F p) :
    normalProj U V (tiltRepair I t θ r F) = tiltRepair I t θ r F := by
  unfold tiltRepair normalProj
  rw [Matrix.mul_neg, Matrix.neg_mul, Matrix.mul_sum, Matrix.sum_mul]
  congr 1
  refine Finset.sum_congr rfl fun p hp => ?_
  rw [Matrix.mul_smul, Matrix.smul_mul]
  exact congrArg _ (hF p hp)

set_option linter.unusedSectionVars false in
/-- `S - A + Δ` vanishes on the retained cells. -/
theorem tiltRepair_cancel (U V : Matrix N K ℝ) (A : Matrix N N ℝ) (I : Finset (N × N))
    (t : N × N → ℝ) (θ : ℝ) (hθ : θ < 1) (r : Matrix N N ℝ) (F : N × N → Matrix N N ℝ)
    (hF : ∀ p ∈ I, ∀ q ∈ I, F p q.1 q.2 = if p = q then 1 else 0)
    (hr : ∀ q ∈ I, r q.1 q.2 = (polarFactor U V - A) q.1 q.2) :
    ∀ q ∈ I, t q = 1 → (polarFactor U V - A + tiltRepair I t θ r F) q.1 q.2 = 0 := by
  intro q hq ht
  have h : tiltRepair I t θ r F q.1 q.2 = -((t q - θ) * r q.1 q.2 / (1 - θ)) := by
    unfold tiltRepair
    rw [Matrix.neg_apply, Matrix.sum_apply, Finset.sum_eq_single q]
    · rw [Matrix.smul_apply, hF q hq q hq]
      simp
    · intro p hp hpq
      rw [Matrix.smul_apply, hF p hp q hq]
      simp [hpq]
    · intro h
      exact absurd hq h
  have hθ' : (1 - θ) ≠ 0 := by linarith
  rw [Matrix.add_apply, h, ht, mul_div_cancel_left₀ _ hθ', hr q hq, add_neg_cancel]

end MCThreshold

end
