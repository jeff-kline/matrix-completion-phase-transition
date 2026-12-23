# Audit records

- `P1-SEARCH-LOG.md`: the prior-work searches with dates; the coordinating agent's queries are listed, and the delegated arXiv queries are summarized.
- `approved-prose-2026-12-23.md`: the reader-facing text the author approved, with the approvals quoted.
- `inputs/`: the working notes given to the examination in `exams/`, unchanged, with `SHA256SUMS`. The paper's Sections 2–6 were written from them.
- `exams/`: the initial attack (`EXTERNAL_INITIAL.md`) and the proof audit (`EXTERNAL_AUDIT.md`) of those notes. The initial attack was written before the proof audit, but it is not a blind probe: its examiner had already read most of the notes, a summary file and the verdict lines of ten earlier reviews of the notes, as its exposure line says. Those earlier reviews and the summary file are not archived, because they contain private workspace material, and nothing in the release record relies on them. Both cite `HANDOFF.md`, the examination brief, which is not included because it contains local file paths. Its item (i) is the threshold of Theorem 1 with the all-norms statement of Theorem 3, its item (ii) is Theorem 4, and its item (iii) concerns the scope note `inputs/scope.md`.
- `reports/`: the later reviews. `rule1-return-audit.md` re-derives rule 1 of Lemma 2.2 and the return classification of Lemma 2.7; `citation-check.md` checks three sources against the paper; `proof-audit-sections-2-4.md` and `section-6-audit.md` audit the assembled paper; `post-audit-math-check.md` checks the passages edited after them; `claims-check-1.md` to `claims-check-6.md` check the README, abstract, introduction and records.
- `reports/checks/`: two exact symbolic checks. `rho2.py` checks the identity $aD-mvC^2=avQ$ and the formula for $1-\rho$ in Lemma 6.2. `half2.py` checks the formula for $1-\rho$ in Remark 6.6 and that its numerator quartic has no real root. Other scripts named in the reports are not included.

All reviewers were process-separated AI agents, not independent human experts. Local file paths and private folder names have been removed from the reports; otherwise they are as returned. Line numbers and section numbers in the reports refer to the text they examined, which has since been revised.

Note on `exams/EXTERNAL_AUDIT.md`: it says Blanchi's Theorem 1.1 was cleared by a separate audit. No record of that audit is in this repository, and the README and the release record treat Blanchi's preprint as unreviewed.

Correction to `exams/EXTERNAL_AUDIT.md`: it states that the hypergeometric and Bernoulli weights differ by $O(1/N^2)$. For a fixed number of cells among $N=n^2$ the difference is $O(1/N)$. Only $o(1)$ is used, so no conclusion changes.
