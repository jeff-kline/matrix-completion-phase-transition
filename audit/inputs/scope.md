# Scope refinements for the next examination

23 December 2026. These two deductions are separate from the frozen draft. They have coordinator review only.

## Unknown scale and mean squared spectral spread

Fix a∈[1/2,1), b>a(2−a) and a finite K≥1. Supply k to the algorithm. Let

    s²=Σ σ_i²/k,      u_i=σ_i/s,        max u_i≤K.

The argument of [tilt.md §3](tilt.md) works whenever the root mean square of u_i−1 is at most a sufficiently small fixed d_{a,b,K}>0. Indeed all operator and frame derivative bounds need only K. The deterministic input error squared in normalized Frobenius norm is Σ(u_i−1)²/n. Use that bound in place of the maximum deviation and keep the same order of choices. The constants may depend on K. All k singulars must remain positive, but no lower bound on the smallest one enters this argument. This gives a pilot tilt A₀ computed at the unknown true scale s with the same sharp growth μ=√g/2 as in [ranks.md](ranks.md). The objective for the unscaled data has the identical growth by homogeneity with A₀ held fixed.

The scale can be estimated on the pilot itself by ŝ²=‖ΩX‖F²/(βk). Set the algorithm to declare failure if this is zero. Conditional on X, the variance of ŝ²/s² is at most C_β Σ_ij(X_ij/s)⁴/k². This yields ŝ/s−1=O_P(1/n) because the expected fourth-power sum is O_K(1). Indeed each entry of X/s is an inner product of a uniform unit vector with a vector of length at most K independent of it, so its fourth moment is at most 3K⁴/[n(n+2)]. This computation is under the unconditional Bernoulli pilot law, which transfers by the count coupling in tilt.md.

Use the same tilt algorithm with ŝ instead of s. The change to the initial matrix is O_P(1/√n) in **ordinary** Frobenius norm. Every fixed step of the ideal pilot has bounded operator norm with high probability. Induct on the steps, using Frobenius Lipschitz continuity on the operator balls enlarged by one and the fact that Frobenius error bounds operator error. The resulting tilt obeys ‖A−A₀‖F=o_P(1) even though ŝ depends on the pilot. No polynomial mask estimate with a random denominator is required. The objective perturbation on any increment H is at most o_P(1)‖H‖F, preserving growth at μ/2 with high probability. Starting the solver with radius 2ŝ√k gives the claimed computational interpretation for relative error. No stability to measurement noise is asserted.

## Precise comparison below the nuclear threshold

For each fixed a in the preceding range and b strictly between a(2−a) and b₁(a), choose a preselected simple positive spectrum sufficiently close to one. The proposed data-dependent tilt minimizes uniquely at X, and simultaneously [threshold.md §6](threshold.md) gives one different completion strictly smaller in every orthogonally invariant norm. The intersection costs only the sum of two failure probabilities. This shows why the data dependence is important. The conclusion does not compare with all convex objectives, because the tilted objective is itself convex.
