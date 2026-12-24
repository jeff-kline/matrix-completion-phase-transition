# Round B-01, Lane G (Subgradient, Growth, Recovery)

Branch `lean-bG`. All nine assigned theorems have proofs; no `sorry`, `admit`, `native_decide` or new axiom in
`Subgradient.lean`, `Growth.lean` or `Recovery.lean`. Frozen statements unchanged (`compare_statements.py`:
`RESULT: MATCH` before every push). Nothing was built locally.

## Declarations

"Standard" means the axiom report lists only `propext`, `Classical.choice`, `Quot.sound`. The others list
`sorryAx` on this branch because they use statements of `NucNorm.lean` / `Certificate.lean`, which are still `sorry`
here; that should disappear once lanes N and C are merged (check the axiom report after the merge).

| Declaration | Status | Axioms on this branch |
|---|---|---|
| `opNorm_polarFactor_add_le` | proved | standard |
| `tilted_recovery_nonvacuous` | proved | standard |
| `nucNorm_lowRank` | proved | sorryAx (from lane N) |
| `nucNorm_subgradient` | proved | sorryAx (from lane N) |
| `tiltObj_growth` | proved | sorryAx (from lane N) |
| `tiltObj_growth_half` | proved | sorryAx (from lane N) |
| `tiltObj_unique` | proved | sorryAx (from lane N) |
| `nucNorm_unique` | proved | sorryAx (from lane N) |
| `tilted_recovery` | proved | sorryAx (from lanes N, C) |

Helpers (prefix `gr_`): projection identities, `frobInner` algebra, operator-norm bounds through dot products,
`frobNorm = 0`. All are above the theorem that uses them.

## CI runs

| Run | Commit | Seconds | Outcome |
|---|---|---|---|
| 51493131272 | 2399c90 | 116 | fail: one rewrite in `opNorm_polarFactor_add_le`; 3 unused-instance warnings |
| 51493505683 | 08e4042 | 151 | fail: trace expansion in `gr_frobInner_eq_sum`; 1 unused-instance warning |
| 51493953379 | 8c40b8d | 129 | fail: same trace expansion (`mul_apply` not firing) |
| 51494372999 | 10a6f9b | 137 | fail: `tilted_recovery_nonvacuous` entry evaluation |
| 51494829798 | be3d4f4 | 122 | fail: same declaration, unassigned column index |
| 51495205570 | 0de2b47 | 124 | **success** |

No declaration failed three runs in a row. The green run has 7 `sorry` warnings (4 in `NucNorm.lean`, 3 in
`Certificate.lean`) and no other warning.

## Name and elaboration notes

- Inside `open Matrix`, a bare `mul_apply` in `simp only` did not rewrite a matrix product; `Matrix.mul_apply` does.
- `U` in the non-vacuity statement is a `let` whose entries ignore the column index, so `rw [hU0]` leaves the index as
  an unsolved `Fin 1` goal; pass it explicitly.
- `ContinuousLinearMap.le_of_opNorm_le`, `EuclideanSpace.real_norm_sq_eq`, `Real.sqrt_eq_zero` behaved as expected.
- The coordinator's tip about `set_option linter.unusedSectionVars false` on frozen theorems was not needed: the
  linter did not fire on any frozen theorem of this lane.
