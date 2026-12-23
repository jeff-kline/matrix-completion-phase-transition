# From average dual error to exact interpolation by thinning

Private proof candidate. 23 December 2026. The proof uses independent thinning by a fixed amount. It avoids a largest-singular-value universality theorem for nonlinear iterates.

## 1. Setting and claim

Use the bases of [paths.md](paths.md). Equivalently, take independent full Haar U,V, and insert an independent k-by-k Haar matrix O in the nonzero block of the polar signal S, so S=U₁ O V₁ᵀ. The complementary projections P,Q are unchanged. Multiplication of the first k columns of U by O preserves the joint model. Let B be the orthogonal projection X↦PXQ on matrix space. The mask M erases independent entries with fixed probability p₀∈(0,(1−a)²), independently of these variables. Let R restrict to its erased set I. Thus RᵀR=M. Use |·|₂=‖·‖F/√n.

Suppose for any arbitrarily small fixed η>0 one can choose a fixed polynomial computation making a normal block Z=BZ, with probability tending to one satisfying

    ‖Z‖op ≤ c < ∞,       |r|₂ ≤ η,       r=M(S+Z).

Here c is fixed independently of η. The computation uses linear combinations, S, B, M and odd singular-value polynomials (finite sums of X(XᵀX)^j), with fixed coefficients. In particular r is an odd polynomial in O. The same M may be reused. The index rules are equivariant under independent row and column permutations, with M permuted as well. The zero-filled r is supported in I.

Suppose G=R B Rᵀ has minimum eigenvalue ≥g>0 with probability tending to one. For any fixed θ∈(0,1), retain each erasure independently with probability θ. For every fixed ε>0, with high probability there is a normal Z' of norm strictly below c+ε such that S+Z' vanishes on the retained erasures. The final mask has independent erasure rate θp₀. We prove this by first fixing η and finally taking η arbitrarily small. Constants in the error terms tending to zero with n can depend on the entire chosen polynomial. Constants multiplying the limiting η cannot.

## 2. Uniform polynomial bounds

Write E_O for expectation over O conditional on the full frames and mask. All bounds in this section are uniform in those frames and in the particular binary mask. For the outer bases use the Frobenius metric, and for maps between matrix spaces use Euclidean operator norm unless specified otherwise.

