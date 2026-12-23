# Claims-consistency audit 2: matrix-completion-phase-transition (draft 1.0.0), 23 Dec 2026

Paths relative to .
README introduction vs abstract: one difference only, TeX `$90.5\%$` vs `90.5%`. The final method paragraph IS in the abstract.
The four must-fix items are all in the release records (ADMISSION.md, audit/). No theorem paraphrase in README or paper has a must-fix error.

## Findings

| ID | surface:location | claim (short) | outcome | evidence | must-fix? |
|---|---|---|---|---|---|
| M1 | audit/README.md (exams/ bullet); ADMISSION A1 first bullet | initial attack "sealed before the proof was shown" / "sealed before a proof audit" | WRONG | exams/EXTERNAL_INITIAL.md EXPOSURE: "NOT CLEAN. Before writing this file the examiner ... had read REVIEW.md, DESIGN.md, scope.md, threshold.md, ranks.md and paths.md in full, the verdict lines of all ten reports in exam/ ... This initial is therefore not a sealed statement-only probe; treat it as INTERNAL-NONINDEPENDENT." Say the initial was not a blind probe; only repair.md and tilt.md were unread. | yes |
| M2 | audit/reports/proof-audit-sections-2-4.md:30 (also :45, :94); audit/README.md "Local file paths have been removed" | reports carry no local paths | WRONG; private-workspace leak | Line 30: "Checked in a local copy of arXiv:2108.06312v2 (a path in another private project, since removed)". This names another private project directory. Lines 45 and 94 also name ..., ..., exam/ (working layout). Remove at least line 30's path; regenerate MANIFEST. | yes |
| M3 | ADMISSION.md P1 credit list | "Hu..., Wang and Su, and Eftekhari, Yang and Wakin for programs of the form of Theorem 4" | WRONG credit | EYW arXiv:1612.01720 Program (4) minimizes ||Q X Q||_* (no linear term; re-read). The same P1 paragraph says "a weighted nuclear norm without a linear term"; paper and README say EYW "instead weight the nuclear norm". This was claims-check-1 M3, still unfixed here, while A1 says "all addressed". (P1-SEARCH-LOG "overlap only in the form of the program, in ... the weighted nuclear norm" repeats it.) | yes |
| M4 | ADMISSION.md A1 | Sections 2 and 4 audit: "VERIFIED, with two wording errata, both applied" | WRONG number | proof-audit-sections-2-4.md section 5 and last block: "three wording defects" (right multiplication; n>=r plus Collins-Sniady; rule-3 wording for uniform subsets). Two are visibly applied; rule 3 now begins "For independent ... mask variables", which may be the third fix. | yes |
| S1 | ADMISSION A1 bullets 2-3 | rule-1 re-derivation, exhaustive check of cycle structures, citation check of BBvH/CRPW/Meckes | GAP | No report of any of these is in audit/ (reports/ holds four files, none of them these; proof-audit says rule 1 was "verified elsewhere"). Archive them or say they are not archived. | should |
| S2 | audit/exams/EXTERNAL_AUDIT.md:2 (and :48) | "Blanchi's Theorem 1.1 (external, cleared separately by the owner's Codex audit)" | GAP | No such audit in the records; ADMISSION residual risk says the Blanchi preprint is unreviewed. A reader could think the dependency was checked. Add a note beside the existing audit/README correction. | should |
| S3 | README status vs README closing lines | "AI reviews have checked the proofs" vs "proofs are being checked" | IMPRECISE (contradictory) | Lines 5 and last section of README. | should |
| S4 | README "What is new", first paragraph | "(Amelunxen, Lotz, McCoy and Tropp), For random entries" | typo | Paper has a period: "[15]. For random entries". | cosmetic, fix before push |
| S5 | README "What is new" bullet, "Earlier work" | "applies above a(2-a)", "random row and column spaces above a(2-a)" | IMPRECISE | "observed fraction" is missing; paper intro: "observed fraction above a(2-a)". Blanchi says "no uniform basin of attraction"; surfaces drop "uniform". | cosmetic |
| S6 | README Theorem 1 bullet | "...and the matrix is not a minimizer when b<b_1(a)" | IMPRECISE | Theorem 1(2) says "with probability tending to one"; here it carries over only from the first clause. a,b in (0,1) not restated. | cosmetic |
| S7 | audit/approved-prose | "(TeX source, as in paper/main.tex)" and "README introduction is this abstract" | IMPRECISE (stale) | Code blocks hold pre-revision abstract and What-is-new; the "Revisions" section gives A-F, which match main.tex. | cosmetic |
| S8 | ADMISSION R1 row | "MANIFEST.sha256 will list the tracked files" | stale | The manifest exists and verifies. | cosmetic |
| S9 | audit/README.md P1 bullet | "with dates and queries" | IMPRECISE | P1 log gives no queries for the ~45 delegated arXiv searches. | cosmetic |
| S10 | paper "Organization" | "Section 6 proves Theorem 4" | IMPRECISE | It also proves Corollary 5 (README says so). | cosmetic |
| S11 | paper "What is new" | "family b_c for other c is new here"; "new counting step"; README "The new steps are" | IMPRECISE | The closing search caveat names only Theorems 1-4 (README's covers all). | cosmetic |
| S12 | audit/reports/post-audit-math-check.md | cites scripts filter.py, half.py | IMPRECISE | reports/checks/ ships rho2.py, half2.py. | cosmetic |
| S13 | CITATION.cff | type: software; "cite the version DOI" | note | No DOI yet (draft). Title, version, license, repository name agree with README/LICENSE/ADMISSION. | cosmetic |

## Confirmed
- Theorem paraphrases (abstract, paper and README What is new, Earlier work, Paper table, ADMISSION scope) against Theorems 1-4, Cor. 5: ranges of a, b, multiplicity o(n), known scale, spectral interval, w.h.p., converse hypotheses, b<=a(2-a) in Theorem 2: no OVERCLAIM or dropped hypothesis of substance (S6 only). Dependency table matches the proofs (success side and Thm 4 use Blanchi; failure, lower bound and converse do not).
- Blanchi hexagon:2612.06537v1: Cor. 7.3 (independent Haar spaces, missing p<alpha^2, i.e. observed > a(2-a); local, no uniform basin), Theorem 7.1 as restated, Conjecture 1 of VCR attribution, "No human has reviewed the mathematics": CONFIRMED.
- VCR, CR, DGM, OT, TW, Hu et al., ALMT, BBvH, CRPW, Collins-Sniady, Meckes, records against Crossref (authors, volume, pages, year): CONFIRMED. arXiv titles/authors for Hariri, Yan et al., Capponi-Stojnic, Chen et al., EYW: CONFIRMED.
- Hariri Theorem 1.1 and abstract; Yan et al. "full range mu r <= n": consistent with surfaces (the o(n) condition is where Hariri's order is proved optimal).
- EYW Program (4); Wang-Su eq. (6): CONFIRMED.
- DGM arXiv v1 p.12 quote is a verbatim fragment; its ref [9] is Tanner-Wei: CONFIRMED.
- Tanner-Wei: n=80 NNM in Figs. 3.3/3.4, Haar-space test matrices (Gaussian product model): CONFIRMED. My figure reading at 65.5%: entry r/n ~0.196, Gaussian ~0.249, matching "0.20n" and "n/4".
- Kline v1.0.0 (Zenodo): Sections 3, 4, 6, 7 titles, 9, 12 and the LASSO coefficient-risk open item: CONFIRMED.
- Printed numbers: Theorems 1-4, Cor. 5, equation (1), Sections 1-6 and 2.2, Lemma 2.2 rule 1, Lemma 2.6, Lemmas 3.6/3.8/3.9, Lemma 6.2, Remark 6.6: CONFIRMED.
- b_1(1/2)=0.905417, b_1(1/4)=0.655245 (recomputed). Dates consistent. No page count is cited (PDF has 32).
- shasum -c MANIFEST.sha256: all OK; covers every file outside  and build/. audit/inputs/SHA256SUMS: all OK. PDF SHA-256 equals VERIFICATION (a0f62a0c...2f57bf). `make paper` on a copy in another directory reproduces the same hash. Three passes, fixed epoch, package list match the Makefile and preamble.
- No process-history phrasing in README or paper. No "first" claims. PDF metadata: author only. No email addresses, absolute paths, or private grade/rating found in the listed surfaces (M2 is a relative private path).
- ADMISSION gate table statuses agree with its P1/A1 text (apart from M3, M4, S8).

## Coverage
Read: README, ADMISSION, VERIFICATION, CORRECTIONS, CITATION.cff, MANIFEST, Makefile, .gitignore, audit/README, P1 log, approved prose, all four reports (claims-check-1, post-audit, section-6, sections-2-4), both check scripts (heads), both exams, main.tex, geometry.tex, threshold.tex, dimension.tex, printed PDF front matter and theorem index.
Partial: paths.tex and repair.tex (grep and PDF headings only); audit/inputs (privacy grep, heads, hashes); LICENSE (head).
Not reached: proof correctness; the "Role of AI" paragraph (excluded); ALMT Prop. 4.7 numbering against source (relied on section-6-audit); CR abstract-level claim; the P1 searches were not rerun;  not read.
Writes: only under the auditor's scratch folder  (this report, downloads, builds, one script); the fetch tool also saved one PDF in the session tool-results directory. One Bash command containing a bare `python3 -V` was blocked by the venv hook and did not run; it was reissued without it.

VERDICT: NOT CLEAN, 4 must-fix items (M1-M4).
