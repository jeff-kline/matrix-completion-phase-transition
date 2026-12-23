# A candidate sharp transition for coordinate matrix completion

23 December 2026. Private mathematical draft. The results below depend on the new [path comparison](paths.md) and [exact repair](repair.md). Independent proof review and priority assessment are outstanding.

## 1. Claim

Let k/n→a∈(0,1). Let X=U₁ΣV₁ᵀ with U₁,V₁ independent real Haar n-by-k frames and Σ arbitrary fixed positive diagonal. Observe a uniform fraction b of n² entries, independently of the target, or observe independently at rate b. Put S=U₁V₁ᵀ and B(H)=(I−U₁U₁ᵀ)H(I−V₁V₁ᵀ). Let M be the projection retaining just the **erasures**. Write N=n², q=(1−a)² and let T have density √(4−x²)/π on [0,2]. Define for c>0

    b_c = a(2−a) + min_{t≥0} [a(1−a)t²/c² + q E(T−t)₊²].

The proposed sharp result concerns the **minimum normal operator norm**

    C_n = min{‖Z‖op : BZ=Z,  M(S+Z)=0},

with value infinity when infeasible. If b>b_c then C_n<c with probability tending to one. If b<b_c then C_n>c with probability tending to one. Consequently for a(2−a)<b<1 it converges in probability to the unique positive c with b_c=b. The function is continuous and strictly decreasing, because the minimizer is positive by the right derivative at zero, unique by strict convexity, and bounded locally uniformly. Its limits as c increases from zero to infinity are 1 and a(2−a). For b≤a(2−a) the value diverges in probability, and for b=1 it tends to zero.

