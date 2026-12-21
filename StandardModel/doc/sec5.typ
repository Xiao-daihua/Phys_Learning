#import "../env/lib.typ": *

= Spontaneous Symmetry Breaking

== Symmetries of the dynamics and of the vacuum

Symmetries constrain the particle spectrum and physical processes. A
symmetry is spontaneously broken when the dynamics is invariant but a
chosen vacuum is not. For continuous global symmetries, this can also
constrain the low-energy matter content through the appearance of
massless Goldstone modes.

We study three examples: a real scalar with a discrete $ZZ_2$
symmetry, a complex scalar with a global $"U"(1)$ symmetry, and an
$"SO"(N)$ vector. The discussion of masses and couplings below is at
tree level unless stated otherwise.

== Real scalar $ZZ_2$ SSB

=== The unbroken phase and the selection rule

Start with
$
    cal(L)
    = frac(1, 2)partial_mu phi partial^mu phi-V(phi),
    quad
    phi(x)->-phi(x).
$

In four spacetime dimensions, the general $ZZ_2$-invariant polynomial
potential with operators of dimension at most four is, up to a
constant,
$
    V(phi)=frac(1, 2)mu^2 phi^2+frac(lambda, 4)phi^4.
$

We take $lambda>0$ for stability. The symmetry forbids odd terms; in
particular,
$
    V_"cubic" (phi)=frac(tilde(lambda), 3)phi^3
    quad => quad tilde(lambda)=0.
$

Here the displayed cubic term is a hypothetical additional term whose
coefficient must vanish if $ZZ_2$ is exact.

For $mu^2>0$, the minimum is $phi=0$. The perturbative spectrum
contains one spin-zero particle with
$
    m_phi^2=mu^2,
    quad m_phi=mu.
$

The interaction is $cal(L)_"int"=-lambda phi^4/4$, so its four-point
vertex factor is
$
    -i 4! frac(lambda, 4)=-6i lambda.
$

Every vertex has an even number of legs. Hence a diagram cannot have
an odd total number of external legs; for example,
$
    cal(A)(phi phi->phi phi phi)=0.
$
#remark([
    Above statement is perturbative and may not hold
    non-perturbatively.
])

The same result follows from the symmetry operator. Let $U_2$ be its
unitary implementation, with $U_2^2=1$ and $U_2^dagger=U_2$. In the
unbroken phase, the one-particle state is odd and an $n$-particle
state has parity
$
    U_2|p_1,dots,p_n⟩
    =(-1)^n|p_1,dots,p_n⟩.
$

Invariance of the scattering operator means $[U_2,S]=0$, one can prove
this through constructions of the S matrix of Hamiltonian, or just
leave this as a definition of quantum symmetry. Therefore
$
    S_(m n)
    =⟨k_1,dots,k_m|S|p_1,dots,p_n⟩,
$
$
    S_(m n)
    =⟨k_1,dots,k_m|U_2^dagger S U_2|p_1,dots,p_n⟩
    =(-1)^(m+n)S_(m n).
$

Consequently,
$
    m+n " odd" quad => quad S_(m n)=0.
$

Thus $S$ is block diagonal with respect to the even and odd sectors of
the multiparticle Hilbert space.

=== Explicit breaking and approximate symmetry

If the potential contains
$
    Delta V=frac(tilde(lambda), 3)phi^3,
    quad tilde(lambda)!=0,
$
the Lagrangian itself is not invariant under $phi->-phi$. This is
*explicit* symmetry breaking. The cubic vertex has factor
$-2i tilde(lambda)$, and generically
$
    cal(A)(phi phi->phi phi phi)!=0.
$

At tree level, contributions can involve a cubic and a quartic vertex,
or three cubic vertices. The even/odd selection rule no longer
applies.

