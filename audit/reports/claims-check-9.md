# Claims check 9: uncommitted draft-to-candidate edits (base 84fde98)

| ID (file:line) | claim | outcome | evidence | must-fix? |
|---|---|---|---|---|
| ADMISSION.md:10 | three later wording changes were in the audit sentences "and in the README's earlier work" | WRONG | One change, "his Corollary 7.3" to "Blanchi's Corollary 7.3", is at README.md:15, under "## What is new". "## Earlier work" (README.md:34) is a separate section and was not changed. Suggested text: 'and in the README\'s "What is new" passage'. | yes |
| README.md:56, paper/main.tex:113 | audit covered "the lower edge for two factors with erased fraction below (1-a)^2" | CONFIRMED | Audit verdict: d=2 lower edge tends to b_-(p,q)>0 and eventually no zero eigenvalue, 0<p<q=(1-a)^2; upper edge not reached. Paper uses Theorem 7.1 only for this gap (geometry.tex:138-139, dimension.tex:195; threshold.tex:4 through those lemmas). "Lower edge" leaves the absence of zero eigenvalues implicit; ADMISSION A1 names both. | no |
| same two places | grammar | CONFIRMED | Both read as an appositive after "the part ... used here". | no |
| README.md:15 | "(Blanchi's Corollary 7.3)", observed fractions above a(2-a), random spaces, no uniform basin | CONFIRMED | Corollary 7.3 exists: for 0<p<alpha^2, independent Haar complementary spaces, local factor tends to 1-b_-(p,alpha^2). With alpha=1-a, observed 1-p > a(2-a). Its proof says it "gives no uniform basin of attraction". | no |
| README.md:56 | author states no human reviewed; AI audit found no error; three sub-steps in outline; not an expert review | CONFIRMED | Preprint: "No human has reviewed the mathematics." Audit Coverage lists three outline items and no correctness defects. | no |
| README.md:5 | release candidate, not admitted, no tag, archive or DOI | CONFIRMED | `git tag` empty; ADMISSION verdict NOT YET ADMITTED; CITATION.cff has no DOI. | no |
| paper/main.tex:53 | title page "December 23, 2026 / Draft" | CONFIRMED | pdftotext shows it. Deliberate; does not say "not for circulation" or "not a candidate". | no |
| CORRECTIONS.md:9 | 1.0.0 release candidate, not yet tagged | CONFIRMED | no tags | no |
| VERIFICATION.md:11 | PDF SHA-256 3225ad01...fc1fc | CONFIRMED | `shasum` of paper/main.pdf matches; a rebuild of paper/ in a scratch copy gives the same hash. | no |
| ADMISSION.md:5 | "This is the release candidate ... author approved, at draft level" | CONFIRMED | Consistent with approved-prose header ("Draft-level approvals... Final approval comes at the release prose checkpoint"). The final prose approval is therefore still outstanding, and the A1 pending text does not name it. | no |
| ADMISSION.md:59 | repository jeff-kline/matrix-completion-phase-transition, private since 23 December 2026 | CONFIRMED | `gh repo view`: PRIVATE, createdAt 2026-12-23T20:27Z; origin matches. | no |
| audit/approved-prose:98 | the three changes and the quoted approval | CONFIRMED (changes); UNVERIFIABLE (the approval words) | The changes match the diff exactly. | no |
| audit/README.md:10 | in claims-check-1.md one quoted link is described in words so the link check does not follow it | CONFIRMED | Diff of claims-check-1.md:22 is exactly that. No link checker is in the repository, so "the link check" has no referent inside it. | no |
| audit/inputs/repair.md (unchanged file) | relative link `../checks.md` | WRONG (broken link, pre-existing, outside the diff) | Target does not exist. audit/README says inputs are unchanged. A link check that covers all tracked Markdown will flag it; README links all resolve. | no |
| MANIFEST.sha256 | digests | CONFIRMED | `shasum -c` prints no non-OK line; 46 entries = 47 tracked files minus the manifest. | no |
| changed files | privacy | CONFIRMED | No absolute path, user or workspace folder name, email, or grade/rating in added lines or changed text files; PDF metadata has author name only. | no |

## Stale draft language
No contradiction found in README, paper TeX, CORRECTIONS, VERIFICATION, ADMISSION, CITATION.cff or audit/README. Remaining "Draft": running head (main.tex:12) and title page (main.tex:53), both deliberate.

Gate rows, exact text:
- `| P1 · Prior work and attribution | PARTIAL (searches not performed are listed in the log; the pre-tag rescan is pending) | See below. |`
- `| A1 · Claims and verification | PENDING (the candidate freeze and its final checks) | See below. |`
- `| R1 · Reproduction and archive | PENDING (tag, archive, DOI) | ... |`

If this report is archived, "Eight claims checks ... claims-check-8.md" (ADMISSION A1, audit/README.md:7) and the manifest need updating.

## Coverage
Checked: full `git diff`; README, ADMISSION, CORRECTIONS, VERIFICATION, CITATION.cff, Makefile, audit/README, approved-prose, the Blanchi audit; every Blanchi mention in paper TeX; Blanchi text (header, Theorem 1.1, Theorem 7.1, Corollary 7.3); PDF text for the changed lines; hashes, manifest, rebuild, Markdown relative links, privacy.
Not checked: proofs; the paper's other claims; P1 search log; earlier claims reports beyond the changed line; R/private/ (excluded); the author's approval words (not verifiable from the repository).

MUST-FIX: 1
COSMETIC: 3 (link-check referent; pre-existing broken link in inputs/repair.md; final prose approval not named in A1)
VERDICT: NOT CLEAN
