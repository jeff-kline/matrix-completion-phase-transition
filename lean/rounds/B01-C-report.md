# Round B-01, lane C (Certificate.lean)

## Declarations
All three frozen theorems are proved; `Certificate.lean` contains no `sorry`.

- `normalProj_tiltRepair`: proved.
- `tiltRepair_cancel`: proved.
- `exists_interpolants`: proved (injectivity of `c ↦ (B (∑ c_p e_p))|_I` from the gap, then surjectivity on the
  finite-dimensional space `I → ℝ`).

The proofs use only `MatDefs` and Mathlib, no theorem of another lane.
Helpers (`cert_`): `cert_normalProj_add`, `cert_normalProj_smul`, `cert_proj_idem`, `cert_normalProj_idem`,
`cert_frobInner_eq`, `cert_emb_apply`, `cert_emb_supported`.

`compare_statements.py`: MATCH before each push.

## CI runs
| run | commit | duration | outcome |
| --- | --- | --- | --- |
| 51493008210 | ea8c06c | 2m13s | failure: 7 `unusedSectionVars` warnings, no errors |
| 51493515510 | 6420a8a | 2m21s | success: 13 sorry (other files), 0 other warnings |

## Warnings and names
- With the proofs filled in, the unused-section-variable linter fires on the two frozen theorems
  `normalProj_tiltRepair` (`DecidableEq K`) and `tiltRepair_cancel` (`Fintype N`, `DecidableEq K`); it was not
  reported while they were `sorry`. They carry `set_option linter.unusedSectionVars false in`, which leaves their
  signatures unchanged (`omit` would have dropped instance arguments). The five affected helpers use `omit`.
  Other lanes may see the same warning on their frozen statements.
- No Mathlib name surprises (`Matrix.single` is the matrix unit at this revision).
