# Approved prose, 23 December 2026

Draft-level approvals by the author. Final approval comes at the release prose checkpoint; any change is shown again.


The blocks below are the text as first approved. Where the section "Revisions after the claims check" at the end changes a sentence, the paper carries the revised sentence.

## Repository name

`matrix-completion-phase-transition`, approved 23 December 2026 ("good. use matrix-completion-phase-transition").

## Title

Matrix completion at the Gaussian threshold

Approved 23 December 2026 ("yes, at least for a draft").

## Abstract (TeX source, as in paper/main.tex)

Approved 23 December 2026 ("yes, at least for a draft"). The README introduction is this abstract with TeX spellings converted.

```latex
Let $X$ be an $n\times n$ real matrix of rank $k$, with $k/n\to a\in(0,1)$, whose column and row spaces are independent and uniformly random and whose nonzero singular values are arbitrary. Observe a uniformly random fraction $b$ of its entries. We prove that nuclear-norm minimization recovers $X$ with probability tending to one when $b$ exceeds the Gaussian phase-transition threshold $b_1(a)$ of Amelunxen, Lotz, McCoy and Tropp, and fails when $b$ is below it. At half rank the threshold is about $90.5\%$ of the entries. We also determine the limit of the smallest operator norm of a dual certificate at every sampling fraction. Below the threshold, if no positive singular value has multiplicity comparable to $n$, a single completion is strictly smaller than $X$ in every orthogonally invariant norm at once.

Convex programs can still recover such matrices from fewer entries. For $1/2\le a<1$ and every $b>a(2-a)$, the dimension count, we give a polynomial-time procedure for singular values in a fixed interval around a known common scale. A degree-five polynomial estimate computed from part of the sample supplies a linear term, and nuclear-norm minimization with that term has $X$ as its unique solution.

The proofs compare a fixed number of reuses of one sampling mask with a uniformly random projection, extending Kline's comparison for Hadamard and cosine sampling, and convert approximate dual feasibility into an exact certificate by thinning.
```

## Introduction: background (three paragraphs before "Model")

Approved 23 December 2026 ("approved").

```latex
Candès and Recht~\cite{CR} showed that a low-rank matrix whose singular vectors are spread out can be recovered exactly from a random subset of its entries by minimizing the nuclear norm. For $n\times n$ matrices of rank $r$ and coherence $\mu$, the number of entries needed has since been brought down to the optimal order $\mu rn\log n$, by Hariri~\cite{Hariri} when $\mu r\log n=o(n)$ and by Yan, Cao, Tong, Zhang, Lu, Hu and Zhou~\cite{YCT} for all $\mu r\le n$. When the rank is proportional to $n$ these counts exceed $n^2$, and the guarantees say nothing.

For Gaussian measurements the proportional regime is understood exactly. Amelunxen, Lotz, McCoy and Tropp~\cite{ALMT} located the phase transition of nuclear-norm recovery at the statistical dimension of its descent cone, and Donoho, Gavish and Montanari~\cite{DGM} matched it to the minimax risk of matrix denoising. Universality theorems, such as that of Oymak and Tropp~\cite{OT}, carry the Gaussian threshold over to measurement matrices with independent entries; observing entries is not a measurement of that kind. Capponi and Stojnic~\cite{CS} computed exact phase transitions of nuclear-norm minimization when a block of entries is missing, a deterministic pattern rather than a random one.

Whether random entries have the Gaussian threshold has been unclear. Donoho, Gavish and Montanari wrote that entrywise measurements ``yield a phase transition at a different location''~\cite[p.~12]{DGMarx}, citing the simulations of Tanner and Wei~\cite{TW}. In those simulations, at $n=80$, nuclear-norm minimization from Gaussian measurements followed the predicted curve, while from random entries it recovered lower ranks. For square matrices with $65.5\%$ of the entries observed, it recovered rank about $0.20n$, where the Gaussian threshold gives $n/4$ (our reading of~\cite[Figures~3.3 and~3.4]{TW}). Their test matrices have uniformly random row and column spaces. Theorem~\ref{thm:threshold} below says that for such matrices the limiting threshold for random entries is the Gaussian one, so the gap they observed must close as $n$ grows. We have not run simulations to check this.
```

## Introduction: What is new

Approved 23 December 2026 ("approved").

