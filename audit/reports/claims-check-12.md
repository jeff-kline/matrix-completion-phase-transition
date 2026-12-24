# Claims check 12: fixes after check 11

Scope: the edits to R since claims-check-11, as listed in the brief. R/private/ was not read. R was not written to; the rebuild was done in a scratch copy.

## Per-claim table

| ID (file:line) | Claim | Status | Evidence | Must-fix? |
|---|---|---|---|---|
| 1 paper/sections/paths.tex:32 | Rule 2: at most two centered edges give the normalized trace; in general it differs by the noncrossing coincident terms, which for centered edges (trace zero) first appear at four edges | CONFIRMED | lemma-2-2-rule-2-check.md:11: every nontrivial noncrossing partition of a 3-cycle splits off a 1-edge loop of value zero, so the first discrepancy is at four edges. The added "for centered edges" removes the check-11 M1 overstatement. Loops with cross edges (not called "centered" at paths.tex:88) also agree through three edges: the only possible coincidence cuts off the centered diagonal edge. | no |
| 2a audit/P1-SEARCH-LOG.md (last paragraph) | Controls for Hexagon, OpenAlex and Zenodo; known-identifier lookups on arXiv; no control for aiXiv or web search | CONFIRMED | p1-rescan query log: "Hexagon (control)" row; five "OpenAlex (control)" rows; Zenodo control (Tanner–Wei record, named in Hits); arXiv rows "2611.40571,2612.05894" and the later ID batch; no control row for aiXiv or web search. | no |
| 2b same paragraph | aiXiv 8, Zenodo 5, arXiv about 40; versions v1 / v2 / v1; nothing new; not-performed list | CONFIRMED | Query log has 8 aiXiv and 5 Zenodo rows; check 11 counted 37 arXiv rows; versions and verdict match the report. | no |
| 3a ADMISSION.md, rule-2 bullet | Wording ambiguous for longer segments (paper's centered edges: from four edges on); proof gives the correct reading; rule now states it; c and c² | CONFIRMED | Report lines 8–11; paths.tex:32 and :123. | no |
| 3b ADMISSION.md, claims-check bullet | Eleven checks; must-fix 13, 4, 4, 2, 1, 0, 3, 0, 1, 2, 2; eleventh covered everything since the eighth including Section 2 wording; must-fix of 2nd, 3rd, 5th, 7th, 9th all in records; all fixed but M11 | CONFIRMED | Final blocks: 13, 4, 4, 2, 1, CLEAN(0), 3, 0, 1, 2, 2. Check 11 scope is `git diff 84fde98`; its M1 was in the paper, so leaving it out of the records-only list is right. Both of its items are fixed (rows 1, 2a). | no |
| 4 audit/README.md reports and checks bullets | Range 1..11; checks/blanchi/ (two checks), checks/lemma26/ table.py and pairings.py, checks/rule2/, rho2.py, half2.py | CONFIRMED | Files on disk: check_formulas.py, check_stage1.py, table.py, pairings.py, cumulants.py, rho2.py, half2.py. No other script is under audit/reports/checks/. claims-check-1..11 all exist. | no |
| 5a audit/reports/claims-check-10.md:5 | Redaction reworded | CONFIRMED | Reads "one script run with a virtual environment's Python with `-I`". | no |
| 5b audit/reports/claims-check-11.md | No absolute local path, user name or workspace folder name | CONFIRMED | grep for home-directory paths, the user name, the workspace and release folder names and scratch paths over all tracked text files: no hit. The only privacy-pattern hits are sentences saying those were searched for. | no |
| 6 count5.py removal | No record or report other than check 11 mentions it | CONFIRMED | `grep -rn count5` outside private/ and .git: claims-check-11.md only (lines 29, 44, 63). The file is gone and not in the manifest. audit/README's "Other scripts named in the reports are not included" covers it. | no |
| V1 VERIFICATION.md | PDF SHA-256 1751fcf8…ed89 | CONFIRMED | Matches `shasum` of paper/main.pdf. A scratch `make paper` from the .tex sources gives the same digest. | no |
| V2 MANIFEST.sha256 | All digests pass; no stale entry | CONFIRMED | `shasum -c` non-OK output empty; no listed file is missing; 55 entries are the 56 tracked non-private files minus the manifest itself; no untracked files. | no |
| V3 paper/main.pdf | New rule-2 clause present | CONFIRMED | pdftotext shows "which for centered edges (normalized trace zero) first appear at four edges". 32 pages. | no |
| V4 five Markdown files | Relative links resolve | CONFIRMED | 17 links in ADMISSION, README, VERIFICATION, audit/README, P1-SEARCH-LOG; none broken. | no |
| V5 changed files | Privacy | CONFIRMED | No absolute local path, user or workspace folder name, private email, grade or rating. | no |

## Cosmetic (carried from check 11, still open)

| ID | Item | Status |
|---|---|---|
| C1 paths.tex:123 | "its paired deterministic edges give factor one by Lemma 2.6" covers the bare-letter return only; the preceding sentences give c for a deterministic return | IMPRECISE |
| C2 audit/approved-prose-2026-12-23.md (end) | The edits made after check 10 (README "Earlier work" sentence, two Section 6 phrases, "operator norm") are recorded as the agent's, with no author approval quoted; take to the final prose checkpoint | UNVERIFIABLE (approval) |
| C3 paper/main.tex:113 | "whenever entry (1,1) is unobserved, lowering it decreases the nuclear norm" holds with probability tending to one (author-approved text) | IMPRECISE |

## Coverage

Checked: the six listed edits; the rule-2 statement, its proof and Section 2.3–2.4 in paths.tex; the rule-2 report on the three/four-edge point; the P1 rescan report and query log; ADMISSION, audit/README, VERIFICATION; final blocks of checks 1–11; hashes, manifest, scratch rebuild, PDF text, links, privacy.

Not re-run or re-checked: the archived check scripts (check 11 ran them); claims outside the listed edits except the carried items; the external sources and searches themselves.

MUST-FIX: 0; COSMETIC: 3; VERDICT: CLEAN