The coefficient $tilde(lambda)$ has mass dimension one. If
$tilde(lambda)/mu$ is comparable to $lambda$, the violation need not
be a small effect. If the breaking coupling is sufficiently small at
the scale of the experiment, $ZZ_2$ can be an approximate symmetry.
Finite experimental precision can bound symmetry violation but cannot
establish that its coefficient is exactly zero. Proton-decay searches
illustrate this general logic for baryon-number violation.

=== Negative quadratic term and the classical vacua

Now change the sign of the quadratic term while keeping $mu^2>0$:
$
    V(phi)=-frac(1, 2)mu^2 phi^2+frac(lambda, 4)phi^4.
$

// To quantise perturbatively, first identify a stable classical vacuum
// and then make calculation around it.
Now we want to study a QFT with such a term. Usual pertubative QFT we
separate the interaction and the free part and perturbatively
calculate the amplitude. However, in fact something implicit is done,
we choose $phi$ as the value of the field, in fact we assume to
perturb around a vaccum of $phi = 0$. Now we can modify this, we want
to study the quantum fluctuation around another stable classical
configuration.

#remark([
    This is a semiclassical statement and a sensible thing to do.
    However, it is not a non-perturbative statement, we just expand
    around a classical stable configuration which is chosen by hand,
    we can always choose a different config, e.g. solitons.

    The SSB is a non-perturbative statement, that the true vacuum is
    not invariant under the symmetry, if we have some small
    perturbation and large space.

    How is SSB relate to the semiclassical perturbation around the
    classical stable vaccum? We can argue that this calculation
    perturbatively estimate the physics around true vaccum, and
    ordinary QFT perturbation theory can not.
])

For a static configuration,
$
    E[phi]
    =integral upright(d)^3 x
    (frac(1, 2)(bold(nabla)phi)^2+V(phi)).
$

The gradient term is nonnegative, so homogeneous configurations at
minima of $V$ minimise the classical energy density. The extrema obey
$
    V'(phi)=phi(-mu^2+lambda phi^2)=0.
$

The origin is unstable, whereas the minima are
$
    phi_"min"=±v,
    quad v=frac(mu, sqrt(lambda)),
    quad v^2=frac(mu^2, lambda).
$
The Euclidean path integral gives the same starting point:
$
    e^(-S_E/ħ)
    =exp (-frac(1, ħ)integral upright(d)^4 x_E
        (frac(1, 2)(partial_mu phi)^2+V(phi))).
$

In the semiclassical limit $ħ->0$, configurations minimising $S_E$
dominate. One writes
$
    phi(x)=phi_"min"+chi(x),
    quad S=S_0+S_"int",
$
and treats $chi$ as the quantum fluctuation field. The negative
curvature at $phi=0$ signals expansion around an unstable
configuration; it is not the mass squared of an excitation around a
stable vacuum.

=== Expansion around $⟨phi⟩=v$

In fact this title $chevron.l phi chevron.r$ is misleading, we are
just expanding around a classical stable configuration, doesn't means
it has to be the vaccum configuration. However, we write like this to
remind us that the true vaccum is indeed like this and our calculation
make sense for a QFT with such true vaccum. Choose one of the two
minima that match where the true vaccum is:
$
    ⟨phi⟩=v,
    quad phi(x)=v+chi(x),
    quad ⟨chi⟩=0.
$

Completing the square in the potential gives
$
    V(phi)
    =frac(lambda, 4)(phi^2-v^2)^2-frac(mu^4, 4lambda).
$

The constant does not affect the nongravitational field equations or
perturbative vertices. Subtracting the vacuum value,
$
    V(v+chi)-V(v)
    =frac(lambda, 4)(v^2+2v chi+chi^2-v^2)^2
    =lambda v^2 chi^2+lambda v chi^3+frac(lambda, 4)chi^4.
$

Since $v$ is constant,
$
    frac(1, 2)partial_mu phi partial^mu phi
    =frac(1, 2)partial_mu chi partial^mu chi.
$

The Lagrangian, up to its constant term, is
$
    cal(L)
    =frac(1, 2)partial_mu chi partial^mu chi
    -frac(1, 2)m_chi^2 chi^2
    -lambda v chi^3-frac(lambda, 4)chi^4,
