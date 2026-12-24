module

public import MCThreshold.NucNorm

/-!
# The subgradient inequality for the nuclear norm at `X = U diag(σ) Vᵀ`

For `U, V` with orthonormal columns and `σ ≥ 0`:
`‖X + H‖_* ≥ ‖X‖_* + ⟨S, H⟩ + ‖B H‖_*` with `S = U Vᵀ` and `B` the normal projection
(the inequality half of Lemma 5.1, used in Lemmas 5.3 and 6.10).
-/

@[expose] public section

namespace MCThreshold

open Matrix

variable {N K : Type*} [Fintype N] [DecidableEq N] [Fintype K] [DecidableEq K]

omit [Fintype N] [DecidableEq K] in
theorem gr_proj_transpose (U : Matrix N K ℝ) : (1 - U * Uᵀ)ᵀ = 1 - U * Uᵀ := by
  rw [transpose_sub, transpose_one, transpose_mul, transpose_transpose]

theorem gr_proj_mul (U : Matrix N K ℝ) (hU : Uᵀ * U = 1) : (1 - U * Uᵀ) * U = 0 := by
  rw [Matrix.sub_mul, Matrix.one_mul, Matrix.mul_assoc, hU, Matrix.mul_one, sub_self]

theorem gr_mul_proj (U : Matrix N K ℝ) (hU : Uᵀ * U = 1) : Uᵀ * (1 - U * Uᵀ) = 0 := by
  rw [Matrix.mul_sub, Matrix.mul_one, ← Matrix.mul_assoc, hU, Matrix.one_mul, sub_self]

theorem gr_proj_idem (U : Matrix N K ℝ) (hU : Uᵀ * U = 1) :
    (1 - U * Uᵀ) * (1 - U * Uᵀ) = 1 - U * Uᵀ := by
  calc (1 - U * Uᵀ) * (1 - U * Uᵀ) = (1 - U * Uᵀ) - (1 - U * Uᵀ) * U * Uᵀ := by
        rw [Matrix.mul_sub, Matrix.mul_one, ← Matrix.mul_assoc]
    _ = 1 - U * Uᵀ := by rw [gr_proj_mul U hU, Matrix.zero_mul, sub_zero]

theorem gr_normalProj_idem (U V : Matrix N K ℝ) (hU : Uᵀ * U = 1) (hV : Vᵀ * V = 1)
    (H : Matrix N N ℝ) : normalProj U V (normalProj U V H) = normalProj U V H := by
  unfold normalProj
  rw [show (1 - U * Uᵀ) * ((1 - U * Uᵀ) * H * (1 - V * Vᵀ)) * (1 - V * Vᵀ)
      = ((1 - U * Uᵀ) * (1 - U * Uᵀ)) * H * ((1 - V * Vᵀ) * (1 - V * Vᵀ)) by
    simp only [Matrix.mul_assoc], gr_proj_idem U hU, gr_proj_idem V hV]

theorem gr_normalProj_lowRank (U V : Matrix N K ℝ) (σ : K → ℝ) (hU : Uᵀ * U = 1) :
    normalProj U V (lowRank U V σ) = 0 := by
  unfold normalProj lowRank
  rw [← Matrix.mul_assoc, ← Matrix.mul_assoc, gr_proj_mul U hU, Matrix.zero_mul, Matrix.zero_mul,
    Matrix.zero_mul]

omit [DecidableEq K] in
theorem gr_frobInner_proj (U V : Matrix N K ℝ) (A B : Matrix N N ℝ) :
    frobInner (normalProj U V A) B = frobInner A (normalProj U V B) := by
  unfold frobInner normalProj
  rw [transpose_mul, transpose_mul, gr_proj_transpose, gr_proj_transpose,
    Matrix.mul_assoc (1 - V * Vᵀ), trace_mul_comm]
  simp only [Matrix.mul_assoc]

omit [DecidableEq N] in
theorem gr_frobInner_add_left (A B C : Matrix N N ℝ) :
    frobInner (A + B) C = frobInner A C + frobInner B C := by
  unfold frobInner
  rw [transpose_add, Matrix.add_mul, trace_add]

