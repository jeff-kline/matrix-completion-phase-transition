# Beyond the nuclear threshold at half rank

Private proof candidate, 23 December 2026. This extension uses only fixed polynomials, an independent reserve of observations, and one convex optimization. It assumes the coordinate calculation in [paths.md](paths.md) §§2–5 and the variance estimates in [repair.md](repair.md). No Gaussian projection coupling is needed here.

## 1. Statement

Take k/n→1/2. For **every fixed observed fraction b>3/4**, there is a constant d_b>0 and a data-only randomized procedure with the following property. For independent real Haar frames and every fixed positive spectrum with entries in [1−d_b,1+d_b], let X=U₁ΣV₁ᵀ. The observation model is uniform count with that limiting fraction, or independent sampling. With probability tending to one, X is the unique optimizer of

    minimize ‖Y‖* − ⟨A,Y⟩ subject to agreement with the observed entries.

The matrix A is computed from a subsample by a fixed number of degree-five iterations. The number and coefficients may depend on b. The pairing is ordinary trace pairing. There is constant sharp growth in Frobenius distance on the feasible space. In a real-arithmetic model with SVD this gives polynomial-time approximation to any prescribed Frobenius tolerance. No assertion of exact finite-bit output for a continuous target is intended. A known overall scale can be divided out.

The dimension fraction at rank k is k(2n−k)/n²→3/4. This result allows a full interval of nonzero singular values for each fixed observation slack. The width is not uniform as b decreases. It includes arbitrarily split, simple spectra. The objective is convex but depends on the observations, which distinguishes it from an orthogonally invariant norm.

## 2. The filter at the limiting rank ratio

Choose a fixed pilot observation rate β strictly between 3/4 and b. Write Ω for an independent Bernoulli(β) pilot mask, M=I−Ω, and q²=(1−β)/β. For a positive scalar v put

    m=1/2+v,     x=1/(2m),     t=1−x=v/m,
    D=1−3x³+4x⁴−x⁵−x⁶,       ρ=t(1+x⁶/D).

For an argument Z write Y=Z/√m, and use [Y]^j for the singular polynomial Y(YᵀY)^((j−1)/2) when j is odd. Set

    R = [Y]^5 − 4[Y]^3 + (3+x³) Y,
    L = (v/√m) [Y + (x³/D) R],       V_v(Z) = Z−L/ρ.

Starting with Z₀=ΩX/β and v₀=q²/2, use

    A_i = V_{v_i}(Z_i),
    Z_{i+1} = A_i + Ω(X−A_i)/β,      v_{i+1} = q² v_i (1/ρ_i−1).

Here ρ_i is evaluated at v_i. The output A is an A_i before observation replacement. All data operations use just the pilot and its locations.

For the exactly flat pilot target S=U₁V₁ᵀ, in the limiting string algebra of paths.md the initial Z₀ equals S plus a bare-letter combination N of squared norm v₀. Indeed Ω/β=I−qξ. Suppose at any fixed step Z=S+N where N is a linear combination of bare letters of squared norm v. For calculating trace moments the combination has the law of a square real iid Gaussian of variance v/n independent of the deterministic algebra. This follows either by the creation rule or by the Gaussian realization in paths.md §5. Coefficients and normalized traces here are limiting, since k/n tends to 1/2.

Here is the required scalar calculation. Write m_j for the normalized j-th moment of the singular values of Y. The even moments are

    m₂=1,  m₄=2,  m₆=5−x³,  m₈=14−8x³+2x⁴,
    m₁₀=42−45x³+20x⁴−x⁵.

