# P1 rescan for version 1.1.0, 23 December 2026

Saved by the coordinator from the hand-back of a process-separated AI searcher (fresh context), with one local path removed. Coordinator's verification: the coordinator downloaded `PaperLib/Optimization/MatrixCompletion/Basic.lean` and `PaperLib/Analysis/Matrix/NuclearNorm.lean` from `google-deepmind/formal-papers` (Apache-2.0) and confirmed that `mem_nuclearNormSubdiff_iff_exists_witness` and `nuclearNorm_lt_of_strictDualCert` are present, without `sorry`, in the current files and in both commits of 4 and 5 December 2026 (73c76b4, first committed 2026-12-04T22:43:36Z; 642cfe6). The README and the paper credit them. Items 3–6 below are general libraries or special cases and are not cited.

**P1 RESCAN: ITEMS TO REVIEW.** I found nothing on the paper's mathematical claims. For the Lean angle, nuclear-norm completion dual certificates are already formalized publicly, mainly in `google-deepmind/formal-papers`.

## Search log
Run 2026-12-23 local (2026-12-24, about 03:20 UTC onwards). The GitHub tools are `gh search`; web URLs were fetched with `curl`.

| # | Source | Query / URL | Result |
|---|---|---|---|
| 1 | GitHub repos (control) | `matrix-completion-phase-transition` | Found `jeff-kline/…`; also `helferchichi/compressed-sensing-matrix-completion` (not opened) |
| 2 | GitHub repos | `"matrix completion" --updated ">2026-12-20"` | 3: this repo and two older, unrelated ones |
| 3 | GitHub code | `"nuclear norm" lean Mathlib` | 50 (at the limit): Lean hits, see below |
| 4 | GitHub code | `nucNorm Mathlib` | 23: nothing on completion certificates, judging by repo and path only |
| 5 | GitHub code | `"Gaussian threshold" "matrix completion"` | 15: paper databases, feeds and text dumps by path; none opened |
| 6 | GitHub code | `nuclearNorm` and `"nuclear"`, `repo:leanprover-community/mathlib4` | 0 and 0 |
| 6c | GitHub code (control) | `CStarAlgebra`, same repo | 3 hits, so the search works on mathlib4 |
| 7 | GitHub code | `"nuclear norm"`, `language:Lean` | 100 (at the limit) |
| 8 | GitHub code | `nuclearNorm`, `language:Lean` | 100 (at the limit) |
| 9 | GitHub code, Lean | `"matrix completion"`; `nuclearNorm subgradient`; `"nuclear norm" subdifferential`; `"nuclear norm" "dual certificate"`; `nuclearNorm "exact recovery"` | Hits, see below |
| 10 | GitHub code, Lean | `statisticalDimension`; `"statistical dimension" "convex cone"` | No hits |
| 11 | GitHub repos | `nuclear norm lean`; `matrix completion lean`; `nuclear norm formalization` | No hits |
| 12 | GitHub API | `vltanh/lean4-banach-probability`, `ehariri/optimal-matrix-completion` | Last pushes 2026-11-24 and 2026-12-03 |
| 13 | Hexagon | `/robots.txt`, `/rss/all` | 200. The 50 RSS items reach back only about 2 hours (01:18–03:08 UTC, Dec 24), so RSS alone does not cover Dec 20 onwards |
| 14 | Hexagon | `/list/2612?page=1..28` (29 returns 404) | 6753 entries, up to 2612.06958, title keyword screen. No new relevant title; 2612.04991, 2612.06308 and 2612.06537 are already known |
| 15 | aiXiv | `q=matrix%20completion` | 25 results (apparent cap). Only known items are relevant: 2612.00474, 2612.06308, 2612.08087 (skew-symmetric completion) |
| 16 | aiXiv | `q=nuclear%20norm%20threshold` | 8 results, none relevant by title and abstract keywords |
| 17 | arXiv API | the query as you gave it, `max_results=30` | 30 of 70. One submission since Dec 18: 2612.38863 |
| 18 | arXiv API | `id_list=2612.38863` | Bellavia, Bertini, Palitta, "Randomized Singular Value Thresholding for Large-scale Matrix Completion" (Dec 23): numerical convergence analysis, no bearing on the claims |