$
with
$
    m_chi^2=2lambda v^2=2mu^2,
    quad m_chi=sqrt(2lambda)v=sqrt(2)mu.
$

The interaction vertices are
$
    cal(V)_(chi chi chi)=-6i lambda v,
    quad
    cal(V)_(chi chi chi chi)=-6i lambda.
$

Thus the shifted theory has a cubic interaction, and a process such as
$
    cal(A)(chi chi->chi chi chi)!=0
$
is generally allowed. The original symmetry has not disappeared from
the action: it now imposes relations among the mass and the cubic and
quartic couplings. If the cubic potential is written as
$tilde(lambda)chi^3/3$, its coefficient is fixed:
$
    tilde(lambda)=3lambda v
    =frac(3, sqrt(2))sqrt(lambda)m_chi.
$

This relation follows directly from $m_chi=sqrt(2lambda)v$. A factor
$1/sqrt(lambda)$ instead of $sqrt(lambda)$ in this equality would be
an algebraic typo.

=== The hidden action of $ZZ_2$

The original transformation $phi->-phi$ acts on the shifted field as
$
    v+chi -> -v-chi=v+chi',
    quad chi'=-2v-chi.
$

This is an affine transformation, often described as a nonlinear
realisation relative to the chosen vacuum. It does not act as
$chi->-chi$. Indeed,
$
    partial_mu chi'=-partial_mu chi,
    quad
    chi'(chi'+2v)=chi(chi+2v),
$
so both the kinetic term and the potential
$
    V(v+chi)-V(v)
    =frac(lambda, 4)(chi(chi+2v))^2
$
are invariant. Such symmetry may also be called a hidden symmetry.

// The transformation exchanges the two vacua rather than leaving the
// selected vacuum fixed. Writing them as $|0_+⟩$ and $|0_-⟩$,
// $
//     ⟨0_+|phi|0_+⟩=v,
//     quad ⟨0_-|phi|0_-⟩=-v,
//     quad U_2|0_+⟩=|0_-⟩.
// $
//
// Therefore $U_2$ is not the particle-number parity operator on the
// excitations built over just one chosen broken vacuum. This explains
// why the earlier even/odd scattering selection rule cannot be applied
// to $chi$ particles in that vacuum.

Choosing the other minimum gives equivalent local physics. If
$
    phi=-v+chi_-,
$
then
$
    V(-v+chi_-)-V(-v)
    =lambda v^2 chi_-^2-lambda v chi_-^3
    +frac(lambda, 4)chi_-^4.
$

The redefinition $chi_-=-chi$ reproduces the expansion around $+v$.
Physics is the same no matter what vaccum we choose.

// This
// distinction corrects the statement in the handwritten notes that the
// chosen vacuum itself is $ZZ_2$ symmetric.

== Complex $"U"(1)$ scalar SSB

=== Charge conservation

For a complex scalar,
$
    cal(L)=partial_mu phi^* partial^mu phi-V(|phi|^2),
    quad phi(x)->e^(i alpha)phi(x).
$

In an unbroken vacuum, particles and antiparticles can be labelled by
charges $+1$ and $-1$. A state with $n_+$ particles and $n_-$
antiparticles obeys
$
    Q|p_1,dots,p_(n_+);overline(p)_1,dots,overline(p)_(n_-)⟩
    =(n_+-n_-)|p_1,dots,p_(n_+);overline(p)_1,dots,overline(p)_(n_-)⟩.
$

Let $U(alpha)=e^(i alpha Q)$, and let $|i⟩$, $|f⟩$ have charges $q_i$,
$q_f$. If $[U(alpha),S]=0$ which is the quantum definition of symmetry
in scattering theory, then
$
    ⟨f|S|i⟩
    =⟨f|U(alpha)^dagger S U(alpha)|i⟩
    =e^(i alpha(q_i-q_f))⟨f|S|i⟩.
$

