# Release record

**Current verdict: ADMITTED for version 1.1.0.** Version 1.1.0 was admitted 23 December 2026 (Chicago). Version 1.0.0 was admitted 23 December 2026 (Chicago). Jeffery Kline. Admission is a release decision, not peer review or a certificate of correctness. Independent human expert review remains outstanding.

## Version 1.1.0

23 December 2026. Version 1.1.0 adds a Lean 4 formalization with Mathlib in `lean/`. No theorem, proof or other mathematical statement of the paper changed. On 23 December 2026 the author approved the README table of formalized results and its bullets, the "Formal verification" bullet of *What is new*, and the paper's *Formal verification* section, as drafted ("approved"), and asked that the abstract say that Lean work supports the paper. After a cold check of every sentence that mentions Lean, the author approved its corrections ("approved"), among them the abstract's final last sentence and a credit to an earlier Lean formalization in Google DeepMind's `formal-papers` repository. The author also approved merging the formalization into the default branch ("merge it in, start v1.1.0").

| Gate | Result | Evidence |
| --- | --- | --- |
| P1 · Prior work and attribution | PARTIAL, as for version 1.0.0 (searches not performed are listed in the log). The rescan of 23 December 2026 found nothing bearing on the theorems, and an earlier Lean formalization of the nuclear-norm subdifferential and of Lemma 5.3, now credited | [Rescan report](audit/reports/p1-rescan-v1.1.0-2026-12-23.md) |
| A1 · Claims and verification | PASS: the cold check of every sentence that mentions Lean was clean in its second and third rounds ([report](audit/lean-prose-check.md)) | Statement-fidelity audits of the Lean statements passed with no must-fix item: [scalar statements](audit/lean-fidelity-A.md), [matrix and certificate statements](audit/lean-fidelity-B.md). |
| R1 · Reproduction and archive | PASS | `make lean` and the pinned axiom report `evidence/lean-axioms.txt`; GitHub Actions run 51501908166 on the tagged commit built the formalization with no `sorry` and no warning and printed the same 37 axiom lines. `make paper` builds byte-identical PDFs twice, also from a clean `git archive` extraction and from the Zenodo archive. Tag, archive and DOI: see Publication below. [Verification](VERIFICATION.md) |

