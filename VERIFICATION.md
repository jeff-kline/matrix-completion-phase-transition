# Reproducing the paper

Every theorem is proved on paper, and no result depends on a computation. The threshold values quoted in the paper, $b_1(1/2)\approx0.9054$ and $b_1(1/4)\approx0.6552$, are evaluations of the formula (1) for $b_c$ by numerical quadrature.

Run `make paper` to rebuild [the PDF](paper/main.pdf) with pdfLaTeX (packages geometry, amsmath, amssymb, amsthm, fancyhdr, xcolor, array, tikz, microtype, hyperref), using three passes and a fixed timestamp. Two builds give identical bytes. The recorded build used pdfTeX 1.40.22 (TeX Live 2021).

The release manifest [`MANIFEST.sha256`](MANIFEST.sha256) gives SHA-256 digests of the tracked files; run `shasum -a 256 -c MANIFEST.sha256` in an extracted copy to verify them.

## Lean formalization

Run `make lean` to build the formalization in `lean/` (Lean v4.36.0, Mathlib pinned in `lean/lake-manifest.json`) through the same script as CI, `lean/scripts/build.sh`, which fails on any warning; it then prints the axioms of every audited declaration (`lean/MCThresholdAudit.lean`) and compares the report with [`evidence/lean-axioms.txt`](evidence/lean-axioms.txt), printing a MATCH line. The pinned report lists 37 declarations, each depending only on `propext`, `Classical.choice` and `Quot.sound`. It was taken from GitHub Actions run 51498125121 (commit 9449eaf, branch `lean`); run 51500276322 (commit 5f0a2d7, which changes only a comment in the audit file) reported the same 37 lines. Both builds reported 0 `sorry`, 0 other warnings and 0 module advisories.

## Candidate record

The reading copy `paper/main.pdf` has SHA-256 `6c5e5563919b44ab025d4e8611fdb32e0b098e882a0b7e0355b150a5fbdd853b`. Its title page carries the version 1.1.0 DOI; the PDF tagged as v1.1.0, without it, has SHA-256 `9d089eae24fe75bf9e2c460193e142c7058a4715e9f3cf88c2a3e3eb86869df0`, and `make paper` on the Zenodo archive reproduces it. For version 1.0.0, the living reading copy with the version DOI on its title page had SHA-256 `c98623caae8fff043fdcff9bd07fec5cb4a4be43f7d873cf0d01a3a15da4b8b4`, and the PDF tagged as v1.0.0, without it, has SHA-256 `df56837c625a68e9ef1e56d31b37bccbff28ab16e0036aa51b12ac50345b92e3`, and `make paper` on the Zenodo archive reproduces it. The working notes given to the reviewers are in `audit/inputs/` with their digests in `audit/inputs/SHA256SUMS`.

The release audit script reports four bibliography entries as unused because it reads only `paper/main.tex`; the compiled `build/main.aux` cites all 20 entries, from the section files.