For a nonzero matrix element, this must hold for every $alpha$,
requiring
$
    q_i=q_f,
    quad Q_"in"=n_+-n_-=m_+-m_-=Q_"out".
$

This is the continuous analogue of the discrete selection rule.

=== The circle of vacua

Consider the symmetry-breaking potential
$
    V(phi)=-mu^2|phi|^2+lambda|phi|^4,
    quad mu^2>0,
    quad lambda>0.
$
Using $v^2=mu^2/lambda$, write it as
$
    V(phi)
    =lambda (|phi|^2-frac(v^2, 2))^2-frac(mu^4, 4lambda)
    =lambda (|phi|^2-frac(mu^2, 2lambda))^2
    -frac(mu^4, 4lambda).
$
// The square and the relation $v^2=mu^2/lambda$ are essential;
// the corresponding handwritten expression omits the square and writes an
// inconsistent power of $v$.

There is a continuous family of minima we can choose,
$
    ⟨phi⟩=frac(v, sqrt(2))e^(i beta),
    quad 0<=beta<2pi.
$

Choose the real vacuum and parametrise fluctuations by two real
fields:
$
    ⟨phi⟩=frac(v, sqrt(2)),
    quad phi(x)=frac(v, sqrt(2))+chi(x),
    quad chi(x)=frac(sigma(x)+i eta(x), sqrt(2)).
$

Then
$
    partial_mu phi^* partial^mu phi
    =frac(1, 2)partial_mu sigma partial^mu sigma
    +frac(1, 2)partial_mu eta partial^mu eta,
$
$
    |phi|^2-frac(v^2, 2)
    =v sigma+frac(sigma^2+eta^2, 2).
$

Consequently, after dropping the vacuum constant,
$
    V(sigma,eta)
    =lambda v^2 sigma^2
    +lambda v sigma(sigma^2+eta^2)
    +frac(lambda, 4)(sigma^2+eta^2)^2.
$

The quadratic Lagrangian is
$
    cal(L)_0
    =frac(1, 2)(partial_mu sigma)(partial^mu sigma)
    -frac(1, 2)m_sigma^2 sigma^2
    +frac(1, 2)(partial_mu eta)(partial^mu eta),
$
with
$
    m_sigma^2=2lambda v^2=2mu^2,
    quad m_sigma=sqrt(2lambda)v=sqrt(2)mu,
    quad m_eta=0.
$

Thus there is one massive radial mode and one massless tangential
mode. All cubic and quartic interactions are fixed by the same two
parameters $mu$ and $lambda$. Also we may find that the particles we
quantized using these fields will not carry $U(1)$ charge, both fields
are real scalar fields.

#remark([
    Spontaneous breaking does not explicitly violate the local Noether
    conservation law. For the transformation $delta phi=i alpha phi$,
    one choice of current is
    $
        j^mu=-i (phi^* partial^mu phi-phi partial^mu phi^*)
        =(v+sigma)partial^mu eta-eta partial^mu sigma,
        quad partial_mu j^mu=0
    $
    on the equations of motion. What fail is that the particles
    excitations around one true vaccum do not carry original charge.
])

=== Why the angular mode is massless

The presence of the massless $eta$ is dictated by symmetry.
Fluctuations of $op("Im") phi$ have zero energy if
$eta tilde "const"$. This is because they correspond to a global
symmetry (infinitesimal $U(1)$ transformation):
$
    phi(x) -> phi(x) + i alpha phi(x).
$
Acting on the vacuum and comparing with
$phi = (v + sigma + i eta) / sqrt(2)$:
$
    v / sqrt(2) -> v / sqrt(2) + i alpha v / sqrt(2)
    quad ==> quad eta = alpha v tilde "global transformation".
$
A long-wavelength $eta$ mode approaches this global rotation, so
$
    E(bold(k)) limits(-->)^(bold(k) -> 0) 0
    quad ==> quad eta "is massless".
$
Such structure is general in SSB of global symmetry.

