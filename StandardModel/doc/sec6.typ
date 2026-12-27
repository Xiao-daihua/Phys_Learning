#import "../env/lib.typ": *

= Goldstone Bosons

// References: Peskin and Schroeder, Sections 11.1, 20.1, 21.2; Schwartz, Chapter 28. The discussion concerns continuous global internal symmetries of relativistic QFT in a Lorentz-invariant vacuum.

== Broken generators and massless modes

For a broken global $"U"(1)$, there is one massless boson. For the
real-vector model,
$
    "SO"(N)->"SO"(N-1),
    quad
    frac(N(N-1), 2)-frac((N-1)(N-2), 2)=N-1,
$
and there are $N-1$ massless modes. This phenomenon is occurs in
general. Let $G$ act on real scalar components $phi_alpha$ through
Hermitian generators $T^A$. Let $bold(v)=⟨bold(phi)⟩$ be a chosen
vacuum. Split the generators into unbroken and broken directions:
$
    {T^A}={T^a,T^(hat(a))},
    quad T^a bold(v)=0,
    quad T^(hat(a))bold(v)!=0,
$
$
    a=1,dots,dim(H),
    quad hat(a)=1,dots,dim(G)-dim(H).
$

Here $H$ is the subgroup preserving $bold(v)$. Since
$
    [T^a,T^b]bold(v)=0,
$
the unbroken generators form a subalgebra. Expanding their commutator
in the chosen basis,
$
    [T^a,T^b]bold(v)
    =i f^(a b c)T^c bold(v)
    +i f^(a b hat(c))T^(hat(c))bold(v)=0.
$
#remark([
    Remember by definition the number of Lie algebra generators is the
    dimension of the group.
])
The vectors associated with independent broken generators are linearly
independent, so
$
    f^(a b hat(c))=0,
    quad [T^a,T^b]=i f^(a b c)T^c.
$
We now see that the group $G$ is broken into a subgroup $H$ generated
by the $T^a$, forming the above subalgebra.

The vacuum orbit (all possible vaccum that the unbroken symmetry can
rotate the vaccum to) is locally the coset $G slash H$ and has
dimension $dim(G)-dim(H)$. Broken generators $T^(hat(a))$ belong to a
complement of the Lie algebra of $H$

#remark([Coset of a subgroup is defined as:
    $
        G slash H={g H: g in G},
        quad g H={g h: h in H}.
    $
    It is normally not a group. However, we don't really need this
    property in SSB.
])

Now we concretely state the Goldstone theorem:
#theorem[Goldstone theorem][
    For a broken generator $T^(hat(a))$, the theory has a massless
    mode $pi^(hat(a))$.
    $
        a = 1,dots,dim(G)-dim(H).
    $
]


== Tree-level Proof of the Goldstone Theorem

Take canonical scalar kinetic terms,
$
    cal(L)=frac(1, 2)partial_mu phi_alpha partial^mu phi_alpha-V(phi).
$

Repeated component indices are summed. Under an infinitesimal
transformation,
$
    phi'_alpha
    =(e^(i theta_A T^A))_(alpha beta)phi_beta
    =phi_alpha+i theta_A (T^A)_(alpha beta)phi_beta
    +cal(O)(theta^2).
$

Invariance of the potential implies
$
    V(phi+delta phi)=V(phi),
    quad
    frac(partial V, partial phi_alpha)delta phi_alpha=0.
$

Since the parameters are arbitrary,
$
    frac(partial V, partial phi_alpha)
    (T^A)_(alpha beta)phi_beta=0
    quad "for every" A.
$

Differentiate with respect to $phi_gamma$:
$
    frac(partial^2 V, partial phi_gamma partial phi_alpha)
    (T^A)_(alpha beta)phi_beta
    +frac(partial V, partial phi_alpha)(T^A)_(alpha gamma)=0.
$<eq-diffgold>

At a minimum of the potential, we should have one vaccum configuration
$phi=bold(v)$, and the first derivative of the potential vanishes
should vanish there:
$
    frac(partial V, partial phi_alpha)|_(phi=bold(v))=0.