```latex
Before this work the sharp threshold of nuclear-norm recovery at proportional rank was known for Gaussian measurements~\cite{ALMT}, and entry sampling had guarantees only at rank $o(n)$. The new results are these.
\begin{itemize}
\item Theorem~\ref{thm:threshold}, the principal result: for random row and column spaces, random entries have the Gaussian threshold $b_1(a)$.
\item Theorem~\ref{thm:certificate}: the limit of the smallest dual certificate on both sides of the threshold. Its value at $c=1$ is the statistical dimension of~\cite{ALMT}; the family $b_c$ for other $c$ is new here.
\item Theorem~\ref{thm:allnorms}: below the threshold, one completion beats $X$ in every orthogonally invariant norm at once.
\item Theorem~\ref{thm:dimension} and Corollary~\ref{cor:separation}: a convex program with a linear term computed from the sample recovers $X$ down to the dimension count, where every orthogonally invariant norm fails. Programs of the form $\|Y\|_*-\langle A,Y\rangle$ are known. The truncated nuclear norm of Hu, Zhang, Ye, Li and He~\cite{HZYLH} is minimized by alternating with linear terms $\Tr(LYR^\top)$ built from singular vectors of the current estimate~\cite[eq.~(6)]{WS}, and Eftekhari, Yang and Wakin~\cite{EYW} weight the nuclear norm with prior information about the row and column spaces. What is new is a linear term computed from the sample with a proved recovery guarantee at the dimension count.
\end{itemize}
The method extends Kline's comparison for Hadamard and cosine sampling~\cite[Sections~3--4]{Kline}. There one deterministic orthogonal matrix acts on vectors through a row mask, and the expansion is in symmetric tensors; here two independent random frames act on matrices through an entry mask, and the expansion is in matrix-valued strings, with the index rules of Section~\ref{sec:paths-index} as the new counting step. The thinning of Section~\ref{sec:repair} follows the reserve repair of~\cite[Section~6]{Kline}, which develops the independent row batches of Chen, Zhang, Ji, Dong and Liu~\cite{CZJDL}; here the residual is a matrix, corrected in operator norm in one step. Hariri~\cite{Hariri} also works with one observation mask throughout, bounding trace moments on it to control a finite polynomial certificate, in the incoherent regime. Blanchi's spectral-edge theorem~\cite[Theorem~7.1]{Blanchi} supplies the spectral gap used in every positive statement. We have not found Theorems~\ref{thm:threshold}--\ref{thm:dimension} in the sources we searched, which are listed in the release's prior-art record; this is not a claim of priority beyond them.
```

## Introduction: Open question (after Scope)

Approved 23 December 2026 ("approved").

```latex
\sub{Open question}
With noise, does the estimation error of nuclear-norm completion from random entries at proportional rank have the same limit as with Gaussian measurements? The comparison of Section~\ref{sec:paths} should give the optimal value and the fit on the observed entries, as the corresponding comparison does for the LASSO under row sampling~\cite[Section~9]{Kline}. The estimation error needs control in the unobserved directions, like the LASSO coefficient risk left open there~\cite[Section~12]{Kline}.
```

## Revisions after the claims check

On 23 December 2026 the author approved changes A–F ("proceed"). They are in `paper/main.tex` as follows; the README introduction repeats A and B, and the README "What is new" carries D–F in plain form.

- A, abstract: "Below the threshold, if no positive singular value has multiplicity comparable to $n$, then with probability tending to one a single completion is strictly smaller than $X$ in every orthogonally invariant norm at once."
- B, abstract: "A fixed number of degree-five matrix polynomial steps, computed from part of the sample, supply a linear term, and with probability tending to one nuclear-norm minimization with that term has $X$ as its unique solution."
- C, background, end of the second paragraph: "At proportional rank, Blanchi [Corollary 7.3] proved a prediction of Vu, Chunikhina and Raich: for random row and column spaces and observed fraction above $a(2-a)$, the local convergence rate of iterative hard thresholding is the one predicted from a MANOVA spectral edge. This is a local statement, with no basin of attraction."
- D, "What is new", opening: "Before this work the sharp threshold of nuclear-norm recovery at proportional rank was known for Gaussian measurements. For random entries, nuclear-norm guarantees held only at rank $o(n)$; at proportional rank, Blanchi's local rate for iterative hard thresholding applies above $a(2-a)$, without a basin of attraction."
- E, Theorem 3 item: "below the threshold, if every singular value has multiplicity $o(n)$, then with probability tending to one a single completion beats $X$ in every orthogonally invariant norm at once."
- F, Theorem 4 item: "for $1/2\le a<1$, $b>a(2-a)$ and singular values in a fixed interval around a known common scale, a convex program with a linear term computed from the sample recovers $X$ with probability tending to one. For simple spectra and $b<b_1(a)$, every orthogonally invariant norm fails there. Programs of the form $\|Y\|_*-\langle A,Y\rangle$ are known: the truncated nuclear norm of Hu, Zhang, Ye, Li and He is minimized by alternating with linear terms $\mathrm{Tr}(LYR^\top)$ built from singular vectors of the current estimate. Eftekhari, Yang and Wakin instead weight the nuclear norm with prior information about the row and column spaces. What is new is a linear term computed from the sample with a proved recovery guarantee at the dimension count."