For verification form the symmetric dilation of Y. The deterministic part has even moments (2x)^j/2 at order 2j for j≥1, with odd moments zero. The Gaussian off-diagonal part has variance parameter t. In a moment expansion, paired Gaussian occurrences must be noncrossing at leading order, and each innermost closure takes the scalar trace on the opposite block. Both diagonal block traces for a contiguous even power coincide by the two singular spectra, and an odd power is off diagonal. Thus if F(z)=1+Σ m_{2j} z^{2j}, the interval after a Gaussian opening contributes t z² F(z) on closure. Reading a word from the outside, every deterministic factor left outside the Gaussian pairs has a sequence of such closed intervals in each gap including both ends. Equivalently

    F(z)=Σ_{j≥0} d_{2j} z^{2j} (1−t z² F(z))^(−2j−1),
    d₀=1,    d_{2j}=(2x)^j/2 (j≥1).

This formal recursion produces the displayed coefficients by successive substitution. It follows directly from the Gaussian integration-by-parts recursion in paths.md §5. In the same way the normalized inner products of N with Y, [Y]^3, [Y]^5 are v/√m times 1, 2m₂, 2m₄+m₂² respectively, by pairing the distinguished N against each opposite Gaussian position.

It follows that Y and R are orthogonal, their squared norms are 1 and D, and ⟨N,R⟩ normalized equals (v/√m)x³. Hence L is the orthogonal projection of N onto their span, with squared norm vρ. For 0<t≤1/4 the denominators are positive. For example

    D=t(4−10t+17t²−16t³+7t⁴−t⁵).

More precisely the scalar gain obeys ρ>1/4, since

    4t x⁶ − (1−4t)D = t²(2+3t+4t²−11t³+5t⁴)>0.

Also ρ<1. Otherwise N lies in that polynomial span, which is impossible. The degree-five term has nonzero longest pure Gaussian word unless its coefficient is zero, and Y has a nonzero deterministic part. Therefore V_v(Z)−S=N−L/ρ is orthogonal to N and has squared norm v(1/ρ−1)≤3v.

In fact the error has **zero projection on every bare letter**. In products of S,N and their transposes the only possible one-letter term with no deterministic neighbors is in direction N for the L-to-R output. This follows by expanding the multiplication rules, since the unpaired bare factor is a copy of N and contractions are scalar. Naming a letter by an earlier inside string never identifies it with a product in the orthonormal basis. Hence ξ applied to this error gives only bare letters and preserves its norm. Since Z_{i+1}−S=qξ(A_i−S), the stated recursion follows. The argument takes place in the limiting algebra, so vanishing normalized errors at finite n are harmless by the fixed-product moment bounds in paths.md §4.

Initially t=1−β<1/4 and v decreases by at least the geometric factor 3q²<1. Consequently any fixed accuracy for |A_i−S|₂ can be reached in a finite number of pilot steps independent of n, in probability. This calculation uses the **same** pilot at every step.

## 3. A fixed interval of spectra

For any small fixed η>0 choose the pilot length so that the flat limiting normalized error is <η/4. The operator norms of all matrices in this fixed pilot are bounded by fixed constants with high probability, uniformly for Σ with entries in [1/2,3/2]. To see this, generate the frames as in repair.md §1, so X=U₁ O Σ V₁ᵀ and S=U₁ O V₁ᵀ in that notation. Both initial maps in O have bounded Euclidean norm and are odd. All the induction and directional bounds in repair.md §2 apply, including jointly for the flat and nonflat runs on the same data locations. On these bounded balls the fixed singular polynomials are Lipschitz in Frobenius norm with fixed constants by telescoping. The pilot masks are Euclidean contractions. Therefore

    |A(X)−A(S)|₂ ≤ C_β,η |X−S|₂ ≤ C_β,η max_j |Σ_jj−1|

on an event of probability tending to one. The constant does not depend on the spectrum in this interval. Choosing d_b sufficiently small after choosing η gives |S−A(X)|₂≤η with high probability. This step needs only continuity at one flat spectrum, with a fixed iteration count.

## 4. Exact tilted certificate

