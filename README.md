# Matrix completion at the Gaussian threshold

Jeffery Kline

**Status: version 1.1.0 admitted 2026-12-23.** Tag [`v1.1.0`](https://github.com/jeff-kline/matrix-completion-phase-transition/releases/tag/v1.1.0), version DOI [10.5281/zenodo.25587756](https://doi.org/10.5281/zenodo.25587756), all versions [10.5281/zenodo.25585289](https://doi.org/10.5281/zenodo.25585289). The archive has been verified. Version 1.1.0 adds a Lean formalization; version 1.0.0 is tag [`v1.0.0`](https://github.com/jeff-kline/matrix-completion-phase-transition/releases/tag/v1.0.0), DOI [10.5281/zenodo.25585290](https://doi.org/10.5281/zenodo.25585290). The proofs passed process-separated AI reviews; admission is a release decision, not peer review, and independent expert review is pending. [Read the paper (PDF)](paper/main.pdf) · [Release record](ADMISSION.md)

We prove that nuclear-norm minimization from uniformly sampled entries has the same limiting recovery threshold as from Gaussian measurements. Let $X=U\Sigma V^\top$ be an $n\times n$ real matrix of rank $k$, with $k/n\to a\in(0,1)$, independent uniformly random left and right singular frames $U,V$, and arbitrary positive singular values fixed in advance. Observe a uniformly random fraction $b$ of its entries, independently of $X$. If $b$ exceeds the Gaussian threshold $b_1(a)$ of Amelunxen, Lotz, McCoy and Tropp, then with probability tending to one $X$ is the unique minimizer. If $b$ is below it, then with probability tending to one $X$ is not a minimizer. We also determine the limit of the smallest operator norm of the normal part in the dual certificate equations for every $b\in(0,1)$. Below the threshold, if every positive singular value has multiplicity $o(n)$, then with probability tending to one a single completion is strictly smaller than $X$ in every orthogonally invariant norm at once.

At half rank the threshold is about 90.5% of the entries, but for positive singular values sufficiently close to a known common scale, convex programs can recover $X$ from any fixed fraction above the dimension count, 75%. More generally, for $1/2\le a<1$ and every $b>a(2-a)$, we give a recovery procedure for positive singular values in an interval around a known common scale, of positive width depending on $a$ and $b$. A fixed number of degree-five matrix polynomial steps compute a linear term from the sample, and with probability tending to one nuclear-norm minimization with that term has $X$ as its unique solution. The procedure runs in polynomial time to any prescribed accuracy in real arithmetic.

The proofs compare a fixed number of reuses of one sampling mask with a uniformly random projection, extending Kline's comparison for Hadamard and cosine sampling, and convert approximate dual feasibility into an exact certificate by thinning. The positive results depend on Blanchi's spectral-edge theorem. Several deterministic steps of the proofs, including the certificate argument behind uniqueness, are formalized in Lean 4.

## What is new

Before this paper, the sharp threshold of nuclear-norm recovery at proportional rank was known for Gaussian measurements (Amelunxen, Lotz, McCoy and Tropp). For random entries, nuclear-norm guarantees held only at rank $o(n)$; at proportional rank, Blanchi's local rate for iterative hard thresholding (Blanchi's Corollary 7.3) applies, for random row and column spaces, to observed fractions above $a(2-a)$, without a uniform basin of attraction. Donoho, Gavish and Montanari wrote that entrywise measurements "yield a phase transition at a different location", citing simulations of Tanner and Wei.

The paper contributes the following.

- **The threshold (principal result, Theorem 1).** For an $n\times n$ matrix of rank $k$ with $k/n\to a$, independent uniformly random left and right singular frames and arbitrary positive singular values, observed on a uniformly random fraction $b\ne b_1(a)$ of its entries: nuclear-norm minimization recovers the matrix uniquely with probability tending to one when $b>b_1(a)$, and with probability tending to one the matrix is not a minimizer when $b<b_1(a)$. Here $b_1(a)$ is the Gaussian threshold.
- **The certificate norm (Theorem 2).** For $a(2-a)<b<1$ the smallest operator norm of the normal part of a dual certificate converges in probability to the unique $c$ with $b_c(a)=b$, for an explicit family $b_c$ whose value at $c=1$ is the Gaussian threshold; for $b\le a(2-a)$ it tends to infinity in probability.
- **Every invariant norm fails (Theorem 3).** Below the threshold, if every positive singular value has multiplicity $o(n)$, then with probability tending to one a single completion is strictly smaller than $X$ in every orthogonally invariant norm at once.
- **Recovery at the dimension count (Theorem 4 and Corollary 5).** For $1/2\le a<1$, $b>a(2-a)$ and singular values in a fixed interval around a known common scale, with probability tending to one a polynomial-time procedure computes a matrix $A$ from the sample such that $X$ is the unique minimizer of $\|Y\|_*-\langle A,Y\rangle$ over the matrices agreeing with $X$ on the sample. For distinct positive singular values near a common scale and $a(2-a)<b<b_1(a)$, this succeeds where every orthogonally invariant norm fails (Corollary 5). Conversely, if $b<a(2-a)$, no measurable procedure recovers $X$ exactly with probability tending to one for every spectrum in a fixed interval of positive width.

