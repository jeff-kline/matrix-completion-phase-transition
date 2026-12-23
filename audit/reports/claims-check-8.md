# Claims check 8: edits reporting the Blanchi audit, after the fixes from claims check 7

"Report" = audit/reports/blanchi-theorem-7-1-audit.md.

| ID (file:line) | claim | outcome | evidence | must-fix? |
|---|---|---|---|---|
| D1 paper/main.tex:113; README.md:56 | AI audit of the part used here: two factors, erased fraction below (1-a)^2 | CONFIRMED | Uses: geometry.tex:138-139, dimension.tex:195 (d=2, q=(1-a)^2, p'<q, lower edge, no zero eigenvalue). This is the report's target use. The threshold.tex uses go through the geometry lemmas. The sentence does not say "lower edge"; ADMISSION.md:44 does. | no |
| D2 main.tex:113; README.md:56; ADMISSION.md:44 | Checked through Theorem 1.1, Propositions 2.1 and 3.1 (ADMISSION adds Section 4) | CONFIRMED | Report section 2 chain. Labels match Blanchi's text (Thm 1.1, Prop 2.1, Prop 3.1, Thm 7.1). PDF renders [16, Theorem 1.1 and Propositions 2.1 and 3.1]. | no |
| D3 same | "found no error" / "no correctness defect" | CONFIRMED | VERDICT: VERIFIED; "correctness defects: none found". The one unverifiable input (Meckes Thm 5.17) is bypassed by a Beta argument. | no |
| D4 same | Three sub-steps checked only in outline | CONFIRMED | Coverage: large-label exclusion; radii c', c'' in (11); uniform weak convergence of diagonal spectral measures. | no |
| D5 ADMISSION.md:44 | Three presentation notes; not blind | CONFIRMED | ERRATA lists (8), (10), uncited Haar concentration; "single auditor, not blind to the use". | no |
| D6 ADMISSION.md:44 | "through his Theorem 1.1" | UNVERIFIABLE (pronoun) | Neither the report nor the preprint text seen states a pronoun for Blanchi. Use "through Blanchi's Theorem 1.1". README.md:15 has an older "his Corollary 7.3", outside this diff. | no (recommended) |
| D7 ADMISSION.md:45 | Seven checks; 13, 4, 4, 2, 1, 0, 3 must-fix; seventh's subject | CONFIRMED | Matches the final block of each claims-check-1..7.md. | no |
| D8 ADMISSION.md:45 | "Every item was fixed except item M11" | CONFIRMED for check 7 | See resolution below. Check 7's cosmetic C4 and C11 (approved text) are unchanged; "item" reads as must-fix item. | no |
| D9 ADMISSION.md:45 | Must-fix items of the second, third and fifth checks were all in the records | IMPRECISE | True, but the seventh's three were also all in records (the report, audit/README, ADMISSION). Add "and seventh". | no |
| D10 ADMISSION.md:10; approved-prose:79-82 | Two sentences in the paper and two in README, approved ("approved") | CONFIRMED (counts); approval UNVERIFIABLE in full | diff shows two + two. The launching session's messages include "approved"; what was shown to the author is not visible here. | no |
| D11 approved-prose:81-82 | Verbatim quotes | CONFIRMED, one difference | Paper text matches (cite written as [Blanchi, ...]). README text matches except link target reports/... vs audit/reports/... (adjusted so it resolves). | no |
| D12 ADMISSION.md:55 | AI audit found no error; not an expert review | CONFIRMED | D3; A1 bullet exists. | no |
| D13 audit/README.md:7 | New report and checks/blanchi/; claims-check-1..7 | CONFIRMED | Files exist. | no |
| D14 audit/README.md:8 | "exact symbolic checks; checks/blanchi/ holds the two of the Blanchi audit" | IMPRECISE (minor) | Both scripts rerun (sympy 1.14.0). check_formulas.py output matches the report. check_stage1.py line 9 prints a non-reduced expression, not 0 (sympy does not combine sqrt(1-s^2)/sqrt(1-s) without s<1). By hand it is identically 0 for 0<s<1, so the report's claim holds, and the report says it was checked by hand. | no |
| D15 audit/README.md:12 | "No record of that audit is in this repository, Blanchi's preprint has had no human review; the release's own AI audit..." | IMPRECISE (broken sentence) | Comma splice introduced by the fix for check 7 C2. "Has had no human review" is also stated as fact; the source is the preprint's own "No human has reviewed the mathematics". Suggest: "No record of that audit is in this repository. Blanchi's preprint states that no human has reviewed its mathematics; the release's own AI audit of the part used here is ..." | no (fix recommended) |
| D16 README.md:56 | "no independent human expert has examined it" | IMPRECISE | "it" is unclear (theorem, proof or audit). Approved wording. | no (cosmetic) |
| D17 README.md:56 | Author states no human reviewed the preprint; report link | CONFIRMED | bl.txt: "No human has reviewed the mathematics." Link resolves. | no |
| D18 audit/README.md:10 (context, applies to new archived report) | Paths and folder names removed, "otherwise they are as returned" | IMPRECISE (minor) | Check 7 records the report citing scratch/check_*.py and a different exposure sentence; both now differ. These are path/folder substitutions plus a light reword. | no |
| D19 VERIFICATION.md:11 | main.pdf SHA-256 | CONFIRMED | shasum matches; PDF contains the two new sentences. | no |
| D20 privacy, all changed/new files | No absolute path, user name, workspace folder name, grade | CONFIRMED | grep of files and main.pdf. Only hit: the literal string "/Users" in claims-check-7.md C19, describing its own grep. "the workspace" and "private workspace material" are generic. | no |

## Claims check 7 must-fix items
- C1 (folder name in report): resolved. Report line 197 reads "Nothing else in the workspace was read."
- C2 (audit/README "treat ... as unreviewed"): resolved; the replacement sentence has the grammar defect in D15.
- C3 (sentence count): resolved in ADMISSION.md:10 and approved-prose:79.

## Coverage
Read: full diff (except binary/manifest hunks), report, claims-check-7, final blocks of claims-check-1..6, both new scripts (read and run), Blanchi mentions in paper/, geometry.tex proof at 138-139, Blanchi Thm 1.1, Prop 2.1/3.1 headings and Thm 7.1 with proof. Relative links in README, ADMISSION, VERIFICATION, audit/README, approved-prose all resolve. MANIFEST.sha256 verifies with no failures; only ignored build/ files are unlisted. private/ not read. No web access.
Not checked: the mathematics of the audit.
If this report is archived, ADMISSION.md:45 ("Seven ... 3") and audit/README.md:7 need updating.

MUST-FIX: 0; COSMETIC: 6 (D6, D9, D14, D15, D16, D18); VERDICT: CLEAN
