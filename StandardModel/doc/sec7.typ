#import "../env/lib.typ": *

= The Higgs Mechanism

// References: Peskin and Schroeder, Chapter 20; Schwartz, Sections 28.3 and 28.4. We use the Minkowski metric $(+,-,-,-)$.

// == Why massive vectors suggest a Higgs description

Gauge transformations describe a redundancy in field variables. For
example, configurations related by $A_mu->A_mu+partial_mu alpha$
represent the same physics. The Higgs mechanism uses scalar fields to
describe massive vectors within a gauge-invariant theory. Why do we
need this?

A massive vector has a longitudinal polarisation whose high-energy
behaviour is
$
    epsilon_L^mu (p)=frac(p^mu, m)+cal(O)(frac(m, E)).
$

Generic interacting massive-vector theories can then have amplitudes
growing with powers of $E/m$. Without the appropriate additional
structure, perturbation theory breaks down at a scale parametrically
of order
$
    Lambda_"cutoff" ≲ frac(4pi, g)m.
$

The break down is due to the fact that tree level amplitudes can't
grown arbitrarily in the energy scale, or the amplitude will be too
large and violate unitarity (possibility becomes non-sense).

The solution is that: 1. we cannot use perturbation theory to describe
high energy regime; 2. we need new physics. So here for the massive
vector fields, we make up some new physics to describe them. And this
is Higgs mechanism, where massive vector fields comes from gauging a
SSB theory.


//
// This estimate concerns the interacting theories discussed here, not a
// claim that a free Proca field is inconsistent. In a Higgs theory,
// relations among masses and couplings supply cancellations in
// longitudinal-vector scattering compatible with renormalisability.

== U(1) Higgs Mechanism

We consider a following SSB complex scalar field theory gauged under a
$U(1)$ symmetry. The Lagrangian is:
$
    cal(L)
    =(D_mu phi)^* D^mu phi-V(phi)
    -frac(1, 4e^2)F_(mu nu)(A)F^(mu nu)(A),
$
$
    D_mu=partial_mu-i A_mu,
    quad F_(mu nu)(A)=partial_mu A_nu-partial_nu A_mu,
$
$
    phi->e^(i alpha(x))phi,
    quad A_mu->A_mu+partial_mu alpha.
$

The scalar potential is
$
    V(phi)=-mu^2|phi|^2+lambda|phi|^4,
    quad mu^2>0,
    quad lambda>0.
$

If the quadratic sign is reversed, the perturbative vacuum is $phi=0$:
there is a massive charged complex scalar and a massless photon. In
the Higgs regime however, the U(1) symmetry has an SSB, define
$
    v^2=frac(mu^2, lambda),
    quad V(phi)=lambda(|phi|^2-frac(v^2, 2))^2+"constant".
$


- Variable Change

In a chosen gauge the vacuum can be represented by $⟨phi⟩=v/sqrt(2)$.
This expectation value is gauge dependent; the physical conclusions
concern the spectrum and gauge-invariant observables. Use
$
    phi(x)=frac(v+rho(x), sqrt(2))e^(i theta(x) slash v).
$
#remark([
    I think I understand this as an useful field redefinition instead
    of "expanding around the vaccum". This is useful cause it helped
    with describing the physics around the SSB vaccum.
])
The radial field is invariant under the local transformation, while
$
    rho->rho,
    quad theta->theta+v alpha(x).
$

The covariant derivative is
$
    D_mu phi
    &=frac(e^(i theta slash v), sqrt(2))
    (partial_mu rho+i frac(v+rho, v)partial_mu theta-i(v+rho)A_mu) \
    &=frac(e^(i theta slash v), sqrt(2))
    (partial_mu rho-i(v+rho)(A_mu-frac(partial_mu theta, v))).
$

Thus, dropping a vacuum constant,
$
    cal(L) & =frac(1, 2)(partial rho)^2
             +frac(1, 2)(v+rho)^2
             (A_mu-frac(partial_mu theta, v))
             (A^mu-frac(partial^mu theta, v)) \
           & quad -lambda v^2 rho^2-lambda v rho^3-frac(lambda, 4)rho^4
             -frac(1, 4e^2)F_(mu nu)(A)F^(mu nu)(A).
