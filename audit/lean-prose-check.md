# Cold check of the Lean prose, version 1.1.0

A process-separated AI reviewer (fresh context, not blind; same platform) checked every sentence and table cell that describes the Lean formalization against the Lean source, in three rounds on 23 December 2026. The coordinator saved each round from the reviewer's hand-back, unchanged except that two references to scratch locations were reworded. Round 1 (commit 70d026e) returned FIX with three must-fix items; the author approved corrections, which round 2 (commit fd92711) found applied, with the credit to Google DeepMind's `formal-papers` checked against that repository's source. Round 3 checked the revised `CORRECTIONS.md` entry. The files committed with this report are the reviewed versions; their SHA-256 values are listed at the end of rounds 2 and 3.

Verdict: CLEAN (round 3; rounds 2 and 3 found no must-fix item).

## Round 1

## Cold check of the Lean prose against the Lean source

I re-checked at commit 70d026e. The Lean source in the commits I compared (9449eaf, b221dff, 70d026e) is byte-identical (`git diff` is empty), and 70d026e changes only README.md, paper/main.tex and paper/main.pdf. I checked the new abstract and README-intro sentence, "Lean 4 checks the deterministic steps of the recovery procedure and of uniqueness above the threshold.", in place of the old one, and I checked the old one as well. I read every file under `lean/MCThreshold/`, `MCThreshold.lean`, `MCThresholdAudit.lean`, `evidence/lean-axioms.txt`, `scripts/build.sh`, `.github/workflows/lean.yml` and the Makefile, and all of the printed PDF text that matters here. I did not open `lean/rounds/`; I only listed its file names to confirm it holds no `.lean` files.

### Table

