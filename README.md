# Matrix completion at the Gaussian threshold

Jeffery Kline

**Status: version 1.0.0 admitted 2026-12-23.** Tag [`v1.0.0`](https://github.com/jeff-kline/matrix-completion-phase-transition/releases/tag/v1.0.0), version DOI [10.5281/zenodo.25585290](https://doi.org/10.5281/zenodo.25585290), all versions [10.5281/zenodo.25585289](https://doi.org/10.5281/zenodo.25585289). The archive has been verified. The proofs passed process-separated AI reviews; admission is a release decision, not peer review, and independent expert review is pending. [Read the paper (PDF)](paper/main.pdf) · [Release record](ADMISSION.md)

We prove that nuclear-norm minimization from uniformly sampled entries has the same limiting recovery threshold as from Gaussian measurements. Let $X=U\Sigma V^\top$ be an $n\times n$ real matrix of rank $k$, with $k/n\to a\in(0,1)$, independent uniformly random left and right singular frames $U,V$, and arbitrary positive singular values fixed in advance. Observe a uniformly random fraction $b$ of its entries, independently of $X$. If $b$ exceeds the Gaussian threshold $b_1(a)$ of Amelunxen, Lotz, McCoy and Tropp, then with probability tending to one $X$ is the unique minimizer. If $b$ is below it, then with probability tending to one $X$ is not a minimizer. We also determine the limit of the smallest operator norm of the normal part in the dual certificate equations for every $b\in(0,1)$. Below the threshold, if every positive singular value has multiplicity $o(n)$, then with probability tending to one a single completion is strictly smaller than $X$ in every orthogonally invariant norm at once.

At half rank the threshold is about 90.5% of the entries, but for positive singular values sufficiently close to a known common scale, convex programs can recover $X$ from any fixed fraction above the dimension count, 75%. More generally, for $1/2\le a<1$ and every $b>a(2-a)$, we give a recovery procedure for positive singular values in an interval around a known common scale, of positive width depending on $a$ and $b$. A fixed number of degree-five matrix polynomial steps compute a linear term from the sample, and with probability tending to one nuclear-norm minimization with that term has $X$ as its unique solution. The procedure runs in polynomial time to any prescribed accuracy in real arithmetic.

The proofs compare a fixed number of reuses of one sampling mask with a uniformly random projection, extending Kline's comparison for Hadamard and cosine sampling, and convert approximate dual feasibility into an exact certificate by thinning. The positive results depend on Blanchi's spectral-edge theorem.

## What is new

Before this paper, the sharp threshold of nuclear-norm recovery at proportional rank was known for Gaussian measurements (Amelunxen, Lotz, McCoy and Tropp). For random entries, nuclear-norm guarantees held only at rank $o(n)$; at proportional rank, Blanchi's local rate for iterative hard thresholding (Blanchi's Corollary 7.3) applies, for random row and column spaces, to observed fractions above $a(2-a)$, without a uniform basin of attraction. Donoho, Gavish and Montanari wrote that entrywise measurements "yield a phase transition at a different location", citing simulations of Tanner and Wei.

The paper contributes the following.

- **The threshold (principal result, Theorem 1).** For an $n\times n$ matrix of rank $k$ with $k/n\to a$, independent uniformly random left and right singular frames and arbitrary positive singular values, observed on a uniformly random fraction $b\ne b_1(a)$ of its entries: nuclear-norm minimization recovers the matrix uniquely with probability tending to one when $b>b_1(a)$, and with probability tending to one the matrix is not a minimizer when $b<b_1(a)$. Here $b_1(a)$ is the Gaussian threshold.
- **The certificate norm (Theorem 2).** For $a(2-a)<b<1$ the smallest operator norm of the normal part of a dual certificate converges in probability to the unique $c$ with $b_c(a)=b$, for an explicit family $b_c$ whose value at $c=1$ is the Gaussian threshold; for $b\le a(2-a)$ it tends to infinity in probability.
- **Every invariant norm fails (Theorem 3).** Below the threshold, if every positive singular value has multiplicity $o(n)$, then with probability tending to one a single completion is strictly smaller than $X$ in every orthogonally invariant norm at once.
- **Recovery at the dimension count (Theorem 4 and Corollary 5).** For $1/2\le a<1$, $b>a(2-a)$ and singular values in a fixed interval around a known common scale, with probability tending to one a polynomial-time procedure computes a matrix $A$ from the sample such that $X$ is the unique minimizer of $\|Y\|_*-\langle A,Y\rangle$ over the matrices agreeing with $X$ on the sample. For distinct positive singular values near a common scale and $a(2-a)<b<b_1(a)$, this succeeds where every orthogonally invariant norm fails (Corollary 5). Conversely, if $b<a(2-a)$, no measurable procedure recovers $X$ exactly with probability tending to one for every spectrum in a fixed interval of positive width.

