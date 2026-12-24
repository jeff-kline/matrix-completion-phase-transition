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

open scoped Matrix.Norms.L2Operator

omit [DecidableEq m] in
private lemma nn_opNorm_eq (A : Matrix m n ℝ) : opNorm A = ‖A‖ := rfl

omit [DecidableEq m] in
private lemma nn_eig_nonneg (Y : Matrix m n ℝ) (i : n) :
    0 ≤ (Matrix.isHermitian_conjTranspose_mul_self Y).eigenvalues i :=
  (Matrix.posSemidef_conjTranspose_mul_self Y).eigenvalues_nonneg i

omit [DecidableEq m] in
private lemma nn_nucNorm_nonneg (Y : Matrix m n ℝ) : 0 ≤ nucNorm Y :=
  Finset.sum_nonneg fun _ _ => Real.sqrt_nonneg _

omit [DecidableEq m] in
/-- Orthogonal diagonalization of `Yᵀ Y`. -/
private lemma nn_data (Y : Matrix m n ℝ) :
    ∃ Q : Matrix n n ℝ, Qᵀ * Q = 1 ∧ Q * Qᵀ = 1 ∧
      (Y * Q)ᵀ * (Y * Q) = diagonal (Matrix.isHermitian_conjTranspose_mul_self Y).eigenvalues := by
  set hA := Matrix.isHermitian_conjTranspose_mul_self Y with hAdef
  set Q : Matrix n n ℝ := (hA.eigenvectorUnitary : Matrix n n ℝ) with hQ
  have h1 : Qᵀ * Q = 1 := Unitary.coe_star_mul_self hA.eigenvectorUnitary
  have h2 : Q * Qᵀ = 1 := Unitary.coe_mul_star_self hA.eigenvectorUnitary
  have h3 : (Yᴴ * Y) * Q = Q * diagonal hA.eigenvalues := by
    ext i j
    have h := congrFun (hA.mulVec_eigenvectorBasis j) i
    rw [Matrix.mul_diagonal]
    simp only [Matrix.mulVec, dotProduct, Pi.smul_apply, smul_eq_mul] at h
    rw [Matrix.mul_apply]
    simp only [hQ, Matrix.IsHermitian.eigenvectorUnitary_apply]
    rw [h, mul_comm]
  refine ⟨Q, h1, h2, ?_⟩
  have h4 : (Yᵀ * Y) * Q = Q * diagonal hA.eigenvalues := h3
  calc (Y * Q)ᵀ * (Y * Q) = Qᵀ * ((Yᵀ * Y) * Q) := by
        simp only [Matrix.transpose_mul, Matrix.mul_assoc]
    _ = Qᵀ * (Q * diagonal hA.eigenvalues) := by rw [h4]
    _ = diagonal hA.eigenvalues := by rw [← Matrix.mul_assoc, h1, Matrix.one_mul]

omit [DecidableEq m] in
private lemma nn_norm_le_one (M : Matrix m n ℝ) (v : n → ℝ) (h : Mᵀ * M = diagonal v)
    (hv : ∀ i, ‖v i‖ ≤ 1) : ‖M‖ ≤ 1 := by
  have h1 : ‖M‖ * ‖M‖ ≤ 1 := by
    rw [← Matrix.l2_opNorm_conjTranspose_mul_self, Matrix.conjTranspose_eq_transpose_of_trivial, h,
      Matrix.l2_opNorm_diagonal]
    exact (pi_norm_le_iff_of_nonneg zero_le_one).mpr hv
  nlinarith [norm_nonneg M]

omit [DecidableEq m] in
private lemma nn_col_norm_le (Z : Matrix m n ℝ) (Q : Matrix n n ℝ) (hQ : Qᵀ * Q = 1) (i : n) :
    Real.sqrt (∑ k, (Z * Q) k i ^ 2) ≤ ‖Z‖ := by
  set q : EuclideanSpace ℝ n := WithLp.toLp 2 (fun j => Q j i) with hq
  have hq1 : ‖q‖ = 1 := by
    have h := congrFun (congrFun hQ i) i
    rw [Matrix.mul_apply, Matrix.one_apply_eq] at h
    rw [EuclideanSpace.norm_eq]
    have : ∑ j, ‖q j‖ ^ 2 = 1 := by
      rw [← h]
      refine Finset.sum_congr rfl fun j _ => ?_
      simp [hq, sq]
    rw [this, Real.sqrt_one]
  have h := Matrix.l2_opNorm_mulVec Z q
  rw [hq1, mul_one, EuclideanSpace.norm_eq] at h
  refine le_trans (le_of_eq ?_) h
  congr 1
  refine Finset.sum_congr rfl fun k _ => ?_
  simp [hq, Matrix.mul_apply, Matrix.mulVec, dotProduct]