| ID | location | sentence (short) | outcome | evidence | must-fix? |
|---|---|---|---|---|---|
| 1 | README status line | 1.1.0 adds Lean, release candidate, not admitted | CONFIRMED | ADMISSION.md 1.1.0 section; lakefile `version = "1.1.0"` | no |
| 2 | README intro last sentence (70d026e) | "Lean 4 checks the deterministic steps of the recovery procedure and of uniqueness above the threshold" | OVERCLAIM | "the deterministic steps" means all of them. Deterministic steps that are not in Lean: the inequalities of PDF §6.6 (1−b<θp0<p0<p′<q, b−(p′,q)=2g, 2√(π/2)/32<1/4); Lemma 6.11 (number of SVDs to solve the program); the formula and interpolation property of F_i = BR0ᵀG⁻¹e_i; the scaling step in the proof of Theorem 4; for Theorem 1, Lemma 3.1 (1−b1<q). In Lean: Lemma 5.3 (`nucNorm_unique`, Growth.lean:122), Lemma 6.10 (`tilted_recovery`, Recovery.lean:24, under hypotheses), the scalar lemmas, `termination` (Pilot.lean:110) | **yes** |
| 3 | paper abstract last sentence (70d026e) | same sentence | OVERCLAIM | as ID 2. It is clear without theorem numbers, but the reader cannot tell what "deterministic steps" covers | **yes** |
| 3a | old abstract/intro sentence (b221dff) | "Parts of the proof of Theorem 4 and the uniqueness step of Theorem 1…" | CONFIRMED in content, unclear | It matched the table. But "Theorem 4" and "Theorem 1" are never introduced in the abstract, so a reader of the abstract alone could not resolve them. Superseded | n/a |
| 4 | README What is new, "Formal verification" bullet | 5.3, 6.4, 6.10 under the coupling, lower-bound half of 5.1, scalar steps of 6.1, 6.2, 6.5 with termination | CONFIRMED | `nucNorm_unique`; `rho_gt` Scalar.lean:101; `tilted_recovery` (`hE`); `nucNorm_subgradient` Subgradient.lean:190; Moments/Filter/Pilot | no |
| 5 | README Paper, intro paragraph | CI compiles every Lean file, no `sorry`, axioms only propext/Classical.choice/Quot.sound | CONFIRMED | 14 `.lean` files: 12 modules imported by `MCThreshold.lean`, the root, and the audit file (CI step `lake env lean MCThresholdAudit.lean`). grep finds no sorry, admit, axiom or native_decide. 37/37 report lines show exactly the three axioms. No `lean/ALLOW_SORRY` | no |
| 6 | table: Theorem 1 | partial: Lemma 5.3 | CONFIRMED | PDF proof of Theorem 1 uses Lemma 5.3 | no |
| 7 | table: Theorems 2 and 3 | no | CONFIRMED | nothing in Lean about C_n limits or invariant norms | no |
| 8 | table: Theorem 4 and Corollary 5 | partial: 6.4, 6.10, scalar 6.1/6.2/6.5, termination | CONFIRMED | proof in PDF §6.9 uses all of them | no |
| 9 | table: Lemma 5.1 | partial: lower bound for every H | CONFIRMED | `nucNorm_subgradient`: U, V with orthonormal columns, σ≥0, any H. It gives S+D1 ⊆ ∂‖X‖_* and the lower bound on the directional derivative | no |
| 10 | table: Lemma 5.3 | yes | CONFIRMED | `nucNorm_unique`: C_n<1 as ∃Z with BZ=Z and ‖Z‖<1 such that S+Z vanishes on E; gap with g>0; feasible Y with ‖Y‖_*≤‖X‖_* gives Y=X. This is the PDF statement or more general | no |
| 11 | table: Lemmas 6.1, 6.2 | partial: scalar identities and inequalities | CONFIRMED | `mom_zero`, `mom_hasDerivAt`, `mom_unique`, `CCoef_eq_moment_form`, `key_identity`, `QPoly_pos`, `DCoef_pos`, `rho_pos_lt_one` | no |
| 12 | table: Lemma 6.4 | yes | CONFIRMED | `rho_gt`: 1/2≤a<1, 0<v≤c²/(2−a) ⟹ c²<ρ, exactly PDF Lemma 6.4 | no |
| 13 | table: Lemma 6.5 | partial: bounds on the variance recursion | CONFIRMED | `vSeq_zero_lt`, `multiplier_lt_one`, `vSeq_bounds`, `sqErr_lt`. Neither the limiting-algebra identification nor the finite-n statement is in Lean | no |
| 14 | table: Lemma 6.10 | yes, assuming the coupling | CONFIRMED (IMPRECISE, minor) | `tilted_recovery` takes the 6.8 and 6.9 events as `hgap` and `hΔ` (as the PDF lemma does) plus `hE`. It also takes `hFB`/`hF` (the F_p are normal and interpolate) and `hr` as hypotheses. Section 6.5 asserts these for its F_i; Lean proves only that such F exist (`exists_interpolants`) | no (see C1) |
| 15 | table: Lemmas 3.7, 6.8 | no | CONFIRMED | Lean only assumes the gap | no |
| 16 | table: big "no" row | no | CONFIRMED | Nothing there is in Lean, including the deterministic Lemmas 3.2 and 3.5; Lemma 6.9 appears only as hypothesis `hΔ`. All 47 numbered results in the PDF have a row | no |
| 17 | README paragraph under table, sentence 1 | "Lean checks the deterministic steps of the recovery procedure of Theorem 4: …" | OVERCLAIM (mild) | The colon list (scalar estimates; Lemma 6.10 certificate argument) is right, but "the deterministic steps" claims the list is complete. §6.6 constants, Lemma 6.11 and the F_i formula are not in Lean | **yes** |
| 18 | README paragraph under table, sentence 2 | the rest is mostly probability and asymptotics; outside the budget | CONFIRMED | "mostly" is accurate | no |
| 19 | README bullet "Lemmas 5.3 and 6.10", sentences 1–2 | every real n×n X=UΣVᵀ, orthonormal frames, σ≥0, every erased set and tilt; gap ⟨H,BH⟩≥g‖H‖²_F on erased cells (pilot erasures for 6.10), equivalent to the eigenvalue bound | CONFIRMED | Growth.lean:122; Recovery.lean:24 (`hgap` on I, E arbitrary, A arbitrary, `hσ : 0 ≤ σ k`) | no |
| 20 | same bullet, sentence 3 | C_n<1 stated as ∃ normal Z… | CONFIRMED | `hZB`, `hZ`, `hcert` | no |
| 21 | same bullet, sentence 4 | `tilted_recovery` takes the 6.8 and 6.9 events and assumes the coupling | CONFIRMED | `hgap`, `hΔ`, `hE` | no |
| 22 | same bullet, sentence 5 | `exists_interpolants`: F_i exist on the gap event; formula and bounds not formalized | CONFIRMED | Certificate.lean:90. No G⁻¹ formula anywhere | no |
| 23 | same bullet, sentence 6 | `tilted_recovery_instance`: 2×2 example | CONFIRMED | Recovery.lean:109 (N=Fin 2, K=Fin 1) | no |
| 24 | README bullet "Lemma 5.1" | `nucNorm_subgradient` via duality, a norming contraction and ‖S+W‖≤1; nucNorm defined from eigenvalues of YᵀY; `nucNorm_eq_sum_singularValues`; subdifferential and derivative formula (used by 5.2 and 5.7) not formalized | CONFIRMED | NucNorm.lean:94/117/146; Subgradient.lean:115; MatDefs.lean:41; PDF Lemmas 5.2 and 5.7 cite 5.1 | no |
| 25 | README bullet "6.1, 6.2, 6.4, 6.5", sentence 1 | M_j(0)=a, recurrence, uniqueness; derivation not formalized | CONFIRMED (GAP, minor) | `mom_*`. It does not mention that the "Moreover" pairing statement of Lemma 6.1 is also not formalized | no (C2) |
| 26 | same bullet, sentence 2 | formula for C, D>0, 0<ρ<1, ρ>(1−a)²; orthogonality statements of 6.2 not formalized | IMPRECISE (minor) | The squared-norm statements of 6.2 (R has norm² D, ρ·v = |L|², V_v(Z)−S has norm² v(1/ρ−1)) are also not formalized | no (C2) |
| 27 | same bullet, sentence 3 | bounds of Lemma 6.5 and the sqErr inequality (`vSeq_bounds`, `sqErr_lt`); termination | CONFIRMED (IMPRECISE citation) | v0<c²/(2−a) is `vSeq_zero_lt` and ω²(c⁻²−1)<1 is `multiplier_lt_one`, neither cited. a∈[1/2,1) is not restated | no (C3) |
| 28 | same bullet, sentence 4 | identification with the pilot error and the finite-n statement not formalized | CONFIRMED | nothing in Lean | no |
| 29 | paper FV paragraph | compiles every file; no unproved statement; only the standard axioms; README names the declarations | CONFIRMED | as ID 5 | no |
| 30 | paper Table 1 (12 Lean cells) | same as the README table | CONFIRMED | identical text; numbers match the PDF (§6.5 prints as 6.5) | no |
| 31 | paper post-table sentence 1 | formal proofs check 5.3, 6.4, 6.10 (every matrix, erased set, tilt, assuming 6.8/6.9 events and coupling), 5.1 lower bound, scalar 6.1/6.2/6.5, termination | CONFIRMED (cosmetic parse) | Because the list continues after the "assuming …" clause, the later items can be misread as assumptions | no (C4) |
| 32 | paper post-table sentence 2 | gap stated as ⟨H,BH⟩≥g‖H‖²_F "on the erased cells"; C_n<1 as ∃Z | WRONG for Lemma 6.10 | In `tilted_recovery` the gap is on the pilot erasures I (`hgap : SupportedOn ↑I H → …`), not on the erased cells E. The README says this; the paper does not | **yes** |
| 33 | paper post-table sentences 3–4 | interpolants exist, formula and bounds not formalized; rest outside the budget | CONFIRMED | as ID 22 | no |
| 34 | lean/README.md (9 items) | v4.36.0; file roles; audit prints axioms; build.sh fails on any warning; compare_statements; rounds; `make lean`; CI path | CONFIRMED | lean-toolchain v4.36.0. build.sh fails on any warning, sorry included, because ALLOW_SORRY is absent. Makefile `lean:` target; `.github/workflows/lean.yml` exists | no |
| 35 | CORRECTIONS 1.1.0 | adds Lean, table, FV section, abstract and intro sentence, What-is-new bullet; no mathematical statement changed | CONFIRMED | `git diff v1.0.0 HEAD`: paper/sections unchanged; main.tex changes only the version header, the abstract sentence and the FV section | no |
| 36 | ADMISSION 1.1.0 section (prose + 3 gate rows) | approvals; pending gates; fidelity audits | CONFIRMED (stale, minor) | `audit/lean-fidelity-A.md` and `-B.md` exist; `audit/lean-prose-check.md` does not yet (the gate is pending). "The abstract's new last sentence is the one drafted for that purpose" now refers to a sentence revised at 70d026e | no (C6) |
| 37 | VERIFICATION Lean section | `make lean` uses build.sh and fails on any warning, prints axioms, compares and prints MATCH; 37 declarations with the three axioms; run 51498125121 at 9449eaf with 0 sorry, 0 warnings | CONFIRMED (run itself not checkable locally) | Makefile lines 15–19; 37 `#print axioms` lines = 37 report lines; Lean source identical between 9449eaf and HEAD | no |