=== Hidden symmetry in Cartesian variables

The finite $"U"(1)$ action on $chi$ is obtained from
$
    frac(v, sqrt(2))+chi'
    =e^(i alpha)(frac(v, sqrt(2))+chi).
$

Hence
$
    chi'=e^(i alpha)chi+frac(v, sqrt(2))(e^(i alpha)-1).
$
Notice that a massterm of $chi^2$ will break this symmetry.
Equivalently, the symmetry act on the real fields as:
$
    sigma'=(v+sigma)cos(alpha)-eta sin(alpha)-v,
    quad
    eta'=(v+sigma)sin(alpha)+eta cos(alpha).
$

To first order,
$
    delta sigma=-alpha eta,
    quad delta eta=alpha(v+sigma).
$

The shift in $eta$ makes the symmetry nonlinearly realised around this
vacuum.

// A standalone mass term for the angular mode would not be
// invariant. The complete potential, including its correlated
// interaction terms, remains invariant.

=== Polar variables

Above we used a cartisian parametrisation of the complex field. In
fact, we can use other coordinates in the field space. Physics should
be invariant under the choice of coordinates. Introduce local polar
coordinates in field space,
$
    phi(x)=frac(v+phi.alt(x), sqrt(2))e^(i theta(x) slash v),
    quad ⟨phi.alt⟩=⟨theta⟩=0.
$

Here $phi.alt$ is the radial field and $theta$ has a canonical
quadratic kinetic term. The symmetry acts as
$
    phi.alt->phi.alt,
    quad theta->theta+alpha v.
$

The angular coordinate has period $2pi v$. A constant shift forbids
not only a mass term but any potential depending on $theta$ alone.
Differentiating the field gives
$
    partial_mu phi
    =frac(e^(i theta/v), sqrt(2))
    (partial_mu phi.alt
        +i (1+frac(phi.alt, v))partial_mu theta).
$

Thus
$
    partial_mu phi^* partial^mu phi
    =frac(1, 2)(partial_mu phi.alt)(partial^mu phi.alt)
    +frac(1, 2)(1+frac(phi.alt, v))^2
    (partial_mu theta)(partial^mu theta),
$
$
    =frac(1, 2)(partial_mu phi.alt)(partial^mu phi.alt)
    +frac(1, 2)(partial_mu theta)(partial^mu theta)
    +frac(phi.alt, v)(partial_mu theta)(partial^mu theta)
    +frac(phi.alt^2, 2v^2)(partial_mu theta)(partial^mu theta).
$

The potential depends only on the radial field:
$
    V(phi.alt)-V(0)
    =lambda v^2 phi.alt^2+lambda v phi.alt^3
    +frac(lambda, 4)phi.alt^4.
$

Combining the terms,
$
    cal(L)
    =frac(1, 2)(partial_mu phi.alt)(partial^mu phi.alt)
    +frac(1, 2)(1+frac(phi.alt, v))^2
    (partial_mu theta)(partial^mu theta)
    -lambda v^2 phi.alt^2-lambda v phi.alt^3
    -frac(lambda, 4)phi.alt^4.
$

The Goldstone field $theta$ has only derivative interactions. In four
spacetime dimensions, the operators $phi.alt(partial theta)^2$ and
$phi.alt^2(partial theta)^2$ have engineering dimensions five and six,
with coefficients fixed by $1/v$ and $1/v^2$. Despite their
appearance, this theory is still renormalisable. One can understand
this from the couplings are not free parameters but related and fixed
by symmetry. Also in calculation, we need to be careful about the
measure of path integral.


== $"SO"(N)$ vector $"SO"(N)->"SO"(N-1)$ SSB

Consider $N$ real scalars forming a vector,
$
    bold(phi)(x)=vec(phi_1 (x), dots, phi_N (x)),
$
with
$
    cal(L)
    =frac(1, 2)partial_mu bold(phi) dot partial^mu bold(phi)
    -V(bold(phi)),\
    V(bold(phi))
    =-frac(1, 2)mu^2 bold(phi)^2
    +frac(lambda, 4)(bold(phi)^2)^2,
    quad bold(phi)^2=bold(phi) dot bold(phi).
