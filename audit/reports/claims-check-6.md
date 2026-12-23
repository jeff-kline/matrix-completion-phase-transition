# Cold claims-consistency audit 6: matrix-completion-phase-transition (draft 1.0.0), 23 Dec 2026

Paths relative to the release folder. No must-fix item found.

README introduction vs abstract (script, whitespace-split): identical after `$90.5\%$` -> `90.5%`; that is the only difference.

## Findings (all cosmetic)

| ID | surface:location | claim (short) | outcome | evidence | must-fix? |
|---|---|---|---|---|---|
| C1 | ADMISSION.md, P1 paragraph | Blanchi's rate "is local, with no basin of attraction" | IMPRECISE | Blanchi Cor. 7.3 proof: "gives no uniform basin of attraction"; paper and README say "no uniform basin". "uniform" is missing here. The conclusion (does not contain Thm 1 or 4) is unaffected. One-word fix. | no |
| C2 | abstract; README intro and Theorem 2 bullet; paper "What is new" | "smallest operator norm of a dual certificate" | IMPRECISE | Theorem 2 minimizes ||Z|| with BZ=Z. The certificate S+Z has norm max(1,||Z||), while the limit c ranges over (0,inf). The theorem itself is exact ("Minimum certificate norm", C_n defined). "of the normal part of a dual certificate" would be literal. Approved prose. | no |
| C3 | paper "What is new", para 1 | "Blanchi's local rate ... applies above a(2-a)" | IMPRECISE | Omits "for random row and column spaces" (README has it; Cor. 7.3 fails for deterministic spaces) and "observed fraction". p.1 background states both and the Model section above fixes Haar frames. Approved prose. | no |
| C4 | ADMISSION.md A1, fifth bullet | "The second, third and fifth checks concerned only the records" | IMPRECISE | Those checks also examined README and paper; it is their must-fix items that concerned only records. | no |
| C5 | ADMISSION.md: repository approval, Reach line, residual risks | decisions "against putting Hadamard", "yes, release v1.0 now; noisy completion is next", no numerical check | GAP | These author statements are not in audit/approved-prose-2026-12-23.md (which holds the prose and name approvals) or elsewhere in audit/, so cannot be checked from the release. The prose and name approvals all match. | no |
| C6 | paper "What is new" | "the family b_c ... is new here"; "new counting step" | IMPRECISE | P1 log records no search for the family or the technique; the closing search caveat names Theorems 1-4. | no |
| C7 | abstract; README | "polynomial-time procedure" | IMPRECISE | Theorem 4: randomized, real arithmetic, accuracy eps. | no |
| C8 | README "Earlier work", last sentence | "The full credit, with page and theorem numbers, is in Section 1" | IMPRECISE | Tool credits (Gordon/CRPW, BBvH, Meckes, Collins-Sniady) appear in later sections. | no |
| C9 | paper background para 3 | Gaussian runs "followed the predicted curve" | IMPRECISE | Tanner-Wei Figs. 3.3 draw no predicted curve; the comparison is the paper's. Values agree (below). | no |
| C10 | audit/README.md, last paragraph | private folder names "removed from the reports" | IMPRECISE | Scratch folder names remain (e.g. "the auditor's scratch folder" in claims-check-5). No path or personal data. | no |
| C11 | CITATION.cff | "cite the version DOI"; type: software | note | No DOI yet (draft). | no |

## Confirmed
- Theorems 1-4 and Cor. 5 against abstract, paper "What is new", README "What is new", "Earlier work", Paper list and table, ADMISSION scope: ranges of a, b; o(n) multiplicity; known scale; spectral interval; w.h.p.; converse hypotheses; b<=a(2-a) divergence. Theorem 2 proof (geometry.tex) covers b=a(2-a); divergence and lower bound do not use Blanchi.
- Blanchi hexagon:2612.06537v1 fetched: Cor. 7.3 (0<p<alpha^2, independent Haar complementary spaces, no uniform basin), Theorem 7.1 as used, "No human has reviewed the mathematics". VCR against Crossref: title, authors, vol. 70, 5940-5953, 2022, DOI.
- EYW v3 Program (4) (weighted nuclear norm, no linear term); Wang-Su eq. (6) (||X||* - Tr(L X R^T)); DGM v1 quote on p. 12; Kline v1.0.0 (Zenodo) section numbers 3, 4, 6, 7, 9, 12 and LASSO coefficient risk open. No cross-surface credit contradiction.
- Tanner-Wei Figs. 3.3/3.4 read by eye: at 65.5% entry NNM gives r/n about 0.196, Gaussian about 0.249: "0.20n", "n/4", n=80.
- Section/theorem/lemma/remark/equation numbers in README, ADMISSION, VERIFICATION, audit/README and the introduction match the printed PDF; no "??"; 32 pages (cited nowhere).
- PDF SHA-256 f319557e...ded91 = VERIFICATION; rebuild of a scratch copy with `make paper` gave the same hash, no undefined references. MANIFEST all OK and equals the set of non-ignored files. audit/inputs SHA256SUMS all OK. rho2.py and half2.py pass (quartic has no real root). Makefile (three passes, fixed epoch) and package list match VERIFICATION.
- b_1 values: consistent across all surfaces and with the archived recomputations (0.905417, 0.655245); not recomputed by me.
- ADMISSION: must-fix counts 13, 4, 4, 2, 1 match the five reports; three wording errata and seven errata match; M11 disposition; post-audit no must-fix; list of items not re-derived consistent with report coverage; exposure description matches the exposure line; each listed report exists; gate table agrees with its text.
- approved-prose: blocks plus revisions A-F plus "uniform" account for the differences from main.tex.
- CITATION.cff agrees with README and LICENSE naming; README status paragraph agrees with its closing sections; CORRECTIONS consistent.
- Novelty: no unqualified "first"; bounded by searched corpus (C6 aside). No process-history phrasing in README or paper (draft markers are status).
- Privacy: grep of all listed files and PDF strings: no /Users or ~/ paths, emails, other user names, private project names, grade/rating/stance. private/ and build/ are git-ignored. ("Codex audit/sessions" tool history and the "Workspace" search row are present; no identifying data.)

## Coverage
Checked: all nine listed root surfaces, all audit files (reports, exams, check scripts; inputs in part), main.tex, printed PDF pp. 1-4 and theorem/lemma index, geometry.tex proof of Theorem 2 region.
Not reached: proof correctness (out of scope); searches in P1 log not rerun; bibliography records other than VCR not re-checked against Crossref; Hariri, Yan et al., Capponi-Stojnic, Chen et al., Oymak-Tropp, CR, Hu et al. texts not re-fetched (rely on archived checks); ALMT/CRPW/BBvH/Meckes numbering; inputs/*.md read in part (grep and hashes); LICENSE not compared with canonical GPL; "Role of AI" excluded; private/, reviews/, other scratch folders not read.
Writes: only scratch the auditor's scratch folder. Public GETs to hexagonmath.org, arXiv, Zenodo, Crossref, people.maths.ox.ac.uk; no personal data.

VERDICT: CLEAN (0 must-fix)