$

The combination in the vector term is invariant, remember the gauge
transformation of the scalar field $theta$, we have:
$
    A_mu-frac(partial_mu theta, v)
    ->A_mu+partial_mu alpha
    -frac(partial_mu (theta+v alpha), v)
    =A_mu-frac(partial_mu theta, v).
$

The isolated term $A_mu A^mu$ is not gauge invariant; its completion
with $theta$ is. The expansion also contains vector-scalar mixing
proportional to $A_mu partial^mu theta$. To read physical masses,
introduce the canonically normalised field $B_mu$:
$
    A_mu=e B_mu,
    quad F_(mu nu)(A)=e F_(mu nu)(B).
$

Then
$
    cal(L) & =-frac(1, 4)F_(mu nu)(B)F^(mu nu)(B)
             +frac(1, 2)(partial rho)^2-V(rho) \
           & quad +frac(1, 2)(v+rho)^2
             (e B_mu-frac(partial_mu theta, v))
             (e B^mu-frac(partial^mu theta, v)),
$
$
    V(rho)=lambda v^2 rho^2+lambda v rho^3+frac(lambda, 4)rho^4.
$

- Gauge Fixing

The canonical gauge field transforms as
$B_mu->B_mu+partial_mu alpha/e$. Now to proceed the discussion, we do
a *gauge fixing* choosing $alpha=-theta slash v$ sets:
$
    theta'=0,
    quad phi'=frac(v+rho, sqrt(2)),
    quad B'_mu=B_mu-frac(partial_mu theta, e v).
$

This is unitary gauge, locally around the chosen nonzero scalar
background. In this gauge, relabelling $B'_mu$ as $B_mu$,
$
    cal(L)_"unitary"
    &=-frac(1, 4)F_(mu nu)(B)F^(mu nu)(B)
    +frac(1, 2)(partial rho)^2
    +frac(e^2, 2)(v+rho)^2 B_mu B^mu \
    &quad -lambda v^2 rho^2-lambda v rho^3-frac(lambda, 4)rho^4.
$

There is one massive vector and one physical radial real scalar, with
$
    m_B^2=e^2 v^2=frac(e^2 mu^2, lambda),
    quad m_rho^2=2lambda v^2=2mu^2.
$
// The field rescaling above also explains
// the otherwise implicit change from $-F^2/(4e^2)$ to $-F^2/4$ in the
// notes.
//

- Model Interaction

Expanding the vector coupling,
$
    frac(e^2, 2)(v+rho)^2 B_mu B^mu
    =frac(1, 2)m_B^2 B_mu B^mu
    +e^2 v rho B_mu B^mu
    +frac(e^2, 2)rho^2 B_mu B^mu.
$

With vertex factors obtained from $i cal(L)_"int"$, the interactions
are
$
    cal(V)_(rho B_mu B_nu)
    =2i e^2 v eta_(mu nu)=2i e m_B eta_(mu nu),
$
$
    cal(V)_(rho rho B_mu B_nu)=2i e^2 eta_(mu nu),
    quad cal(V)_(rho rho rho)=-6i lambda v,
    quad cal(V)_(rho rho rho rho)=-6i lambda.
$
#remark([
    This is not simple Feymann Rules vertex, but we count the
    permutation of the legs from the vertex, so we have some 2 and 6
    factors in the front.
])
// For the displayed metric and Lagrangian, the two vector-scalar vertex
// signs are positive. The negative signs written for them in the
// handwritten notes are inconsistent with the positive
// $e^2 (v+rho)^2 B_mu B^mu/2$ term.

The radial scalar is neutral, but its coupling to the vector is fixed
by the same parameters that determine the vector mass. These
correlations are essential to the high-energy behaviour.

The physical degrees of freedom match:
$
    "unbroken description:" quad 2 " real scalar modes"+2 " vector polarisations"=4,
$
$
    "Higgs description:" quad 1 " real scalar mode"+3 " vector polarisations"=4.
$

The angular field supplies the longitudinal polarisation of the
massive vector. It is not an additional physical massless scalar, the
"Goldstone Boson" is not physical.