The following are not new.

- The Gaussian threshold $b_1(a)$ is the statistical dimension of Amelunxen, Lotz, McCoy and Tropp; it is the benchmark, not a result of this paper.
- Programs of the form $\|Y\|_*-\langle A,Y\rangle$ are known: the truncated nuclear norm of Hu, Zhang, Ye, Li and He is minimized by alternating with linear terms built from singular vectors of the current estimate, as written out by Wang and Su. Eftekhari, Yang and Wakin instead weight the nuclear norm with prior information about the row and column spaces. What is new is a linear term computed from the sample with a recovery guarantee at the dimension count.
- The comparison of one reused mask with a uniformly random projection extends Kline's comparison for Hadamard and cosine sampling ([doi:10.5281/zenodo.25533985](https://doi.org/10.5281/zenodo.25533985)), and the thinning step follows its reserve repair, which develops the independent row batches of Chen, Zhang, Ji, Dong and Liu. The new steps are the index rules for two random frames and matrix-valued strings, and the operator-norm thinning of a matrix residual.
- Hariri also works with one observation mask throughout, controlling a finite polynomial certificate by trace moments, in the incoherent regime.
- Blanchi's spectral-edge theorem supplies the spectral gap used in every positive statement. At proportional rank Blanchi also proved Vu, Chunikhina and Raich's prediction of the local rate of iterative hard thresholding from random entries, for random row and column spaces and observed fractions above $a(2-a)$; that result is local, with no uniform basin of attraction.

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

| Result | Status |
|---|---|
| Theorem 1, success above the threshold | proved on paper, conditional on Blanchi's Theorem 7.1 |
| Theorem 1, failure below the threshold | proved on paper |
| Theorem 2 | proved on paper; the upper bound on the certificate norm is conditional on Blanchi's Theorem 7.1, and the lower bound and the divergence for $b\le a(2-a)$ are not |
| Theorem 3 | proved on paper |
| Theorem 4 and Corollary 5 | proved on paper, conditional on Blanchi's Theorem 7.1; the converse below $a(2-a)$ is unconditional |

No result depends on a numerical computation. The threshold values quoted in the paper, such as $b_1(1/2)\approx 0.9054$, are evaluations of the formula (1) for $b_c$ by numerical quadrature. Blanchi's theorem (hexagon:2612.06537v1) is a recent preprint whose author states that no human has reviewed it. A process-separated AI audit of the part used here, the lower edge for two factors with erased fraction below $(1-a)^2$, checked its proof through Blanchi's Theorem 1.1 and Propositions 2.1 and 3.1 and found no error ([report](audit/reports/blanchi-theorem-7-1-audit.md)). Three sub-steps were checked only in outline, and the audit is not an expert review.

Process-separated AI reviews have checked the proofs; no independent human expert has examined them. See [Verification](VERIFICATION.md) and the [release record](ADMISSION.md).

Jeffery Kline directed the work and used AI in deriving, checking and writing it.

## Citation

Jeffery Kline, *Matrix completion at the Gaussian threshold*, version 1.0.0, [doi:10.5281/zenodo.25585290](https://doi.org/10.5281/zenodo.25585290). All versions: [doi:10.5281/zenodo.25585289](https://doi.org/10.5281/zenodo.25585289). See the [citation metadata](CITATION.cff) and [correction policy](CORRECTIONS.md).

## License

The paper and its source are available under GPL-3.0-only. [License](LICENSE) · [Citation metadata](CITATION.cff) · [Corrections and versions](CORRECTIONS.md)
