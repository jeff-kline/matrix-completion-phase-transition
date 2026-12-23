**Citation check: all cited theorem numbers match the arXiv versions (BBvH, CRPW) and the Meckes author PDF, and the bibliographic data are right.** I could not check numbering in the published journal versions (Springer returned paywalled HTML). No files in the project were edited.

| key | verified bibliographic data | numbers as cited | correct? | correction |
|---|---|---|---|---|
| BBvH | A. S. Bandeira, M. T. Boedihardjo, R. van Handel, "Matrix concentration inequalities and free probability", Invent. Math. 234 (2023) no. 1, 419–487, DOI 10.1007/s00222-023-01204-6, arXiv:2108.06312 (v2, 1 Mar 2023). Checked on arXiv abs page and Crossref. | Cor. 2.2, Lemma 2.5 | **Yes (arXiv v2).** Published numbering NOT VERIFIED (paywall). | None. The audit TODO for volume and pages is satisfied. |
| CRPW | V. Chandrasekaran, B. Recht, P. A. Parrilo, A. S. Willsky, "The convex geometry of linear inverse problems", Found. Comput. Math. 12 (2012) no. 6, 805–849, DOI 10.1007/s10208-012-9135-7, arXiv:1012.0621 (v3). Checked on arXiv and Crossref. | Thm 3.2 (`geometry.tex:77`), arXiv p. 11 | **Yes (arXiv).** Published numbering NOT VERIFIED (paywall). | None |
| Meckes | Elizabeth S. Meckes, *The Random Matrix Theory of the Classical Compact Groups*, Cambridge Tracts in Mathematics 218, CUP, 2019, DOI 10.1017/9781108303453, ISBN 978-1-108-41952-9. Title, author, year and DOI from Crossref. Series number 218 only from a web search summary of the Cambridge pages. | Thm 5.17 (`repair.tex:39`); bibitem comment says 5.16–5.17 | **Yes (author PDF).** Printed-book numbering not separately checked. | No numbering change. Poincaré needs its own justification (below). |

**Statements (first sentence, with page)**
- **BBvH Cor. 2.2, p. 10:** "For the model (2.1) with A0,…,An ∈ M_d(C), we have P[‖X‖ > ‖X_free‖ + C ṽ(X)(log d)^{3/4} + C σ_*(X)t] ≤ e^{−t²} for all t ≥ 0, where C is a universal constant."
  - It continues: "Moreover, E‖X‖ ≤ ‖X_free‖ + C ṽ(X)(log d)^{3/4}."
  - Here ṽ² = vσ, σ² = ‖ΣA_i*A_i‖ ∨ ‖ΣA_iA_i*‖, and v² = ‖Cov(X)‖. This matches the manuscript's (σv)^{1/2} log^{3/4} n. The model assumes d ≥ 2 and square d×d coefficients.
- **BBvH Lemma 2.5 (Pisier), p. 11:** "For the model (2.1) with A0,…,An ∈ M_d(C), we have ‖A0‖ ∨ σ(X) ≤ ‖X_free‖ ≤ ‖A0‖ + ‖ΣA_i*A_i‖^{1/2} + ‖ΣA_iA_i*‖^{1/2}."
  - This gives the manuscript's leading term 2η/√(p0 g) when A0 = 0.
- **CRPW Thm 3.2 (Cor. 1.2 of Gordon), p. 11:** "Let Ω be a closed subset of S^{p−1}."
  - It continues: Φ: R^p → R^n has i.i.d. zero-mean, variance-one Gaussian entries, and E[min_{z∈Ω}‖Φz‖₂] ≥ λ_n − w(Ω).
  - It is an expectation bound, so the added "Gaussian Lipschitz concentration" in `geometry.tex` is needed, and is there.
- **Meckes Thm 5.17, p. 159:** "Given n1,…,nk ∈ N, let X = G_{n1} × ⋯ × G_{nk}, where for each of the n_i, G_{ni} is one of SO(n_i), SO⁻(n_i), SU(n_i), U(n_i), or Sp(2n_i)."
  - The conclusion is a one-sided bound P[F ≥ EF + t] ≤ e^{−(n−2)t²/24L²} for F L-Lipschitz in the Hilbert–Schmidt ℓ²-sum metric, with n = min n_i.

**SO(n) inequalities in Meckes (PDF page numbers equal printed page numbers)**
- **(a) Log-Sobolev:** Theorem 5.16, starting p. 158 with the constants table on p. 159. SO(n) and SO⁻(n) have constant **4/(n−2)** in the Hilbert–Schmidt metric.
  - The convention is Ent(f²) ≤ 2C E|∇f|² (definition, p. 141).
  - It follows from Prop. 5.13 (Ricci curvature (n−2)/4, p. 153) and Thm 5.12 (Bakry–Émery, p. 153).
- **(b) Lipschitz concentration:** Theorem 5.17, p. 159. The general tools are Thm 5.5 (Herbst, p. 141: 2e^{−r²/2C}) and Thm 5.9 (products, p. 146).
- **Poincaré:** I found no Poincaré or spectral-gap inequality for these groups in a text search of the book. The only "Poincaré" hits are the "Poincaré limit" and journal names.
  - It follows from Thm 5.16 by the standard LSI ⇒ Poincaré linearisation: Var f ≤ (4/(n−2)) E|∇f|² on each component. The intrinsic gradient is at most the ambient gradient. This step is my inference, not a statement in the book.
  - The `EXAMINER-NOTE` after the variance lemma in `repair.tex` can be answered by citing "Theorem 5.16 and the standard implication". Do not cite 5.17 for it.
  - On the full group O(n), which is disconnected, this holds only if the function has the same mean on both components. That is the manuscript's unused-row argument, which I did not check.

Files are in ``. Downloaded PDFs are in `(scratch file)`.

Sources: [arXiv 2108.06312](https://arxiv.org/abs/2108.06312), [arXiv 1012.0621](https://arxiv.org/abs/1012.0621), [Meckes author PDF](https://case.edu/artsci/math/mwmeckes/elizabeth/Haar_book.pdf), [Crossref BBvH](https://api.crossref.org/works/10.1007/s00222-023-01204-6), [Crossref CRPW](https://api.crossref.org/works/10.1007/s10208-012-9135-7), [Crossref Meckes](https://api.crossref.org/works/10.1017/9781108303453), [Cambridge frontmatter](https://assets.cambridge.org/97811084/19529/frontmatter/9781108419529_frontmatter.pdf)