// In
// the general case, unitary gauge removes the scalar coordinates along
// the gauge orbit $G/H$; gauge transformations in the stabiliser $H$
// remain and may require further gauge fixing.


#remark([
    One may find that Higgs looks like SSB. However, they are
    different. I currently understand Higgs as effect given by gauging
    a SSB theory. And the change of variable and gauge fixing is some
    techniques that help us to describe the physical effects of this
    gauging.
])

== General $G->H$ Higgs Mechanism



We can generalize the result for a generic group $G$ spontaneously
broken to $H$. The covariant derivative of $phi$ is
$
    D_mu phi_i & = partial_mu phi_i - i g A_mu^A T_(i j)^A phi_j \
               & = - g A_mu^A dot i T_(i j)^A v_j + dots \
               & = - g A_mu^(hat(a)) w_i^(hat(a)) + dots,
$
where we wrote $phi=bold(v)+chi$ and kept only the terms with $v$.
Here $w_i^(hat(a))=i T_(i j)^(hat(a)) v_j$, and only the broken
generators contribute since $T^a bold(v)=0$ for unbroken generators.
Then
$
    frac(1, 2)(D_mu phi)^2
    =frac(1, 2) g^2 A_mu^(hat(a)) A^(hat(b) mu)
    (bold(w)^(hat(a)))^T dot bold(w)^(hat(b))+dots.
$

So the $hat(a)$ vectors, i.e. the ones that belong to the broken
directions, have a mass matrix
$
    M_(hat(a) hat(b))^2=g^2 (bold(w)^(hat(a)))^T dot bold(w)^(hat(b)).
$

Since the $bold(w)^(hat(a))$ are linearly independent, the matrix has
full rank and all $hat(a)$ vectors are massive.

#remark([
    Here we can understand that a broken generator corresponds to a
    massive vector field. And the unbroken generator remains a
    massless vector field.
])

In summary, a gauge theory with $G -> H$ has
$
    & dim(H) " massless vectors", \
    & dim(G slash H)=dim(G)-dim(H) " massive vectors".
$

Note that there are no massless scalars. The would-be Goldstones
become the longitudinal polarizations of the massive vectors. The
Higgs fields are the radial massive modes $rho$.





// Take real scalar components $phi_i$ with kinetic term
// $frac(1, 2)(D_mu phi)_i (D^mu phi)_i$. Use canonical gauge fields and
// $
//     (D_mu phi)_i
//     =partial_mu phi_i-i g A_mu^A (T^A)_(i j)phi_j.
// $
//
// Let $bold(v)=⟨bold(phi)⟩$. As in the Goldstone discussion,
// $
//     T^a bold(v)=0,
//     quad T^(hat(a))bold(v)!=0.
// $
//
// Define real tangent vectors
// $
//     bold(w)^A=i T^A bold(v).
// $
//
// For a constant vacuum,
// $
//     D_mu bold(v)=-g A_mu^A bold(w)^A.
// $
//
// Hence the scalar kinetic term contains
// $
//     frac(1, 2)(D_mu bold(v)) dot (D^mu bold(v))
//     =frac(1, 2)A_mu^A (M^2)_(A B)A^(B mu),
// $
// $
//     (M^2)_(A B)=g^2 bold(w)^A dot bold(w)^B.
// $
//
// This is a positive semidefinite Gram matrix. Unbroken generators have
// $bold(w)^a=0$. On the broken subspace, the vectors are independent and
// the mass matrix has full rank:
// $
//     "rank"(M^2)=dim(G)-dim(H).
// $
//
// Therefore the tree-level vector spectrum contains
// $
//     dim(H) " massless vectors",
//     quad (dim(G)-dim(H)) " massive vectors".
// $
//
// The Goldstone fields along the gauge orbit become their longitudinal
// modes. Other scalar directions remain physical. Their masses depend on
// the potential; the removal of gauge Goldstones does not rule out
// additional physical massless scalars from other symmetries or flat
// directions.
//
// If there are $n$ real scalar components and $r=dim(G)-dim(H)$ broken
// gauge directions, the degree count is
// $
//     2dim(G)+n
//     =2dim(H)+3r+(n-r).
// $

== $"SO"(3)$ Higgs Mechanism

Let
$
    bold(phi)=vec(phi_1, phi_2, phi_3).