### Must-fix items, with suggested wording

**M1 (IDs 2 and 3): README intro last sentence and paper/main.tex abstract last sentence.** Replace:
> Lean 4 checks the deterministic steps of the recovery procedure and of uniqueness above the threshold.

with:
> Lean 4 checks the certificate arguments that turn a spectral gap and a dual certificate into unique recovery, above the threshold and for the recovery procedure, and the scalar estimates that drive the procedure.

In the .tex file write `Lean~4`. This says only what Lemmas 5.3 and 6.10 and the scalar lemmas give, and uses no theorem numbers.

**M2 (ID 17): README paragraph under the table.** Replace "Lean checks the deterministic steps of the recovery procedure of Theorem 4:" with:
> Lean checks two deterministic parts of the proof of Theorem 4:

The rest of that sentence stays as it is.

**M3 (ID 32): paper, paragraph after Table 1.** Replace "The gap hypothesis is stated as the quadratic-form bound $\langle H,BH\rangle\ge g\|H\|_F^2$ on the erased cells, which is equivalent to the eigenvalue bound," with:
> The gap hypothesis is stated as the quadratic-form bound $\langle H,BH\rangle\ge g\|H\|_F^2$ for $H$ supported on the erased cells (on the pilot erasures, for Lemma 6.10), which is equivalent to the eigenvalue bound,