$

Up to a constant,
$
    V(bold(phi))
    =frac(lambda, 4)(bold(phi)^2-v^2)^2,
    quad v^2=frac(mu^2, lambda).
$

The classical vacuum expectation values satisfy
$
    ⟨bold(phi)⟩ dot ⟨bold(phi)⟩=v^2.
$

They form the sphere $S^(N-1)$. Since the vacua are related by
$"SO"(N)$, choose
$
    ⟨bold(phi)⟩=vec(0, dots, 0, v).
$

The rotations preserving this vector form $"SO"(N-1)$, so the
symmetry-breaking pattern is
$
    "SO"(N)->"SO"(N-1),
    quad cal(M)_"vac"="SO"(N)/"SO"(N-1)≃S^(N-1).
$

Parametrise fluctuations by
$
    bold(phi)(x)
    =vec(pi_1(x), dots, pi_(N-1)(x), v+rho(x)),
    quad pi^2=sum_(a=1)^(N-1)pi_a^2.
$

Then
$
    cal(L)
    =frac(1, 2)(partial_mu rho)(partial^mu rho)
    +frac(1, 2)sum_(a=1)^(N-1)
    (partial_mu pi_a)(partial^mu pi_a)
    -V(rho,pi),
$
$
    V(rho,pi)
    =frac(lambda, 4)(2v rho+rho^2+pi^2)^2
    =frac(1, 2)m_rho^2 rho^2
    +lambda v rho(rho^2+pi^2)
    +frac(lambda, 4)(rho^2+pi^2)^2,
$
where
$
    m_rho^2=2lambda v^2=2mu^2,
    quad m_(pi_a)^2=0
    quad (a=1,dots,N-1).
$

There is one massive radial field and $N-1$ massless Goldstone fields.
This agrees with the number of broken generators,
$
    frac(N(N-1), 2)-frac((N-1)(N-2), 2)=N-1.
$

These examples motivate the general Goldstone theorem for spontaneous
breaking of continuous global internal symmetries in relativistic QFT,
to be discussed in the next lecture.

== Solitons in $ZZ_2$ Theory

SSB exist in QFT because we have infinite volume and infinite number
of DoF. However, in QM, we may have a double well potential, however,
the ground state is not degenerate.

=== Quantum mechanics versus the infinite-volume field theory

In an ordinary quantum-mechanical double well, tunnelling mixes
wavefunctions localised near the two minima. Schematically, if $|0_+⟩$
and $|0_-⟩$ denote such localised states, the approximate even and odd
combinations are
$
    |0_"even"⟩
    ≃frac(1, sqrt(2))(|0_+⟩+|0_-⟩),
    quad
    |0_"odd"⟩
    ≃frac(1, sqrt(2))(|0_+⟩-|0_-⟩).
$
// In QFT the two vacua are degenerate due to we have 0 tunneling
// amplitudes:
// $
//     chevron.l 0_+|H|0_- chevron.r = 0
// $
// one select one of the two vacua due to perturbation.
// However, this is
// not the case in QM.
Two combined even and odd state have different energies when the
tunnelling amplitude is nonzero; the unique ground state of the usual
finite double well is even.

For the broken QFT phase, distinct homogeneous vacua become orthogonal
in the infinite spatial-volume limit, and tunnelling between them
disappears. Schematically,
$
    ⟨0_+|0_-⟩->0,
    quad ⟨0_+|H|0_-⟩->0,
    quad E_(0,+)=E_(0,-).
$

An arbitrarily weak symmetry-breaking external perturbation can select
one vacuum.
// The order of limits matters: take infinite volume before
// removing the perturbation. For example, adding $-h phi$ to the
// potential selects $+v$ for $h>0$ and $-v$ for $h<0$.
Different regions of space can settle into the two different minima. A
field configuration interpolating between them is a domain wall.

