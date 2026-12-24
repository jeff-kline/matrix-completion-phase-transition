# Lean starter (verified 2026-12-22)

Copied from `jeff-kline/hadamard-cosine-sampling-universality`, branch `lean`, commit a36b6eb. Its strict
CI run (50986743135) built 163 axiom-checked declarations with 0 sorry, 0 warnings, 0 module advisories,
and saved logs under 100 lines. Lean v4.36.0, Mathlib v4.36.0.

To use: copy `.github/` and `lean/` into the release repository, then rename `MCThreshold` / `mc_threshold`
everywhere (lakefile, workflow build target, file and namespace names) and edit the lakefile comment.
Run `touch lean/ALLOW_SORRY` while statements carry `sorry`; delete it for the strict build.

- `lean/scripts/build.sh TARGET`: the only build step; sends Lake's output through `build-log.awk`.
- `lean/scripts/build-log.awk`: saved log capped at 512 KiB, console at 2000 lines. Counts
  "declaration uses `sorry`" (Lean 4.36 prints backticks), other warnings and module advisories.
  Any other warning or advisory fails the build; sorry fails unless `ALLOW_SORRY` exists.
- `lean/scripts/compare_statements.py FROZEN_DIR TREE_DIR`: whitespace- and comment-normalized
  comparison of theorem statements (up to `:=`) and of full defs and structures. Run it before every
  push when parallel lanes share frozen statements.
- `.github/workflows/lean.yml`: branch and paths filters, cancel-in-progress, 30-minute timeout,
  pinned actions, `use-github-cache: false`, one build step, one axiom step.