### Cosmetic items (optional)
- **C1, table cell for Lemma 6.10 (README and paper):** the formal statement also assumes that the F_i are normal and interpolate, which Section 6.5 asserts and Lean shows can be met. You could append: "…as the coupling of Section 6.5 arranges, and that the $F_i$ are normal with $(F_i)_l=\delta_{il}$ on the pilot erasures".
- **C2, README bullet 3:** change "the orthogonality statements of Lemma 6.2 are not formalized" to "the statements of Lemma 6.2 about $R$, $L$ and $V_v(Z)$ in the limiting algebra are not formalized". Also mention that the pairing statement of Lemma 6.1 ("Moreover…") is not formalized.
- **C3, README bullet 3:** add `vSeq_zero_lt` and `multiplier_lt_one` to the parenthesis after "the bounds of Lemma 6.5", and restate $1/2\le a<1$.
- **C4, paper post-table sentence 1:** separate the list items with semicolons, so the items after "assuming …" do not read as assumptions.
- **C5, `lean/MCThresholdAudit.lean`, comment on line 3** (Lean source, outside the scope of this check): "One #print axioms line per public theorem" is false. The helper theorems `cert_*` and `gr_*` are public and not printed. Their axioms are still covered, because the audited theorems use them and the project declares no axioms. Better wording: "per main theorem".
- **C6, ADMISSION 1.1.0:** record that the abstract sentence was revised at 70d026e, and its approval status.