**Publication of version 1.1.0.**
- GitHub published v1.1.0 on 23 December 2026. The annotated tag `v1.1.0` (tag object 5271023, tagger the author's GitHub noreply identity) points to commit 13974cd053872c971ce525d3d8ced93e6a6d2276. [Release](https://github.com/jeff-kline/matrix-completion-phase-transition/releases/tag/v1.1.0)
- Zenodo record 25587756: version DOI [10.5281/zenodo.25587756](https://doi.org/10.5281/zenodo.25587756), all versions [10.5281/zenodo.25585289](https://doi.org/10.5281/zenodo.25585289). Title, creator, version v1.1.0, license GPL-3.0 and resource type match; the DOI resolves. Zenodo dates the record 24 December 2026, in UTC.
- The Zenodo file `jeff-kline/matrix-completion-phase-transition-v1.1.0.zip` (763384 bytes, MD5 20dbf51ba251c8cbd0b95952608d8168, SHA-256 e0edb5e0a869cf3c2009aabcdcdac7319ac26b7ccf6d62bd0025c65de2a1c423) is byte-identical to the GitHub `zipball/v1.1.0` downloaded twice and pinned before the release. As a secondary check, `git archive v1.1.0` (zip, 760672 bytes) gave identical bytes twice; it is not expected to equal the provider zipball.
- `make paper` on the extracted Zenodo archive reproduces the tagged PDF (SHA-256 9d089eae24fe75bf9e2c460193e142c7058a4715e9f3cf88c2a3e3eb86869df0), and every hash in its `MANIFEST.sha256` verifies.
- Site entry: [jeff-kline.github.io](https://jeff-kline.github.io/#project-matrix-completion-phase-transition), commit 19aac83, deployed and read back on 23 December 2026, with the repository link and the version 1.1.0 DOI.

Hexagon deposit: [hexagon:2612.07239v1](https://hexagonmath.org/abs/2612.07239), 24 December 2026, CC BY 4.0, subject math.PR with cross-lists math.OC and math.ST. Hexagon compiled it from the uploaded source, `main.tex` and the five files in `paper/sections/` as at commit `22b9f02`, except that two subsection titles containing `\ref` were wrapped in `\texorpdfstring` so that two pdfLaTeX passes give no rerun warning; the same change is in the living source from this commit, and the PDF built by `make paper` is unchanged. Hexagon's source download is byte-identical to the upload, and its text is identical to the living PDF apart from Hexagon's identifier stamp.

## Version 1.0.0


23 December 2026. This is the record for version 1.0.0 of *Matrix completion at the Gaussian threshold*. On 23 December 2026 the author approved, at draft level ([approved text](audit/approved-prose-2026-12-23.md)):
- the title;
- the abstract, which is also the README introduction;
- the background paragraphs and the "What is new" passage of the introduction;
- the open-question paragraph;
- revisions to the abstract, the background and "What is new" after the claims check ("proceed"); and one later word, "uniform" in two of these sentences ("yes, add uniform"); and two sentences in the paper's Scope paragraph and two in the README reporting the audit of Blanchi's Theorem 7.1 ("approved"), with three later wording changes in them and in the README's "What is new" passage ("all three approved"). After a late outside review, the author approved a revised abstract, which is also the README introduction, stating the model with independent uniformly random singular frames (supplied by the author as the reviewer's final version), and six related corrections in the README, the introduction, the Scope paragraph, Corollary 5 and its proof ("yes, apply other item"), and three follow-up edits that brought the README's "Earlier work", Section 6 and the list of contributions into line with them ("yes").

On 23 December 2026 the author approved the repository name `matrix-completion-phase-transition`, and decided against putting "Hadamard" in it, since the paper concerns matrices with uniformly random singular frames.

| Gate | Result | Evidence |
| --- | --- | --- |
| P1 · Prior work and attribution | PARTIAL (searches not performed are listed in the log; the pre-tag rescan of 23 December 2026 found nothing new) | See below. |
| A1 · Claims and verification | PASS (the sixteenth claims check, 23 December 2026, was clean) | See below. |
| R1 · Reproduction and archive | PASS | `make paper` builds byte-identical PDFs twice, also from a clean `git archive` extraction and from the Zenodo archive; `MANIFEST.sha256` lists the tracked files. Tag, archive and DOI: see Publication below. [Verification](VERIFICATION.md) |

**P1.** A logged scan on 23 December 2026 ([log](audit/P1-SEARCH-LOG.md)) covered:
- GitHub repositories and code, with passing positive controls;
- Zenodo;
- the Hexagon listings for November and December 2026, its RSS feed, and aiXiv;
- arXiv through its API, and the works citing Amelunxen, Lotz, McCoy and Tropp and Donoho, Gavish and Montanari, screened by title and abstract;
- the workspace.

It found no earlier statement of Theorems 1–3. A cold claims check on 23 December 2026 found one credit the scan had missed: Blanchi's Corollary 7.3 proves, for random row and column spaces at proportional rank, the local convergence rate of iterative hard thresholding conjectured by Vu, Chunikhina and Raich. It is local, with no uniform basin of attraction, so it does not contain Theorem 1 or 4. The paper and README now credit it. For Theorem 4 the scan found overlap only with programs of the same form (the truncated nuclear norm of Hu, Zhang, Ye, Li and He) and with a weighted nuclear norm without a linear term (Eftekhari, Yang and Wakin), neither with a recovery guarantee at the dimension count. The paper credits:
- Amelunxen, Lotz, McCoy and Tropp for the Gaussian threshold;
- Candès and Recht for exact matrix completion, and Hariri (when $\mu r\log n=o(n)$) and Yan, Cao, Tong, Zhang, Lu, Hu and Zhou (for $\mu r\le n$) for the optimal sample order $\mu rn\log n$;
- Donoho, Gavish and Montanari, and Tanner and Wei, for the Gaussian phase transition and the simulations of entry sampling;
- Oymak and Tropp for universality with independent entries, and Capponi and Stojnic for the missing-block transition;
- Hu, Zhang, Ye, Li and He, and Wang and Su, for programs of the form of Theorem 4, and Eftekhari, Yang and Wakin for the weighted nuclear norm with prior subspace information;
- Kline (doi:10.5281/zenodo.25533985) for the reused-mask comparison and the reserve repair, and Chen, Zhang, Ji, Dong and Liu for the batches behind that repair;
- Hariri for concurrent one-mask certificate work;
- Vu, Chunikhina and Raich for the conjectured local rate of iterative hard thresholding, and Blanchi for its proof for random row and column spaces (Corollary 7.3) and for the spectral-edge theorem.

**A1.** The reviews below were all made by process-separated AI agents, and each report is in `audit/`; [audit/README.md](audit/README.md) lists them. Earlier reviews of the working notes, made while the notes were being drafted (ten examination reports and a summary file), are not archived, because they contain private workspace material. Nothing in this record relies on them. For orientation only: the ten reports were made with Codex, as one initial attack and one proof audit for each of five working notes, on earlier versions of the notes behind Section 2 (the path comparison), Section 4 (the repair by thinning), Sections 3 and 5 (the threshold) and Section 6 (half rank, and every $a\ge1/2$). Each proof audit verified its implication under the inputs it was given. Two initial attacks found a statement unresolved as first phrased, and the notes were narrowed in response, to a fixed mask projection and to spectra fixed in advance. They play no part in the admission decision.
- An examination of the working notes in `audit/inputs/`: an initial attack (`audit/exams/EXTERNAL_INITIAL.md`) and a proof audit (`audit/exams/EXTERNAL_AUDIT.md`). The initial attack is not a blind probe; its exposure line says its examiner had already read most of the notes, the summary file and the verdict lines of the ten earlier reports. Neither found a defect. The proof audit filled one gap in the counting rules and did not re-derive rules 1–2 of the index rules or the classification of returning paths, and checked the coupling of Lemma 2.9 only in outline; later audits checked these.
- A re-derivation of rule 1 of Lemma 2.2 and of the return classification of Lemma 2.7 (`audit/reports/rule1-return-audit.md`): both verified, with a brute-force check of rule 1 over all cycle structures with at most six edges; the enumeration script is not archived.
- A citation check of Bandeira, Boedihardjo and van Handel, Chandrasekaran, Recht, Parrilo and Willsky, and Meckes against the sources (`audit/reports/citation-check.md`). The coordinating agent checked the other bibliographic records against Crossref and arXiv.
- A proof audit of Sections 2 and 4 (`audit/reports/proof-audit-sections-2-4.md`): verified, with three wording errata, all applied.
- A proof audit of Section 6, Lemma 3.4 and the constants taken from Meckes (`audit/reports/section-6-audit.md`): verified, with seven errata, all applied. The justification that $D>0$ and $\rho<1$ in Lemma 6.2 was replaced by an exact polynomial identity.
- A check of the passages edited after those two audits (`audit/reports/post-audit-math-check.md`): no must-fix item. Two of its optional suggestions were applied afterwards.
- An audit of the part of Blanchi's Theorem 7.1 used here (two factors, the lower edge and the zero multiplicity, erased fraction below $(1-a)^2$), through Blanchi's Theorem 1.1, Propositions 2.1 and 3.1 and Section 4 (`audit/reports/blanchi-theorem-7-1-audit.md`, with its symbolic checks in `audit/reports/checks/blanchi/`): verified, with no correctness defect and three presentation notes. Three sub-steps were accepted in outline. The auditor knew how the result is used here, so the audit was not blind.
- A focused audit of Lemma 2.6 (`audit/reports/lemma-2-6-audit.md`, with its exact checks in `audit/reports/checks/lemma26/`): verified as stated and as used, assuming Lemma 2.2 and Remark 2.3, with four presentation notes; two were applied ("basis string" and the reason the strings coincide).
- An examination of the success side of Theorem 1 (its first item), the upper bound of Theorem 2 and Theorem 3 (`audit/reports/theorem-1-success-exam.md`, with its quadrature check in `audit/reports/checks/thm1/`): it first tried to break the statements, reading no proofs of Sections 3 and 5, and then re-derived Lemmas 3.1 to 3.9, Lemmas 5.1, 5.3 and 5.5 to 5.7 and the three proofs, and found them verified, conditional on Sections 2 and 4 and Blanchi's Theorem 7.1. It found no correctness error. Its notes on the proof of Lemma 5.5 (the operator-norm bound of the witness, and the use of Section 4 outside its stated setting) and the one-label coupling it wrote out for Lemma 3.9 were applied with the author's approval. It was not blind: its brief named the steps to attack and said the result was thought surprisingly strong.
- A focused check of every use of rule 2 of Lemma 2.2 (`audit/reports/lemma-2-2-rule-2-check.md`, with its exact check in `audit/reports/checks/rule2/`): the rule's wording was ambiguous for longer segments (for the paper's centered edges, from four edges on), but its proof gives the correct reading and no result depends on the other one. The rule now states the reading, and a sentence in Lemma 2.7 gives the limiting expectations as $c$ and $c^2$.
- Sixteen claims checks of the README, abstract, introduction and records (`audit/reports/claims-check-1.md` to `claims-check-16.md`), with 13, 4, 4, 2, 1, 0, 3, 0, 1, 2, 2, 0, 3, 1, 0 and 0 must-fix items; the seventh and eighth checked the sentences reporting the Blanchi audit and the records around them, the ninth the candidate wording, the tenth the revised abstract and the corrections on the model, the eleventh everything since the eighth, including the wording fixes in Section 2, the twelfth the fixes made after the eleventh, the thirteenth the changes after the Theorem 1 examination, the fourteenth the fixes made after the thirteenth, the fifteenth the fixes made after the fourteenth, and the sixteenth the last changes before the candidate commit. Every item was fixed except item M11 of the first check, on the Role of AI paragraph, which is the author's standard text and was kept. The must-fix items of the second, third, fifth, seventh and ninth checks were all in the records; two of the thirteenth's were in the records and one in the proof of Lemma 5.5, and the fourteenth's was in the records.

An examination re-derived Lemmas 3.1 to 3.9, Lemmas 5.1, 5.3 and 5.5 to 5.7 and the proofs of the first item of Theorem 1 and of Theorems 2 and 3, conditional on Sections 2 and 4 and Blanchi's Theorem 7.1 (see A1). The second item of Theorem 1 follows from Theorem 2 and Lemma 5.2. The proof audit of the working notes checked `threshold.md`, the note behind Sections 3 and 5, step by step.

**Obstacle and reach.**
- **Obstacle: CITED.** Donoho, Gavish and Montanari (arXiv:1302.2331v1, p. 12): entrywise measurements "yield a phase transition at a different location", citing Tanner and Wei, whose simulations at $n=80$ show entry sampling recovering lower ranks than the Gaussian threshold predicts.
- **Reach: MISSING.** No second problem advanced by the mechanism has been checked. On 23 December 2026 the author decided to release on the paper's standalone merits ("yes, release v1.0 now; noisy completion is next"); noisy completion is stated as an open question in the paper.

**Named residual risks.**
- Tanner and Wei's simulations show a gap at $n=80$ that Theorem 1 says must close as $n$ grows. No numerical check was run (the author's decision of 23 December 2026).
- The positive statements depend on Blanchi's Theorem 7.1 (hexagon:2612.06537v1), whose author states that no human has reviewed it. A process-separated AI audit of the part used here found no error (see A1); it is not an expert review.

**Scope.** Theorems 1–4 and Corollary 5, with the supporting results of Sections 2–6.

**Repository.** The repository is jeff-kline/matrix-completion-phase-transition on GitHub, private from 23 December 2026 and public since 23 December 2026. The archive route is Zenodo's GitHub integration. The author controls visibility, push, tag, release, DOI and the site entry.

**Publication.**
- GitHub published v1.0.0 on 23 December 2026. The annotated tag `v1.0.0` (tag object defd906, tagger the author's GitHub noreply identity) points to commit 175e6b893cbf52e2e453503b41265ca61ea68cec. [Release](https://github.com/jeff-kline/matrix-completion-phase-transition/releases/tag/v1.0.0)
- Zenodo record 25585290: version DOI [10.5281/zenodo.25585290](https://doi.org/10.5281/zenodo.25585290), all versions [10.5281/zenodo.25585289](https://doi.org/10.5281/zenodo.25585289). Title, creator, version v1.0.0, license GPL-3.0 and resource type match; the DOI resolves. Zenodo dates the record 24 December 2026, in UTC.
- The Zenodo file `jeff-kline/matrix-completion-phase-transition-v1.0.0.zip` (684239 bytes, MD5 daa32fedf9db845baf05e0988005165e, SHA-256 a21c5c8b67979a3f3a974c100b26d55c424050fe710db7c8c63deb961bda3428) is byte-identical to the GitHub `zipball/v1.0.0` downloaded twice and pinned before the release. As a secondary check, `git archive v1.0.0` (zip, 676045 bytes) gave identical bytes twice; it is not expected to equal the provider zipball.
- `make paper` on the extracted Zenodo archive reproduces the tagged PDF (SHA-256 df56837c625a68e9ef1e56d31b37bccbff28ab16e0036aa51b12ac50345b92e3), and every hash in its `MANIFEST.sha256` verifies.
- Site entry: [jeff-kline.github.io](https://jeff-kline.github.io/#project-matrix-completion-phase-transition), commit 727cd76, deployed and read back on 23 December 2026, with the repository link and the version DOI.

Admission is a release decision. It is not peer review and not a certificate of correctness.