- **Formal verification.** Since version 1.1.0, Lean 4 checks Lemmas 5.3 and 6.4, Lemma 6.10 under the coupling of Section 6.5, the lower-bound half of Lemma 5.1, and the scalar steps of Lemmas 6.1, 6.2 and 6.5 with finite termination of the pilot iteration. The table under *Paper* lists what is formalized for each result.

The following are not new.

- The Gaussian threshold $b_1(a)$ is the statistical dimension of Amelunxen, Lotz, McCoy and Tropp; it is the benchmark, not a result of this paper.
- Programs of the form $\|Y\|_*-\langle A,Y\rangle$ are known: the truncated nuclear norm of Hu, Zhang, Ye, Li and He is minimized by alternating with linear terms built from singular vectors of the current estimate, as written out by Wang and Su. Eftekhari, Yang and Wakin instead weight the nuclear norm with prior information about the row and column spaces. What is new is a linear term computed from the sample with a recovery guarantee at the dimension count.
- The comparison of one reused mask with a uniformly random projection extends Kline's comparison for Hadamard and cosine sampling ([doi:10.5281/zenodo.25533985](https://doi.org/10.5281/zenodo.25533985)), and the thinning step follows its reserve repair, which develops the independent row batches of Chen, Zhang, Ji, Dong and Liu. The new steps are the index rules for two random frames and matrix-valued strings, and the operator-norm thinning of a matrix residual.
- Hariri also works with one observation mask throughout, controlling a finite polynomial certificate by trace moments, in the incoherent regime.
- Blanchi's spectral-edge theorem supplies the spectral gap used in every positive statement. At proportional rank Blanchi also proved Vu, Chunikhina and Raich's prediction of the local rate of iterative hard thresholding from random entries, for random row and column spaces and observed fractions above $a(2-a)$; that result is local, with no uniform basin of attraction.
- Lean proofs of the subdifferential of the nuclear norm in Lemma 5.1 and of Lemma 5.3 already exist in Google DeepMind's `formal-papers` repository; see the notes on the formalization under *Paper*.

These statements are bounded by the sources we searched. The [prior-work record](audit/P1-SEARCH-LOG.md) lists the searches.

## Earlier work

Candès and Recht introduced exact matrix completion by nuclear-norm minimization. For $n\times n$ matrices of rank $r$ and coherence $\mu$, Hariri, when $\mu r\log n=o(n)$, and Yan, Cao, Tong, Zhang, Lu, Hu and Zhou, for all $\mu r\le n$, brought the number of entries needed down to the optimal order $\mu rn\log n$; at proportional rank this exceeds $n^2$. For Gaussian measurements, Amelunxen, Lotz, McCoy and Tropp located the phase transition, and Donoho, Gavish and Montanari matched it to the minimax risk of matrix denoising. Universality theorems such as that of Oymak and Tropp cover measurement matrices with independent entries, which an entry mask is not. Capponi and Stojnic computed exact transitions when a block of entries is missing. At proportional rank, Blanchi proved Vu, Chunikhina and Raich's prediction of the local rate of iterative hard thresholding for random row and column spaces and observed fractions above $a(2-a)$; it is local, with no uniform basin of attraction. In Tanner and Wei's simulations at $n=80$, nuclear-norm minimization from random entries recovered lower ranks than the Gaussian threshold predicts, while their Gaussian runs matched it; their reported tests use products of independent Gaussian matrices, which, conditional on their singular values, have independent uniformly random singular frames. For this model Theorem 1 gives the Gaussian threshold as the limiting threshold for exact recovery from random entries; it does not bound the gap at a given $n$, and we have not run simulations. The full credit, with page and theorem numbers, is in Section 1 of the paper.

## Paper