### Coverage
I checked 78 of the 78 sentences or table cells I found that mention Lean, formal declarations, "formalized" or "formal": README 35, paper 20, lean/README 9, CORRECTIONS, ADMISSION and VERIFICATION 14. I also checked the old abstract sentence (ID 3a). One extra item falls outside the listed scope (C5). Every lemma, theorem and section number cited matches the printed PDF. The "37 declarations" count and the axiom, `sorry` and compile claims hold against the source tree and `evidence/lean-axioms.txt`.

### SHA-256 of the files as they now stand (70d026e)
- README.md: `c30fe19a45ae3be88cae0567c51bcef81ccf09af80ebaafcd5381f93692dc04e`
- paper/main.tex: `4997675fed02f13a63fcdc8abf10c8308384e482d252682eeb01546f52ee18c0`
- lean/README.md: `eea9ccb01698a32cdad3caeb78e4237f833f4e96a43a8e6cd98d157c0d8ba27f`
- CORRECTIONS.md: `5c37e472a7626587d0c6b22189cdc001ab69bbd664db503ed2da8b1bfcbc5c1e`
- ADMISSION.md: `107dfc34f8e9cf148963878114db3a52f687353f482722067628f810c1f3791a`
- VERIFICATION.md: `e57659acfa8bba0d015876629556016625bb0caaeeb843104fa91d3fc5e4248e`

At b221dff, README.md was `15e1cd85…c99150` and paper/main.tex was `6d695bd1…8ba27f`; the other four files are unchanged.

VERDICT: FIX

## Round 2

## Round 2: cold check of the Lean prose (repository at fd92711, which is HEAD)

**VERDICT: CLEAN.** Nothing must be fixed. The new abstract sentence is accurate, the formal-papers credit (a)–(c) is accurate, and M1–M3 are correctly applied. Eight wording issues remain, all optional, listed below.

I diffed 70d026e→44cc3b1→fd92711. The Lean code is unchanged since 9449eaf apart from the comment in `MCThresholdAudit.lean` (`git diff 9449eaf fd92711 -- lean/` shows only that file and `lean/README.md`, which changed before b221dff). 5f0a2d7 touches only that one comment line.

For the external repository, I checked the two copies saved by the coordinator; both are byte-identical to `main` (checked with `gh api` and `diff -q`). I also downloaded both files at the first commit 73c76b4 (2026-12-04T22:43:36Z; the repository was created at 2026-12-04T17:14:54Z). At 73c76b4 both theorems are present with the same statements and no `sorry`, and at 642cfe6 (5 December) both are present with no `sorry`. I compiled nothing. I also did not check formal-papers' own build or its TauCeti dependency: their nuclear norm and subdifferential are defined through TauCeti.

### On C1 (not adopted)
I agree with leaving it out. `tilted_recovery` holds for any F_p that are normal and take the values δ_pq on I. That is more general than the paper's F_i, and Section 6.5 states that its F_i have those properties. The README bullet already says that the formula BR₀ᵀG⁻¹e_i is not formalized, and that is the only thing Lean leaves unchecked here.

### Changed and new sentences