$

Define the mass-squared matrix by the Hessian,
$
    (M^2)_(gamma alpha)
    =frac(partial^2 V, partial phi_gamma partial phi_alpha)|_(phi=bold(v)).
$
#remark([
    Remember what we mean by mass. It is a term like
    $- 1/2 m^2 phi^2$
    in the Lagrangian. If we use the second derivative language, it is
    the second derivative of the potential and then do a
    diagonalization under field redefinition. The eigenvalues will
    give the mass of the fields.
])

The differentiated invariance identity @eq-diffgold at the vaccum
configuration becomes
$
    (M^2)_(gamma alpha)(T^A)_(alpha beta)v_beta=0.
$

For $A=a$ (unbroken generator) this is trivial because
$T^a bold(v)=0$. For a broken generator, the real tangent vector is
defined as
$
    w_alpha^(hat(a))=i(T^(hat(a)))_(alpha beta)v_beta
$
and is nonzero and satisfies
$
    (M^2)_(gamma alpha)w_alpha^(hat(a))=0.
$

Thus the mass matrix has at least $dim(G)-dim(H)$ zero eigenvectors.
This is a tree-level proof. Quantum versions can be formulated using
Ward identities and the effective action, provided the symmetry is an
exact symmetry of the quantum theory and is spontaneously broken.


== Charge Commutators Proof of the Goldstone Theorem

=== Charge and Commutators

A conserved current obeys
$
    partial_mu j^mu=0,
    quad Q(t)=integral upright(d)^3 x j^0 (t,bold(x)).
$
However, for a SSB theory the operator $Q$ may diverge. We illustrate
this using a simple model:
$
    cal(L)=frac(1, 2)partial_mu phi_i partial^mu phi_i-V(phi)
$
with a symmetry acting of the field as:
$
    phi_i->phi_i+delta phi_i,
    quad delta phi_i=T_(i j)phi_j,
$

// The infinite-volume charge need not exist as an operator on the chosen
// broken-vacuum Hilbert space. First regulate it by integrating over a
// ball $B_R$:
// $
//     Q_R (t)=integral_(|bold(x)|<R)upright(d)^3 x j^0 (t,bold(x)).
// $
//
// For this calculation, use a real antisymmetric generator $t=i T$ and
// write $delta phi_i=t_(i j)phi_j$.

Noether's theorem gives
$
    j^mu
    =frac(partial cal(L), partial(partial_mu phi_i))delta phi_i
    =partial^mu phi_i T_(i j)phi_j.
$
#remark([
    This expression is in fact mainly for internal symmetries.
    Normally, we have another term behind the Noether current.
])

With $Pi_i=partial_0 phi_i$ defined as the canonical momentum, we have
$
    j^0 (t,bold(x))=Pi_i (t,bold(x))T_(i j)phi_j (t,bold(x)).
$

The equal-time commutator is
$
    [Pi_i (t,bold(x)),phi_k (t,bold(y))]
    =-i delta_(i k)delta^3 (bold(x)-bold(y)).
$
We can define a "charge" operator in a local region $R$ defined as:
$
    Q_R (t)=integral_(B_R)upright(d)^3 x j^0 (t,bold(x))
    =integral_(B_R)upright(d)^3 x Pi_i (t,bold(x))T_(i j)phi_j (t,bold(x)).
$
For $|bold(y)|<R$, it follows that
$
    [Q_R (t),phi_k (t,bold(y))]
    =integral_(B_R)upright(d)^3 x
    [Pi_i (t,bold(x))T_(i j)phi_j (t,bold(x)),phi_k (t,bold(y))]
    =-i T_(k j)phi_j (t,bold(y)),
$
$
    i[Q_R (t),phi_k (t,bold(y))]=delta phi_k (t,bold(y)).
$

Thus $Q_R$ generates the symmetry on operators inside the ball.
Current conservation gives
$
    frac(upright(d)Q_R, upright(d)t)
    =integral_(B_R)upright(d)^3 x partial_0 j^0
    =-integral_(B_R)upright(d)^3 x partial_i j^i
    =-integral_(partial B_R)upright(d)S_i j^i.
