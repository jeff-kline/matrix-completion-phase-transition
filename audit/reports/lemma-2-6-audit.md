# Audit of Lemma 2.6 (Orthonormality, incl. the two-edge gap) — paths.tex lines 94–100

Target identified from the compiled PDF numbering (main.pdf: "Lemma 2.6 (Orthonormality)"): `\label{lem:paths-orthonormal}`, paths.tex l.94–96 (statement), l.98–100 (proof). The "two-edge expansion" is its second sentence (gap D,D').

## 1. Stage 1 — attack on the statement (written before reading the proof paragraph)

Exposure note: a `grep` for uses of the label printed proof line 99 before this section was written; the analysis below was formed before that grep.

Statement parts:
(a) realizations of two basis strings have normalized inner product -> delta (in probability);
(b) a string with one deterministic gap D,D' has realization within o(1) in |.|_2 of the realization with the gap replaced by the nonidentity part of DD'.

Attack lines and outcomes (all conditional on Lemma 2.2 rules 1–3 and Lemma 2.4):

1. Product table / sign conventions (exact, sympy, `table.py`). With a=k/n:
   P°P° = I + (2a-1)/sqrt(a(1-a)) P°; S°S°ᵀ = I - sqrt((1-a)/a) P°; P°S° = -sqrt((1-a)/a) S°;
   tr P° = 0 exactly, tr P°² = tr S°S°ᵀ = 1; ξ² = 1 + κξ on {0,1}. Matches the paper's claim "scalar identity + one centered/cross edge, coefficients with limits". Note tr P°³ = (2a-1)/sqrt(a(1-a)) ≠ 0 for a ≠ 1/2, so any leading segment with three or more deterministic edges would NOT vanish; the lemma must exclude such segments structurally.
2. Key structural fact (proved by hand, then checked by enumeration): in the expanded path of a basis string every vertex is a global endpoint or an endpoint of some mark (each deterministic edge at any nesting level joins string/letter endpoints or mark endpoints, since no two deterministic edges are adjacent within a string). Hence at leading order, where every mark must find a partner with the same cell on the other path (rule 3; within one simple path all mark cells are distinct), every vertex of path 1 is identified with a vertex of path 2; noncrossing on the cycle forces the identification to be monotone, so it is the order-preserving bijection, segments are 2-edge loops D_i, D_i' between the same typed vertices, types force D_i = D_i', and mark sets coincide, so the strings coincide. Same string: product of 2-edge loop values tr(DDᵀ) - tr(diag D)² -> 1.
3. Degenerate configurations: identity vs nonempty string — exactly 0 (endpoints distinct within type). [[v]] excluded by definition (ξ² = 1 + κξ would make it non-basic). Two marks sharing an endpoint (adjacent letters, nested letters with common start) — cells still distinct within a path. Transpose/backward orientation: the reversed copy traverses Dᵀ; the 2-edge loop gives tr(DDᵀ)=1 for S° as well. Bernoulli vs uniform: handled by Rule 3/Remark 2.3 (exchangeable weight, Eξ = 0 exactly with p_n = m/n²).
4. Part (b): the difference equals minus the sum, over same-type path vertices v (including the gap's own ends x,y), of the realization with the gap's middle vertex z set equal to v. The identity part of DD' contributes δ_xy, which vanishes because x≠y is enforced. For E|err_v|²: z is never a mark endpoint, so the pinch creates no new mark-cell coincidences; every forward vertex strictly between v and z must be identified with the backward copy and then interlaces the class {v,z,v',z'}, so only v adjacent to z (v = x or y, D or D' diagonal-type) survives, and that term has a single-edge loop factor tr(D) = 0 exactly.
5. Exact enumeration (`pairings.py`, given rules 1–3): all basis strings with ≤5 expanded edges (2504 strings, 449270 same-type pairs with equal mark counts): no leading pairing other than identical strings with the identity bijection. All one-gap strings with ≤5 edges (3264 strings, 7888 pinch cases z~v, general — not only monotone — matchings with a cyclic noncrossing test): every surviving partition has v adjacent to z, i.e. carries the factor tr(D)=0.

Stage 1 verdict: **NOT-BROKEN** (conditional on Lemma 2.2 and Lemma 2.4). No small-n exact Haar check was attempted: the claims are asymptotic and their content given Lemma 2.2 is combinatorial, which the enumeration covers.

## 2. Stage 2 — proof audit (paths.tex l.97–100)

Proof of (a), sentence by sentence:
- "every mark must find a partner on the other path ... by rule 3": needs distinct mark cells within one simple path. True: marks are distinct intervals whose endpoints have different types (letter insides are cross-type) and vertices are distinct within type, so distinct intervals give distinct cells. CONFIRMED.
- "All common vertices occur in the same order ... by noncrossing": classes have at most one vertex per path; on the cycle, a non-monotone pair of identifications interlaces. CONFIRMED (rule 1).
- "The deterministic gaps between successive distinct anchors have length one in a canonical string; ... successive deterministic edges could meet only at a marked boundary": this is the structural fact (every vertex is a mark endpoint or global endpoint). CONFIRMED by hand and by the ≤5-edge enumeration. "Canonical string" is undefined (means basis string).
- "Consequently the strings coincide": uses without saying that a nonidentity basis edge is determined by its end types (P°, Q°, S°, S°ᵀ). One-line omission, not an error.
- "for the same string the common anchors divide the double path into paired edges. Rule 2 gives the product of their normalized squared norms, which tends to one": each factor is the off-diagonal normalized squared norm, tr(DDᵀ) − n⁻¹Σ D_pp² → 1. CONFIRMED (table.py for tr P°² = tr S°S°ᵀ = 1).
- Empty vs nonempty: exactly 0. CONFIRMED.
- Variance: in E⟨·,·⟩², joining partitions are o(1) (rule 1); non-joining ones are in bijection with pairs of partitions of each cycle and factor (rule 2; mask weights factor because a shared cell would join the cycles). So E⟨·,·⟩² → (lim E⟨·,·⟩)². CONFIRMED (compressed in the text).

Proof of (b):
- "Common anchors split the trace into separate pairs of deterministic gaps": true because the gap's middle vertex z is the only vertex that is not an anchor (the enumeration asserts exactly one such z in every gap string). CONFIRMED.
- "A vertex strictly inside a gap cannot agree with a vertex outside the matching gap pair": z identified with any vertex u outside the segment gives classes {z,u} and {x,x'} that interlace on the cycle; z = x itself is excluded by distinctness. CONFIRMED.
- "each gap contributes the normalized inner product of the two corresponding simple deterministic paths": for the gap pair the sub-partitions are {z≠z'} and {z=z'} (noncrossing), and their sum is the inner product of the restricted 2-paths G_xy = Σ_{z∉{x,y}} D_xz D'_zy. CONFIRMED given rule 2.
- "Restrictions on the middle label remove the diagonal of D or D' when possible, which has vanishing operator norm": |diag(D)D'|₂ ≤ ‖diag D‖_op |D'|₂, and max_x |P°_xx| → 0 in probability by sphere concentration plus a union bound (the same fact is used in the proof of Lemma 2.2). CONFIRMED.
- "Removing the diagonal of DD' on like types subtracts its scalar part up to the same error": diag(cI + c'D'') = cI + c' diag(D''), where D'' ∈ {P°, Q°} and its diagonal is small in operator norm. CONFIRMED (table.py gives the exact c, c').
- "by expanding the squared difference using the gap inner products": E|r(gap) − c' r(repl)|² = (product of the other paired-edge factors, which tend to 1) × lim(⟨G,G⟩ − 2c'⟨G,D''_off⟩ + c'²⟨D''_off,D''_off⟩) = lim|G − c'D''_off|² = 0. This gives L² convergence and hence convergence in probability. CONFIRMED.

The audit's own route (Stage 1: error terms err_v, only v adjacent to z survives, and that term carries the factor tr D = 0) reaches the same conclusion by a different argument. This is an independent cross-check.

## 3. Per-claim table

| ID | claim | status | evidence | must-fix? |
|---|---|---|---|---|
| l.95 (a) | realizations of basis strings are asymptotically orthonormal, in probability | CONFIRMED (given L2.2, Rem 2.3) | Stage 1 items 2,5; enumeration of ≤5-edge strings: 0 extra leading pairings | no |
| l.95 (b) | one gap D,D' may be replaced by the nonidentity part of DD' up to o(1) in \|·\|₂ | CONFIRMED (given L2.2) | two independent routes; gap enumeration: 3264 strings, 7888 pinches, all survivors adjacent, with factor tr D = 0 | no |
| l.99 s1 | every mark is partnered on the other path | CONFIRMED | mark cells are distinct within a path | no |
| l.99 s2 | common vertices are matched in parallel order | CONFIRMED | rule 1, classes of size ≤ 2 | no |
| l.99 s5 | successive deterministic edges meet only at a marked boundary | CONFIRMED | hand proof + enumeration | no |
| l.99 s6 | hence the strings coincide | GAP (trivial) | needs: an edge is determined by its end types | presentation |
| l.99 "canonical string" | term | IMPRECISE | undefined; means basis string | presentation |
| l.99 s8 | product of paired-edge norms tends to 1 | CONFIRMED | tr P°² = tr S°S°ᵀ = 1 exactly; diagonal correction o(1) | no |
| l.99 s10 | variance tends to 0 | CONFIRMED (compressed) | joining o(1); non-joining partitions factor | no |
| l.100 s2–4 | anchors split the trace; gap interior is isolated; choices factor | CONFIRMED | z is the only non-anchor; crossing argument | no |
| l.100 s5–7 | simple 2-path ≈ off-diagonal part of DD' ≈ c'D'' | CONFIRMED | ‖diag P°‖_op → 0; exact product table | no |
| l.100 s8 | conclusion via the squared difference | CONFIRMED | expansion gives lim\|G − c'D''\|² = 0 | no |
| l.95 wording | "a string has one deterministic gap"; "nonidentity part of DD'" | IMPRECISE | "string" means basis string except one adjacent pair, at any nesting level; the nonidentity part carries its coefficient c' (for P°P°, c' = (2a−1)/√(a(1−a)), which is 0 at a = 1/2) | presentation |

## 4. Uses of Lemma 2.6 (statement as used vs as proved)

- paths.tex l.114 (before the proof of L2.7): "two-edge gap of Lemma 2.6" for D·w with w starting with D'. The concatenation term is the simple realization of a string with exactly one gap, at the top-level start, and the rest of the string is basis. This matches (b). The scalar return term c = tr(DD') is proved separately in L2.7. Consistency: DD' = cI + c'D'' with tr D'' = 0, so the two pieces sum to "multiplied in the deterministic algebra". MATCHES.
- paths.tex l.121: "anchor argument in the proof of Lemma 2.6" (inner marks agree in reverse). This is the same argument applied to a retraced segment. MATCHES.
- paths.tex l.123: "paired deterministic edges give factor one by Lemma 2.6". This is the same-string computation. MATCHES.
- paths.tex l.149 (L2.8): coordinate trace moments via L2.6 and L2.7. It needs ⟨I,w⟩ = 0 exactly for nonempty w and = 1 for w = I, plus reduction of products to basis strings (L2.7 and the Schatten/Hölder paragraph). MATCHES.
- paths.tex l.132 and dimension.tex l.38: ξ maps a non-bare cross string to its bare letter "of the same norm". This uses (a) for finite combinations; ξ∘(o(1) remainder) stays o(1) because the entries of ξ are bounded. MATCHES.
- dimension.tex l.89 (Lemma dim-bare): orthonormality, so that a bare-letter component is well defined and ξ preserves norms. This uses (a) for fixed finite combinations. MATCHES. Whether the products there reduce only to strings of the stated kind is a Lemma 2.7 / dimension-section matter, not checked here.
- paths.tex l.171 (Coupling) cites "asymptotic orthonormality". In context this is the Gaussian orthonormality of L2.8, not L2.6. NOT A DIRECT USE.
No use requires a quantifier, error term or string class beyond what is proved. Only top-level gaps are used; the lemma also covers gaps inside letters.

## 5. Coverage

Checked: statement (a) and (b); every sentence of the proof (l.99, l.100); the product table and coefficients (exact); mark-cell distinctness; the structural anchor fact; noncrossing forcing (exact enumeration up to 5 expanded edges, given rules 1–3); diagonal-removal operator-norm step; squared-difference conclusion; variance step; all six citing locations.
Not reached / out of scope: Lemma 2.2 itself (rules 1–3, including the precise meaning of "one normalized trace for each segment" in rule 2 for loops of three or more edges, where the exact all-distinct value differs from the plain trace — e.g. a 4-edge P° loop). Lemma 2.6 uses rule 2 only for 2-edge loops and for the gap pair, where both readings agree. Also out of scope: Remark 2.3 (uniform vs Bernoulli), Lemma 2.4 (not needed for 2.6: cells occur at most twice in a two-path cycle, and triple coincidences in the variance join cycles), and the sphere-concentration bound max_x|P°_xx| → 0, which is standard and asserted in the proof of L2.2.

## Final block

STAGE: INITIAL + PROOF-AUDIT
VERDICT: VERIFIED, for Lemma 2.6 as stated and as used, conditional on Lemma 2.2 (rules 1–3) and Remark 2.3, which are outside this audit.
EVIDENCE: exact sympy product table (table.py); exact combinatorial enumeration of leading partitions given rules 1–3 (pairings.py): 2504 basis strings, 449270 pairs, 0 spurious leading pairings; 3264 one-gap strings, 7888 pinch cases, all survivors carry tr D = 0; two independent proofs of (b).
COVERAGE: section 5.
DEPENDENCIES: Lemma 2.2 rules 1–3 (noncrossing, factorization at cuts, mask weights); Remark 2.3; sphere concentration for the diagonals of P°, Q°.
ERRATA — correctness: none found. Presentation: (i) "canonical string" is undefined (basis string); (ii) "strings coincide" omits that an edge is fixed by its end types; (iii) the second sentence of the statement should say what "string with one gap" means (a basis string except for one adjacent deterministic pair, at any nesting level) and that the nonidentity part carries its coefficient c' (which can tend to 0, e.g. P°P° at a = 1/2); (iv) the variance step is compressed.
EXPOSURE: main.tex (full, incl. abstract), sections/paths.tex (full), main.pdf text (numbering only), dimension.tex l.30–45 and l.80–95, grep hits in geometry.tex l.58, l.116 and repair.tex l.6, l.16. No private/, audit/reports/ or review files were read. The grep for uses showed proof line 99 before Stage 1 was written down; the Stage 1 analysis predates it.
RESOURCES: about 55 s of single-core CPU (sympy table under 2 s, enumeration about 49 s at size 5).