| ID | location | sentence (short) | outcome | evidence | must-fix? |
|---|---|---|---|---|---|
| R1 | paper abstract and README intro, last sentence | "Several deterministic steps of the proofs, including the certificate argument behind uniqueness, are formalized in Lean 4." | CONFIRMED | "Several" makes no claim of completeness. The certificate argument is `nucNorm_unique` (Lemma 5.3) and `tilted_recovery` (Lemma 6.10). The abstract alone is clear: no theorem numbers. Printed in the PDF at lines 27–28 | no |
| R2 | README paragraph under the table | "Lean checks two deterministic parts of the proof of Theorem 4: …" | CONFIRMED | scalar lemmas plus `termination`; Lemma 6.10; "together with" Lemma 5.3 | no |
| R3 | README bullet 3, first sentence | the derivation and "the pairing statement at the end of Lemma 6.1" are not formalized | CONFIRMED | Moments.lean contains no pairing statement | no |
| R4 | README bullet 3, second sentence | "the statements of Lemma 6.2 about R, L and V_v(Z) in the limiting algebra are not formalized" | CONFIRMED | Filter.lean has only scalar statements | no |
| R5 | README bullet 3, third sentence | adds `vSeq_zero_lt`, `multiplier_lt_one` | CONFIRMED | Pilot.lean:18, :29. The range 1/2≤a<1 is still not restated in this sentence; it carries over from the previous sentence (C3 residue, optional) | no |
| R6 | paper, paragraph after the table, first sentence | now separated by semicolons | CONFIRMED | parses correctly | no |
| R7 | paper, paragraph after the table, second sentence | gap stated for H supported on the erased cells (on the pilot erasures, for Lemma 6.10) | CONFIRMED | `tilted_recovery` `hgap` on `↑I` (Recovery.lean:24) | no |
| R8 (c) | paper Formal verification section | formal-papers (first committed 4 December 2026) formalizes the subdifferential, the first statement of Lemma 5.1, and Lemma 5.3 with injectivity of B on erased matrices in place of the gap, to which it is equivalent; ours was written without it | CONFIRMED (cosmetic comma) | See E1 and E2 below. "the subdifferential of the nuclear norm, the first statement of Lemma 5.1, and Lemma 5.3" can be read as three items; parentheses would avoid that | no (K2) |
| R9 (b) | README What is new, "not new" bullet | Lean proofs of the subdifferential in Lemma 5.1 and of Lemma 5.3 already exist in formal-papers | CONFIRMED | E1, E2 | no |
| R10 (a) | README "Earlier formalizations" bullet | public repository, first committed 4 December 2026; `mem_nuclearNormSubdiff_iff_exists_witness` is the first statement of Lemma 5.1; `nuclearNorm_lt_of_strictDualCert` is Lemma 5.3 since g>0 is equivalent to injectivity; not used here; found after the proofs were written | CONFIRMED | E1, E2. Our lakefile requires only Mathlib. Our first Lean commit cfe7216 is 2026-12-24 01:26 UTC; the rescan ran from about 03:20 UTC. The names are `Matrix.`-namespaced in the source. "its gap condition" refers back to Lemma 5.3, its nearest antecedent, but could be misread as belonging to DeepMind's theorem | no (K1) |
| R11 | MCThresholdAudit.lean comment | "One #print axioms line per main theorem (helpers are covered through them)" | CONFIRMED | every public `gr_*`/`cert_*` helper and every private `nn_*` lemma is used by an audited theorem; no `axiom` anywhere | no |
| R12 | VERIFICATION, Lean section | run 51500276322 at 5f0a2d7 changes only a comment and reported the same 37 lines; both runs 0/0/0 | CONFIRMED as far as I can check locally | `git show --stat 5f0a2d7`: one line in the audit file. The run results themselves cannot be checked locally | no |
| R13 | ADMISSION 1.1.0 paragraph | after the cold check the author approved the corrections, including the abstract sentence and the credit | CONFIRMED (cosmetic) | consistent with the repository. "the abstract's final last sentence" reads awkwardly | no (K4) |
| R14 | ADMISSION P1 row (fd92711) | PARTIAL as for 1.0.0; the rescan found nothing bearing on the theorems, and an earlier Lean formalization of the subdifferential and of Lemma 5.3, now credited | CONFIRMED (cosmetic grammar) | rescan report. "found nothing … and an earlier Lean formalization" has two objects in a row | no (K5) |
| R15 | rescan report, coordinator header | files downloaded; both theorems present with no `sorry` now and at 73c76b4 and 642cfe6; README and paper credit them; "Items 3–6 … are general libraries or special cases and are not cited" | CONFIRMED except the item 3 label | I re-verified 73c76b4, 642cfe6 and main. Item 3 (`fxeqxmulfx/transformer` `isMinOn_iff_exists_isContraction`, dated 2026-10-29) is neither a library nor a special case. It is a general criterion over ℂ: X is a minimizer iff some contraction supported on Ω attains ‖X‖_*. It bears on the final sentence of Lemma 5.2 (not formalized here), not on anything we formalize, so not citing it is defensible | no (K6) |
| R16 | P1-SEARCH-LOG addition | Lemma 5.3 with injectivity in place of the gap; credited | CONFIRMED | E2 | no |