omit [DecidableEq N] in
theorem gr_frobInner_add_right (A B C : Matrix N N ℝ) :
    frobInner A (B + C) = frobInner A B + frobInner A C := by
  unfold frobInner
  rw [Matrix.mul_add, trace_add]

omit [DecidableEq N] in
theorem gr_frobInner_polar_lowRank (U V : Matrix N K ℝ) (σ : K → ℝ) (hU : Uᵀ * U = 1)
    (hV : Vᵀ * V = 1) : frobInner (polarFactor U V) (lowRank U V σ) = ∑ k, σ k := by
  unfold frobInner polarFactor lowRank
  have h : (U * Vᵀ)ᵀ * (U * diagonal σ * Vᵀ) = V * (diagonal σ * Vᵀ) := by
    rw [transpose_mul, transpose_transpose, Matrix.mul_assoc V, Matrix.mul_assoc U,
      ← Matrix.mul_assoc Uᵀ, hU, Matrix.one_mul]
  rw [h, trace_mul_comm, Matrix.mul_assoc, hV, Matrix.mul_one, trace_diagonal]

omit [DecidableEq N] in
theorem gr_norm_sq (v : N → ℝ) : ‖(WithLp.toLp 2 v : EuclideanSpace ℝ N)‖ ^ 2 = v ⬝ᵥ v := by
  rw [EuclideanSpace.real_norm_sq_eq]
  simp [dotProduct, sq]

theorem gr_opNorm_le_one (M : Matrix N N ℝ) (h : ∀ v : N → ℝ, (M *ᵥ v) ⬝ᵥ (M *ᵥ v) ≤ v ⬝ᵥ v) :
    opNorm M ≤ 1 := by
  unfold opNorm
  refine ContinuousLinearMap.opNorm_le_bound _ zero_le_one (fun x => ?_)
  rw [one_mul]
  refine (sq_le_sq₀ (norm_nonneg _) (norm_nonneg _)).mp ?_
  change ‖(WithLp.toLp 2 (M *ᵥ WithLp.ofLp x) : EuclideanSpace ℝ N)‖ ^ 2
    ≤ ‖(WithLp.toLp 2 (WithLp.ofLp x) : EuclideanSpace ℝ N)‖ ^ 2
  rw [gr_norm_sq, gr_norm_sq]
  exact h _

theorem gr_dot_le (M : Matrix N N ℝ) (h : opNorm M ≤ 1) (v : N → ℝ) :
    (M *ᵥ v) ⬝ᵥ (M *ᵥ v) ≤ v ⬝ᵥ v := by
  have h1 := ((Matrix.toEuclideanLin (𝕜 := ℝ) (m := N) (n := N)).trans
    LinearMap.toContinuousLinearMap M).le_of_opNorm_le h (WithLp.toLp 2 v)
  rw [one_mul] at h1
  have h2 := pow_le_pow_left₀ (norm_nonneg _) h1 2
  change ‖(WithLp.toLp 2 (M *ᵥ v) : EuclideanSpace ℝ N)‖ ^ 2
    ≤ ‖(WithLp.toLp 2 v : EuclideanSpace ℝ N)‖ ^ 2 at h2
  rwa [gr_norm_sq, gr_norm_sq] at h2

theorem gr_opNorm_zero : opNorm (0 : Matrix N N ℝ) = 0 := by
  unfold opNorm
  rw [map_zero, norm_zero]

omit [DecidableEq N] in
theorem gr_dot_mulVec (M L : Matrix N N ℝ) (v w : N → ℝ) :
    (M *ᵥ v) ⬝ᵥ (L *ᵥ w) = v ⬝ᵥ ((Mᵀ * L) *ᵥ w) := by
  rw [← mulVec_mulVec, dotProduct_mulVec v, vecMul_transpose]