$

The surface normal is outward. A finite-region charge changes if
current flows through its boundary. For a local operator $cal(O)(0)$,
consider
$
    C_R (t)=⟨0|[Q_R (t),cal(O)(0)]|0⟩.
$
Plug in the time derivative of the local region charge:
$
    frac(upright(d)C_R, upright(d)t)
    =-integral_(partial B_R)upright(d)S_i
    ⟨0|[j^i (t,bold(x)),cal(O)(0)]|0⟩.
$

Microcausality implies
$
    [j^i (t,bold(x)),cal(O)(0)]=0
    quad "if" |bold(x)|>|t|.
$

For fixed $t$, choose $R>|t|$. The surface term then vanishes. The
large-$R$ limit of this commutator is time independent, therefore it
is conserved.

=== Why the broken charge is problematic

Now we want to discuss what happens to the charge and the commutator
in a SSB theory. For a broken generator act on the vaccum, we have:
$
    T_(i j)v_j!=0.
$
or we write using the field operator:
$
    braket(0, delta phi_i (0)|0) = T_(i j)braket(0, phi_j (0), 0) = T_(i j)v_j!=0.\
    braket(0, [Q(t),phi_i (0)]|0) = -i T_(i j)v_j!=0.
$

#remark([
    This can be viewed as a quantum definition of SSB. That the
    commutator of the charge and the field have a nonzero vacuum
    expectation value constant in time.
])

Now we can see that the charge is ill defined through the uncertainty
principle. We can define the fluctuations of a spatially averaged
order parameter. Define
$
    overline(phi)_R
    =frac(1, cal(V)_R)integral_(B_R)upright(d)^3 x phi(x),
    quad cal(V)_R=frac(4pi, 3)R^3.
$

At equal time,
$
    (Delta overline(phi)_R)^2
    =frac(1, cal(V)_R^2)
    integral_(B_R)upright(d)^3 x upright(d)^3 y
    (⟨phi(x)phi(y)⟩-⟨phi(x)⟩⟨phi(y)⟩).
$

Cluster decomposition means that the connected correlator tends to
zero at large separation:
$
    ⟨phi(bold(r))phi(0)⟩
    -⟨phi(bold(r))⟩⟨phi(0)⟩->0
    quad "as" |bold(r)| ->infinity.
$

With suitable smearing and regularity assumptions, the spatial average
goes to 0 as $R->infinity$. On the other hand, the uncertainty
relation gives
$
    Delta A Delta B>=frac(1, 2)|⟨[A,B]⟩|,
$
$
    Delta Q_R Delta overline(phi)_R
    >=frac(1, 2)|⟨[Q_R,overline(phi)_R]⟩|.
$

If the order parameter has a nonzero symmetry variation, the
right-hand side remains nonzero. As $Delta overline(phi)_R->0$, the
charge fluctuations must grow. This illustrates that the
infinite-volume charge is not a well-defined operator on the Hilbert
space built on the chosen vacuum.


=== Implication for Massless Modes


However, the commutator of the charge with a local operator can be a
well defined object. Spontaneous breaking can be detected by a local
field (for example $phi_i$, we write $cal(O)$ here WLOG) for which
$
    C(t)=lim_(R->infinity)⟨0|[Q_R (t),cal(O)(0)]|0⟩
    =c!=0.
$

Insert a complete set of energy-momentum eigenstates. Schematically,
with the state sum including momentum integrals,
$
    c & = sum_n (2pi)^3 delta^3 (bold(p)_n)
        ⟨0|j^0 (0)|n⟩⟨n|cal(O)(0)|0⟩e^(-i E_n t) \
      & quad -sum_n (2pi)^3 delta^3 (bold(p)_n)
        ⟨0|cal(O)(0)|n⟩⟨n|j^0 (0)|0⟩e^(i E_n t).
