# Cold claims-consistency audit 5: matrix-completion-phase-transition (draft 1.0.0), 23 Dec 2026

Paths relative to the release folder.

| ID | surface:location | claim (short) | outcome | evidence | must-fix? |
|---|---|---|---|---|---|
| F1 | ADMISSION.md A1, opening and first bullet; audit/README.md `inputs/` and `exams/` bullets | "The reviews so far, all by process-separated AI agents. Each report is in `audit/`"; inputs went to "the first examination"; the initial attack's examiner "had already read most of the notes" | WRONG (incomplete record; exposure understated) | exams/EXTERNAL_INITIAL.md EXPOSURE: "had read REVIEW.md, DESIGN.md, ... paths.md in full, **the verdict lines of all ten reports in exam/**". exams/EXTERNAL_AUDIT.md: "same model family as the authors and the earlier examiners"; "the draft and the earlier examinations were Codex sessions". inputs/DESIGN.md: "The archived proof reviews use the original file digests." None of those reports, nor REVIEW.md, is in audit/, and neither record says they exist. So there were earlier examinations, "first" is wrong, "Each report is in audit/" is not true of them, and the initial attack had also seen earlier verdicts. Fix: state that earlier reviews of the working notes from the drafting sessions (the exposure line mentions ten reports and a review file) are not archived and not relied on; add the verdict-line exposure; drop or qualify "first". Then regenerate MANIFEST. | YES |
| C1 | paper "What is new", para 1 | "Blanchi's local rate ... [16, Corollary 7.3] applies above a(2-a)" | IMPRECISE | Omits "for random row and column spaces", which README now has; Cor. 7.3 shows the prediction fails for deterministic spaces. Not counted: the Model section just above fixes Haar frames and the background on p. 1 states the restriction. Approved prose; worth offering the author the four words. | cosmetic |
| C2 | abstract; README intro and Theorem 2 bullet; paper "What is new" | "the smallest operator norm of a dual certificate"; "smallest dual certificate" | IMPRECISE | Theorem 2 minimizes ||Z|| (the part with BZ=Z), not ||S+Z||, which is always at least 1, while the limit c runs over (0, inf). | cosmetic |
| C3 | README "What is new", Theorem 4 bullet, under "The paper contributes" | converse below a(2-a) | GAP (advisory) | The count "fewer than k(2n-k) samples cannot recover generically" is the usual degrees-of-freedom argument; no surface says so. "by the usual dimension count" would avoid reading it as new. | cosmetic |
| C4 | paper "What is new", Theorem 2 bullet | "the family b_c for other c is new here" | IMPRECISE | P1 log records no search for the family itself; the closing caveat names Theorems 1-4. "to our knowledge" would bound it. | cosmetic |
| C5 | paper background, README "Earlier work" | DGM "matched it to the minimax risk" | IMPRECISE | DGM report the match from experiments. | cosmetic |
| C6 | abstract / README "What is new" | "polynomial-time procedure" | IMPRECISE | Theorem 4: "randomized", real arithmetic, accuracy eps. | cosmetic |
| C7 | ADMISSION A1, second bullet | "both verified, with a brute-force check of all cycle structures with at most six edges" | IMPRECISE | rule1-return-audit: enumeration covers rule 1 only ("No numerics for item (2)"). | cosmetic |
| C8 | ADMISSION Obstacle line | simulations "show entry sampling below the Gaussian threshold" | IMPRECISE | Means recovered ranks below the predicted ones. | cosmetic |
| C9 | audit/exams/EXTERNAL_AUDIT.md | "owner's Codex audit", "Codex sessions" | note | Tool history, no path or personal data; author's choice for a private repo. | cosmetic |
| C10 | CITATION.cff | type: software; "cite the version DOI" | note | No DOI yet (draft). | cosmetic |
| C11 | ADMISSION A1 / audit/README | list of reviews | note | Archiving this report requires updating "Four claims checks" (and MANIFEST). | before push |

## Checked and consistent
1. README introduction vs abstract (script): identical after `$90.5\%$` -> `90.5%`.
2. Theorems 1-4 and Cor. 5 against abstract, paper "What is new", README "What is new", "Earlier work", Paper list and table, ADMISSION scope: ranges of a and b, o(n) multiplicity, known scale, spectral interval, w.h.p., converse hypotheses, b<=a(2-a). Table's conditional/unconditional entries agree with the proofs in geometry/threshold/dimension.tex. No must-fix.
3. approved-prose blocks plus revisions A-F and "uniform" account for every difference from main.tex in those blocks (script); "uniform" is correctly recorded as pending.
4. Credits: Blanchi Theorem 7.1, Cor. 7.3 (0<p<alpha^2, independent Haar spaces, no uniform basin) and the no-human-review statement (hexagon PDF); VCR title, volume 70, pages 5940-5953, 2022 (Crossref); EYW title/authors and abstract (arXiv; Program (4) not re-read); Wang-Su record; DGM quote verbatim on arXiv v1 p. 12; Hariri and Yan et al. abstracts and rank conditions; Kline v1.0.0 section numbers 3, 4, 6, 9, 12 and the section titles quoted in Sections 2-5 (Zenodo ZIP, streamed). No credit contradicted across surfaces.
5. Printed numbers cited by README, ADMISSION, audit/README and the introduction: Theorems 1-4, Cor. 5, Sections 1-6 and 2.2, Lemmas 2.2, 2.6, 2.7, 2.9, 3.4-3.9, 5.2, 5.3, 6.2, Remark 6.6, equation (1). No "??".
6. b_1(1/2)=0.905417, b_1(1/4)=0.655245 (recomputed); 3/4, 7/16. PDF SHA-256 f319557e...ded91 = VERIFICATION; build/main.pdf identical; PDF newer than all TeX. MANIFEST all OK and its list equals all non-ignored files. audit/inputs SHA256SUMS all OK. Both check scripts pass and do what audit/README says.
7. ADMISSION review contents: must-fix counts 13, 4, 4, 2; three wording errata and seven errata (the three and the main seven located in the TeX); Lemma 6.2 identity; post-audit no must-fix, two suggestions applied; the list of items not re-derived; M11 disposition. All agree with the reports (apart from F1, C7). Gate table agrees with its text.
8. Novelty: no "first"; bounded by the searched corpus (C4 aside). No process-history phrasing in README or paper.
9. Privacy: grep of all release files except LICENSE and build/, PDF metadata: no /Users or ~/ paths, private folder names, emails, other user names, or grade/rating/stance.
10. CITATION.cff agrees with README; VERIFICATION agrees with Makefile and preamble; README status paragraph agrees with its closing sections.

## Not reached
Proof correctness (out of scope). `make paper` not re-run (no build writes), so "two builds give identical bytes" not re-tested. P1 searches not rerun. Tanner-Wei figures (0.20n rests on earlier readings). ALMT, CRPW, BBvH, Meckes, Collins-Sniady numbering; CR, OT, Capponi-Stojnic, Chen et al., Hu et al. texts not re-fetched. Bibliography records other than VCR, EYW, Wang-Su, Hariri, Yan not re-checked. paths.tex and second half of repair.tex searched, not read in full. audit/inputs read in part. LICENSE not compared with the canonical GPL. "Role of AI" excluded. private/ and other scratch folders not read.

Writes: only in scratch the auditor's scratch folder (this report, main.txt, b.py, c.py, z.py, k.py). Public GETs to hexagonmath.org, Crossref, arXiv, Zenodo; no personal data sent.

VERDICT: NOT CLEAN - 1 must-fix item (F1, release records only; a short addition). No theorem statement, number, reference or credit in the paper or README requires a fix.
