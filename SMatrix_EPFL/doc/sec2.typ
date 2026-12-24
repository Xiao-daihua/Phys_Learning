#import "../env/lib.typ": *

= Theory of Complex Angular Momentum

Angular momentum is quantized in quantum mechanics. How can its values at integers define an analytic function of complex angular momentum?

*Carlson's theorem:* under suitable analyticity and strict exponential-growth bounds, values at the nonnegative integers determine the continuation uniquely. Agreement at integers alone is insufficient; adding $sin(pi J)h(J)$ would leave those values unchanged.

The goal is to relate the fixed-$t$, large-$s$ behavior of $T(s,t)$ to complex angular momentum and Regge trajectories.

== Partial-wave expansion

Angular momentum is conserved. Momentum states do not have definite angular momentum, so we change basis to diagonalize the elastic scattering problem.

Define the partial waves by
$
  f_J (s)=frac(1,32pi)integral_(-1)^1 d z
    P_J (z)T(s,t(s,z)),
$
$
  z:=cos theta,
  quad t(s,z)=frac(s-4m^2,2)(z-1).
$
The angular functions are Legendre polynomials,
$
  P_0 (z)=1,
  quad P_1 (z)=z,
  quad integral_(-1)^1 d z P_J (z)P_L (z)
    =frac(2delta_(J L),2J+1).
$
Consequently,
$
  T(s,t)=16pi sum_(J=0,2,4,dots)(2J+1)f_J (s)P_J (cos theta).
$
Only even $J$ occur for identical scalar bosons: $t<->u$ gives $z->-z$, while $P_J (-z)=(-1)^J P_J (z)$.

The expansion can also be obtained directly by changing basis. At fixed total momentum $P=p_1+p_2$, let $|P;bold(n)⟩$ denote a two-particle state with relative momentum direction $bold(n)$. Up to normalization,
$
  |P;J M⟩ ∝ integral d Omega_bold(n)
    Y_(J M) (bold(n))|P;bold(n)⟩,
$
where $Y_(J M)$ are spherical harmonics and $M=-J,dots,J$. In particular,
$
  Y_(J 0) (theta,phi)=sqrt(frac(2J+1,4pi))P_J (cos theta).
$
Rotational invariance makes the elastic matrix element diagonal in $J,M$ and independent of $M$, as follows from the Wigner-Eckart theorem.

At low energies, only a few partial waves are usually important for short-range interactions. Semiclassically,
$
  J approx k b,
$
where $b$ is the impact parameter.

Crossing $s<->t$ is not manifest term by term in the partial-wave expansion. The $s$-channel cut is carried by $f_J (s)$. The crossed-channel angular cuts arise from analytic continuation of the infinite sum, not from an individual integer-spin Legendre polynomial. The convergence domain must therefore be respected.

== Unitarity

Elastic unitarity is an angular convolution,
$
  "Im" T(s,bold(n) dot bold(n)')
  =frac(rho(s),128pi^2)integral d Omega_bold(ell)
    T(s,bold(n) dot bold(ell))
    T(s,bold(n)' dot bold(ell))^*,
$
where $T(s,z)$ abbreviates $T(s,t(s,z))$.

Just as a Fourier transform diagonalizes ordinary convolution, partial waves diagonalize this spherical convolution. The addition theorem gives
$
  integral d Omega_bold(ell)
    P_J (bold(n) dot bold(ell))P_L (bold(n)' dot bold(ell))
  =frac(4pi,2J+1)delta_(J L)P_J (bold(n) dot bold(n)').
$
Substituting the partial-wave expansion and comparing coefficients yields
$
  2 "Im" f_J (s)=rho(s)abs(f_J (s))^2.
$
With the $16pi$ normalization above, the factor of $2$ on the left is necessary.

Define
$
  S_J (s):=1+i rho(s)f_J (s).
$
Then
$
  abs(S_J (s))^2
  =1-2rho(s)"Im" f_J (s)+rho(s)^2 abs(f_J (s))^2.
$
Thus elastic unitarity is equivalent to
$
  abs(S_J (s))=1.
$
When inelastic channels are open,
$
  2 "Im" f_J (s)>=rho(s)abs(f_J (s))^2,
  quad abs(S_J (s))<=1.
$

== Regge limit

We want the amplitude at large $s$ and fixed $t$. The Sommerfeld-Watson idea replaces the discrete angular-momentum sum by a contour integral.

For this limit, use the crossed, $t$-channel expansion,
$
  T(s,t)=16pi sum_(J=0,2,4,dots)(2J+1)f_J (t)P_J (z_t),
  quad z_t:=1+frac(2s,t-4m^2),
$
initially in its physical angular region and then analytically continued. Let $a(J,t)$ be a suitable analytic continuation of the even-spin coefficients $f_J (t)$. A contour representation is
$
  T(s,t)=frac(16pi,2pi i)integral.cont_C d J
    (2J+1)a(J,t)frac(pi,2)
    frac(P_J (z_t)+P_J (-z_t),sin(pi J)).
$
The contour $C$ circles the nonnegative integer poles counterclockwise and excludes singularities of $a(J,t)$. The kernel has residue $P_J (z_t)$ at even integers; its odd-integer poles cancel. Here $P_J$ at complex $J$ denotes the analytically continued Legendre function.

Assuming sufficient analyticity and decay to deform the contour, one picks up poles of $a(J,t)$. If
$
  a(J,t)~frac(r(t),J-alpha(t)),
$
then $J=alpha(t)$ is a *Regge pole*, with residue $r(t)$. Its contribution is proportional to
$
  frac(P_(alpha(t)) (z_t)+P_(alpha(t)) (-z_t),sin(pi alpha(t))).
$
For a generic pole with $"Re" alpha(t)>-1/2$, the relevant large-angle behavior is $P_alpha (z)~z^alpha$. Since $abs(z_t)~s$ at fixed $t$, a dominant pole gives the schematic behavior
$
  T(s,t)~s^(alpha(t)).
$
The branch phases and the remaining contour integral are implicit in this schematic expression. The pole position $alpha(t)$, viewed as a function of $t$, defines a Regge trajectory.

