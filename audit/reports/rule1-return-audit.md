## Report: proof audit of paths.tex, rule 1 and the §4 return classification

Both items check out. I reconstructed each argument on my own before reading the draft's version closely, and found no counterexample. The draft's sentences are correct but leave steps out, and below I write those steps down. I edited no project files.

### (1) Rule 1 (Lemma lem:paths-index, at the first EXAMINER-NOTE)

**The exponent bound.**
- **Labels.** Fix an exact partition π with v classes. The vertex labels enter only as row indices of the matrices O. So the label sum is a falling factorial, at most n^v.
- **Expectation.** By the orthogonal Weingarten formula, E∏O = Σ_{σ,η} δ_σ(x) δ_η(a) Wg(σ,η). Here σ must pair half-edges inside classes of π, so it respects types. η respects types because each O is integrated separately.
- **Inner sum.** Contracting the inner indices gives a product of traces of words in A and Aᵀ, one per loop of η∪β. This is at most C·n^{loops(η,β)}.
- **Weingarten size.** Write G = n^r(I+E), where the entries of E are n^{−dist}. The (σ,τ) entry of E^k is at most (#matchings)^k · n^{−max(k, dist(σ,τ))}, by the triangle inequality. So the inverse Gram matrix is O(n^{−r−dist(σ,τ)}), uniformly for fixed r. This is the correct real-orthogonal bound, consistent with the Collins–Matsumoto bound for matchings. Distances add over the two types because σ and η respect types. β need not respect types, but the triangle inequality holds on the space of all matchings of the 2d half-edges, so this does no harm.
- **Total.** The exponent is v − s − d − dist(σ,η) + loops(η,β) = v − s − dist(σ,η) − dist(η,β), as the draft states.
- **Switch distance.** It is a metric. A switch changes the loop count with a fixed matching by −1, 0 or +1. Switching two pairs on different loops merges them (−1). On one loop, one reconnection splits it (+1) and the other keeps one loop with a reversed segment (0, the non-orientable "twist").
- **Sign.** Each class of π is a union of components of α∪σ, so v ≤ loops(α,σ), and dist(α,β) = d − s. Hence the exponent is at most −[dist(α,σ) + dist(σ,η) + dist(η,β) − dist(α,β)] ≤ 0.

**Exponent zero implies noncrossing and no joined cycles.** Exponent zero forces two things: v = loops(α,σ), and σ on an α–β geodesic. The condition on η (that σ–η–β is also geodesic) is not needed for this conclusion, so the gap the EXAMINER-NOTE flags is harmless. I have two independent proofs.
- **(a) Draft's route, completed.**
  - On any shortest path β→σ, each step raises loops(·,α) by exactly one. The total rise is loops(σ,α) − s = dist(β,σ), and no step can do better than +1.
  - So every step is the splitting switch inside a single loop. That switch cuts the loop's traversal sequence into two contiguous arcs, and each new loop keeps the induced order.
  - By induction, the loops of μ∪α stay the blocks of a noncrossing partition of each cycle's half-edges. A split of block B into two cyclic intervals of B cannot interlace any other block, because by noncrossing every other block sits inside one gap of B. Splits never merge loops, so no block ever meets two cycles.
  - Since v = loops(α,σ), the vertex classes are exactly these loops. Each loop is a union of α-pairs, which are adjacent half-edges. So the induced partition of vertex positions is noncrossing within each cycle and joins no cycles.
- **(b) Euler characteristic.** α, β, σ form a 3-coloured cubic graph with 2d vertices and 3d edges. Its faces are the bicoloured loops, so χ = s + loops(β,σ) + loops(σ,α) − d.
  - The geodesic condition gives loops(α,σ) + loops(σ,β) = d + s, so χ = 2s.
  - The graph has c ≤ s components and χ ≤ 2c. So c = s, meaning σ joins no cycles, and every component is a sphere. A non-orientable component would have χ ≤ 1, which rules out the twisted real-orthogonal configurations.
  - On each sphere, the σ edges lie in the disc complementary to the α∪β face, so they are noncrossing chords. Contracting the α-pairs keeps them noncrossing. Components of a noncrossing chord diagram form a noncrossing partition.

**Across the two types L and R.** Both arguments ignore types, so the partition of all typed vertex positions is noncrossing. In particular an L-class and an R-class cannot interlace at exponent zero.

**Brute-force check.** I ran (scratch file), ignoring types, which is a superset of the type-respecting partitions.
- Coverage: every cycle structure with d ≤ 6 edges, every set partition π of the vertex positions, and every σ inside π. For each π the exponent is v − s − min_σ dist(σ,β), since the best η is σ or β.
- Result: no positive exponent anywhere. The partitions with exponent zero are exactly the noncrossing ones that join no cycles: 132 for a single 6-cycle, 25 for [3,3], 28 for [4,2], and so on, matching products of Catalan numbers. No crossing or cycle-joining partition reaches zero.

**Suggested repair.** Replace the last two sentences with step (a) above, or with (b). Add one sentence that η plays no role in the characterization.

**Outside scope.** The "elementary proof" that invariant tensors are spanned by pair tensors (the "rotate halfway" step) is a sketch. It is the classical first fundamental theorem for O(n), so citing the Weingarten calculus (Collins–Śniady 2006 / Collins–Matsumoto) would remove any doubt. I did not audit that sketch line by line.

### (2) §4 return classification (proof of Lemma lem:paths-mult, at the second EXAMINER-NOTE)

**Setup I derived.** Fix a class C of equalities between A's vertices and w's vertices within one copy. Then E|X_C|²₂ is a sub-sum of exact partitions of the cycle x –A₁→ u –w₁→ z –w₂ʳᵉᵛ→ u′ –A₂ʳᵉᵛ→ x. This is a normalized trace of simple-path realizations, so rules 1 and 3 apply, and so does Lemma lem:paths-triple, as its proof requires. A leading partition is therefore noncrossing, and every marked cell appears exactly twice.

**Reverse order and isolation.**
- Shared pairs (a_i = r_j) are chords between A₁ and w₁. Noncrossing makes them nested around u, which is the "reverse traversal order" claim.
- Take the outermost return a_{i₀} = r_{j₀} = x*. Its interior is the open arc through u. Any other class with points both inside and outside that arc would interlace the class of x*, so no interior label appears outside.
- No interior position carries label x*: on A that would repeat a_{i₀}, and on w it would repeat r_{j₀}, contradicting simplicity.
- The label x* may also occur outside the arc, for example in copy 2. That is allowed and causes no harm.

**No straddling mark.** Suppose a mark on A₁ goes from interior a_i to exterior a_{i′} with i′ < i₀.
- Its partner carries the same cell. Its endpoint with the interior label must be inside the arc, so the partner is in copy 1; copy 2 lies entirely outside.
- The partner is not on A₁, because a simple path has no repeated marked cell. So it is on w₁, with exterior endpoint r_{j′} labelled label(a_{i′}).
- That endpoint cannot be at x*, since a_{i′} ≠ a_{i₀}, so j′ > j₀. Then a_{i′} = r_{j′} is a shared pair outside the outermost return, a contradiction.
- The case of a mark starting on w₁ is symmetric.
- A mark lying wholly in the return has two endpoints of different types. At most one of them carries label x*, so it has a strictly interior endpoint. Its partner is then in copy 1 on the opposite factor.

**Bare letter A = y.**
- The outer mark has cell (x, u) and u is strictly interior. If i₀ > 0, then x would be strictly exterior and the outer mark would straddle. So i₀ = 0 and x* = x.
- The partner lies on w₁ with labels u and x. By simplicity of w those labels occur only at r₀ and r_{j₀}, so the partner is a mark spanning exactly [r₀, r_{j₀}].
- Every mark that encloses it also starts at r₀. Such a mark either straddles (end beyond j₀) or has the same endpoints, which would be a repeated cell; the latter is impossible because the inside of a letter may not be a bare letter.
- So the partner is the outermost mark starting at r₀, which is the first top-level letter. If w starts with a deterministic edge, no partner exists and the class vanishes.
- The return is a closed, isolated sub-cycle, so the anchor argument identifies that letter as yᵀ. All its vertices are anchors, since every vertex of a basis string is a mark endpoint or a path endpoint. So C is the full reverse retrace. Partial overlaps with a proper subtree cannot occur at leading order.

**Deterministic A = D.**
- A has only the vertices x and u, so x* = x.
- No marks of w lie in the return, because a partner would have to be on A₁, which has none. No mark straddles.
- So r₀…r_{j₀} contains no letter. Since two deterministic edges cannot be consecutive, j₀ = 1 and the first edge of w is a deterministic D′.
- The return term is Σ_{u≠x} D_{xu} D′_{ux}, which tends to τ(DD′) uniformly. The types force D′ = Dᵀ among the basis edges P°, Q°, S̃, S̃ᵀ, and the normalized squared norm is 1, so "factor one" is correct. If the end types differ, no return is possible.

**Return class.**
- Cutting the doubled cycle at x by rule 2 gives E|X_ret|² → 1 and E⟨X_ret, w′⟩ → 1. Hence E|X_ret − w′|²₂ → 0 (with τ(DD′)w′ in the deterministic case).
- From the exact identity ξ_c² = 1 + κξ_c, the κξ_c terms are single cells. Pairing them across copies would identify interior labels with exterior ones, so they vanish at leading order.
- If the tail is empty, both returns hang on the base x; with the tail, the class of x is {x, r_{j₀}, r′_{j₀}}. This is consistent with the draft.

**Suggested repairs.**
1. State the EXAMINER-NOTE sentence precisely: "the sum X_ret over the full-retrace class satisfies E|X_ret − c·w′|²₂ → 0, with c = 1 for a bare letter and c = lim τ(DD′) for a deterministic edge."
2. Add the clause "the exterior endpoint is not at x*, by simplicity" to the no-straddling argument.
3. Add the clause "an enclosing mark of the partner also starts at r₀" to the identification of the first top letter.

**Dependencies.**
- Item (2) rests on the anchor argument in Lemma lem:paths-orthonormal. I spot-checked its core: partners lie on the other path, order is preserved, the nesting structures correspond, and there is one deterministic edge between successive anchors, giving factor ⟨D, D″⟩. I did not audit that lemma fully.
- Item (2) also uses Lemma lem:paths-triple on the squared-norm cycle. That use is legitimate because the cycle is a trace product of the four simple-path factors A₁, w₁, w₂, A₂.

STAGE: PROOF-AUDIT (paths.tex rule 1 and §4 returns)

VERDICT per item:
- (1) Rule 1, the exponent bound, the Gram-inverse estimate O(n^{−r−dist}), and "exponent 0 ⇒ noncrossing and no cycle joining", including across types: **VERIFIED**. The write-up is terse; the repair is to insert argument (a) or (b) above.
- (2) §4 classification of returns (outermost return, no straddling marks, partner = first top letter, deterministic case = one edge): **VERIFIED**, conditional on the anchor argument of Lemma lem:paths-orthonormal, which I spot-checked but did not fully audit. The three wording repairs above are recommended.

EVIDENCE: two hand derivations for item (1), and the brute-force enumeration in (scratch file) (all cycle structures with d ≤ 6, zero failures, zero-exponent counts equal products of Catalan numbers). A hand derivation for item (2). No numerics for item (2).

COVERAGE: lines 25–80 and 82–141 of paths.tex; §1 of paper/main.tex; §§2–4 of (local file) Not audited: the sketch of the invariant-tensor spanning proof, the derivation of rule 2, Lemma lem:paths-triple beyond checking that it applies here, the Gaussian section, the coupling section, and the clipping section.

RESOURCES: one Python script run in a virtual environment, single core, a few CPU seconds, no matrices.
