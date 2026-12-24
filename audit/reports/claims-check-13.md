# Claims check 13: staged change (Lemmas 3.9 and 5.5, records, Theorem 1 exam archive)

## Findings

| ID (file:line) | Claim | Status | Evidence | Must-fix? |
|---|---|---|---|---|
| M1 paper/sections/threshold.tex:74 | "that proof [of Lemma 3.8] does not use the hypothesis b0>bc0" | WRONG | The proof of lem:geom-poly begins "Since $b_0>b_{c_0}$, Lemmas geom-transfer and geom-rate give a fixed j..." (geometry.tex:149). Only the second paragraph (polynomial replacement of clips) is free of it. The replaced text said this correctly ("the polynomial replacement of clips in the proof..."). Here b<b1, so the first paragraph is actually unavailable. Fix: "the replacement step of that proof does not use the hypothesis". The sentence is part of the author-approved replacement, so the change needs re-approval. | yes |
| M2 ADMISSION.md:46; audit/approved-prose-2026-12-23.md:102 | The exam's "two presentation notes" are the operator-norm bound in Lemma 5.5 and the coupling in Lemma 3.9 | WRONG (against the archived report) | The report names "Two IMPRECISE items (Lemma 5.5 operator-norm witness; Lemma 4.2 invoked outside Section 4's stated p0<q setting...)". Both concern Lemma 5.5. The Lemma 3.9 row reads CONFIRMED, must-fix "no", with no note. Its description of the label coupling is the examiner's reconstruction. The report mentions a "final report" (line 21) that is not archived; if the coupling note was made there, the archive does not show it. Fix: say one note, on Lemma 5.5 (two items), and that the Lemma 3.9 sentence was expanded following the examiner's reconstruction, or archive the note. Reword the approved-prose heading to match. | yes |
| M3 ADMISSION.md:46 and :50 | The exam re-derived "Lemmas 5.1 and 5.3 to 5.7" | WRONG | 5.4 is Remark 5.4, not a lemma (main.pdf; lem:thr-almt is a remarkx). The exam table has no row for it. Fix: "Lemmas 5.1, 5.3 and 5.5 to 5.7". | yes |
| C1 ADMISSION.md:50 | "No archived audit re-derived the proof of Theorem 1(ii) beyond Lemma 5.2" | IMPRECISE | That proof is Theorem 2 (Lemma 3.6 at c=1) plus Lemma 5.2. The same paragraph says Lemma 3.6 was re-derived, and the exam also confirms the Theorem 2 proof. audit/exams/EXTERNAL_AUDIT.md also verified the notes' strict-failure section. The sentence understates the coverage. | no |
| C2 ADMISSION.md:46, :50 | "Theorem 1(i)", "Theorem 1(ii)" | IMPRECISE | The paper numbers the items of Theorem 1 "1." and "2." (main.tex:87-90; pdftotext). | no |
| C3 ADMISSION.md:46 | "It was not blind" / "cold examination" | UNVERIFIABLE from the archive | The report has no EXPOSURE line and never says "blind" (grep count 0). It says only that Stage 1 read no proofs of Sections 3 and 5. The statement is against interest; give the reason, as the Blanchi bullet does. | no |
| C4 threshold.tex:74 | "run to a sufficiently small fixed normalized error... with j taken larger to absorb the error" | IMPRECISE | The mathematics holds (see below). But in Lemma 3.8 the "error" eta is the residual bound, which cannot be made small when b<b1. What is small is the replacement error, abs(Ztilde - Z_j)_2 <= j*eps. That error grows with j, so it is absorbed by choosing eps after j, not by enlarging j. | no |
| C5 audit/reports/theorem-1-success-exam.md:7, 21, 36 | Internal references of the archived report | IMPRECISE | "scripts/bc_check.py" is archived at checks/thm1/; "see final report" and "bl.txt:677-690" point to unarchived material. audit/README.md records the analogous path change only for the Blanchi report. | no |
| C6 ADMISSION.md:17, :51 area | A1 "PASS ... the twelfth claims check was clean"; "Twelve claims checks" | IMPRECISE (pending) | The paper changed after check 12. Update when this check is archived. | no |