=== Static field equation and the mechanical analogy

One may find that the lagrangian exist a static solution to the EoM.
Subtract the vacuum energy and use
$
    V(phi)=frac(lambda, 4)(phi^2-v^2)^2,
    quad V(±v)=0.
$

Take a configuration depending only on one spatial coordinate $x$. Its
energy per transverse area is
$
    cal(T)[phi]
    =integral_(-infinity)^infinity upright(d)x
    (frac(1, 2)(frac(upright(d)phi, upright(d)x))^2+V(phi)).
$

The static field equation follows by varying this functional:
$
    delta cal(T)=0,
    quad
    frac(upright(d)^2 phi, upright(d)x^2)
    =V'(phi)=lambda phi(phi^2-v^2).
$

This is mathematically equivalent to a one-dimensional particle with
coordinate $q = phi$ and time $t = x$, moving in the inverted
potential $-V(phi)$:
$
    L_"mech"=frac(1, 2)dot(q)^2+V(q),
    quad frac(upright(d)^2 q, upright(d)t^2)=V'(q),
    quad q<->phi,
    quad t<->x.
$

To get a finite energy configuration, the field must approach one of
the vaccum:
$
    phi(x)->phi_± in {+v,-v},
    quad frac(upright(d)phi, upright(d)x)->0
    quad "as" x->±infinity.
$

The constant solutions $phi=±v$ are the two vacua. For a nontrivial
interpolating solution, the mechanical trajectory leaves one maximum
of $-V$ and approaches the other.

=== Kink Solution

Multiplying the equation of motion by
$frac(upright(d)phi, upright(d)x)$ and integrating gives
$
    frac(1, 2)(frac(upright(d)phi, upright(d)x))^2-V(phi)=C.
$

The boundary conditions set $C=0$, so
$
    frac(1, 2)(frac(upright(d)phi, upright(d)x))^2=V(phi).
$

For the increasing solution between $-v$ and $v$,
$
    frac(upright(d)phi, upright(d)x)
    =sqrt(frac(lambda, 2))(v^2-phi^2).
$

Separating variables yields
$
    integral frac(upright(d)phi, v^2-phi^2)
    =sqrt(frac(lambda, 2))(x-x_0),
$
$
    frac(1, 2v)ln (frac(v+phi, v-phi))
    =sqrt(frac(lambda, 2))(x-x_0).
$

Thus the kink and antikink solutions are
$
    phi_±(x)
    =±v tanh (frac(mu(x-x_0), sqrt(2)))
    =±v tanh (frac(m_chi (x-x_0), 2)).
$
// The centre $x_0$ is arbitrary because of translation invariance. With
// the potential and $mu$ defined above, the argument is
// $mu(x-x_0)/sqrt(2)$;
// the handwritten $tanh(mu x)$ is missing this $sqrt(2)$ factor.
For the kink,
$
    phi_+(-infinity)=-v,
    quad phi_+(+infinity)=v.
$

Its energy density is localised in the $x$ direction. The
first-integral equation gives
$
    cal(E)(x)
    =frac(1, 2)(frac(upright(d)phi, upright(d)x))^2+V(phi)
    =(frac(upright(d)phi, upright(d)x))^2,
$
$
    cal(E)(x)
    =frac(mu^4, 2lambda)
    cosh^(-4)(frac(mu(x-x_0), sqrt(2))).
$
// Consequently the wall tension is
// $
//     cal(T)
//     =integral_(-infinity)^infinity upright(d)x cal(E)(x)
//     =frac(2sqrt(2)mu^3, 3lambda)
//     =frac(2sqrt(2lambda), 3)v^3.
// $

The energy-density localized in some space point (or plane). In one
spatial dimension the kink has finite total energy (cause it is just a
point) and behaves as a soliton. In three spatial dimensions, the
configuration is uniform along the two transverse directions, so it is
a planar domain wall with finite energy per area, separating regions
in the two different vacua.