$

Use real antisymmetric generators $(t_A)_(i j)=epsilon_(A i j)$, for
example
$
    t_3=mat(0, 1, 0; -1, 0, 0; 0, 0, 0).
$

Hermitian generators are $T_A=-i t_A$. The covariant derivative can be
written in either convention:
$
    D_mu bold(phi)
    =partial_mu bold(phi)-e A_mu^A t_A bold(phi)
    =partial_mu bold(phi)-i e A_mu^A T_A bold(phi).
$

With canonical gauge kinetic terms,
$
    cal(L)
    =-frac(1, 4)F_(mu nu)^A F^(A mu nu)
    +frac(1, 2)D_mu bold(phi) dot D^mu bold(phi)-V(bold(phi)),
$
$
    F_(mu nu)^A
    =partial_mu A_nu^A-partial_nu A_mu^A
    +e epsilon^(A B C)A_mu^B A_nu^C,
$
$
    V(bold(phi))
    =-frac(m^2, 2)bold(phi)^2+frac(lambda, 8)(bold(phi)^2)^2,
    quad m^2>0,
    quad lambda>0.
$
#remark([
    Notice that here we directly use the canonical gauge fields. So
    the coupling presents in the covariant derivative, gauge
    transformation...
])

For a nonzero extremum,
$
    frac(partial V, partial phi_i)
    =(-m^2+frac(lambda, 2)bold(phi)^2)phi_i=0, quad
    bold(v)^2=v^2=frac(2m^2, lambda).
$
The minimum can also be written as $m^2/2=lambda v^2/4$. The possible
vacuum representatives form $S^2$. Choose
$
    bold(v)=vec(0, 0, v),
    quad "SO"(3)->"SO"(2)≃"U"(1).
$

The generators $t_1,t_2$ are broken and $t_3$ is unbroken. Therefore,
we expect two massive vectors and one massless vector.

// In a gauge
// theory, these different orientations are gauge-related vacuum
// representatives.

#remark([
    we are now using a very sloppy language, we are not really
    choosing a vaccum or breaking any gauge symmetry, but motivating a
    choice of field redefinition that help us see this physics.

    This looks like a choice of vaccum as we did in SSB, However, due
    to the fact that the operator expectation value is not gauge
    invariant, we cannot say that we choose a vaccum. What is certain
    is that these series of procedure motivated a field redefinition
    that extract the physics around the gauged SSB theory.
])

With the motivation above we can redefine the field as:
$
    bold(phi)
    =e^(xi_1 t_1+xi_2 t_2)vec(0, 0, 1)(v+sigma)
    =R(xi_1,xi_2)vec(0, 0, 1)(v+sigma).
$

The dimensionless coordinates $xi_1,xi_2$ describe the gauge-orbit
directions. Now choose the *Unitary gauge*, which sets them to zero:
$
    xi_1=xi_2=0,
    quad bold(phi)=vec(0, 0, v+sigma).
$

The covariant derivative then gives
$
    D_mu bold(phi)
    =vec(e(v+sigma)A_mu^2, -e(v+sigma)A_mu^1, partial_mu sigma),
$
$
    frac(1, 2)(D_mu bold(phi)) dot (D^mu bold(phi))
    =frac(1, 2)(partial sigma)^2
    +frac(e^2, 2)(v+sigma)^2
    (A_mu^1 A^(1 mu)+A_mu^2 A^(2 mu)).
$

// The scalar kinetic term is positive in the metric convention used
// here. The negative sign on this term in the handwritten unitary-gauge
// expression is a typo.

Subtracting the vacuum energy,
$
    V(v+sigma)-V(v)
    =frac(lambda, 8)(2v sigma+sigma^2)^2
    =frac(lambda v^2, 2)sigma^2
    +frac(lambda v, 2)sigma^3+frac(lambda, 8)sigma^4.
$

Thus
$
    cal(L)_"unitary" =&-frac(1, 4)F_(mu nu)^A F^(A mu nu)
    +frac(1, 2)(partial sigma)^2
    +frac(e^2, 2)(v+sigma)^2
    (A_mu^1 A^(1 mu)+A_mu^2 A^(2 mu)) \
    & -frac(lambda v^2, 2)sigma^2
    -frac(lambda v, 2)sigma^3-frac(lambda, 8)sigma^4.