After the second claims check the word "uniform" was added in C and D, which now read "with no uniform basin of attraction" and "without a uniform basin of attraction", to match Blanchi's wording ("gives no uniform basin of attraction"). The author approved this change on 23 December 2026 ("yes, add uniform").

After the audit of Blanchi's Theorem 7.1 the author approved ("approved") two added passages of two sentences each, verbatim:

- Paper, Scope paragraph: "A process-separated AI audit of the part of that theorem used here, two factors with erased fraction below $(1-a)^2$, checked its proof through [Blanchi, Theorem 1.1 and Propositions 2.1 and 3.1] and found no error. Three sub-steps were checked only in outline, and the audit is not an expert review."
- README: "A process-separated AI audit of the part used here, two factors with erased fraction below $(1-a)^2$, checked its proof through Blanchi's Theorem 1.1 and Propositions 2.1 and 3.1 and found no error ([report](reports/blanchi-theorem-7-1-audit.md)). Three sub-steps were checked only in outline, and no independent human expert has examined it."

The author then approved ("all three approved") three wording changes: "his Corollary 7.3" became "Blanchi's Corollary 7.3" in the README; the README sentence now ends "and the audit is not an expert review"; and both passages now read "the part ... used here, the lower edge for two factors with erased fraction below $(1-a)^2$".

## Revised abstract and model corrections

A late outside review, given to the agent by the author, found that the abstract and the README described independent uniformly random row and column spaces, while the theorems assume independent uniformly random singular frames, and gave a counterexample to the broader wording, which the agent checked. The author supplied the reviewer's final version of the abstract, which is now the abstract and the README introduction, verbatim (the README writes the percentages without TeX). The author then approved six related changes ("yes, apply other item"):

- Theorem 1 bullet in the README and the paper's list of contributions: random singular frames instead of random row and column spaces.
- Scope paragraph: "The singular frames are random; we do not treat deterministic incoherent matrices. Random row and column spaces alone are not enough: for $a>1/2$, if the first left and right singular vectors lie along the projections of the first coordinate vector onto those spaces, then whenever entry $(1,1)$ is unobserved, lowering it decreases the nuclear norm, with directional derivative tending to $1-2a<0$."
- Theorem 2: "the normal part of a dual certificate".
- Theorem 3: "every positive singular value has multiplicity $o(n)$".
- Corollary 5, its proof, the list of contributions and the README: "distinct positive singular values" instead of "simple spectra".
- Tanner and Wei: "Their reported tests use products of independent Gaussian matrices, which, conditional on their singular values, have independent uniformly random singular frames. For this model Theorem 1 below gives the Gaussian threshold as the limiting threshold for exact recovery from random entries. It does not bound the gap at a given $n$; their study used a numerical solver and a relative-error tolerance, and we have not run simulations."

The tenth claims check found two places the corrections had not reached, and the agent brought them into line with the approved wording: the README's "Earlier work" sentence on Tanner and Wei now reads "their reported tests use products of independent Gaussian matrices, which, conditional on their singular values, have independent uniformly random singular frames. For this model Theorem 1 gives the Gaussian threshold as the limiting threshold for exact recovery from random entries; it does not bound the gap at a given $n$, and we have not run simulations."; and the two remaining "simple spectrum" phrases in Section 6 now say "distinct positive singular values". The contributions list adds "operator norm" to its Theorem 2 item.

The author approved these three edits as written ("yes").


## Presentation fixes after the Theorem 1 examination

The author approved ("approved") two replacements in the proofs: the last paragraph of the proof of Lemma 5.5 now uses the polynomial witness and cites the mask-uniform bounds of Section 4, and the coupling sentence in the proof of Lemma 3.9 is written out with one uniform label per cell.

After the thirteenth claims check the author approved ("approved, both") a corrected last paragraph of the proof of Lemma 5.5, which says that only the replacement step of the proof of Lemma 3.8 is free of the hypothesis $b_0>b_{c_0}$ and that the polynomial accuracy is chosen after $j$, and a four-sentence passage in `ADMISSION.md` on the ten unarchived Codex reports (their count, scope and outcomes), marked as for orientation only; the author had asked for count and scope, and the passage was shown verbatim before the approval.

After the fifteenth claims check the author approved ("yes.") writing $n^2-m_n$ for the symbol $m$, which that proof did not define, in the coupling sentence of the proof of Lemma 3.9.
