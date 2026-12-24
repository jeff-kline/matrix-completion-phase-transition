# Claims check 15: records-only fix (staged diff against 239a64c)

## Findings

| ID | claim | status | evidence | must-fix? |
|---|---|---|---|---|
| 1a | approved-prose last entry: a four-sentence passage in ADMISSION.md on the ten unarchived Codex reports (count, scope, outcomes), marked for orientation only | CONFIRMED | ADMISSION.md:37 has four sentences: "For orientation only: ... (half rank, and every a>=1/2)."; "Each proof audit verified its implication ..."; "Two initial attacks found ... spectra fixed in advance."; "They play no part in the admission decision." | no |
| 1b | "the author had asked for count and scope, and the passage was shown verbatim before the approval"; approval "approved, both" | UNVERIFIABLE (repository) | The messages passed to this checker as background include a request for count and scope and the words "approved, both". Nothing available shows the verbatim display. | no |
| 1c | Contents of the passage: Codex; one initial attack and one proof audit per five notes; section mapping; two narrowings | UNVERIFIABLE (contents of the ten reports) / consistent | Inputs hold the five notes (paths, repair, threshold, tilt, ranks). EXTERNAL_INITIAL: "verdict lines of all ten reports in exam/". EXTERNAL_AUDIT, paths.md section 1 row: "fixes E as a diagonal coordinate projection and coefficients as fixed scalars, as the earlier probe required", which supports one narrowing. | no |
| 2a | audit/README: the author identifies the ten reports as Codex reviews; the exposure line calls them the same model family as its examiner | CONFIRMED | EXTERNAL_INITIAL: "EXPOSURE: NOT CLEAN. Before writing this file the examiner (Claude Opus 5.5, same model family as the authors and the earlier examiners) had read ..." The author's identification agrees with the owner's note cited in EXTERNAL_AUDIT. | no |
| 2b | "that description is the examiner's, and EXTERNAL_AUDIT.md treats it as uncertain" | IMPRECISE | EXTERNAL_AUDIT: "CORRECTION TO EXTERNAL_INITIAL.md (...) Its EXPOSURE line says the examiner is \"the same model family as the authors and the earlier examiners\". The owner's note of 23 December 2026 indicates the draft and the earlier examinations were Codex sessions. If so, this audit is a different model family from the authors." The file offers a conditional correction of the line, which is stronger than calling it uncertain. Suggested wording: "EXTERNAL_AUDIT.md corrects it, conditionally on the author's note that they were Codex sessions." | no |
| 3a | Fourteen checks; counts 13,4,4,2,1,0,3,0,1,2,2,0,3,1 | CONFIRMED | Final blocks of claims-check-1..14: 13, 4, 4, 2, 1, CLEAN (0), 3, 0, 1, 2, 2, 0, 3, 1. | no |
| 3b | Where the must-fix items were: 2nd, 3rd, 5th, 7th, 9th all records; 13th two records and one Lemma 5.5 proof; 14th records; all fixed but M11 | CONFIRMED | cc13 M1 is in the Lemma 5.5 paragraph, M2 and M3 in records; cc14 M1 is in audit/approved-prose and is fixed by item 1a. | no |
| 3c | audit/README range claims-check-1..14 | CONFIRMED | All fourteen files are present and in the manifest. | no |
| 3d | claims-check-14 archived without absolute local paths, user or workspace name | CONFIRMED | The grep finds none. The file is identical (diff) to the check-14 REPORT.md in the session scratch folder. It names "R/private/", as claims-check-13 does. | no |
| 4 | A1 row: "the twelfth claims check ... was clean" | PENDING (expected) | ADMISSION.md:17. To be updated after this check; the bullet's "Fourteen" and the two report ranges will then need this check too if it is archived. | pending, not counted |
| 5a | Manifest | CONFIRMED | shasum -c prints no non-OK line. 60 entries, which is the 61 tracked files outside private/ less the manifest. No unstaged change. | no |
| 5b | VERIFICATION.md hash equals main.pdf | CONFIRMED | 996d295ed5a09dfaba27ab4bcfb90f4b7397adfd2f203d42aaf530b6aa0cdd76 both. | no |
| 5c | Relative links | CONFIRMED | ADMISSION.md: 4 links, none broken. audit/README.md: no Markdown links. | no |
| 5d | Privacy in changed files | CONFIRMED | Text files: the only pattern hits are descriptive phrases in the archived checks ("grade or rating", "R/private/"). No absolute local path, user or workspace name, email, grade or rating. PDF text: no user name or home-directory path. | no |

Note: claims-check-14 cosmetic C1 (m undefined in the Lemma 3.9 proof) needs no edit: geometry.tex:64 defines m as the rank of the erasure projection, m/N -> 1-b, which is the sense used at line 163.

## Coverage

Read: the staged diff of ADMISSION.md, audit/README.md, approved-prose, VERIFICATION.md, MANIFEST.sha256, geometry.tex and threshold.tex; EXTERNAL_INITIAL.md and EXTERNAL_AUDIT.md in full; claims-check-14 and the tail of claims-check-13; final blocks of checks 1-14. Ran: manifest, hash, link, privacy greps, pdftotext grep. Not done: R/private/ not read; the ten Codex reports are not available; no mathematics re-audited; the archived exam report and bc_check.py, unchanged in substance since earlier checks as far as this check knows, were covered only by hash and privacy grep.

MUST-FIX: 0; COSMETIC: 1; VERDICT: CLEAN