$
#remark([
    The operators $H$ and $bold(P)$ generate time and space
    translations,
    $
        j^0 (t,bold(x))
        =e^(i(H t-bold(P) dot bold(x))) j^0 (0) e^(-i(H t-bold(P) dot bold(x))).
    $

    The vacuum has zero energy and momentum, while $|n⟩$ has $E_n$ and
    $bold(p)_n$. Hence
    $
        ⟨0|j^0 (t,bold(x))|n⟩
        &=e^(-i E_n t) e^(i bold(p)_n dot bold(x)) ⟨0|j^0 (0)|n⟩, \
        ⟨n|j^0 (t,bold(x))|0⟩
        &=e^(i E_n t) e^(-i bold(p)_n dot bold(x)) ⟨n|j^0 (0)|0⟩.
    $

    The spatial integral in $Q$ then selects zero momentum,
    $
        integral upright(d)^3 x e^(plus.minus i bold(p)_n dot bold(x))
        =(2pi)^3 delta^3 (bold(p)_n).
    $
])

The spatial integral selects zero spatial momentum. This means that
the only states that can contribute to a nonzero commutator that are
independent of time are those with:

- Zero Spacial Momentum and Zero Energy (Massless States)

- To contribute it also need to satisfy:
$
    ⟨0|j^0 (0)|n⟩!=0,
    quad ⟨n|cal(O)(0)|0⟩!=0.
$
We notice that every broken generator gives a current and therefore
gives a nonzero commutator with some local operator. This implies that
every broken generator gives a massless mode. This is the Goldstone
theorem.

#remark[Why Boson][
    It seems that we only shown that there is a massless mode, but we
    haven't shown that it is a boson. The reason is that we are
    assuming a charge to be bosonic operator. A state created by a
    bosonic operator acting on vaccum should be a bosonic state.
]

// A nonzero
// time-independent commutator requires spectral weight reaching zero
// energy there. In a relativistic theory this is the massless Goldstone
// contribution, with nonzero overlaps of the schematic form
// $
//     ⟨n|cal(O)(0)|0⟩!=0,
//     quad ⟨0|j^mu (0)|n⟩!=0.
// $
//
// The zero-momentum expression should be understood as the limit of the
// regulated spectral integral; a strictly zero-momentum plane wave is
// not a normalisable isolated state.

=== The broken $"U"(1)$ example

Write the complex scalar as
$
    phi=frac(v+sigma+i eta, sqrt(2)).
$
Remember the U(1) conserved current is
$
    j_mu
    =i(phi partial_mu phi^*-phi^* partial_mu phi)
    =2 "Im"(phi^* partial_mu phi).
$
We plug the above expression into the current and get:
$
    j_mu=(v+sigma)partial_mu eta-eta partial_mu sigma.
$
We now consider the linear order about the vacuum, $(+,-,-,-)$ metric:
$
    j^0=v partial_0 eta+dots,
    quad Q=integral upright(d)^3 x v Pi_eta+dots,
    quad [Q,eta(0)]=-i v.
$
Here we define the canonical momentum of $eta$ as
$Pi_eta=partial_0 eta$ and by canonical quantization, they satisfies
the canonical commutation relation. Therefore we can derive the
commutation.

#remark([
    Above we only consider the quantum fluctuation of the Goldstone
    boson $eta$ and ignore the radial mode $sigma$. Cause here we only
    want to show the contribution of the Goldstone boson, and
    physically at low energy, the radial mode is heavy and we only see
    the goldstone boson fluctuation.
])

// Consider in this theory, we just take the field $eta(x)$ naively as a
// free massless scalar field and do the computation. (This works and
// illustrate the above result at tree level.) we have:
// $
//     ⟨0|eta(x)|eta(p)⟩=e^(-i p dot x),\
//     ⟨0|j_mu (0)|eta(p)⟩=-i v p_mu.
// $
// where $|eta(p)⟩$ is the one-particle state of the Goldstone boson with
// momentum $p$. One can think of acting a creation operator on the
// vacuum to create this state.

The operator $eta(0)$ and the current should both connect the vacuum
to the one-particle state $|eta(p)⟩$, by a similar argument as above
section:
$
    ⟨eta(p)|eta(0)|0⟩ & !=0, quad ⟨0|J_0 (0)|eta(p)⟩ & !=0.