[Read the paper](paper/main.pdf) or [inspect the TeX source](paper/main.tex). Build it with `make paper`.

- Section 1 states the results and credits earlier work.
- Section 2 compares fixed computations with one reused mask against a uniformly random projection.
- Section 3 computes the Gaussian geometry and the certificate norm, and proves Theorem 2.
- Section 4 turns approximate dual feasibility into exact certificates by thinning.
- Section 5 proves Theorems 1 and 3, and Section 6 proves Theorem 4 and Corollary 5.

The formalization is in [`lean/`](lean/) (Lean 4 with Mathlib). The CI build compiles every Lean file in it, contains no `sorry`, and its axiom report shows only `propext`, `Classical.choice` and `Quot.sound`.

| Result | Proof in the paper | Formalized in Lean 4 |
|---|---|---|
| Theorem 1 | yes; success above the threshold is conditional on Blanchi's Theorem 7.1 | partial: Lemma 5.3, the deterministic step of success above the threshold (see below) |
| Theorem 2 | yes; the upper bound on the certificate norm is conditional on Blanchi's Theorem 7.1, and the lower bound and the divergence for $b\le a(2-a)$ are not | no |
| Theorem 3 | yes | no |
| Theorem 4 and Corollary 5 | yes, conditional on Blanchi's Theorem 7.1; the converse below $a(2-a)$ is unconditional | partial: Lemmas 6.4 and 6.10, the scalar steps of Lemmas 6.1, 6.2 and 6.5, and finite termination of the pilot iteration (see below) |
| Lemma 5.1 | yes | partial: the lower bound $\lVert X+H\rVert_{\ast}\ge\lVert X\rVert_{\ast}+\langle S,H\rangle+\lVert BH\rVert_{\ast}$ for every $H$ (see below) |
| Lemma 5.3 | yes | yes |
| Lemmas 6.1 and 6.2 | yes | partial: their scalar identities and inequalities (see below) |
| Lemma 6.4 | yes | yes |
| Lemma 6.5 | yes | partial: its bounds on the variance recursion (see below) |
| Lemma 6.10 | yes | yes, assuming the erased cells lie among the retained pilot erasures, as the coupling of Section 6.5 arranges |
| Lemmas 3.7 and 6.8 | yes, conditional on Blanchi's Theorem 7.1 | no |
| Propositions 2.1 and 4.1; Lemmas 2.2, 2.4, 2.6–2.9, 3.1–3.6, 3.8, 3.9, 4.2–4.5, 5.2, 5.5–5.7, 6.3, 6.7, 6.9, 6.11 and 6.12 | yes | no |

Lean checks two deterministic parts of the proof of Theorem 4: the scalar estimates that drive the pilot iteration and make it stop, and the certificate argument that turns a spectral gap and a small repair matrix into growth and unique recovery (Lemma 6.10), together with the same argument for Lemma 5.3. The rest, from the comparison with a random projection and the Gaussian geometry to the thinning, the failure arguments below the threshold and the probabilistic estimates of Section 6, is mostly probability and asymptotic analysis; formalizing it was outside the budget for this release.

No result depends on a numerical computation. The threshold values quoted in the paper, such as $b_1(1/2)\approx 0.9054$, are evaluations of the formula (1) for $b_c$ by numerical quadrature. Blanchi's theorem (hexagon:2612.06537v1) is a recent preprint whose author states that no human has reviewed it. A process-separated AI audit of the part used here, the lower edge for two factors with erased fraction below $(1-a)^2$, checked its proof through Blanchi's Theorem 1.1 and Propositions 2.1 and 3.1 and found no error ([report](audit/reports/blanchi-theorem-7-1-audit.md)). Three sub-steps were checked only in outline, and the audit is not an expert review.

Process-separated AI reviews have checked the proofs; no independent human expert has examined them. See [Verification](VERIFICATION.md) and the [release record](ADMISSION.md).

