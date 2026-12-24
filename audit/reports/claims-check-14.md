# Claims check 14: staged change (Lemmas 3.9 and 5.5, records, Theorem 1 exam archive)

## Findings

| ID (file:line) | Claim | Status | Evidence | Must-fix? |
|---|---|---|---|---|
| M1 audit/approved-prose-2026-12-23.md:106 | The author approved "two sentences in ADMISSION.md giving the count and scope" of the ten Codex reports | WRONG | The text added at ADMISSION.md:37 is four sentences ("For orientation only: ...", "Each proof audit verified ...", "Two initial attacks found ... narrowed ...", "They play no part ..."). Two of them report outcomes, not count or scope. Either the record misdescribes what was approved, or more was added than was approved; the repository does not show which. Fix: state what the author actually approved (four sentences: count, scope and outcomes), or cut ADMISSION to the approved two. | yes |
| C1 paper/sections/geometry.tex:163 | "the m cells with the smallest labels in the uniform model. Their fraction tends to 1-b" | IMPRECISE | m is not defined in this proof. The model (main.tex, Section 1) has m_n = number of OBSERVED entries (m_n/n^2 -> b); here m must be the number of erased cells, n^2 - m_n. The next sentence (fraction 1-b) makes the intent recoverable. Suggest "the n^2 - m_n cells". Wording is part of an approved replacement. | no |
| C2 ADMISSION.md:37 vs audit/exams/EXTERNAL_INITIAL.md:17 | "the ten reports were made with Codex" | IMPRECISE | The archived exposure line calls its examiner (Claude Opus 5.5) "the same model family as the authors and the earlier examiners". EXTERNAL_AUDIT.md:48 addresses this, only conditionally: the owner's note "indicates the draft and the earlier examinations were Codex sessions. If so ...". The new sentence agrees with that note, but a reader of the initial attack sees a conflict. A one-line note in audit/README.md, like the one on the Blanchi audit, would settle it. | no |
| P1 ADMISSION.md:17 | A1 row: "the twelfth claims check ... was clean" | PENDING (expected) | To be updated after this check, with the count "Thirteen" and the report list. | pending, not counted |

## Check 13 items

| Item | Status | Evidence |
|---|---|---|
| M1 (Lemma 5.5 paragraph) | FIXED | threshold.tex:74 now says only "that replacement step" (second paragraph of the proof of Lemma 3.8) is free of b_0>b_{c_0}. |
| M2 (exam notes) | FIXED | ADMISSION bullet: notes are on Lemma 5.5 (two items); the Lemma 3.9 coupling is "wrote out", not a note. Matches report section 2 and table. |
| M3 (Lemmas 5.3 to 5.7) | FIXED | Both places read "5.1, 5.3 and 5.5 to 5.7". |
| Cosmetic C1-C5 | addressed | Theorem 1 item 2 sentence; "first item"; reason for "not blind"; accuracy chosen after j; README note on the report's references. |

## Confirmed

| Claim | Status | Evidence |
|---|---|---|
| abs(r - M(S+Z_j))_2 <= j x accuracy | CONFIRMED | Lemma 3.8 proof, second paragraph: error eps per step, exact step nonexpansive (B(I-M), then metric projection), so abs(Ztilde_j - Z_j)_2 <= j eps on the good event; M contracts abs(.)_2. |
| Accuracy chosen after j gives (5.1) | CONFIRMED | abs(r - r*)_2 <= j^(-1/2) + j eps; both terms divided by n are 1-Lipschitz; left side at r* is >= gamma^2 n. j first, then eps. |
| Norm of r at most C_j; bounds uniform in the mask, no gap | CONFIRMED | repair.tex, "Uniform polynomial bounds": uniform in frames and in the particular binary mask; Lemma 4.2's proof uses no gap and no p0. r = M(S+Ztilde) is an intermediate odd matrix of the computation. |
| r depends only on S, B, mask | CONFIRMED | Fixed deterministic polynomials; Lemma 5.6's independent rotation is unaffected. |
| Lemma 3.9 coupling | CONFIRMED (see C1) | Given M_0, {u<theta p0} is an independent theta-thinning. {u<1-b} lies inside it; the n^2-m_n smallest labels do so w.h.p. and form a uniform set. |
| Exam bullet and following paragraph | CONFIRMED | Stage 1 reads no proofs of Sections 3, 5; rows for L3.1-3.9, L5.1, 5.3, 5.5-5.7 and the three proofs; verdict conditional on Sections 2, 4, Blanchi 7.1; "no WRONG step". Theorem 1 item 2 = Theorem 2 lower side + Lemma 5.2. |
| "Not blind: brief named the steps to attack and said the result was thought surprisingly strong" | UNVERIFIABLE from the repository (against interest) | The brief is not archived. |
| Ten reports: one initial attack and one proof audit per five notes; section mapping; consistency with "ten examination reports", "nothing relies on them" | CONSISTENT (contents UNVERIFIABLE) | Five notes (paths, repair, threshold, ranks, tilt) match EXTERNAL_INITIAL's reading list; Sections 2-6 numbering matches the PDF. No sentence says admission relies on them. Outcomes not checkable. See M1, C2. |
| Claims-check bullet | CONFIRMED | Final blocks: 13,4,4,2,1,0,3,0,1,2,2,0,3. Check 13 scope matches; its M2, M3 were in records, M1 in the Lemma 5.5 proof; M1-M3 fixed. |
| audit/README.md: list to claims-check-13, checks/thm1, path and reference note | CONFIRMED | Report has "scripts/bc_check.py", "see final report", "bl.txt:677-690"; script is at checks/thm1/. |
| approved-prose: the two Lemma entries | CONFIRMED as to content | Match the diff. The quoted approval words are not checkable here. |
| Exam report numbers | CONFIRMED | bc_check.py (run from a copy in scratch): b1(1/4)=.655245018864, b1(1/2)=.905417333232, difference 1e-31, E T^2=1, b_c table matches; PDF has 0.9054 and 0.6552. Lemma numbers match the PDF. |
| VERIFICATION.md hash | CONFIRMED | 996d295e...0cdd76 = shasum of paper/main.pdf. |
| Manifest | CONFIRMED | No non-OK line; differs from git ls-files only by MANIFEST.sha256 itself. |
| PDF contains new Lemma 5.5 paragraph | CONFIRMED | pdftotext, after Lemma 5.5. |
| Links in ADMISSION.md, audit/README.md | CONFIRMED | All relative Markdown links resolve (audit/README.md has none). |
| Privacy | CONFIRMED | No absolute local path, user or workspace name, email, grade or rating in changed/new files or PDF strings. claims-check-13 mentions "R/private/" as earlier archived checks do. |

## Coverage

Read: staged diff of the text files; geometry.tex (from the iteration to the end), threshold.tex (to Lemma 5.6), repair.tex, ADMISSION.md, the exam report, claims-check-13, exposure lines in audit/exams; grep of final blocks of checks 1-13. Ran: hash, manifest, pdftotext, link, privacy greps, bc_check.py. Not done: R/private/ not read; the Codex reports are not available; the exam's mathematics and the unchanged proofs were not re-audited; claims-check-13 was not compared with an original outside R.

MUST-FIX: 1; COSMETIC: 2; VERDICT: NOT CLEAN