$
By normalizing $⟨eta(p)|eta(0)|0⟩=1$, then plug into the commutation
relation:
$
    & integral frac(upright(d)^3 p, 2p_0) delta^3 (bold(p))
      \(⟨0|J_0 (0)|eta(p)⟩⟨eta(p)|eta(0)|0⟩ -⟨0|eta(0)|eta(p)⟩⟨eta(p)|J_0 (0)|0⟩\)
      =-i v
$
is satisfied for
$
    ⟨0|J_0 (0)|eta(p)⟩=-i v p_0.
$

Lorentz covariance implies
$
    ⟨0|J_mu (0)|eta(p)⟩=-i v p_mu.
$
#remark([
    This is due to the fact that $p^mu$ is the only available Lorentz
    vector.
])

Notice taking a drivative of the current gives:
$
    ⟨0|partial^mu J_mu (0)|eta(p)⟩
    =(-i p^mu)(-i v p_mu)
    =-v p^2
    =-v m_eta^2,
$
so current conservation implies $m_eta=0$. (This is derived by using
the spacetime translation operator act on the current operator
$J^mu (x) = e^(i P dot x) J^mu (0) e^(-i P dot x)$, and then using the
fact that $P^mu |eta(p)⟩ = p^mu |eta(p)⟩$.) We now see the Goldstone
boson mode in a concrete example.

=== Spin-0 Real Scalar

In fact the full Goldstone theorem shall state that the Goldstone boson should be a *Real Spin-0 Massless* particle. The argument is that we consider SSB of internal symmetries, so the order parameter should not have extra charge of spacetime symmetry, or it would lead to breaking of the spacetime symmetry.

So the order parameter $cal(O)$ should be a scalar in spacetime symmetry. Therefore, in SSB the order parameter interpolate the vacuuma and the goldstone boson:
$
    chevron.l 0|cal(O)|pi(p)chevron.r != 0.
$
So this need the goldstone boson to be a spin-0 particle. The masslessness is already shown above.


// For example, inserting these matrix elements into the equal-time
// commutator gives
// $
//     integral frac(upright(d)^3 p, (2pi)^3 2E_p)
//     (2pi)^3 delta^3 (bold(p))
//     ((-i v E_p)-(i v E_p))=-i v.
// $
//
// This expression is understood through the regulated zero-momentum
// limit. Lorentz covariance fixes the full matrix element to be
// proportional to $p_mu$. Current conservation then implies
// $
//     ⟨0|partial^mu j_mu (0)|eta(p)⟩
//     =-v p^2=-v m_eta^2=0,
//     quad m_eta=0.
// $
//
// The overall sign of the current matrix element changes with phase
// conventions. The sign used here is consistent with both $[Q,eta]=-i v$
// and the displayed $e^(-i p dot x)$ convention; the masslessness
// conclusion is independent of that sign.

== Linear and nonlinear sigma models

We now focus on the SSB of sigma models with a
$"SU"(2)_L times "SU"(2)_R$ symmetry.

=== The $"SU"(2)_L times "SU"(2)_R$ linear model

Let $tau^a$ be the Pauli matrices, with
$"Tr"(tau^a tau^b)=2delta^(a b)$. Introduce
$
    Sigma=sigma bold(1)+i tau^a pi^a,
    quad frac(1, 2)"Tr"(Sigma^dagger Sigma)=sigma^2+bold(pi)^2.
$
// #remark([
//   Note that $Sigma $ is a special kind of 2 times 2 complex matrix. We choose such matrix to implement the $"SU"(2)_L times "SU"(2)_R$ symmetry. The $sigma $ and $pi^a $ are real scalar fields. ])

#remark([
    Note that $Sigma$ is not a general $2 times 2$ complex matrix.
    Since $sigma$ and $pi^a$ are real scalar fields, it has only 4
    real degrees of freedom and can be written as
    $
        Sigma=rho U, quad rho=sqrt(sigma^2+bold(pi)^2), quad U in "SU"(2).
    $
    This form is preserved by $Sigma -> L Sigma R^dagger$, so it is
    the minimal choice that realizes the $"SU"(2)_L times "SU"(2)_R$
    symmetry linearly.
])

