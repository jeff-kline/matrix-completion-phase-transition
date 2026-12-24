# Reproducing the paper

Every theorem is proved on paper, and no result depends on a computation. The threshold values quoted in the paper, $b_1(1/2)\approx0.9054$ and $b_1(1/4)\approx0.6552$, are evaluations of the formula (1) for $b_c$ by numerical quadrature.

Run `make paper` to rebuild [the PDF](paper/main.pdf) with pdfLaTeX (packages geometry, amsmath, amssymb, amsthm, fancyhdr, xcolor, array, tikz, microtype, hyperref), using three passes and a fixed timestamp. Two builds give identical bytes. The recorded build used pdfTeX 1.40.22 (TeX Live 2021).

The release manifest [`MANIFEST.sha256`](MANIFEST.sha256) gives SHA-256 digests of the tracked files; run `shasum -a 256 -c MANIFEST.sha256` in an extracted copy to verify them.

## Candidate record

The reading copy `paper/main.pdf` has SHA-256 `1751fcf89e38fa890629513c360ce34247a163f5166b3a420026439d8e77ed89`. The working notes given to the reviewers are in `audit/inputs/` with their digests in `audit/inputs/SHA256SUMS`.

The release audit script reports four bibliography entries as unused because it reads only `paper/main.tex`; the compiled `build/main.aux` cites all 20 entries, from the section files.