$

The fields $A_mu^1,A_mu^2$ have equal mass. Under the "residual"
$"U"(1)$ generated by $t_3$, the gauge fields transform as
$delta A_mu^1=theta A_mu^2$, $delta A_mu^2=-theta A_mu^1$,
$delta A_mu^3=frac(1, e) partial_mu theta$, so $A_mu^3$ is the
$"U"(1)$ gauge field while $(A_mu^1, A_mu^2)$ rotate as a doublet
under the gauge transformation.

Combine them into charged vector fields of the residual $"U"(1)$:
$
    W_mu^±=frac(A_mu^1±i A_mu^2, sqrt(2)).
$
one may find that under the U(1) gauge transformation, $W_mu^±$
transforms as $W_mu^±->e^(minus.plus i theta) W_mu^±$. The mass of the
massive vectors are:
$
    m_W^2=e^2 v^2,
    quad m_(A^3)=0,
    quad m_sigma^2=lambda v^2=2m^2.
$

The remaining massless gauge field $A_mu^3$ plays the role of a
photon. There are two massive charged vectors and one massive radial
scalar. The radial coupling to the vectors is fixed by the mass term:
$
    frac(e^2, 2)(v+sigma)^2
    (A_mu^1 A^(1 mu)+A_mu^2 A^(2 mu))
    =m_W^2 (1+frac(sigma, v))^2 W_mu^+ W^(-mu).
$

Finally, the physical degrees of freedom match the original
description:
$
    3 times 2+3=2 times 3+2+1=9.
$
note that massive vectors have 3 DoF and massless vectors have 2 DoF.


== Note on Absorbed and Canonical Gauge Fields

There are two conventions for gauge fields. We make it explicit here
to avoid confusion.

#align(center, table(
    columns: 3,
    align: center + horizon,
    inset: 8pt,
    table.header(
        [],
        [*Canonical* ($g$ explicit)],
        [*Absorbed* ($hat(A)_mu = g A_mu$)],
    ),
    [Covariant derivative],
    [$D_mu = partial_mu - i g A_mu$],
    [$D_mu = partial_mu - i hat(A)_mu$],

    [Matter field], [$psi -> U psi$], [$psi -> U psi$],

    [Gauge field (finite)],
    [$A_mu -> U A_mu U^(-1) - frac(i, g) (partial_mu U) U^(-1)$],
    [$hat(A)_mu -> U hat(A)_mu U^(-1) - i (partial_mu U) U^(-1)$],

    [Gauge field (infinitesimal)],
    [$delta A_mu^a = frac(1, g) partial_mu alpha^a + f^(a b c) A_mu^b alpha^c$],
    [$delta hat(A)_mu^a = partial_mu alpha^a + f^(a b c) hat(A)_mu^b alpha^c$],

    [Field strength],
    [$F_(mu nu) = partial_mu A_nu - partial_nu A_mu - i g [A_mu, A_nu]$],
    [$hat(F)_(mu nu) = partial_mu hat(A)_nu - partial_nu hat(A)_mu - i [hat(A)_mu, hat(A)_nu]$],

    [Components],
    [$F_(mu nu)^a = partial_mu A_nu^a - partial_nu A_mu^a + g f^(a b c) A_mu^b A_nu^c$],
    [$hat(F)_(mu nu)^a = partial_mu hat(A)_nu^a - partial_nu hat(A)_mu^a + f^(a b c) hat(A)_mu^b hat(A)_nu^c$],

    [Relation to $D$],
    [$[D_mu, D_nu] = - i g F_(mu nu)$],
    [$[D_mu, D_nu] = - i hat(F)_(mu nu)$],

    [Field-strength transformation],
    [$F_(mu nu) -> U F_(mu nu) U^(-1)$],
    [$hat(F)_(mu nu) -> U hat(F)_(mu nu) U^(-1)$],

    [Kinetic term],
    [$- frac(1, 4) F_(mu nu)^a F^(a mu nu)$],
    [$- frac(1, 4 g^2) hat(F)_(mu nu)^a hat(F)^(a mu nu)$],
))