- **Lemmas 5.3 and 6.10.** `nucNorm_unique` (Lemma 5.3) and `tilted_recovery` (Lemma 6.10) hold for every real $n\times n$ matrix $X=U\Sigma V^\top$ with orthonormal frames and nonnegative singular values, every erased set and every tilt $A$. Their gap hypothesis is $\langle H,BH\rangle\ge g\lVert H\rVert_F^2$ for every $H$ supported on the erased cells (the pilot erasures, for Lemma 6.10), which is equivalent to the paper's bound on the smallest eigenvalue. In Lemma 5.3 the hypothesis $C_n<1$ is stated as the existence of a normal $Z$ with $\lVert Z\rVert<1$ such that $S+Z$ vanishes on the erased cells. `tilted_recovery` takes the events of Lemmas 6.8 and 6.9 as hypotheses and assumes that the erased cells lie among the retained pilot erasures. `exists_interpolants` proves that the matrices $F_i$ of Section 6.5 exist on the gap event; their formula $BR_0^\top G^{-1}e_i$ and the bounds on them used in Lemma 6.9 are not formalized. `tilted_recovery_instance` applies `tilted_recovery` to a $2\times2$ example, so its hypotheses can hold together.
- **Lemma 5.1.** `nucNorm_subgradient` proves the lower bound in the table, the part of Lemma 5.1 that Lemmas 5.3 and 6.10 use, from trace duality, a norming contraction and $\lVert S+W\rVert\le1$ for normal contractions $W$ (`frobInner_le_opNorm_mul_nucNorm`, `exists_norming`, `opNorm_polarFactor_add_le`). The nuclear norm is defined from the eigenvalues of $Y^\top Y$; `nucNorm_eq_sum_singularValues` identifies it with the sum of Mathlib's singular values. The description of the subdifferential and the formula for the directional derivative, which Lemmas 5.2 and 5.7 use, are not formalized.
- **Lemmas 6.1, 6.2, 6.4 and 6.5, and finite termination.** For the displayed polynomials $M_1,\dots,M_5$, Lean proves $M_j(0)=a$, the recurrence of Lemma 6.1 and that they are its only solution (`mom_zero`, `mom_hasDerivAt`, `mom_unique`); the derivation of the recurrence from the random model and the pairing statement at the end of Lemma 6.1 are not formalized. For $1/2\le a<1$ and $0<v\le(1-a)^2/(2-a)$ it proves the formula for $C$, $D>0$ and $0<\rho<1$ from Lemma 6.2 (`CCoef_eq_moment_form`, `DCoef_pos`, `rho_pos_lt_one`), and $\rho>(1-a)^2$, which is Lemma 6.4 (`rho_gt`); the statements of Lemma 6.2 about $R$, $L$ and $V_v(Z)$ in the limiting algebra are not formalized. For the recursion $v_0=\omega^2a$, $v_{i+1}=\omega^2v_i(1/\rho_i-1)$ with $a(2-a)<\beta<1$, it proves the bounds of Lemma 6.5 and $v_i(1/\rho_i-1)<v_i((1-a)^{-2}-1)$ (`vSeq_zero_lt`, `multiplier_lt_one`, `vSeq_bounds`, `sqErr_lt`), and, with the pilot rate $\beta$ of Section 6.6, that for every tolerance some step brings $v_i((1-a)^{-2}-1)$ below it (`termination`). The identification of $v_i(1/\rho_i-1)$ with the error of the pilot iterate and the statement of Lemma 6.5 at finite $n$ are not formalized.
- **Earlier formalizations.** Google DeepMind's public repository [`formal-papers`](https://github.com/google-deepmind/formal-papers), first committed on 4 December 2026, already formalizes in Lean the subdifferential of the nuclear norm (`mem_nuclearNormSubdiff_iff_exists_witness`, the first statement of Lemma 5.1) and uniqueness of the completion from a strict dual certificate when $B$ is injective on erased matrices (`nuclearNorm_lt_of_strictDualCert`, which is Lemma 5.3, since its gap condition $g>0$ is equivalent to that injectivity). The formalization here was written without it and does not use it; the prior-work search for this version found it after the proofs were written.

Jeffery Kline directed the work and used AI in deriving, checking and writing it.

## Citation

Jeffery Kline, *Matrix completion at the Gaussian threshold*, version 1.1.0, [doi:10.5281/zenodo.25587756](https://doi.org/10.5281/zenodo.25587756). All versions: [doi:10.5281/zenodo.25585289](https://doi.org/10.5281/zenodo.25585289). See the [citation metadata](CITATION.cff) and [correction policy](CORRECTIONS.md).

The paper is also deposited on Hexagon as [hexagon:2612.07239](https://hexagonmath.org/abs/2612.07239) under CC BY 4.0. Hexagon does not assign DOIs, so please cite the version DOI.

## License

The paper and its source are available under GPL-3.0-only. The paper itself (`paper/main.tex` and `paper/main.pdf`) is also available under CC BY 4.0. [License](LICENSE) · [Citation metadata](CITATION.cff) · [Corrections and versions](CORRECTIONS.md)