At c=1 this gives the exact Gaussian threshold for nuclear-norm completion. At a=1/2 it is approximately .9054 observed. Below threshold the truth fails even to minimize. Above threshold it is the unique minimizer. For positive singular values with no block of multiplicity comparable to n, [a further consequence](#6-simultaneous-failure-of-all-orthogonally-invariant-norms) below threshold is one competing completion strictly better in **every orthogonally invariant norm simultaneously**.

The c=1 benchmark is [Amelunxen, Lotz, McCoy and Tropp, Proposition 4.7, equation (4.8)](https://arxiv.org/pdf/1303.6672#page=19). In phase-one notes the equation number was used as the proposition number. Here the coordinate conclusion is the proposed extension. No statement at b=b₁ about the probability of exact recovery is made.

## 2. Geometry in the Gaussian model

Let D_c={Z:BZ=Z, ‖Z‖op≤c}, K_c=cone(S+D_c). The cone is closed by compactness and separation from zero. Use polar cones with nonpositive pairing. Distances are in the unnormalized Frobenius metric here. For an n-by-n standard Gaussian matrix Y, the squared distance to K_c equals

    min_{s≥0} [‖(I−B)Y−sS‖F² + Σ_i (σ_i(BY)−c s)₊²].

Divide by N and put t=c s/√(n−k). The first term converges to a(2−a)+a(1−a)t²/c², with a vanishing linear cross term. The nonzero block of BY is square Gaussian of order n−k, giving the quarter-circle integral in §1 by the usual Gaussian singular law (also the Wick recursion in paths.md §5). These limits hold uniformly on compact t intervals in probability by equicontinuity and bounded empirical second moments in probability. Minimizers are tight by the first term, comparing to t=0. Uniform integrability follows by the bound ‖Y‖F²/N. Thus the statistical dimensions divided by N for K_c and its polar tend respectively to 1−b_c and b_c, by orthogonal cone decomposition. This computes the deformed threshold without an interchange of minimum and expectation.

For a Haar projection M of rank m with m/N→1−b the following conclusions hold.

* If b<b_c, then with probability tending to one

      inf_{Z∈D_c} |M(S+Z)|₂ ≥ γ

  for some constant γ>0, where |H|₂=‖H‖F/√n. Indeed the unit section of K_c has Gaussian width at most the square root of its statistical dimension by projection and Jensen. For a standard Gaussian m-by-N map A, [Gordon's inequality, CRPW Theorem 3.2](https://arxiv.org/pdf/1012.0621#page=11) and Gaussian Lipschitz concentration imply its least norm on this section is at least a positive constant times √N with high probability. Here m/N exceeds 1−b_c strictly. The full operator norm is O(√N) by nets. Projecting onto its row space therefore gives a fixed positive gain on K_c. Use ‖S+Z‖F≥√k.
* If b>b_c, the same argument applied to K_c polar and the projection I−M shows that range M has trivial intersection with the polar. This implies 0∈M(S+D_c). Otherwise strict separation of a point from this compact convex image, with sign chosen appropriately, gives a nonzero element of range M in the polar.

The orientation of S,B can be fixed for this argument because the Gaussian projection is uniform in the full matrix space.

## 3. A finite iteration transfers the distance

Consider the minimization of

    f(Z)=|M(S+Z)|₂²/2,    Z∈D_c.

Use normalized trace inner products for this paragraph. Starting from zero iterate

    Z_{j+1} = clip_c [ B(Z_j−M(S+Z_j)) ].

Projection onto D_c is exactly this composition of B and clipping. The gradient is 1-Lipschitz, and

    f(Z_j) − min f ≤ c²/(2j)   for j≥1.

Indeed the projection inequality and smoothness give f(Z_{i+1})−f(Z*)≤(|Z_i−Z*|₂²−|Z_{i+1}−Z*|₂²)/2 for a minimizer, and f is nonincreasing. This bound is uniform over dimensions and masks.

By [paths.md §§1–7](paths.md) each fixed j has the same deterministic limiting value for the coordinate and Haar projections. Sending j to infinity after the dimension limit shows the minimum also converges to the same deterministic value in the two models. In particular for b<b_c the coordinate minimum stays separated from zero, so C_n>c with probability tending to one. For b>b_c it tends to zero. The latter fact alone would not establish feasibility.

## 4. Exact feasibility with strict slack

Suppose b>b_c. Select c₀<c close enough to c and b₀<b close enough to b that b₀>b_{c₀}. Use an initial Bernoulli erasure mask of rate p₀=1−b₀. We have 0<p₀<q. Take a fixed cap c' strictly between c₀ and c. For arbitrarily small fixed η>0, §3 gives a fixed number of c₀-clipped iterations for which |M(S+Z_j)|₂≤η/2 with probability tending to one.

We need a bounded-degree computation in [repair.md](repair.md). Replace each clip by an odd polynomial, in chronological order. Given all earlier fixed polynomials, the next pre-clip matrix has operator norm bounded by some fixed constant with probability tending to one by repair.md §2, uniformly in frames and mask. Approximate the clipped odd function uniformly on that interval to accuracy ε by a fixed odd polynomial. The resulting error at this step is ≤ε in both normalized Frobenius and operator norms on the good event. The exact step as a function of its input is nonexpansive in |·|₂ because its linear part before clipping is B(I−M). Hence the accumulated normalized error is at most jε. The **last** polynomial output has operator norm ≤c₀+ε because it approximates a clip at its own actual input. Every polynomial preserves the normal space since it has no constant term and acts on singular values. Take jε<η/2 and ε<c'−c₀. This gives the assumptions of repair.md with c' fixed independently of η.

For the initial mask we use just the fixed positive gap of RBRᵀ where R restricts to erasures. [Blanchi, Theorem 7.1](https://hexagonmath.org/pdf/2612.06537v1) supplies it for two independent Haar projections of ranks n−k in dimension n. Apply the result at a fixed density strictly between p₀ and q. Interlacing and binomial concentration give the stated Bernoulli version. This recent preprint is an external mathematical dependency of the upper bound. No growing-order comparison or hard-edge limit at p=q is required.

Choose θ so the retained erasure density θp₀ lies strictly between 1−b and p₀. By repair.md the new certificate has norm below one when the target cap is one. In general the identical proof takes Markov at c−c' instead of 1−c' and only needs c'<c, with all operator ball radii fixed and finite. Thus its norm is strictly below c. The actual uniform or Bernoulli erasures can be coupled by inclusion into the retained set with probability tending to one, by using a common uniform order and the count comparison. A certificate still vanishes on every smaller set of erasures. This gives the upper claim, also for any sampling sequence converging to b. The lower claim also transfers by inclusion with strict slack if needed.

## 5. Recovery and strict failure

A nuclear subgradient at X is precisely S+Z with Z∈D₁. For example use the operator ball support representation of the nuclear norm. Equality at X forces a maximizing contraction to match every positive singular direction and to have zero cross blocks by norm saturation. The directional derivative is therefore ⟨S,H⟩+‖BH‖* with ordinary trace pairing. This also follows by differentiating a support function through its compact maximizing set.

If 0 is outside M(S+D₁), the negative nearest point of this image is an erased perturbation giving a strictly negative derivative. If C_n<1 and RBRᵀ has a positive gap, any nonzero erased perturbation H satisfies BH≠0, and the derivative is at least (1−C_n)‖BH‖*>0. Convexity yields uniqueness. The gap holds above b₁ by the same initial-mask argument. These are global statements about every positive diagonal Σ. They do not presume uniqueness of low-rank completion outside the convex program.

## 6. Simultaneous failure of all orthogonally invariant norms

Assume b<b₁. The same missing-entry direction can strictly decrease **all** Ky Fan sums when the largest multiplicity among the positive singular values is o(n). It suffices to handle a fixed slightly higher b still below b₁ to avoid endpoint cases. We give a quantitative construction.

Let r*=M(S+Z*) for a minimizer in §3 at c=1. With high probability |r*|₂≥γ for some fixed γ>0. Projection of zero onto the convex image gives

    ⟨S,r*⟩−‖B r*‖* ≥ ‖r*‖F²,

with unnormalized trace pairing. Replace r* by r=M(S+Z_j) at a sufficiently large fixed j. The projection inequality gives |r−r*|₂²≤2(f(Z_j)−min f)≤1/j. Each term on the left divided by n is 1-Lipschitz in |·|₂ by Cauchy–Schwarz. Hence with high probability

    ⟨S,r⟩−‖B r‖* ≥ γ² n/2.                                   (1)

Moreover ‖r‖op≤C_j with probability tending to one. For example take the polynomial approximation from §4 to sufficiently small fixed normalized error and use that polynomial residual itself as r throughout (1), taking j larger to allow slack. For the exact clipped version the residual is odd and uniformly Frobenius Lipschitz as a function of the relative orientation. On each component its mean has Frobenius norm O_j(1), by coupling the two components with one column flip, using oddness across the full group. Haar concentration and two nets now give the same bound. The witness depends only on S,B and the mask.

Conditional on S,B and the mask, the simultaneous rotation of both positive singular frames is independent uniform on O(k). In any fixed bases for the polar isometry form the symmetric part D of the positive k-by-k block of r, represented using that isometry. Its trace is ⟨S,r⟩≥γ² n/2 and ‖D‖≤C_j. The actual block has symmetric part Hᵀ D H with H the independent common rotation. On every equal-positive-singular-value block of size at most o(n) the compression of this symmetric part is positive definite with probability tending to one, simultaneously. For each unit test vector apply sphere concentration around tr D/k, then take a 1/4-net on the block for the deviation from this scalar. The net costs exp(o(n)) and there are at most n blocks. This does not require a lower bound on a singular-value spacing.

Along X−t r, at t=0+ all k positive singular values therefore have strictly negative first derivatives. Indeed apply the symmetric dilation to X and the perturbation. Restricted to an eigenspace at a positive repeated singular value, the perturbation is exactly the negative compressed symmetric block. The first derivatives are its eigenvalues, as follows by orthogonal block decomposition and the Schur complement against the separated eigenvalues at fixed n. Thus every partial sum through k decreases for all sufficiently small positive t. The full sum decreases by (1) and §5. The intervening sums through n are bounded by the full sum and initially had the same value as that full sum. For some t>0 all n partial sums are strictly smaller than at X, and the entries on the observations are unchanged.

Finally every orthogonally invariant norm is a support function against its invariant dual ball. By the singular-value trace inequality a maximizing dual matrix can be aligned with the competitor, with nonnegative nonincreasing weights on the singular values. Summation by parts against these weights proves strict decrease since at least one weight difference (including the last against zero) is positive. This is one competitor for all norms, even if the norm is chosen after seeing the data. No comparable simultaneous assertion is made here for macroscopic equal positive singular blocks, or for nonconvex rank objectives.