Consider
$
    cal(L)
    =frac(1, 4)"Tr"(partial_mu Sigma^dagger partial^mu Sigma)
    +frac(mu^2, 4)"Tr"(Sigma^dagger Sigma)
    -frac(lambda, 16)("Tr"(Sigma^dagger Sigma))^2.
$

It is invariant under
$
    Sigma->L Sigma R^dagger,
    quad Sigma^dagger->R Sigma^dagger L^dagger,
    quad L,R in "SU"(2).
$
In components, we have:
$
    cal(L)
    =frac(1, 2)partial_mu sigma partial^mu sigma
    +frac(1, 2)partial_mu bold(pi) dot partial^mu bold(pi)
    +frac(mu^2, 2)(sigma^2+bold(pi)^2)
    -frac(lambda, 4)(sigma^2+bold(pi)^2)^2.
$

Choose the vacuum $⟨sigma⟩=v$, $⟨bold(pi)⟩=0$, where
$v^2=mu^2 slash lambda$. Writing $sigma=v+tilde(sigma)$ gives, up to a
constant, the Lagrangian can be written as
$
    cal(L)
    =frac(1, 2)(partial tilde(sigma))^2-mu^2 tilde(sigma)^2
    +frac(1, 2)(partial bold(pi))^2
    -lambda v tilde(sigma)(tilde(sigma)^2+bold(pi)^2)
    -frac(lambda, 4)(tilde(sigma)^2+bold(pi)^2)^2.
$

Here $(partial X)^2$ denotes $partial_mu X partial^mu X$, with a
component sum for vectors. There are three massless pions and a radial
mode with
$
    m_(tilde(sigma))^2=2lambda v^2=2mu^2.
$

The vacuum matrix is $⟨Sigma⟩=v bold(1)$. It is invariant under $L=R$
transformation, giving
$
    "SU"(2)_L times "SU"(2)_R->"SU"(2)_V.
$

For vector transformations, take $L=R=e^(-i theta^a tau^a slash 2)$.
Infinitesimally,
$
    delta sigma=0,
    quad delta pi^i=epsilon^(i j k)theta^j pi^k.
$

The pions form a triplet and $sigma$ is a singlet of the unbroken
group. For axial transformations $L=e^(-i theta^a tau^a slash 2)$,
$R=e^(i theta^a tau^a slash 2)$,
$
    delta sigma=theta^a pi^a,
    quad delta pi^a=-theta^a sigma.
$
We can see that under the broken axial transformation, $sigma$ field
transform. At $sigma=v+tilde(sigma)$, the latter includes the shift
$delta pi^a=-v theta^a-theta^a tilde(sigma)$.

=== Square-root coordinates

Different field coordinates can describe the same theory, due to the
fact that field is just an integral variable in the theory. Introduce
a radial field $s$ and three coordinates $bold(phi)$ by
$
    Sigma=frac(v+s, v)
    (sqrt(v^2-bold(phi)^2)bold(1)+i tau^a phi^a).
$

Their relation to the Cartesian variables is
$
    s=sqrt((v+tilde(sigma))^2+bold(pi)^2)-v
    =tilde(sigma)+dots,
$
$
    bold(phi)
    =frac(v bold(pi), sqrt((v+tilde(sigma))^2+bold(pi)^2))
    =bold(pi)+dots.
$

In this coordinate patch,
$
    cal(L)
    =frac(1, 2)(partial s)^2-mu^2 s^2-lambda v s^3-frac(lambda, 4)s^4
    +frac(1, 2)(frac(v+s, v))^2
    ((partial bold(phi))^2
        +frac(
            (bold(phi) dot partial_mu bold(phi))
            (bold(phi) dot partial^mu bold(phi)),
            v^2-bold(phi)^2
        )).
$

