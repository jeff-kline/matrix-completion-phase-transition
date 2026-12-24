# Lean formalization

Lean 4 (v4.36.0) with Mathlib, pinned in `lake-manifest.json`. The repository's [README](../README.md) lists, result by result, what is formalized and which hypotheses the formal statements take; this file only describes the layout.

- `MCThreshold/Defs.lean`, `Moments.lean`, `Filter.lean`, `Scalar.lean`, `Pilot.lean`: the scalar quantities of Section 6 of the paper and their identities and inequalities.
- `MCThreshold/MatDefs.lean`, `NucNorm.lean`, `Subgradient.lean`, `Certificate.lean`, `Growth.lean`, `Recovery.lean`: norms, the nuclear norm and its lower bound, the certificate of Section 6.5, and Lemmas 5.3 and 6.10.
- `MCThresholdAudit.lean`: prints the axioms of every audited declaration.
- `scripts/build.sh TARGET`: the build used by CI and by `make lean`; it fails on any warning and caps the saved log.
- `scripts/compare_statements.py`: compares theorem statements with a frozen copy; it was used while several provers worked in parallel.
- `rounds/`: the provers' round reports.

Build from the repository root with `make lean`. The CI workflow is `../.github/workflows/lean.yml`.
