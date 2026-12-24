# B-01, Lane N (lean/MCThreshold/NucNorm.lean)

## Declarations
All four frozen theorems are proved (no `sorry` in NucNorm.lean), statements unchanged
(`compare_statements.py`: MATCH, 0 differences):
- `frobNorm_le_nucNorm`
- `frobInner_le_opNorm_mul_nucNorm`
- `exists_norming`
- `nucNorm_eq_sum_singularValues`

Private helpers: `nn_opNorm_eq`, `nn_eig_nonneg`, `nn_nucNorm_nonneg`, `nn_data` (orthogonal Q with
`(Y Q)ᵀ (Y Q) = diagonal λ`), `nn_norm_le_one`, `nn_col_norm_le`, `nn_eig_congr`.

## CI runs
| run | commit | duration | outcome |
|---|---|---|---|
| 51493046872 | 67b67f0 | 2m16s | failure: 2 errors in `nn_data` (`Unitary.coe_star` missing; motive error), unused-section-variable warnings |
| 51493561324 | cab2b15 | 2m21s | failure: 1 motive error in `nn_data`; 3 linter warnings on frozen theorems |
| 51494059482 | 37f537c | 2m25s | success: 12 sorry (none in NucNorm.lean), 0 other warnings |

## Notes
- `set_option linter.unusedSectionVars false in` sits above three frozen theorems whose signatures carry an
  unused `[DecidableEq m]`; signatures are unchanged.
- Rewriting with `conjTranspose_eq_transpose_of_trivial` fails ("motive is not type correct") when the term
  contains `hA.eigenvalues` / `hA.eigenvectorUnitary`, because `Yᴴ` occurs in the type of `hA`. Over ℝ,
  `star Q = Qᵀ` and `Yᴴ = Yᵀ` hold by defeq; use a type ascription instead.
- `Unitary.coe_mul_star_self` states `↑U * ↑(star U) = 1` (coercion outside `star`).
- Names used as found: `Real.sum_mul_le_sqrt_mul_sqrt`, `Finset.sum_sq_le_sq_sum_of_nonneg`,
  `Matrix.toLpLin_mul_same`, `LinearMap.singularValues_fin`.
