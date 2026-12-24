module

public import MCThreshold.Basic

/-!
# Definitions: the scalar quantities of Section 6

All quantities are real functions of the rank fraction `a` and the normalized noise variance `v`.
The names follow the paper: `mom a v j` is the limiting moment `M_j` of Lemma 6.1 (for `j ≤ 5`),
`mPar = m = a + v`, `lCoef = l`, `DCoef = D` (Lemma 6.2), `CCoef = C` and `rho = ρ` (Section 6.1),
`QPoly = Q` (proof of Lemma 6.2), `vMax a = c²/(2 - a)` with `c = 1 - a`, `omegaSq β = ω² = (1 - β)/β`,
and `vSeq a β i = v_i`, the variance recursion of Section 6.1 started at `v_0 = ω² a`.
-/

@[expose] public section

namespace MCThreshold

noncomputable section

/-- The limiting moments `M_0, …, M_5` of Lemma 6.1 as explicit polynomials in `a` and `v`. -/
def mom (a v : ℝ) : ℕ → ℝ
  | 0 => 1
  | 1 => a + v
  | 2 => a + 4 * a * v + 2 * v ^ 2
  | 3 => a + (6 * a + 3 * a ^ 2) * v + 15 * a * v ^ 2 + 5 * v ^ 3
  | 4 => a + (8 * a + 8 * a ^ 2) * v + (28 * a + 28 * a ^ 2) * v ^ 2 + 56 * a * v ^ 3 + 14 * v ^ 4
  | 5 => a + (10 * a + 15 * a ^ 2) * v + (45 * a + 90 * a ^ 2 + 15 * a ^ 3) * v ^ 2
          + (120 * a + 180 * a ^ 2) * v ^ 3 + 210 * a * v ^ 4 + 42 * v ^ 5
  | _ => 0

/-- `m = a + v`. -/
def mPar (a v : ℝ) : ℝ := a + v

/-- `l = M_3 - 2 M_2 + M_1` (Lemma 6.2). -/
def lCoef (a v : ℝ) : ℝ := mom a v 3 - 2 * mom a v 2 + mom a v 1

/-- `D = M_5 - 4 M_4 + 6 M_3 - 4 M_2 + M_1 - l²/m` (Lemma 6.2). -/
def DCoef (a v : ℝ) : ℝ :=
  mom a v 5 - 4 * mom a v 4 + 6 * mom a v 3 - 4 * mom a v 2 + mom a v 1 - lCoef a v ^ 2 / mPar a v

/-- `C = a (c² + 4(2a - 1) v) / m` with `c = 1 - a` (Section 6.1). -/
def CCoef (a v : ℝ) : ℝ := a * ((1 - a) ^ 2 + 4 * (2 * a - 1) * v) / mPar a v

/-- `ρ = v/m + v C²/D` (Section 6.1). -/
def rho (a v : ℝ) : ℝ := v / mPar a v + v * CCoef a v ^ 2 / DCoef a v

/-- The quartic `Q` of the proof of Lemma 6.2. -/
def QPoly (a v : ℝ) : ℝ :=
  a * (2 - a) * (1 - a) ^ 2 - a * (9 * a ^ 2 - 26 * a + 13) * v + (50 * a ^ 2 - 4 * a + 4) * v ^ 2
    + (85 * a - 16) * v ^ 3 + 17 * v ^ 4

/-- The upper end `c²/(2 - a)` of the admissible variance interval, `c = 1 - a`. -/
def vMax (a : ℝ) : ℝ := (1 - a) ^ 2 / (2 - a)

/-- `ω² = (1 - β)/β` for the pilot observation rate `β`. -/
def omegaSq (β : ℝ) : ℝ := (1 - β) / β

/-- The variance recursion of Section 6.1: `v_0 = ω² a`, `v_{i+1} = ω² v_i (1/ρ_i - 1)`. -/
def vSeq (a β : ℝ) : ℕ → ℝ
  | 0 => omegaSq β * a
  | i + 1 => omegaSq β * vSeq a β i * (1 / rho a (vSeq a β i) - 1)

/-- The pilot rate chosen in Section 6.5, `β = (b + a(2 - a))/2`. -/
def betaDesign (a b : ℝ) : ℝ := (b + a * (2 - a)) / 2

end

end MCThreshold

end