private lemma nn_eig_congr {E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℝ E]
    [FiniteDimensional ℝ E] {k : ℕ} (hk : Module.finrank ℝ E = k) {S S' : E →ₗ[ℝ] E}
    (h : S = S') (hS : S.IsSymmetric) (hS' : S'.IsSymmetric) :
    hS.eigenvalues hk = hS'.eigenvalues hk := by
  subst h
  rfl

/-- The nuclear norm is the sum of Mathlib's singular values of the linear map of `A`. -/
theorem nucNorm_eq_sum_singularValues (A : Matrix m n ℝ) :
    nucNorm A = ∑ k ∈ Finset.range (Fintype.card n), (Matrix.toEuclideanLin A).singularValues k := by
  set hA := Matrix.isHermitian_conjTranspose_mul_self A with hAdef
  have hk : Module.finrank ℝ (EuclideanSpace ℝ n) = Fintype.card n := finrank_euclideanSpace
  have hop : (Matrix.toEuclideanLin A).adjoint ∘ₗ Matrix.toEuclideanLin A
      = Matrix.toEuclideanLin (Aᴴ * A) := by
    rw [← Matrix.toEuclideanLin_conjTranspose_eq_adjoint, Matrix.toLpLin_mul_same]
  have hev : (Matrix.toEuclideanLin A).isSymmetric_adjoint_comp_self.eigenvalues hk
      = hA.eigenvalues₀ :=
    nn_eig_congr hk hop _ _
  have hsv : ∀ i : Fin (Fintype.card n),
      (Matrix.toEuclideanLin A).singularValues i = Real.sqrt (hA.eigenvalues₀ i) := by
    intro i
    rw [(Matrix.toEuclideanLin A).singularValues_fin hk i, hev]
  rw [← Fin.sum_univ_eq_sum_range]
  simp only [hsv]
  unfold nucNorm
  exact Equiv.sum_comp (Fintype.equivOfCardEq (Fintype.card_fin (Fintype.card n))).symm
    (fun i => Real.sqrt (hA.eigenvalues₀ i))

-- The frozen signature carries `[DecidableEq m]`, which the proof does not need.
set_option linter.unusedSectionVars false in
/-- Trace duality: `⟨Z, Y⟩ ≤ ‖Z‖ ‖Y‖_*`. -/
theorem frobInner_le_opNorm_mul_nucNorm (Z Y : Matrix m n ℝ) :
    frobInner Z Y ≤ opNorm Z * nucNorm Y := by
  obtain ⟨Q, h1, h2, h3⟩ := nn_data Y
  have htr : frobInner Z Y = ∑ i, ∑ k, (Z * Q) k i * (Y * Q) k i := by
    have e : frobInner Z Y = ((Z * Q)ᵀ * (Y * Q)).trace := by
      unfold frobInner
      rw [Matrix.transpose_mul, Matrix.mul_assoc, Matrix.trace_mul_comm Qᵀ, Matrix.mul_assoc,
        Matrix.mul_assoc, h2, Matrix.mul_one]
    rw [e]
    simp only [Matrix.trace, Matrix.diag_apply, Matrix.mul_apply (M := (Z * Q)ᵀ),
      Matrix.transpose_apply]
  rw [htr, nn_opNorm_eq]
  unfold nucNorm
  rw [Finset.mul_sum]
  refine Finset.sum_le_sum fun i _ => ?_
  have hY : ∑ k, (Y * Q) k i ^ 2 = (Matrix.isHermitian_conjTranspose_mul_self Y).eigenvalues i := by
    have h := congrFun (congrFun h3 i) i
    rw [Matrix.mul_apply, Matrix.diagonal_apply_eq] at h
    rw [← h]
    refine Finset.sum_congr rfl fun k _ => ?_
    rw [Matrix.transpose_apply, sq]
  refine le_trans (Real.sum_mul_le_sqrt_mul_sqrt _ _ _) ?_
  rw [hY]
  exact mul_le_mul_of_nonneg_right (nn_col_norm_le Z Q h1 i) (Real.sqrt_nonneg _)

-- The frozen signature carries `[DecidableEq m]`, which the proof does not need.
set_option linter.unusedSectionVars false in
/-- A norming matrix (polar factor) for `Y`: operator norm at most one, pairing with `Y` equal to `‖Y‖_*`,
killing the kernel of `Y`, and fixed by every left factor that fixes `Y`. -/
theorem exists_norming (Y : Matrix m n ℝ) :
    ∃ W : Matrix m n ℝ, opNorm W ≤ 1 ∧ frobInner W Y = nucNorm Y ∧
      (∀ v : n → ℝ, Y *ᵥ v = 0 → W *ᵥ v = 0) ∧ (∀ P : Matrix m m ℝ, P * Y = Y → P * W = W) := by
  obtain ⟨Q, h1, h2, h3⟩ := nn_data Y
  set ev := (Matrix.isHermitian_conjTranspose_mul_self Y).eigenvalues with hev
  set d : n → ℝ := fun i => (Real.sqrt (ev i))⁻¹ with hd
  have hdl : ∀ i, d i * ev i = Real.sqrt (ev i) := by
    intro i
    simp only [hd]
    rw [inv_mul_eq_div, Real.div_sqrt]
  refine ⟨Y * Q * diagonal d * Qᵀ, ?_, ?_, ?_, ?_⟩
  · rw [nn_opNorm_eq]
    have ha : ‖Y * Q * diagonal d‖ ≤ 1 := by
      refine nn_norm_le_one _ (fun i => d i * ev i * d i) ?_ ?_
      · rw [Matrix.transpose_mul, Matrix.diagonal_transpose, Matrix.mul_assoc,
          ← Matrix.mul_assoc ((Y * Q)ᵀ), h3, Matrix.diagonal_mul_diagonal,
          Matrix.diagonal_mul_diagonal]
        simp only [mul_assoc]
      · intro i
        rw [hdl]
        simp only [hd]
        by_cases h : Real.sqrt (ev i) = 0
        · simp [h]
        · simp [mul_inv_cancel₀ h]
    have hb : ‖Qᵀ‖ ≤ 1 := by
      refine nn_norm_le_one _ (fun _ => 1) ?_ (fun _ => by simp)
      rw [Matrix.transpose_transpose, h2, Matrix.diagonal_one]
    refine le_trans (Matrix.l2_opNorm_mul _ _) ?_
    have := mul_le_mul ha hb (norm_nonneg _) zero_le_one
    rwa [mul_one] at this
  · unfold frobInner nucNorm
    have e : (Y * Q * diagonal d * Qᵀ)ᵀ * Y = Q * (diagonal d * (Y * Q)ᵀ * Y) := by
      simp only [Matrix.transpose_mul, Matrix.transpose_transpose, Matrix.diagonal_transpose,
        Matrix.mul_assoc]
    have e2 : diagonal d * (Y * Q)ᵀ * Y * Q = diagonal d * diagonal ev := by
      rw [← h3]
      simp only [Matrix.mul_assoc]
    rw [e, Matrix.trace_mul_comm, e2, Matrix.diagonal_mul_diagonal, Matrix.trace_diagonal]
    exact Finset.sum_congr rfl fun i _ => hdl i
  · intro v hv
    set w : n → ℝ := Qᵀ *ᵥ v with hw
    have hdw : diagonal ev *ᵥ w = 0 := by
      rw [← h3, hw, Matrix.mulVec_mulVec]
      have e : (Y * Q)ᵀ * (Y * Q) * Qᵀ = (Y * Q)ᵀ * Y := by
        rw [Matrix.mul_assoc, Matrix.mul_assoc Y, h2, Matrix.mul_one]
      rw [e, ← Matrix.mulVec_mulVec, hv, Matrix.mulVec_zero]
    have hz : diagonal d *ᵥ w = 0 := by
      funext i
      have h := congrFun hdw i
      rw [Matrix.mulVec_diagonal, Pi.zero_apply] at h
      rw [Matrix.mulVec_diagonal, Pi.zero_apply]
      rcases mul_eq_zero.mp h with h | h
      · simp [hd, h]
      · rw [h, mul_zero]
    rw [← Matrix.mulVec_mulVec, ← hw, ← Matrix.mulVec_mulVec, hz, Matrix.mulVec_zero]
  · intro P hP
    simp only [← Matrix.mul_assoc, hP]

-- The frozen signature carries `[DecidableEq m]`, which the proof does not need.
set_option linter.unusedSectionVars false in
/-- `‖Y‖_F ≤ ‖Y‖_*`. -/
theorem frobNorm_le_nucNorm (Y : Matrix m n ℝ) : frobNorm Y ≤ nucNorm Y := by
  unfold frobNorm
  rw [Real.sqrt_le_iff]
  refine ⟨nn_nucNorm_nonneg Y, ?_⟩
  have h : ∑ i, ∑ j, Y i j ^ 2 = ∑ i, (Matrix.isHermitian_conjTranspose_mul_self Y).eigenvalues i := by
    have h1 := (Matrix.isHermitian_conjTranspose_mul_self Y).trace_eq_sum_eigenvalues
    simp only [RCLike.ofReal_real_eq_id, id_eq] at h1
    rw [← h1, Finset.sum_comm]
    simp only [Matrix.trace, Matrix.diag_apply, Matrix.mul_apply,
      Matrix.conjTranspose_eq_transpose_of_trivial, Matrix.transpose_apply, sq]
  rw [h]
  unfold nucNorm
  refine le_trans (le_of_eq ?_)
    (Finset.sum_sq_le_sq_sum_of_nonneg fun i _ => Real.sqrt_nonneg _)
  exact Finset.sum_congr rfl fun i _ => (Real.sq_sqrt (nn_eig_nonneg Y i)).symm

end MCThreshold

end