**E1. `mem_nuclearNormSubdiff_iff_exists_witness` is the first statement of Lemma 5.1** (nn.lean:837; first commit nn0.lean:833).
- Hypotheses: UᵀU=1, VᵀV=1, σ>0, X=U diag(σ)Vᵀ.
- Conclusion: G ∈ ∂‖X‖_* iff G = UVᵀ + W with UᵀW=0, WV=0, ‖W‖≤1 (`IsNuclearSubgradWitness`). The norm is the L2 operator norm.
- UᵀW=0 together with WV=0 is the same as BW=W, so the conclusion is ∂‖X‖_* = S + D₁, which is Lemma 5.1's first statement.
- It covers rectangular matrices, so it is more general than the paper. It requires σ>0, as the paper does.
- It does not prove the directional-derivative formula: neither file has a derivative statement.

**E2. `nuclearNorm_lt_of_strictDualCert` is Lemma 5.3** (mc.lean:887; first commit mc0.lean:860).
- Hypotheses: σ>0; W with UᵀW=0, WV=0 (normal) and ‖W‖<1; UVᵀ+W vanishing off the observed set Ω, which is the paper's P_{Ωᶜ}(S+Z)=0 and so C_n<1; and `hinj`: an erased H with (1−UUᵀ)H(1−VVᵀ)=0 must be 0.
- Conclusion: every feasible X≠M has ‖M‖_* < ‖X‖_*, which is strict uniqueness.
- The claimed equivalence holds. For an orthogonal projection B, ⟨H,BH⟩ = ‖BH‖²_F. If B is injective on the finite-dimensional space of erased matrices, the minimum of ‖BH‖²_F over unit erased H is positive by compactness, which gives a gap g>0. Conversely, a gap g>0 forces BH≠0 for every nonzero erased H.
- Their docstring says "injective on T(M)", but the hypothesis is injectivity on erased matrices. Our text describes the hypothesis correctly.

**Neither overstates nor understates.** formal-papers also has `isNuclearCompletionMinimizer_of_dualCert` and `…_iff_eq_of_strictDualCert`, so our text does not understate its reach. Their subdifferential plus a polar factor would also give our Lemma 5.1 lower bound for σ>0; our text claims no novelty for it.

### Round-1 rows
All unchanged rows of the round-1 table still hold: the Lean source, `lean/README.md` and `CORRECTIONS.md` are unchanged, and the table cells and README bullets 1–2 are unchanged. M1–M3 are resolved as R1, R2 and R7.

