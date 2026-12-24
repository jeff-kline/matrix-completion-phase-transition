# Prover round A-01 report

## Result

All 15 pinned theorems are proved; none is left `sorry`. No frozen statement or definition changed
(`compare_statements.py`: `RESULT: MATCH (0 differences)` before each push). No `sorry`, `admit`,
`native_decide` or `axiom` occurs under `lean/MCThreshold*`.

| File | Proved |
|---|---|
| Moments.lean | `mom_zero`, `mom_hasDerivAt`, `mom_unique` |
| Filter.lean | `CCoef_eq_moment_form`, `key_identity`, `QPoly_pos`, `DCoef_pos`, `rho_pos_lt_one` |
| Scalar.lean | `rho_gt` |
| Pilot.lean | `vSeq_zero_lt`, `multiplier_lt_one`, `vSeq_bounds`, `sqErr_lt`, `termination`, `nonvacuous` |

Helper theorems, each above the pinned theorem that uses it (no new files):
`mPar_mul_DCoef` and `bracket_pos` (Scalar.lean), `vSeq_step` (Pilot.lean).

The proof route in the brief went through as written.

## CI runs

| Run id | Commit | Duration | Outcome |
|---|---|---|---|
| 51483588005 | 6469693 | 1m51s | failure: only Moments.lean was reached. One `No goals to be solved` (line 33) and unused `simp` arguments (6 warnings) |
| 51483972980 | 87e6dc5 | 2m07s | success: 0 errors, 0 warnings, 0 sorry |

In run 51483972980 the axiom report has 16 lines (`setup_check` and the 15 theorems); none names `sorryAx`,
and the placeholder/axiom step passed.

## Name surprises

None. No lemma name or signature caused a build failure.

## Left for the coordinator

- `lean/ALLOW_SORRY` still exists, so CI ran in development mode. Removing it turns on the strict check.
- `MCThresholdAudit.lean` does not list the three helper theorems. They are covered transitively by the
  theorems that use them.
