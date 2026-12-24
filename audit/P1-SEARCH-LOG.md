# Prior-work search log

Searches for *Matrix completion at the Gaussian threshold*, 23 December 2026. A search that failed or was refused is listed as not performed, never as a negative result. The rescan required within 7 days of the tag ran on 23 December 2026; it is recorded at the end.

## Scope

We search for and credit papers and preprints (journals, arXiv, Hexagon, aiXiv), and repositories or archives devoted to a result that the searches we log can find. When we find an earlier result anywhere else, such as a note inside a larger repository, we credit it, say where it appears and how we found it. We do not undertake to search for such results, and our novelty statements do not cover them.

## Searches by the coordinating agent

| Date | Source | Query | Result |
|---|---|---|---|
| 2026-12-23 | GitHub repositories (control) | hadamard-cosine-sampling-universality | control hit (the author's predecessor repository) |
| 2026-12-23 | GitHub repositories | matrix completion phase transition | no hits |
| 2026-12-23 | GitHub repositories | matrix completion universality | no hits |
| 2026-12-23 | GitHub repositories | nuclear norm phase transition | no hits |
| 2026-12-23 | GitHub repositories | MANOVA edge | LabmemJiang/kunisky-projection-edges (14 December 2026), a criterion for MANOVA edges of two projections; adjacent to the spectral-edge dependency, not to the theorems |
| 2026-12-23 | GitHub code (control) | "Living on the edge" "statistical dimension" | control hit |
| 2026-12-23 | GitHub code | matrix completion, phase transition, nuclear norm, universality | no relevant hit (course material, an unrelated paper text) |
| 2026-12-23 | GitHub code | matrix completion, Gaussian threshold | no relevant hit |
| 2026-12-23 | GitHub code | matrix completion, MANOVA | no relevant hit |
| 2026-12-23 | GitHub code | Blanchi, MANOVA | no relevant hit |
| 2026-12-23 | GitHub code | Donoho Gavish Montanari, matrix completion | bibliographies only |
| 2026-12-23 | GitHub code | matrix completion, proportional rank | no relevant hit |
| 2026-12-23 | GitHub code | matrix completion, Amelunxen | bibliographies and syllabi only |
| 2026-12-23 | GitHub code | matrix completion and nuclear norm in ajt60gaibb/OpenProblemsInNLA | no matrix-completion entry |
| 2026-12-23 | GitHub API | repos/ehariri/optimal-matrix-completion | created 30 November 2026; Lean formalization of Hariri's paper (incoherent regime) |
| 2026-12-23 | Hexagon | /rss/all | 50 items, 2612.00040–2612.06626; no relevant title |
| 2026-12-23 | Hexagon | /list/2612 pages 1–27 and /list/2611 pages 1–7 | 7912 titles; relevant: Blanchi, hexagon:2612.06537 |
| 2026-12-23 | aiXiv | matrix completion | Hariri, "Optimal Matrix Completion" (aiXiv 2612.00474, arXiv:2611.40571) |
| 2026-12-23 | aiXiv | nuclear norm | Hariri again; nothing else relevant |
| 2026-12-23 | aiXiv | MANOVA | no hits |
| 2026-12-23 | aiXiv | phase transition convex | only the author's own earlier paper |
| 2026-12-23 | aiXiv | low-rank recovery | nothing relevant |
| 2026-12-23 | Zenodo | "matrix completion" AND "phase transition" | Tanner and Wei, EUSIPCO 2013 (doi:10.5281/zenodo.43512), algorithmic phase transitions in experiments |
| 2026-12-23 | Zenodo | "matrix completion" AND "nuclear norm" AND universality | the same |
| 2026-12-23 | Zenodo | "MANOVA" AND "matrix completion" | no hits |
| 2026-12-23 | Workspace | matrix completion, nuclear-norm minimization, MANOVA in earlier reviews and releases | no proportional-rank threshold; earlier notes concern completion of orthogonal and Hadamard matrices |

The Zenodo record API was queried, although robots.txt disallows `/api` for crawlers; it is Zenodo's documented client API.

## Literature search by a delegated agent

On 23 December 2026 a delegated agent ran about 45 arXiv API queries, searched the Hexagon subject listings and aiXiv, and screened the works citing Amelunxen, Lotz, McCoy and Tropp and Donoho, Gavish and Montanari through OpenAlex and Semantic Scholar. Its verdicts:
- the threshold, the certificate norm and the invariant-norm competitor (Theorems 1–3): not found in the searched corpus;
- recovery at the dimension count (Theorem 4): related programs only: the truncated nuclear norm (Hu, Zhang, Ye, Li and He), which has the form $\|Y\|_*-\langle A,Y\rangle$, and the weighted nuclear norm with prior subspaces, which has no linear term (Eftekhari, Yang and Wakin), neither with a recovery guarantee at the dimension count.

## Sources read by the coordinating agent

- Donoho, Gavish and Montanari, arXiv:1302.2331v1, p. 12, for the sentence quoted in the paper.
- Tanner and Wei, the authors' preprint of *Normalized iterative hard thresholding for matrix completion*: the test-matrix models (Section 2) and Figures 3.3 and 3.4.
- Hariri, arXiv:2611.40571v2, abstract and Section 1.
- Yan, Cao, Tong, Zhang, Lu, Hu and Zhou, arXiv:2612.05894, abstract.
- Capponi and Stojnic, arXiv:2401.00578, abstract.
- Wang and Su, arXiv:1406.2969, Section 2.A, eq. (6), for the form of the truncated-nuclear-norm program.
- Blanchi, hexagon:2612.06537v1, Section 7.
- Bibliographic records of the remaining citations, checked against Crossref.

## Found after the scan

- 23 December 2026, cold claims check: Blanchi, hexagon:2612.06537v1, Corollary 7.3, proves Conjecture 1 of Vu, Chunikhina and Raich (IEEE Trans. Signal Process. 70 (2022), 5940–5953, doi:10.1109/TSP.2022.3229644) for independent Haar row and column spaces: the local linear factor of iterative hard thresholding tends to the value given by the lower MANOVA edge when the missing fraction is below $(1-a)^2$. Blanchi notes that this "gives no uniform basin of attraction". The scan had screened Blanchi's paper only as the spectral-edge dependency. Read by the coordinating agent in Section 7 of the paper.
- The same check named Pimentel-Alarcón, Boston and Nowak's work on deterministic sampling patterns and finite completability from memory. Not verified; not cited.
- Eftekhari, Yang and Wakin, arXiv:1612.01720v3, Program (4), read: a weighted nuclear norm, with no linear term.

## Not performed

- Some Semantic Scholar citer requests (rate limited, HTTP 429) and one OpenAlex search (HTTP 503).
- Full texts of citing works beyond titles and abstracts.
- Google Scholar, zbMATH, MathSciNet and IEEE Xplore.
- The published PNAS version of Donoho, Gavish and Montanari, to see whether it keeps the quoted sentence.

## Pre-publication rescan, 23 December 2026

Searches by the coordinating agent:

| Date | Source | Query | Result |
|---|---|---|---|
| 2026-12-23 | GitHub repositories (control) | hadamard-cosine-sampling-universality | control hit |
| 2026-12-23 | GitHub repositories, created since 2026-11-01 | matrix completion phase transition; matrix completion threshold; nuclear norm matrix completion universality; matrix completion proportional rank | only this repository |
| 2026-12-23 | GitHub repositories, created since 2026-11-01 | MANOVA edges; sampled projections | LabmemJiang/kunisky-projection-edges and LabmemJiang/sampled-frame-edges, already known; adjacent to the spectral-edge input only |
| 2026-12-23 | GitHub API | repositories of LabmemJiang, newest first | no new repository on projections or matrix completion since 14 December 2026 |
| 2026-12-23 | GitHub code (control) | "statistical dimension" "Living on the edge" | control hit |
| 2026-12-23 | GitHub code | matrix completion, Gaussian threshold; matrix completion, statistical dimension, Haar; nuclear norm, proportional rank, completion; Blanchi, MANOVA, completion | no relevant hit (paper lists, feeds, syllabi) |

A delegated agent searched Hexagon (/rss/all and the 2611 and 2612 listings), the arXiv API (about 40 queries), aiXiv (8 queries), Zenodo (5 queries), OpenAlex citers since 1 November 2026 of Amelunxen, Lotz, McCoy and Tropp, of Donoho, Gavish and Montanari and of Vu, Chunikhina and Raich, and the web, with positive controls for Hexagon, OpenAlex and Zenodo and known-identifier lookups on arXiv; it ran none for aiXiv or the web search. It found nothing that proves all or part of Theorems 1–4 or Corollary 5 and no new citation required. Blanchi's preprint is still version 1, Hariri's arXiv preprint version 2 and Yan et al.'s version 1. Its report, with the query log and the searches not performed (the Semantic Scholar keyword search, rate limited; Google Scholar, zbMATH, MathSciNet and IEEE Xplore), is `reports/p1-rescan-2026-12-23.md`.

Version 1.1.0 rescan (23 December 2026): [report](reports/p1-rescan-v1.1.0-2026-12-23.md). It found no item bearing on the paper's theorems, and an earlier Lean formalization of the nuclear-norm subdifferential and of a strict dual-certificate uniqueness theorem (Lemma 5.3 with injectivity in place of the gap) in Google DeepMind's `formal-papers` repository, which the README and the paper credit.