The potential is independent of the pion coordinates, we only have $s$
in the potential. $s$ and $phi$ interactions are derivative
interactions, although this fact was hidden in the Cartesian
representation.

=== Exponential coordinates and the nonlinear sigma model

An alternative coordinate is:
$
    Sigma=(v+s)U,
    quad U=e^(i tau^a pi'^a slash v),
    quad U^dagger U=bold(1),
    quad det(U)=1.
$

The Lagrangian becomes
$
    cal(L)
    =frac(1, 2)(partial s)^2-mu^2 s^2-lambda v s^3-frac(lambda, 4)s^4
    +frac((v+s)^2, 4)"Tr"(partial_mu U^dagger partial^mu U).
$

Again, all pion dependence is in derivatives.
// The radial dependence
// ensures $frac(1, 2)"Tr"(Sigma^dagger Sigma)=(v+s)^2$;
Setting the heavy radial mode to its vacuum value gives the leading
low-energy nonlinear sigma model,
$
    cal(L)_"NLSM"
    =frac(v^2, 4)"Tr"(partial_mu U^dagger partial^mu U)+dots.
$
Here we omitted the high energy terms.

// The omitted terms are higher-derivative terms generated by the heavy
// radial field and other short-distance physics.

The square-root and exponential pion coordinates are related
explicitly by
$
    phi^a=pi'^a frac(sin(r/v), r/v),
    quad r=sqrt(pi'^a pi'^a),
$
$
    phi^a=pi'^a (1-frac(r^2, 6v^2)+dots).
$

Both sets agree to linear order near the vacuum of the original SSB
theory.

=== Representation independence and pion scattering

Consider $pi^+(p_1)pi^0 (p_2)->pi^+(p_3)pi^0 (p_4)$, with
$
    pi^±=frac(pi^1∓i pi^2, sqrt(2)),
    quad pi^0=pi^3,
    quad q=p_1-p_3,
    quad q^2=t.
$

- Cartesian Coordinates (Original One)

In Cartesian variables the relevant interactions are
$
    cal(L)_"int"
    =-frac(lambda, 4)(bold(pi)^2)^2
    -lambda v tilde(sigma)bold(pi)^2+dots.
$

The four-pion contact diagram and radial-exchange diagram given by
above 2 interactions
$
    i cal(M)
    =-2i lambda+(-2i lambda v)^2 frac(i, q^2-m_(tilde(sigma))^2)
    =-2i lambda(1+frac(2lambda v^2, q^2-2lambda v^2)).
$

Using $m_(tilde(sigma))^2=2lambda v^2$,
$
    i cal(M)
    =frac(i q^2, v^2)frac(1, 1-q^2/m_(tilde(sigma))^2)
    =frac(i q^2, v^2)+cal(O)(frac(q^4, v^2 m_(tilde(sigma))^2)).
$

The amplitude vanishes as $q^2->0$. The constant parts of the two
diagrams cancel even though the Cartesian interactions contain no
derivatives, we still see an explicit $q^2$ dependence in the
amplitude.


- Square-root Coordinates

In square-root variables, the relevant interactions begin as
$
    cal(L)_"int"
    =frac(1, 2)
    frac(
        (bold(phi) dot partial_mu bold(phi))
        (bold(phi) dot partial^mu bold(phi)), v^2-bold(phi)^2
    )
    +frac(s, v)(partial bold(phi))^2+dots.
$

The first term supplies the leading two-derivative four-pion vertex.
Each radial-pion vertex has two powers of momentum, so radial exchange
begins at order $q^4$. Therefore we only consider the first term,
which gives:
$
    i cal(M)=frac(i q^2, v^2)+dots,
$
in agreement with the Cartesian calculation. The exponential
representation gives the same on-shell result.

More generally, a local nonsingular field redefinition of the form
$
    phi=chi F(chi),
    quad F(0)=1,
$
preserves the on-shell S matrix when the measure, counterterms, and
external-state normalisation are treated consistently. The fields
interpolate the same one-particle states near the vacuum. Their
off-shell correlation functions and the appearance of their
Lagrangians can differ, while physical scattering amplitudes agree.