## Confirmed

| Item | Claim | Status | Evidence |
|---|---|---|---|
| 1(a) | Section 4 bounds are uniform in the binary mask and independent of the gap | CONFIRMED | repair.tex, subsection "Uniform polynomial bounds": "All bounds in this subsection are uniform in those frames and in the particular binary mask." Lemma 4.2's proof uses no gap event and no p0. The residual M(S+Ztilde) is an intermediate odd matrix of the computation, so the operator-norm bound covers it. |
| 1(c) | r depends only on S, B and the mask; norm <= C_j; r is within small norm of r* | CONFIRMED | Mr=r. abs(r - M(S+Z_j))_2 <= abs(Ztilde - Z_j)_2 <= j*eps by the error accumulation in Lemma 3.8. Hence abs(r - r*)_2 <= j^(-1/2) + j*eps, and the 1-Lipschitz transfer gives (eq1) for j large, then eps small. Lemma 5.6's independence of the rotation from r is unaffected. |
| 2 | Coupling with one uniform label per cell | CONFIRMED | Given M0, the set {u<theta p0} is an independent theta-thinning of M0, independent of the frames and hence of the computation beyond M0, as Proposition 4.1 needs. The Bernoulli set {u<1-b} lies inside it deterministically; the m smallest labels do so with high probability. "M0={u<p0}" names the erased set with the projection's symbol (cosmetic). |
| 3 | Exam verdict "verified, conditional on Sections 2 and 4 and Blanchi's Theorem 7.1"; no correctness error | CONFIRMED | Report: "no WRONG step found", "VERIFIED (conditional on Sections 2, 4 and Blanchi Thm 7.1)". |
| 3 | Tried to break the statements first; Lemmas 3.1-3.9, 5.1, 5.3, 5.5-5.7 and the three proofs re-derived | CONFIRMED | Stage 1 "NOT-BROKEN"; per-claim table rows. Numbering matches main.pdf. |
| 3 | audit/README.md descriptions of the report and the check | CONFIRMED | Matches the files. |
| 3 | Record of the approval of the two replacements | CONFIRMED as to content | Both replacements are in the diff. The quoted word "approved" is not checkable from the repository; it agrees with the user message passed to this checker as background. |
| 3 | "Local file paths removed; otherwise as returned" for the new report | CONFIRMED | Report and script have the same SHA-1 as the copies in the examiner's scratch folder. |
| 4 | bc_check.py | CONFIRMED | Exit 0 from its folder; no file written. b1(1/4)=0.655245018864, b1(1/2)=0.905417333232, difference from the ALMT form 9.9e-32, E T^2=1.0, and b_c at c=.01,.5,1,2,10,100 match the report. |
| Hash | VERIFICATION.md hash equals main.pdf | CONFIRMED | 9c19373642a9...3a52857a. The PDF text contains both new passages. |
| Manifest | All entries OK | CONFIRMED | The filtered output is empty; 58 entries, matching the tracked files other than the manifest. |
| Links | Relative links in ADMISSION.md and audit/README.md | CONFIRMED | None missing. |
| Privacy | Added lines | CONFIRMED | No match for local paths, user or workspace names, email, grade or rating. |

## Coverage

Read: the full staged diff (text files); geometry.tex, threshold.tex, repair.tex; ADMISSION.md; the archived exam report; numbering and the two new passages in pdftotext of main.pdf; a grep of earlier reports for Section 5 coverage. Ran: bc_check.py, hash, manifest, link and privacy greps. R/private/ was not read. The exam's mathematics was not re-audited, and the examiner's session transcript was not consulted. The other manifest-listed files unchanged by this diff were checked by hash only.

MUST-FIX: 3; COSMETIC: 6; VERDICT: NOT CLEAN
