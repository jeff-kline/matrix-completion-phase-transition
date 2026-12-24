# Claims-consistency audit: Matrix completion at the Gaussian threshold (draft 1.0.0), 23 Dec 2026

Paths are relative to .
Several items change owner-approved prose (abstract, background, "What is new"); those must be shown to the author again.

## Must-fix

| ID | surface:location | claim | outcome | evidence | must-fix? |
|---|---|---|---|---|---|
| M1 | README intro, main.tex abstract, approved prose | "A degree-five polynomial estimate ... supplies a linear term" | WRONG | dimension.tex: "Each step is a fixed degree-five matrix polynomial" and A is "one of the A_i ... at a fixed index"; Thm 4: "a fixed number of degree-five matrix polynomial steps". A is a composition of i quintics (degree up to 5^i), not degree five. Say "a fixed number of degree-five polynomial steps". | yes |
| M2 | paper "Introduction: background" and "What is new"; README "What is new" | "entry sampling had guarantees only at rank o(n)" / "recovery from random entries had guarantees only at rank o(n)" | WRONG as written; credit missing | Blanchi (the paper's own dependency), Section 7 / Cor. 7.3: for 0<p<alpha^2 (p = missing density) and independent Haar spaces, the local linear factor of iterative hard thresholding tends to 1-b_-(p,alpha^2), proving Vu-Chunikhina-Raich (IEEE TSP 70, 2022) Conj. 1 in that model. That is a local convergence guarantee for random entries at proportional rank, with observed fraction above a(2-a), the same dimension count. Abstract: "the predicted local rate of iterative hard thresholding holds for independent Haar singular spaces". Neither surface nor P1 log mentions it. It is local (no basin, no initialization), so Thms 1 and 4 are not contradicted. Restrict to nuclear-norm / global guarantees and credit Vu et al. and Blanchi Cor. 7.3. Also unverified, from memory: information-theoretic completability results (Pimentel-Alarcon, Boston, Nowak) at proportional rank; check them. | yes |
| M3 | README "What is new" (Programs bullet); ADMISSION P1 credits; paper "What is new" | "Programs of the form ||Y||_* - <A,Y> appear in ... the weighted nuclear norm of Eftekhari, Yang and Wakin" | WRONG | arXiv:1612.01720v3, Program (4): minimize ||Q_U X Q_V||_* subject to R_p(X)=Y. This is a two-sided weighting, with no linear term. ADMISSION: "... and Eftekhari, Yang and Wakin for programs of the form of Theorem 4". The paper's wording places EYW under "Programs of the form ... are known"; reword as a related use of side information. | yes |
| M4 | abstract / README intro, para 2 | "we give a polynomial-time procedure ... nuclear-norm minimization with that term has X as its unique solution"; also para 1 last sentence "a single completion is strictly smaller than X" | OVERCLAIM (probability dropped) | Thm 4: "with probability tending to one the procedure computes ... a matrix A such that X is the unique minimizer". Thm 3: "With probability tending to one there is Y". Neither sentence carries it. | yes |
| M5 | README "What is new", Thm 4 bullet | "computes a matrix A from the sample such that X is the unique minimizer"; "no procedure recovers X for every spectrum in a fixed interval" | OVERCLAIM | Thm 4: "with probability tending to one"; converse: "no measurable procedure recovers X exactly with probability tending to one for every spectrum in a fixed interval of positive width". | yes |
| M6 | README "What is new", Thm 4 bullet | "Between a(2-a) and b_1(a) this succeeds where every orthogonally invariant norm fails." | OVERCLAIM (hypothesis dropped) | The bullet allows any spectrum in the interval, including the flat one (multiplicity k ~ an). Thm 3 needs "largest multiplicity ... o(n)"; Cor. 5 is for "simple spectra". | yes |
| M7 | paper "What is new", Thm 3 bullet | "below the threshold, one completion beats X in every orthogonally invariant norm at once." | OVERCLAIM (hypothesis dropped) | Thm 3 requires "largest multiplicity among sigma_1..sigma_k is o(n)" and w.h.p. | yes |
| M8 | paper "What is new", Thm 4 / Cor. 5 bullet | "recovers X down to the dimension count, where every orthogonally invariant norm fails" | OVERCLAIM | Missing: 1/2<=a<1; known common scale; spectrum in [1-d,1+d]; norm failure only for b<b_1(a) and o(n) multiplicity (Cor. 5: simple spectra). | yes |
| M9 | abstract / README intro | "limit of the smallest operator norm of a dual certificate at every sampling fraction" | OVERCLAIM vs theorem | Thm 2 covers a(2-a)<b<1 and b<a(2-a) only. geometry.tex proof: "This covers ... also b=a(2-a)". State b<=a(2-a) in Thm 2 (and in README Thm 2 bullet). | yes |
| M10 | README "Paper" list; paper Organization | "Section 5 proves Theorems 1-3" | WRONG | Theorem 2 is proved in Section 3.5 ("Proof of Theorem 2"). threshold.tex: "This section proves Theorems 1 and 3". | yes |
| M11 | paper "Role of AI" | "AI assisted ... the computer verification"; "reviews checked the proofs and certificates"; "The release repository records the sources, the reviews and their dispositions" | WRONG / stale | VERIFICATION: "no numerical component"; the paper has no certificates; banner says "Proofs under examination", README "are checking"; audit/ holds no review report. | yes (at latest by freeze) |
| M12 | README after table; VERIFICATION line 1-3 | "the paper reports none" / "reports no computation" | WRONG | main.tex: "Numerically b_1(1/2)=0.9054... and b_1(1/4)=0.6552..."; abstract "about 90.5%". Say no theorem depends on a computation; the decimals are illustrative. | yes |
| M13 | VERIFICATION, the "Manifest" link to MANIFEST.sha256 | "The release manifest gives SHA-256 digests of the tracked files" | GAP (broken link) | MANIFEST.sha256 does not exist. | yes (at freeze) |

## Should-fix (not counted)

| ID | surface:location | claim | outcome | evidence |
|---|---|---|---|---|
| S1 | abstract; README What is new | "polynomial-time procedure" | IMPRECISE | Thm 4 gives accuracy eps in real arithmetic with O(n log(n/eps)) SVDs; dimension.tex: "not a finite-precision bit guarantee". |
| S2 | ADMISSION P1 | Hariri and Yan et al. "for the optimal sample order at rank o(n)" | IMPRECISE | Paper: Hariri when mu r log n = o(n); Yan et al. "for all mu r <= n". |
| S3 | README Earlier work | Hariri and Yan et al. reach mu r n log n | IMPRECISE | Drops Hariri's condition mu r log n = o(n), which the paper states. |
| S4 | README vs ADMISSION/paper | Wang and Su credit | IMPRECISE | ADMISSION and paper cite Wang-Su (eq. 6) for the linear-term form; README omits it. |
| S5 | paper "What is new"; README What is new | "the family b_c for other c is new here"; "The new steps are the index rules ... and the operator-norm thinning" | GAP | P1 log records no search for the b_c family or for these techniques; the closing caveat in the paper covers only "Theorems 1-4". Scope to the searched corpus. |
| S6 | paper "What is new", Thm 2 bullet | "Its value at c=1 is the statistical dimension" | IMPRECISE | "Its" reads as the certificate limit; it means b_c(a) (per entry, in the limit). |
| S7 | README Earlier work | "The full credit, with page and theorem numbers, is in Section 1" | IMPRECISE | Several credits in Section 1 carry no numbers; Gordon, Meckes, BBvH, Collins-Sniady credits are in later sections. |
| S8 | ADMISSION "the workspace"; audit/P1-SEARCH-LOG.md Workspace row | private-workspace reference in tracked file | privacy, minor | "Workspace | ... earlier reviews and releases | ... earlier notes concern completion of orthogonal and Hadamard matrices". No absolute path or email found. |
| S9 | audit/approved-prose; ADMISSION; P1 log | process history | IMPRECISE | Chat quotes ("good. use matrix-completion-phase-transition"), "coordinating agent", "delegated agent", pending internal "Reach: MISSING" decision. None in README or paper. Owner decision. |
| S10 | ADMISSION approvals list | lists background and What is new | IMPRECISE | approved-prose also records the Open question paragraph as approved. |
| S11 | abstract / README intro | "Convex programs can still recover such matrices from fewer entries" | IMPRECISE | "such matrices" had arbitrary singular values; the result needs a known scale and a narrow interval (stated in the next sentence). |
| S12 | paper date line / header | "Working draft, not for circulation. Proofs under examination." / "Draft" | stale at release | Remove at freeze. |

## Confirmed

| ID | item | outcome |
|---|---|---|
| C1 | README intro = paper abstract | CONFIRMED. Only difference in a paragraph diff: "$90.5\%$" (TeX) vs "90.5%". |
| C2 | approved-prose TeX blocks occur verbatim in main.tex | CONFIRMED |
| C3 | README Thm 1 and Thm 3 bullets; Thm 2 bullet (apart from M9) | CONFIRMED |
| C4 | Dependency table: success side of Thm 1 (Lemmas 3.9, 3.7), Thm 2 upper bound only, Thm 1 failure and Thm 3 unconditional, Thm 4 and Cor. 5 conditional (Lemma 6.8), converse (Lemma 6.12) unconditional | CONFIRMED, every row. (Cor. 5's competitor half is itself unconditional.) |
| C5 | Blanchi is Theorem 7.1; "author states no human has reviewed it" | CONFIRMED against hexagon:2612.06537v1 |
| C6 | b_1(1/2)=0.905417, b_1(1/4)=0.655245 (recomputed by quadrature); so 65.5% observed matches rank n/4; dimension fractions 3/4, 7/16; n=80 and date consistent; no page counts cited (PDF has 32) | CONFIRMED |
| C7 | Printed numbers: Theorems 1-4, Cor. 5, Sections 1-6, 2.2; ADMISSION Lemma 2.2 (rule 1), Lemma 2.6, Section 2 | CONFIRMED (except M10) |
| C8 | Kline citations: Sections 3-4, 6, 7 title, 9, 12; DOI 10.5281/zenodo.25533985; Chen et al. as batch source | CONFIRMED against the local predecessor release |
| C9 | No "first" claims; README novelty is bounded by "the sources we searched" | CONFIRMED (see M2, S5) |
| C10 | No process-history phrasing in README or paper body | CONFIRMED (Role of AI handled in M11) |
| C11 | Repository has no commits; Makefile has three passes and a fixed timestamp | CONFIRMED |

## Coverage
Checked: README, ADMISSION, VERIFICATION, CORRECTIONS, CITATION.cff, both audit files, main.tex, the printed PDF text, geometry/threshold/repair/dimension.tex (dimension.tex first ~25 lines only by preview), paths.tex in part; EYW Program (4) and Blanchi abstract/Section 7 (public fetches, no personal data sent); predecessor release headings.
Not checked: proof correctness; "two builds give identical bytes"; the Tanner-Wei figure reading; the DGM p.12 quotation; author lists/DOIs/arXiv numbers against external records (only cross-surface consistency, which showed no conflict); the reviews ADMISSION A1 says took place; anything under .
Writes: this report, plus helper files (text extractions, one quadrature script) in the same  directory; the fetch tool saved two PDFs in the session tool-results directory. Nothing in the repository was changed.

VERDICT: NOT CLEAN, 13 must-fix items (M1-M13).