Every fixed intermediate odd matrix has bounded operator norm moments of each fixed order. Also its ambient derivative in O, as a map between Frobenius spaces, has bounded moments of operator norm. Each matrix has an operator norm bound by a fixed constant outside an exponentially unlikely event. Here is a proof. S has norm one and is linear isometric in O. All fixed linear maps M and B have Euclidean norm at most one. Matrix polynomial steps have Frobenius Lipschitz bounds on bounded operator balls, by telescoping. Inductively truncate each preceding output to a sufficiently large fixed operator ball by metric projection, which is 1-Lipschitz in Frobenius distance. The next matrix computed this way is uniformly Lipschitz in O. For unit vectors x,y apply [Meckes, Theorem 5.17](https://case.edu/artsci/math/mwmeckes/elizabeth/Haar_book.pdf#page=159) on each component to the scalar xᵀ X y. Its component mean is exponentially small. Indeed the original polynomial is odd, and all its monomials have the same expectation on both components by flipping an unused row when the degree is less than k. Truncation changes only an exponentially small event and all untruncated magnitudes are at worst polynomial in n by Frobenius estimates. Two 1/4-nets of size at most 9ⁿ and concentration at a sufficiently large fixed constant give the next exponentially good bound. Differentiating the untruncated operations now gives the derivative claim. All bounds on each component are uniform. In particular

    E_O max_i |r_i|^s = O_s((log n/n)^(s/2)),      E_O r_i² ≤ C/n          (1)

for each fixed positive s in the first bound, by the same Lipschitz truncation, scalar tails and a union bound. Use the single scalar without the union bound for the second bound.

For a fixed unit tangent direction in the two outer frames, the directional derivative of each odd output has the same moment bounds, including the scalar second moment O(1/n). To see this, augment the computation by its differentiated operations. The derivative of S is a bounded linear image of O, and that of B is a sum of bounded left and right multipliers. All these bounds are uniform in the direction. Differentiation preserves oddness. The preceding induction applies unchanged to the finite augmented computation, allowing any fixed odd products with transposes of earlier matrices.

## 3. From average to uniform conditional cell variances

Put w_i=n E_O r_i². These numbers are bounded by (1). As functions of the two frames with M fixed, they have a bounded Lipschitz constant on each pair of components. Differentiate w_i and apply Cauchy–Schwarz using (1) and its directional version. A tangent bound suffices for geodesic concentration, or use the fixed metric comparison on each component. The component means coincide since a flip of any complementary column changes the component without changing S,P,Q. By Haar concentration and a union bound,

    max_i |w_i − E_{U,V} w_i| → 0 in probability.

In this formula the mask is still fixed inside the frame average. We give a dimension-independent argument to control its randomness.

**Elementary polynomial fact.** A real multilinear polynomial f of independent Bernoulli(p₀) bits, of fixed degree D, bounded in absolute value by C on the entire cube and invariant under a permutation group with every variable orbit of size at least h, satisfies Var f=O_{C,D,p₀}(1/h). To prove it, expand about p₀ in standardized variables. Its multilinear extension has the same bound on a fixed symmetric box about zero in those variables. For each homogeneous part, interpolation on a fixed line segment in the box bounds its supremum on the unit cube by a constant depending only on the stated parameters. Polarization gives the same kind of bound for the associated symmetric j-linear form on j separate unit cubes. Feed independent signs into its last j−1 arguments, then maximize over the first cube. The expected sum of absolute values of the resulting coefficients is bounded. Each such coefficient has L¹ norm at least a fixed multiple of its L² norm by the fourth-moment inequality for fixed-degree sign polynomials and interpolation. Its L² norm is the Euclidean norm of the corresponding first-index slice of the coefficient tensor, by orthogonality. Hence the sum of slice norms is bounded. Slice norms are invariant on each variable orbit, so each is O(1/h) and the sum of their squares is O(1/h). Multiplication by j! converts the latter to the squared coefficient sum in the ordinary distinct-subset basis. Summing over j≥1 proves the fact.

For clarity, the fixed-moment inequality used here and below follows by reducing to multilinear form on two-point variables. For each fixed integer s≥2 and centered standardized two-point variable ξ there is a constant C_s with E(a+bξ)^(2s)≤(a²+C_s b²)^s for all real a,b, by expansion, centering and elementary Young inequalities. Split off one bit and apply Minkowski in L^s to the two squares. Induction bounds the squared L^(2s) norm by the sum of squared coefficients weighted by C_s to their degrees. This also upgrades the preceding variance bound to a centered 2s-th moment O(h^(−s)).

Condition on cell i being erased, and use this fact on f=E_{U,V} w_i. It is a bounded fixed-degree polynomial in the remaining mask bits after multilinearization. The group of row and column permutations fixing i has smallest remaining orbit size n−1. Taking s=4 and a union bound over n² choices gives

    max_{i∈I} |w_i − n E(r_i² | i∈I)| → 0 in probability.

The scalar expectation is the same for all i. Since r vanishes off I, n E(r_i² | i∈I)=E |r|₂² / p₀ ≤ η²/p₀+o(1), by the assumed good event and uniform integrability from §2. Therefore

    max_{i∈I} n E_O r_i² ≤ η²/p₀ + o_P(1).                          (2)

This is a statement before drawing the relative orientation. The pointwise maximum of the actual errors need not be this small.

## 4. Conditional variance matrices after drawing the orientation

Condition on the two frames and the initial mask on the gap event. Let

    L=B Rᵀ G⁻¹,       X_i=reshape(L e_i),     i∈I.

Here L maps into n-by-n normal matrices, R L=I on erased coordinates, and ‖L‖²≤1/g since LᵀL=G⁻¹. Thus D_i=X_i X_iᵀ satisfies 0≤D_i≤g⁻¹I and Σ D_i≤(n/g)I by the partial trace of LLᵀ. The same bounds hold for D_i=X_iᵀX_i. Set V=Σ r_i² D_i in either case. By (2),

    ‖E_O V‖ ≤ η²/(p₀g)+o_P(1).

In fact ‖V−E_O V‖→0 in probability. The following fourth-moment proof retains the operator norm. Write A=V−E_O V and J for the ambient derivative of r with respect to O. For ambient coordinates u put H_u=∂_u V. As positive operators,

    Σ_u H_u² ≤ 4 ‖J‖² Σ_i r_i² D_i² ≤ (4/g) ‖J‖² V.

This follows by testing on a vector and applying Jᵀ to the list of vectors r_i D_i x. Put K=‖Σ H_u²‖. By (1), the deterministic partial trace bound and the derivative moments, E_O K²=O(log² n). Apply the Haar Poincaré inequality entrywise with constant C/n, valid here also for V and A² on the full group by the unused-row observation. A proof for these fixed-degree polynomials is in [the earlier checks](../checks.md). For vector tests of A this gives E_O A² ≼ (C/n) E_O Σ H_u², hence its norm is O(log n/n). Next apply it to A² with Frobenius loss. Using ordinary unnormalized trace,

    E_O tr A⁴ ≤ tr (E_O A²)² + (C/n) E_O Σ_u ‖A H_u + H_u A‖F²
               ≤ O(log² n/n) + (C'/n) E_O [K tr A²].

Since (tr A²)²≤n tr A⁴, solving this quadratic inequality gives E_O tr A⁴=O(log² n/n). This proves the assertion. In particular both variance matrices have norm at most η²/(p₀g)+o_P(1). No independence of their summands is used.

## 5. Fresh thinning

Let T_i be the independent retention indicators, of mean θ, drawn last. Add to Z the normal correction

    Δ= − Σ_{i∈I} (T_i−θ) r_i X_i /(1−θ).

Since R L=I, this cancels S+Z exactly on every retained erasure. On the other cells there is no constraint. Condition on all previous variables. By symmetrizing with an independent copy of T, then inserting fair signs in the differences and using the contraction principle,

    E_T ‖Δ‖ ≤ √(π/2)/(1−θ) E_g ‖Σ_{i∈I} g_i r_i X_i‖,

where the g_i are independent standard Gaussians. Indeed contractions of sign coefficients follow by Jensen using biased sign multipliers, and replacing signs by Gaussians follows by averaging their absolute values conditional on their signs.

The two variance parameters squared of this Gaussian matrix series are the norms in §4. Its vectorized covariance norm is bounded by ‖L‖² max r_i²=O_P(log n/n) by (1). Thus [Bandeira, Boedihardjo and van Handel, Corollary 2.2 and Lemma 2.5](https://arxiv.org/pdf/2108.06312#page=10) give

    E_T ‖Δ‖ ≤ [√(π/2)/(1−θ)] [2η/√(p₀g) + o_P(1)].

The error in the cited expectation estimate is at most a universal constant times (σ v)^(1/2) log^(3/4) n, with σ the larger standard deviation parameter and v the square root of the vectorized covariance norm. This is why a bound losing √log n on the main term would be insufficient.

For each fixed polynomial take the high-probability events above and apply conditional Markov at ε. The limsup probability of **nonexistence** of a certificate of norm strictly below c+ε for the final random mask is at most 2√(π/2) η / [(1−θ)ε√(p₀g)]. That event depends only on the target and final mask. Its law is the same for every choice of polynomial. Send η to zero, keeping θ,p₀,g,c,ε fixed. This completes the repair.
