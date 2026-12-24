# Focused audit: Lemma 2.2 (Index rules), rule 2 — "one normalized trace for each segment"

STAGE: FOCUSED PROOF-AUDIT
VERDICT: SAFE. The ambiguity does not carry any result. Only the wording needs fixing.

## 1. What rule 2 must mean, and what its proof shows

- **Correct reading (recursive / cumulant).** The leading contribution of an exact noncrossing partition π equals the product of the leading contributions of the induced exact partitions on the two cut segments. Each segment carries its own 1/n, i.e. it is normalized like a trace. If you iterate the cut at every coincidence, every final segment has all-distinct vertices. Its value is then the leading part of the all-distinct normalized sum. For a single Haar-conjugated family that value is the free cumulant. In general it is the Möbius inverse, over type-respecting noncrossing vertex partitions, of the plain traces. It is not the plain normalized trace τ of the product of its edges.
- **The proof supports this reading.** In paths.tex:74 the plain-trace product is proved for non-exact identifications: equalities are imposed and nothing else is excluded. paths.tex:76 then passes to exact partitions by subtracting stricter identifications. It shows that noncrossing coarsenings at a cut correspond bijectively to pairs of noncrossing coarsenings on the two segments with the base classes glued, and uses induction. I checked that induction: Exact(σ) = N(σ1)N(σ2) − Σ_{(π1,π2)≠(σ1,σ2)} E(π1)E(π2) = E(σ1)E(σ2). It is sound. It proves exactly the recursive reading.
- **The plain reading is false** for segments of four or more edges. It would also contradict the paper's own Lemma 2.6, gap clause (see the checks below).
- **Refinement of the concern: three-edge segments are harmless here.** Every like-type edge in the paper's basis is centered: τ(P°) = τ(Q°) = 0, and the nonidentity parts (DD')° are centered too. Any nontrivial noncrossing partition of a 3-cycle splits off a 1-edge loop, whose value is τ(edge) = 0. So plain trace and all-distinct value agree for every 3-edge loop of basis edges. The first discrepancy is at four edges. (For general bounded A, as in the lemma's own hypothesis, 3-edge loops do differ.)

### Exact computations (sympy, symbolic in a)

Script: checks/rule2/cumulants.py. It ran in 3.2 s of CPU.

The model uses the paper's definitions: P° = (P−(1−a)I)/√(a(1−a)), Q° likewise, S° = S/√a. Traces are deterministic in the diagonal coordinates. Leading exact contributions come from the paper's non-exact factorization followed by Möbius inversion over type-respecting NC partitions.

| loop | all-distinct value | plain τ | plain − correct |
|---|---|---|---|
| P° (1 edge) | 0 | 0 | 0 |
| P°P° | 1 | 1 | 0 |
| P°P°P° | (2a−1)/√(a(1−a)) | same | 0 |
| S°S°ᵀP° | −√((1−a)/a) | same | 0 |
| P°P°P°P° | (1−5a+5a²)/(a(1−a)) | (1−3a+3a²)/(a(1−a)) | **2** |
| S°S°ᵀS°S°ᵀ | (1−2a)/a | 1/a | **2** |
| P°S°S°ᵀP° | (1−2a)/a | (1−a)/a | **1** |
| S°S°ᵀP°P° | (1−2a)/a | (1−a)/a | **1** |
| P°S°Q°S°ᵀ | (1−a)/a | same | 0 (no identification avoids a 1-loop) |
| P°S°Q°Q°S°ᵀ | √(1−a)(2a−1)/a^{3/2} | −(1−a)^{3/2}/a^{3/2} | −√((1−a)/a) |
| P°⁵ | (2a−1)(7a²−7a+1)/(a(1−a))^{3/2} | (2a−1)(2a²−2a+1)/(a(1−a))^{3/2} | nonzero |

**Cross-check against Lemma 2.6, gap clause.** The claim is that simple(DD') ≈ nonidentity part of DD'. Under the correct reading, ⟨simple(DD'), simple(DD')⟩ = κ₄(all-distinct 4-loop) + κ₂·κ₂ (the middles equal).

| gap | correct value | target ‖(DD')°‖² | plain reading gives |
|---|---|---|---|
| D = D' = P° | (2a−1)²/(a(1−a)) | (2a−1)²/(a(1−a)) ✓ | (2a−1)²/(a(1−a)) + 2 ✗ |
| D = S°, D' = S°ᵀ | (1−a)/a | (1−a)/a ✓ | (1+a)/a ✗ |
| D = P°, D' = S° | (1−a)/a | (1−a)/a ✓ | 1/a ✗ |

The 3-loop pairings ⟨simple(DD'), (DD')°⟩ also match the targets exactly.

So the paper's Lemma 2.6 is right under the recursive reading and would be false under the plain reading.

## 2–3. Every use of rule 2, with a verdict for each

| location | segments that occur at leading order | reading used | outcome | must-fix? |
|---|---|---|---|---|
| Lemma 2.2 statement and proof (paths.tex:32, 74–76) | general | the proof derives the recursive reading | statement wording ambiguous; proof correct | wording only |
| Lemma 2.6, first part (paths.tex:99) | Every vertex of a basis string is a mark endpoint or a path endpoint, because there are no two consecutive deterministic edges. Rule 3 forces every mark to be matched, so all vertices are anchors and every segment is a 2-edge loop (D, Dᵀ). | "product of normalized squared norms" = τ(DDᵀ) = 1. This equals the all-distinct κ₂ = τ(DDᵀ) − τ(D)² because the edges are centered. | SAFE | no |
| Lemma 2.6, variance (paths.tex:99) | separate cycles only (first sentence of rule 2) | n/a | SAFE | no |
| Lemma 2.6, gap clause (paths.tex:101) | 4-edge all-distinct segment (gap vs gap, middles unmatched), 2+2 (middles matched), 3-edge (gap vs (DD')° edge) | Gap factor = "normalized inner product of the two simple deterministic paths", i.e. a sum over exact partitions inside the gap pair. It is then evaluated by a direct matrix argument: simple(DD') = offdiag(DD') + o(1), offdiag(DD') = DD' − τ(DD')I + o(1). It is never evaluated as a plain trace. | SAFE; the values were verified exactly above | no |
| Lemma 2.7, deterministic return (paths.tex:117–123) | Return with x = w_t and t ≥ 2 has an interior mark endpoint that cannot be matched (the opposite path D has no marks), so it is o(1) by rule 3. The surviving return is the 2-loop (D, D'). | c = τ(DD'), which equals κ₂(D, D') since τ(D) = τ(D') = 0 | SAFE | no (see the side note below) |
| Lemma 2.7, bare-letter return (paths.tex:121–123) | Fully retraced letter. All vertices are anchored in reverse, so it is a tree of 2-loops (D, Dᵀ), each with value 1. Mark cells are doubled, weight E ξ² = 1. | 2-edge only | SAFE | no |
| Lemma 2.7, other classes | shown to vanish via rules 1 and 3; no segment values used | n/a | SAFE | no |
| Diagonal removal (paths.tex:92) | 1-edge loops P°_xx, value τ(P°) = 0 | 1-edge only (plain = correct) | SAFE | no |
| Lemma 2.3 (No triple marks); Remark 2.x (uniform); bounded Schatten moments (paths.tex:126); Remark paths-polynomial (paths.tex:184) | rule 1 only | n/a | SAFE | no |
| Lemma 2.8 (Gaussian calculus) and §2.5–2.7 | Gaussian integration by parts and coupling; rule 2 not used. Coordinate side via Lemmas 2.6–2.7. | n/a | SAFE | no |
| geometry.tex:116 (Lemma geom-transfer) | cites Proposition (Comparison) only | n/a | SAFE | no |
| dimension.tex:34–93 (Lemmas dim-moments, dim-filter, dim-bare) and 155–159 | Moments come from the Gaussian realization (IBP, i.e. Lemma 2.8) and from the multiplication rules (Lemma 2.7). No segment evaluation. | n/a | SAFE | no |
| repair.tex:16 | only cites "equivariance" of the index rules; its moment bounds come from Meckes concentration, not rule 2 | n/a | SAFE | no |
| threshold.tex | no reference to Section 2 index rules | n/a | — | no |

## EVIDENCE

- paths.tex:76 passes explicitly from non-exact to exact partitions by Möbius subtraction, so the proof establishes the recursive reading.
- Every leading segment in Lemmas 2.6 and 2.7 has at most two edges, with one exception: the gap pairs in Lemma 2.6. Those are evaluated as simple-path inner products through a matrix approximation, not as plain traces.
- The exact sympy identities above confirm that the gap-clause values hold under the correct reading and fail under the plain reading. Under the plain reading the three gap values would be off by 2, by (1+a)/a − (1−a)/a = 2, and by 1/a − (1−a)/a = 1.

## COVERAGE

- All of paths.tex was read.
- grep over main.tex and all five sections for paths refs, lem:paths-index, "rule", "index", "normalized trace", "segment", "noncrossing" and "cumulant". The relevant passages of dimension.tex, repair.tex and geometry.tex were read.
- Not re-derived: the uniform diagonal concentration and the deterministic-return estimate beyond the segment values. These were out of scope.

## ERRATA

**Correctness errata:** none.

**Presentation erratum.** Proposed replacement for rule 2, paths.tex:32. The same text is duplicated in audit/inputs/paths.md:23.

> "The leading contributions factor over separate cycles. If two positions on one cycle agree, cut there into two closed segments. In a noncrossing partition the induced exact partitions in the two segments have a common boundary label, and the leading contribution is the product of their leading contributions, each segment normalized as a trace. Cutting at every coincidence leaves segments with all vertices distinct; the leading contribution of such a segment is the limit of its normalized all-distinct sum, which is not in general the normalized trace of its product (it differs by the noncrossing coincident terms, first for segments of four edges when all edges are centered). For segments of at most two centered edges it equals the normalized trace, $\tau(DD')$ for two edges."

Optionally, after paths.tex:74, add one sentence saying that the all-distinct values are the Möbius inverses of the traces over noncrossing partitions.

**Side note, presentation, not load-bearing.** paths.tex:123 says "the inner product with w′ and the squared norm each have limiting expectation one". This is literally true only when c = 1. For a general deterministic pair (D, D') the limits are c and c². Suggested wording: "have limiting expectations c and c²".

## EXPOSURE

This auditor is not blind. It received the concern and its framing from the coordinator, and the context includes the user's memory index. I did not read private/, audit/reports/ or reviews. I saw only grep hit lines from ADMISSION.md, audit/approved-prose and audit/inputs.

## RESOURCES

Opus 5.5 subagent. One sympy script, about 3.6 s wall time, one core. Exact symbolic computation only.
