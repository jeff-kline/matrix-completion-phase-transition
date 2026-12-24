# Claims check 16: staged changes against 239a64c

## Findings

| ID | claim | status | evidence | must-fix? |
|---|---|---|---|---|
| 1a | Lemma 3.9 proof: "the n^2-m_n cells with the smallest labels in the uniform model" matches the model | CONFIRMED | main.tex:79: the observed set is uniform of size m_n with m_n/n^2 -> b, so n^2-m_n cells are erased. Independent uniform labels are a.s. distinct, so the smallest n^2-m_n form a uniform set of that size. | no |
| 1b | The sentence is consistent with the rest of the proof | CONFIRMED | Erased sets are low labels throughout: M_0={u<p_0}, retained {u<theta p_0}, Bernoulli erasures {u<1-b}. The erased fraction tends to 1-b < theta p_0, so inclusion holds with probability tending to one. | no |
| 1c | PDF carries the change and matches the source | CONFIRMED | pdftotext: "or the n2 − mn cells with the smallest labels in the uniform model". `make paper` on a copy of the staged index gave a PDF with the same SHA-256 as paper/main.pdf. | no |
| 2a | EXTERNAL_AUDIT.md "corrects it, conditionally on the author's note that they were Codex sessions" | CONFIRMED | EXTERNAL_AUDIT.md:47-48: "CORRECTION TO EXTERNAL_INITIAL.md ... The owner's note ... indicates the draft and the earlier examinations were Codex sessions. If so, ..." | no |
| 2b | claims-check-15.md differs from the returned report only by the "home-directory path" wording | CONFIRMED | Compared with the returned report in the session scratch folder: one line differs (privacy row 5d), only in that phrase. claims-check-13 and -14 are identical to their returned copies. | no |
| 2c | theorem-1-success-exam.md notes (script path; references to a final report and to Blanchi line numbers) | CONFIRMED | The archived report has "scripts/bc_check.py", "see final report for full table" and "bl.txt:677-690". The report and script are identical to the scratch copies. | no |
| 2d | Range claims-check-1 to claims-check-15 | CONFIRMED | All fifteen files are present and in the manifest. | no |
| 3 | approved-prose last entry: after the fifteenth check the author approved ("yes.") writing n^2-m_n "for the undefined m" | IMPRECISE (wording); the approval itself is not verifiable from the repository | The edit is in geometry.tex. But the archived claims-check-15 says m is defined (geometry.tex:64, the rank of the erasure projection) and needs no edit. That definition is local to the statement of Lemma 3.4, so m was not defined in the Lemma 3.9 proof. Suggested: "for the symbol $m$, which that proof did not define". | no (cosmetic) |
| 4a | Fifteen checks; counts 13,4,4,2,1,0,3,0,1,2,2,0,3,1,0 | CONFIRMED | Final blocks of claims-check-1 to -15 agree one by one (6, 8, 12, 15 are 0). | no |
| 4b | "the fifteenth [covered] the fixes made after the fourteenth" | CONFIRMED | claims-check-15 covers the staged records fixes made after claims-check-14. | no |
| 4c | A1 table row says the twelfth check was clean | PENDING (expected) | ADMISSION.md:17. Still true, but no longer the latest check. | pending, not counted |
| 5a | VERIFICATION.md hash equals paper/main.pdf | CONFIRMED | df56837c625a68e9ef1e56d31b37bccbff28ab16e0036aa51b12ac50345b92e3 both. | no |
| 5b | Manifest | CONFIRMED | `shasum -c` prints no non-OK line. Tracked files and manifest entries differ only by MANIFEST.sha256 itself. No unstaged changes. | no |
| 5c | Relative links in ADMISSION.md resolve | CONFIRMED | No broken link (also none in audit/README.md, approved-prose, VERIFICATION.md). | no |
| 5d | Privacy in changed and new files | CONFIRMED | No absolute local path, user name, workspace folder name, email, grade or rating. The only hits are descriptive phrases in archived checks ("grade or rating", "R/private/", "scratch"). PDF text and strings: no user or workspace name. | no |

Note: if this report is archived, the ADMISSION.md bullet (count and list), the A1 table row and the audit/README.md range need to include check 16.

## Coverage

Read: the staged diff of ADMISSION.md, audit/README.md, approved-prose, VERIFICATION.md and geometry.tex; the Lemma 3.9 proof and its neighbours; the model in main.tex; claims-check-15; final blocks of checks 1-15; the correction and exposure lines in audit/exams; the exam report. Ran: hash, manifest, link and privacy greps, pdftotext, a rebuild from a copy of the index, diffs against the returned reports. Not done: R/private/ not read; no mathematics re-audited beyond the changed sentence; the threshold.tex change, covered by earlier checks, was checked only through the rebuild and hashes.

MUST-FIX: 0; COSMETIC: 1; VERDICT: CLEAN