/-- `‖S + W‖ ≤ 1` when `W` lies in the normal space and `‖W‖ ≤ 1`. -/
theorem opNorm_polarFactor_add_le (U V : Matrix N K ℝ) (hU : Uᵀ * U = 1) (hV : Vᵀ * V = 1)
    (W : Matrix N N ℝ) (hW : opNorm W ≤ 1) (hWB : normalProj U V W = W) :
    opNorm (polarFactor U V + W) ≤ 1 := by
  refine gr_opNorm_le_one _ (fun v => ?_)
  have hW2 : (1 - U * Uᵀ) * W * (1 - V * Vᵀ) = W := hWB
  have hUW : Uᵀ * W = 0 := by
    rw [← hW2, ← Matrix.mul_assoc, ← Matrix.mul_assoc, gr_mul_proj U hU, Matrix.zero_mul,
      Matrix.zero_mul]
  have hWQ : W * (1 - V * Vᵀ) = W := by
    conv_lhs => rw [← hW2]
    rw [Matrix.mul_assoc, gr_proj_idem V hV, hW2]
  have hST : (polarFactor U V)ᵀ = V * Uᵀ := by
    unfold polarFactor
    rw [transpose_mul, transpose_transpose]
  have hSW : (polarFactor U V)ᵀ * W = 0 := by
    rw [hST, Matrix.mul_assoc, hUW, Matrix.mul_zero]
  have hSS : (polarFactor U V)ᵀ * polarFactor U V = V * Vᵀ := by
    rw [hST]
    unfold polarFactor
    rw [Matrix.mul_assoc, ← Matrix.mul_assoc Uᵀ, hU, Matrix.one_mul]
  have hcross : (polarFactor U V *ᵥ v) ⬝ᵥ (W *ᵥ v) = 0 := by
    rw [gr_dot_mulVec, hSW, zero_mulVec, dotProduct_zero]
  have hcross' : (W *ᵥ v) ⬝ᵥ (polarFactor U V *ᵥ v) = 0 := by
    rw [dotProduct_comm, hcross]
  have hS : (polarFactor U V *ᵥ v) ⬝ᵥ (polarFactor U V *ᵥ v) = v ⬝ᵥ ((V * Vᵀ) *ᵥ v) := by
    rw [gr_dot_mulVec, hSS]
  have hWv : (W *ᵥ v) ⬝ᵥ (W *ᵥ v) ≤ v ⬝ᵥ v - v ⬝ᵥ ((V * Vᵀ) *ᵥ v) := by
    have h1 := gr_dot_le W hW ((1 - V * Vᵀ) *ᵥ v)
    rw [mulVec_mulVec, hWQ, gr_dot_mulVec (1 - V * Vᵀ), gr_proj_transpose, gr_proj_idem V hV,
      sub_mulVec, one_mulVec, dotProduct_sub] at h1
    exact h1
  rw [add_mulVec, add_dotProduct, dotProduct_add, dotProduct_add, hcross, hcross', hS]
  linarith

/-- `‖U diag(σ) Vᵀ‖_* = ∑ σ_k` for orthonormal columns and `σ ≥ 0`. -/
theorem nucNorm_lowRank (U V : Matrix N K ℝ) (σ : K → ℝ) (hU : Uᵀ * U = 1) (hV : Vᵀ * V = 1)
    (hσ : ∀ k, 0 ≤ σ k) : nucNorm (lowRank U V σ) = ∑ k, σ k := by
  have hS : opNorm (polarFactor U V) ≤ 1 := by
    have h := opNorm_polarFactor_add_le U V hU hV 0 (by rw [gr_opNorm_zero]; exact zero_le_one)
      (by simp [normalProj])
    rwa [add_zero] at h
  apply le_antisymm
  · obtain ⟨W, hW, hWX, -, -⟩ := exists_norming (lowRank U V σ)
    rw [← hWX]
    have h : frobInner W (lowRank U V σ) = ∑ k, (Vᵀ * (Wᵀ * U)) k k * σ k := by
      unfold frobInner lowRank
      rw [← Matrix.mul_assoc, trace_mul_comm,
        show Vᵀ * (Wᵀ * (U * diagonal σ)) = (Vᵀ * (Wᵀ * U)) * diagonal σ by
          simp only [Matrix.mul_assoc]]
      simp only [trace, diag, mul_diagonal]
    rw [h]
    refine Finset.sum_le_sum (fun k _ => mul_le_of_le_one_left (hσ k) ?_)
    have e : (Vᵀ * (Wᵀ * U)) k k = (W *ᵥ fun i => V i k) ⬝ᵥ (fun i => U i k) := by
      rw [show Vᵀ * (Wᵀ * U) = (W * V)ᵀ * U by rw [transpose_mul, Matrix.mul_assoc]]
      rfl
    have hv : (fun i => V i k) ⬝ᵥ (fun i => V i k) = 1 := by
      have h1 : (Vᵀ * V) k k = 1 := by rw [hV, one_apply_eq]
      exact h1
    have hu : (fun i => U i k) ⬝ᵥ (fun i => U i k) = 1 := by
      have h1 : (Uᵀ * U) k k = 1 := by rw [hU, one_apply_eq]
      exact h1
    have ha := gr_dot_le W hW (fun i => V i k)
    rw [hv] at ha
    have hpos : 0 ≤ ((W *ᵥ fun i => V i k) - fun i => U i k) ⬝ᵥ
        ((W *ᵥ fun i => V i k) - fun i => U i k) :=
      Finset.sum_nonneg (fun i _ => mul_self_nonneg _)
    rw [sub_dotProduct, dotProduct_sub, dotProduct_sub,
      dotProduct_comm (fun i => U i k) (W *ᵥ fun i => V i k), hu] at hpos
    rw [e]
    linarith
  · rw [← gr_frobInner_polar_lowRank U V σ hU hV]
    refine (frobInner_le_opNorm_mul_nucNorm _ _).trans ?_
    exact mul_le_of_le_one_left (Finset.sum_nonneg (fun _ _ => Real.sqrt_nonneg _)) hS

/-- The subgradient inequality `‖X‖_* + ⟨S, H⟩ + ‖B H‖_* ≤ ‖X + H‖_*`. -/
theorem nucNorm_subgradient (U V : Matrix N K ℝ) (σ : K → ℝ) (hU : Uᵀ * U = 1) (hV : Vᵀ * V = 1)
    (hσ : ∀ k, 0 ≤ σ k) (H : Matrix N N ℝ) :
    nucNorm (lowRank U V σ) + frobInner (polarFactor U V) H + nucNorm (normalProj U V H) ≤
      nucNorm (lowRank U V σ + H) := by
  obtain ⟨W, hW, hWY, hker, hP⟩ := exists_norming (normalProj U V H)
  have hPY : (1 - U * Uᵀ) * normalProj U V H = normalProj U V H := by
    unfold normalProj
    rw [← Matrix.mul_assoc, ← Matrix.mul_assoc, gr_proj_idem U hU]
  have hPW : (1 - U * Uᵀ) * W = W := hP _ hPY
  have hYV : normalProj U V H * V = 0 := by
    unfold normalProj
    rw [Matrix.mul_assoc, gr_proj_mul V hV, Matrix.mul_zero]
  have hWV : W * V = 0 := by
    ext i k
    have h1 : normalProj U V H *ᵥ (fun j => V j k) = 0 := by
      funext a
      exact congrFun (congrFun hYV a) k
    exact congrFun (hker _ h1) i
  have hWB : normalProj U V W = W := by
    unfold normalProj
    rw [hPW, Matrix.mul_sub, Matrix.mul_one, ← Matrix.mul_assoc, hWV, Matrix.zero_mul, sub_zero]
  have hSW := opNorm_polarFactor_add_le U V hU hV W hW hWB
  have hdual : frobInner (polarFactor U V + W) (lowRank U V σ + H) ≤
      nucNorm (lowRank U V σ + H) :=
    (frobInner_le_opNorm_mul_nucNorm _ _).trans
      (mul_le_of_le_one_left (Finset.sum_nonneg (fun _ _ => Real.sqrt_nonneg _)) hSW)
  have hWX : frobInner W (lowRank U V σ) = 0 := by
    rw [← hWB, gr_frobInner_proj, gr_normalProj_lowRank U V σ hU]
    simp [frobInner]
  have hWH : frobInner W H = nucNorm (normalProj U V H) := by
    rw [← hWY, ← hWB, gr_frobInner_proj, hWB]
  rw [gr_frobInner_add_left, gr_frobInner_add_right, gr_frobInner_add_right,
    gr_frobInner_polar_lowRank U V σ hU hV, hWX, hWH] at hdual
  rw [nucNorm_lowRank U V σ hU hV hσ]
  linarith

end MCThreshold

end