## Items to review (Lean)
I read source excerpts only and compiled nothing. "0 sorry" means a text count in the file.

1. **[google-deepmind/formal-papers, `PaperLib/Optimization/MatrixCompletion/Basic.lean`](https://github.com/google-deepmind/formal-papers/blob/main/PaperLib/Optimization/MatrixCompletion/Basic.lean)** (1258 lines, 0 sorry, commits dated Dec 4, 5 and 20, so before v1.0.0).
   - It has `IsCompletionDualCert` and `isNuclearCompletionMinimizer_of_dualCert`.
   - `nuclearNorm_lt_of_strictDualCert` and `isNuclearCompletionMinimizer_iff_eq_of_strictDualCert` prove uniqueness from W with ‖W‖<1, U·Vᵀ+W supported on Ω, and injectivity on the tangent space.
   - It also defines uniform fixed-size sampling and Haar Stiefel frames.
   - This overlaps directly with a Lean "uniqueness above the threshold" certificate step.
2. **[Same repo, `PaperLib/Analysis/Matrix/NuclearNorm.lean`](https://github.com/google-deepmind/formal-papers/blob/main/PaperLib/Analysis/Matrix/NuclearNorm.lean):** the full nuclear-norm subdifferential (Watson–Borwein–Lewis–Bach, `mem_nuclearNormSubdiff_iff_exists_witness`). The repo also has `MatrixNormDuality.lean`, `NuclearBall.lean` and `UnitarilyInvariantNorm.lean`.
3. **[fxeqxmulfx/transformer, `…/Grokking/FlatSpectrum/DualCertificate.lean`](https://github.com/fxeqxmulfx/transformer/blob/main/src/Transformer/Grokking/FlatSpectrum/DualCertificate.lean)** (0 sorry): an if-and-only-if dual certificate for nuclear-norm minimizers with prescribed entries. Sibling files cover recovery and uniqueness for special patterns. I did not check the file's date.
4. **[NLA-lib/NLAlib, `Matrix/Norms/Nuclear.lean`](https://github.com/NLA-lib/NLAlib/blob/main/NLAlib/Matrix/Norms/Nuclear.lean):** a nuclear-norm library with duality, plus unitarily invariant norms.
5. **[TauCetiProject/TauCeti, `UnitarilyInvariantSeminorm`](https://github.com/TauCetiProject/TauCeti/blob/main/TauCeti/Analysis/InnerProductSpace/UnitarilyInvariantSeminorm/Basic.lean):** unitarily invariant seminorms. Its roadmap repo states nuclear-norm regression targets with `sorry`.
6. **Smaller items:**
   - [dxogrp/morew](https://github.com/dxogrp/morew/blob/main/Morew/Conic/PSD/NuclearNorm.lean): semidefinite representation of the nuclear norm.
   - `google-deepmind/formal-papers-2022/-2023/-2024`: paper-specific nuclear-norm and completion files, not certificate theory for random sampling in the headers I read.
   - `LeanPool/lean-pool` and `LionSR/QICLean`: trace-norm libraries, judged by path only.

## What this means
- **Novelty:** v1.1.0 should not claim to be the first Lean formalization of the nuclear norm, its subgradient, or completion dual certificates. The README lines I saw ("Lean 4 checks …") make no such claim; I did not check the paper or the other release files for one.
- **Credit:** I suggest a sentence crediting item 1.
- **Not found:** no public Lean formalization of the statistical dimension, the threshold, or the tilted-program recovery theorem turned up in these searches.
- **mathlib4:** code search shows no `nuclearNorm`.

## Limits
- The GitHub code searches that reached their limit are truncated.
- Hexagon was screened by title only.
- arXiv was limited to your one query.
- aiXiv showed only its first batch.

The repository was only read; scratch files were not kept.