### Optional wording fixes
- **K1** (README "Earlier formalizations"): replace "since its gap condition $g>0$" with "since the gap condition $g>0$ of Lemma 5.3".
- **K2** (paper): "already formalizes the subdifferential of the nuclear norm (the first statement of Lemma 5.1) and Lemma 5.3 with injectivity of $B$ on erased matrices in place of the gap bound, to which it is equivalent".
- **K3** (CORRECTIONS 1.1.0, unchanged): it still says "a bullet in the README's *What is new*". There are now two bullets plus the README "Earlier formalizations" bullet and the paper's credit sentence. Suggest "two bullets in the README's *What is new* (one crediting Google DeepMind's earlier Lean formalization in `formal-papers`)".
- **K4** (ADMISSION): replace "the abstract's final last sentence" with "the final wording of the abstract's last sentence".
- **K5** (ADMISSION P1 row): "…found nothing bearing on the theorems; it found an earlier Lean formalization of the nuclear-norm subdifferential and of Lemma 5.3, now credited".
- **K6** (rescan header): replace "Items 3–6 below are general libraries or special cases and are not cited" with "Items 3–6 below are not cited: items 4–6 are general libraries or special cases, and item 3 (an optimality criterion over ℂ, minimizer iff a contraction supported on Ω attains the nuclear norm) bears on the final sentence of Lemma 5.2, which is not formalized here".
- **K7** (rescan report body, not the header): the searcher wrote "commits dated Dec 4, 5 and 20". The third commit, 7f25530861, has author date 19 December and committer date 20 December. Harmless.
- **K8** (README bullet 3, residue of C3): add "for $1/2\le a<1$" to the recursion sentence.

### Coverage
I checked 16 changed or new sentences (R1–R16) out of 16 found in the diffs 70d026e→fd92711 and in the requested ADMISSION P1 row and rescan header. I re-confirmed the 78 round-1 items: the Lean source and their text are unchanged, except the 7 now superseded by R1, R2, R5, R6 and R7. External checks: both theorems at three refs (73c76b4, 642cfe6, main), the repository creation date, and the item-3 file.

### SHA-256 at fd92711
- README.md: `8a6fbdbea36b37d4c6d8baea80966a7ae1cfb51d57820df6d51aa987708173e0`
- paper/main.tex: `0cd390c3d41ce58f4acb5c6ada03a1dc6d2c58aad68f6abd28f4f740ac4cb88d`
- lean/README.md: `eea9ccb01698a32cdad3caeb78e4237f833f4e96a43a8e6cd98d157c0d8ba27f`
- CORRECTIONS.md: `5c37e472a7626587d0c6b22189cdc001ab69bbd664db503ed2da8b1bfcbc5c1e`
- ADMISSION.md: `e020f855955e867cf941ae50e3d9899dd7048d1294617feb42dbb8a3b3b45cf6`
- VERIFICATION.md: `75b6ba6691b133b008b93e5f2575faf95b74ceccd3ea6cae5eb01a524481b803`
- audit/reports/p1-rescan-v1.1.0-2026-12-23.md: `d7dd9a06558980a0200ad0e25b6b6b0a2971758cb5ab5c2fa85422797ce36ac2`

At 44cc3b1, ADMISSION.md was `5a0228ca…a89a`; the other files had the same hashes as above.

VERDICT: CLEAN

## Round 3

## Round 3: the CORRECTIONS.md 1.1.0 entry

**Outcome: CONFIRMED. Nothing must be fixed. VERDICT: CLEAN.**

I checked the entry against `git diff v1.0.0 -- README.md paper/main.tex` and the uncommitted working-tree CORRECTIONS.md. `git status` shows that file as the only change.

**SHA-256 of CORRECTIONS.md:** `533ba38b5244837d4cab2a5529b314d963d3b870e9856dfc8cf136bd9b0e08f9`. This matches the value you expected.

Each claim in the entry against the diff:
- **"Adds a Lean 4 formalization (`lean/`)":** confirmed. The commits since v1.0.0 add `lean/`.
- **"a table in the README and a *Formal verification* section in the paper that say what it covers":** confirmed. The README has the three-column table, its notes paragraph and the Lean bullets. The paper has `\section*{Formal verification}` with Table 1. See the optional note below.
- **"a sentence on it at the end of the abstract and the README introduction":** confirmed. The last sentence of the abstract and of the README introduction is the "Several deterministic steps…" sentence in both files.
- **"two bullets in the README's *What is new* (one crediting … `formal-papers`)":** confirmed. They are the "Formal verification" bullet and the "Lean proofs … already exist in Google DeepMind's `formal-papers`" bullet under "The following are not new."
- **"the same credit in the README and the paper":** confirmed. These are the README's "Earlier formalizations" bullet and the formal-papers sentence in the paper's *Formal verification* section.
- **"No theorem, proof or other mathematical statement changed":** confirmed. `paper/sections/*.tex` are unchanged since v1.0.0. The only other main.tex changes are the running head and date line ("Draft" → "Version 1.1.0").

The rest of the diff is not part of 1.1.0, and the existing 1.0.0 entry already accounts for it. That covers the README status line, the new `## Citation` section from commit e94c6e6 (the 1.0.0 admission record), and the "Draft" → version header. The 1.0.0 entry says the tagged copy is marked as a release candidate and the living copy shows the version and DOI.

**Optional:** at v1.0.0 the README already had a two-column "Result | Status" table. Version 1.1.0 replaces it with the three-column table rather than adding a new one. A more exact wording would be: "a column on Lean in the README's table of results, with notes, and a *Formal verification* section in the paper that say what it covers". The entry's main claim, that no mathematical statement changed, is unaffected.

VERDICT: CLEAN