Use R₀ for restriction to the pilot erasures, B for the true normal projection and r=M(S−A). By [Blanchi, Theorem 7.1](https://hexagonmath.org/pdf/2612.06537v1) the pilot compression G=R₀ B R₀ᵀ has a fixed positive lower bound g with high probability since p₀=1−β<1/4. One may take g smaller than the limiting lower edge at any fixed erasure density between p₀ and 1/4. This uses the same interlacing argument as in threshold.md. The hypotheses of repair.md §§2–4 apply to r. The two starting matrices S and X are jointly odd linear images of the common orientation with bounded norms, bounded frame derivatives, and row-column permutation equivariance after averaging over the frames. The computation may use Ω=I−M. Neither normality of S−A nor availability of S to the decoder is needed in those estimates.

Select fixed θ∈(0,1) with 1−b<θp₀<p₀. Retain pilot erasures independently at rate θ. Use Δ from repair.md §5 for this r, so BΔ=Δ and S−A+Δ vanishes on the retained set. For this application a **fixed** η must work. Here is the strengthening of the last estimate there. For any fixed h>0 the same symmetrization, sign contraction and Gaussian comparison hold with the convex function (‖·‖op−h)₊ in place of the norm, giving

    E_T (‖Δ‖−h)₊ ≤ E_g ( √(π/2) ‖Σ g_i r_i X_i‖/(1−θ) − h )₊

with the repair notation. The scaled Gaussian norm on the right has conditional mean at most 2√(π/2)η/[(1−θ)√(p₀g)]+o_P(1). Its Lipschitz constant in the Gaussian variables is at most √(π/2) max_i |r_i|/[(1−θ)√g]=o_P(1) by (1) there. Gaussian Poincaré therefore makes its conditional standard deviation o_P(1). Choose η so the displayed leading mean bound is below 1/4 and take h=1/3. Conditional Markov on the positive part, capped at probability one before averaging, gives ‖Δ‖≤1/2 with probability tending to one. This choice precedes the pilot length and spectrum width. The coefficient of η is independent of both.

Simulate the nested samples from the available observations as follows. Draw counts of the pilot and enlarged observation sets from the multinomial law with category probabilities β, (1−θ)p₀, θp₀. If the enlarged observation count exceeds the available count declare failure, an event of vanishing probability by strict slack. Otherwise take a uniform ordered sample of that many available positions, using its first pilot-count positions for Ω. By symmetry of the available set this couples to the two independent-stage masks before the overflow check. Extra observations can only shrink the feasible space with A held fixed. The proof variables G, S, B and Δ are never computed by the algorithm.

For every perturbation H vanishing on all observations the objective increase is at least

    ⟨S−A,H⟩ + ‖BH‖* ≥ (1−‖Δ‖) ‖BH‖* ≥ (√g/2) ‖H‖F.

The last inequality uses the pilot gap since H is supported on a subset of the pilot erasures. This proves sharp growth and uniqueness for the computed tilt.

## 5. Algorithmic interpretation

Given A, start with the zero-filled observations. The initial Frobenius error is at most 2√n. On the high-probability operator bound for A every feasible-space subgradient has Frobenius norm at most L=C√n for a fixed known upper bound or use L=√n+‖A‖F. A subgradient is obtained by subtracting A from a polar subgradient and zeroing the observed positions. With known radius R and growth lower bound μ=√g/2, run projected subgradient descent for T=⌈(4L/μ)²⌉ steps of size R/(L√T), keeping the point with smallest objective among the T input iterates. Squared-distance telescoping bounds its gap by RL/√T≤μR/4, hence its distance by R/4. Halve R and repeat until the desired tolerance. The algorithm uses O_b(n log(2√n/ε)) SVD steps for 0<ε<1 on this event. One can cap T at n² for a polynomial worst-case budget since the high-probability bound is eventually smaller. All constants are fixed for each b. The gap lower bound is available from the spectral edge formula. This is a real-arithmetic statement with fixed design parameters, not a finite-precision bit guarantee. The exact target is the unique minimizer, while finite iteration supplies the requested accuracy.
