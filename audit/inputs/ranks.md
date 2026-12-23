# Extension from half rank to every fixed a in [1/2,1)

Private proof candidate, 23 December 2026. Supersedes the scalar filter of [tilt.md](tilt.md) for the wider result. All coefficients are design constants for fixed a and b, and all spectra are preselected.

## Statement

Fix 1/2≤a<1, k/n→a. For every fixed b>a(2−a) there is d_{a,b}>0 such that the data-only tilted nuclear program in tilt.md has the truth as unique minimizer with high probability for every preselected spectrum in [1−d_{a,b},1+d_{a,b}]. The frames are independent real Haar. The sharp Frobenius growth and polynomial arithmetic bounds of tilt.md hold with constants depending on a and b. The decoder needs the design ratio and a known common scale. No uniformity as b approaches the threshold is claimed.

## 1. Replacement pilot

Write c=1−a and choose β strictly between a(2−a) and b. Use Ω, q²=(1−β)/β, Z₀=ΩX/β and the updates in tilt.md §2 with v₀=q² a. At any step, to compute A_i use the following scalar coefficients evaluated at v=v_i.

Use brackets for odd singular powers. Put m=a+v, and for a matrix Z define

    J=[Z]^5−2[Z]^3+Z,   R=J−(l/m) Z.

Here l and D are given below. The filter is

    C=a(c²+4(2a−1)v)/m,
    L=(v/m) Z + (vC/D) R,
    ρ=v/m + v C²/D,        V_v(Z)=Z−L/ρ.

For the calculation let Z=S+N for a flat signal with rank fraction a and a Gaussian bare combination of normalized variance v. Use limiting normalized inner products. The squared singular moments M_j=tr₀ (ZZᵀ)^j satisfy M₀=1, M_j(0)=a for j>0 and

    d M_j/dv = j Σ_{i=0}^{j−1} M_i M_{j−1−i}.

For instance differentiate with N=√v times a standard Gaussian combination. The derivative is j/v times the normalized pairing of N with [Z]^(2j−1), and cutting the distinguished Gaussian at each opposite position gives the formula. This is a fixed polynomial identity, so taking coefficients or differentiating the limiting polynomial is legitimate. Direct integration gives

    M₁=a+v
    M₂=a+4av+2v²
    M₃=a+(6a+3a²)v+15av²+5v³
    M₄=a+(8a+8a²)v+(28a+28a²)v²+56av³+14v⁴
    M₅=a+(10a+15a²)v+(45a+90a²+15a³)v²
         +(120a+180a²)v³+210av⁴+42v⁵.

Set

    l=M₃−2M₂+M₁,
    D=M₅−4M₄+6M₃−4M₂+M₁−l²/m.

Then R is orthogonal to Z, has squared norm D>0 by its longest Gaussian word, and pairs with N to give vC since C=2M₂+M₁²−4M₁+1−l/m. Thus L is the projection of N onto the two filter directions and ρ is its squared norm divided by v. We have 0<ρ<1 since the degree-five word cannot cancel against any degree-one word, and Z has a nonzero deterministic component. Consequently V_v(Z)−S has squared norm v(1/ρ−1) and zero bare-letter component as in tilt.md. At a=1/2 the two spans in the half-rank and general filters need not coincide for positive v. Either filter works.

## 2. The scalar inequality

We show ρ>c² on 0<v≤c²/(2−a). For explicit verification set D_j to be the coefficients of mD/v in ascending powers through degree five. The expansions give

    D₀=a c²
    D₁=a(6a³−10a²+14a−6)
    D₂=7a(15a²−6a+1)
    D₃=135a²−20a+4
    D₄=102a−16
    D₅=17.

Multiplying ρ−c² by m² D/(v a) gives

    a[c²+4(2a−1)v]² − [c²−(2−a)v] mD/v
    = v [A+Bv+Gv²+Hv³+Iv⁴+Kv⁵],

where

    A=a² c²(1+10a−6a²),
    B=16a(2a−1)²+(2−a)D₁−c²D₂,
    G=(2−a)D₂−c²D₃,  H=(2−a)D₃−c²D₄,
    I=(2−a)D₄−17c²,  K=17(2−a).

The checks below use only 1/2≤a≤1.

* 0≤A≤31/96 since ac≤1/4 and 1+10a−6a²≤31/6. With z=2a−1,
  
      16(B+8A)/a = 5+40z+186z²+168z³−55z⁴−24z⁵ ≥ 0.

* G≥2. Indeed (2−a)D₂ has derivative at least 7·(3/4)·9, whereas the derivative of c²D₃ is c(−540a²+330a−28)≤1. At a=1/2, G=9/4.
* H≥32 since (2−a)D₃ is increasing (derivative −405a²+580a−44 is positive) and c²D₄ decreasing. At a=1/2, H=263/8. Also I,K>0.

Since v≤1/6, the bracket is at least A(1−8v)+2v²+32v³. This is positive through v=1/8. Above 1/8 the last two terms are at least 6v², and 6v²/(8v−1)≥1/2 on (1/8,1/6]. This proves the strict inequality.

## 3. Transfer and lower boundary

Initially v₀=a(1−β)/β<c²/(2−a). Each step has multiplier at most q²(1/c²−1)<1, so we stay in the interval and reach any fixed normalized tolerance in finitely many steps. Apply tilt.md §§3–5 verbatim, using the positive pilot gap at 1−β<c². In particular first fix the thinning and gap, then η, then the finite depth, and last the spectrum width. Both the algorithm and the guarantee use the same entries in each pilot iteration. The unknown frames and polar factor enter only the proof.

Here is the sense in which the dimension fraction is optimal. If the limiting b<a(2−a), the observed count is below d=k(2n−k) with probability tending to one. Put any smooth probability density on a smaller open set of strictly ordered, distinct positive singular values in the allowed interval, independently of the frames. This gives an absolutely continuous law on an open subset of the d-dimensional smooth rank-k manifold. In local SVD coordinates the only residual ambiguity for distinct ordered singular values is finite simultaneous signing. The full rank of the differential follows by solving the two-by-two skew equations for each pair of unequal singular values and using the nonzero singulars on the complementary blocks.

For any fixed mask below d, the analytic coordinate restriction has locally constant rank almost everywhere. In each connected analytic chart a maximal nonzero minor vanishes only on a null set, and the zero-rank case is immediate. In constant-rank coordinates the data are independent of at least one local coordinate. Fubini implies that every measurable decoder recovers the truth exactly on a set of measure zero there, also after conditioning on any auxiliary random seed. This proves impossibility under the smooth prior, and rules out a single exact decoder working for every preselected spectrum in a positive-width interval by averaging. The fiber also contains other points of that open set. This argument has no such implication for a single known repeated spectrum. It makes no minimax lower bound on approximate error.
