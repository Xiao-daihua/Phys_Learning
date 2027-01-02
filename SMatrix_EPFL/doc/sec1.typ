#import "../env/lib.typ": *

// #let ket(..xs) = $|#xs.pos().join($,$)⟩$
// #let bra(..xs) = $⟨#xs.pos().join($,$)|$

= S-Matrix Basics
== Introduction
We use $hbar=c=1$. Useful conversions are
$
    1 "eV" approx 1.6 times 10^(-19) "J",
    quad 1 "GeV"/c^2 approx 1.8 times 10^(-27) "kg",
$
$
    hbar c approx 197 "MeV" dot "fm".
$
To make an introduction on S matrix bootstrap we consider QCD. For the proton,
$
    m_p approx 938 "MeV",
    quad lambda_p=frac(ℏ, m_p c) approx 0.21 "fm",
    quad r_p~0.8 "fm".
$
The Compton wavelength and proton radius are microscopic scales of
comparable order: the proton requires a quantum description. The
strong interaction coupling $alpha_s (mu)$ becomes large at scales of
order $Lambda_("QCD")$ at low energy, so perturbation theory is no
longer reliable there. Parametrically,
$
    m_p=cal(O)(Lambda_("QCD")),
    quad r_p=cal(O)(Lambda_("QCD")^(-1)).
$
#figure(
    image("../assets/photon.png", width: 70%),
) <fig-photon>
A proton-proton cross section of order $r_p^2$ corresponds to an
order-one scattering probability at impact parameter $b~r_p$. Here $b$
is the transverse separation of the incoming particles.


- *Soft hadronic scattering:* 

the collision energy can be large while
the transverse momentum transfer remains small, this means that the
scatter happens at large energy but only small momentum is exchanged,
which won't destroy the protons.
$
    sqrt(s) ≫ 1 "GeV",
    quad q_perp ≲ 1 "GeV",
    quad t approx -q_perp^2.
$
// Small momentum transfer does not by itself guarantee that the protons
// remain intact.


- *Quantum gravity:* 

tree-level graviton exchange has the schematic
high-energy behavior
$
    T_("tree") (s,t) ∝ G_N frac(s^2, -t),
    quad hat(S)=bold(1)+i hat(T),
$
where $G_N$ is Newton's constant. At fixed angle, the expansion
parameter becomes large near at high energy. We know that due to
unitarity the ampliude $T(s,t)$ cannot grow too large. Therefore, one
may conclude that the perturbative QFT fails and a non-perturbative
description is needed.

The S-matrix bootstrap program is a non-perturbative approach to
constrain the scattering amplitude $T(s,t)$ using general principles
of quantum field theory. The three main constraints are *analyticity*,
*crossing symmetry*, and *unitarity*. They are related to causality,
relativistic QFT, and conservation of quantum probability.

== Causality and Analyticity

Analycity seems like an non-physical requirement, but one may motivate
it from causality. Consider a signal model. Let $f(t)$ be an input
signal and $x(t)$ the output. In linear response,
$
    x(t)=integral_(-infinity)^infinity d t' G(t,t')f(t').
$
Time-translation invariance gives $G(t,t')=G(t-t')$. With the Fourier
convention
$
    hat(f)(omega)=integral_(-infinity)^infinity d t e^(i omega t)f(t),
$
we have
$
    hat(x)(omega)=hat(G)(omega)hat(f)(omega),
    quad hat(G)(omega)=integral_(-infinity)^infinity d t e^(i omega t)G(t).
$
we define causality as:
#definition[causality][
    Causality means that the output at $t$ depends only on inputs at
    $t'<=t$.
]
Thus
$
    G(t-t')=0 quad "for" t'>t,
    quad G(tau)=0 quad "for" tau<0.
$
Consequently,
$
    hat(G)(omega)=integral_0^infinity d t G(t)e^(i omega t).
$
from this expression, we find that we have no obstruction to continue
the function to the UHP. For $omega=omega_R+i epsilon$, with
$epsilon>0$,
$
    e^(i omega t)=e^(i omega_R t)e^(-epsilon t).
$
The integral converges better in the upper half-plane. Under suitable
continuation, $hat(G)$ is analytic in the UHP. Conversely, we now
assume that $hat(G)$ is analytic in the UHP and vanishes at infinity.
Then we can invert the Fourier transform to get:
$
    G(t) = integral_(-infinity)^(+infinity) hat(G)(omega)e^(-i omega t).
$
For $t<0$,
$
    abs(e^(-i omega t))=e^(t Im omega)
$
if we integrate around a large semicircle in the upper half-plane, the
integrand will be suppressed. Therefore,
$
    G(t) = integral_(-infinity)^(+infinity) hat(G)(omega)e^(-i omega t) = integral_"UHP" hat(G)(omega)e^(-i omega t) =0
$
The last equality uses Cauchy's theorem. Thus $G(t)=0$ for $t<0$,
which is the causality condition.

Analyticity alone is insufficient: the large semicircle must also give
no contribution. Therefore, we also need to have $hat(G)$ not growing
to fast in the UHP. The results is that: the causality condition is
equivalent to the analyticity of the Fourier transform in the UHP,
with slower than exponential growth.


The signal model can't be fully used in a QFT scattering process. For
example the uncertainty principle implies that scattering is not local
in time and in space. However, we can sensibly assume certain
analyticity properties of the scattering amplitude.

== The S-matrix

We use the mostly-plus metric,
$
    eta_(mu nu)="diag"(-1,1,1,1),
    quad p^2=-m^2,
    quad p^0=E_bold(p)=sqrt(bold(p)^2+m^2).
$
At very early and late times, scattering states are described by
collections of stable particles. We call such state that looks like
free stable particle states as asymptotic states or in and out states.
We assume *asymptotic completeness*: in and out states span the same
scattering Hilbert space, we can consider them as two different basis
of the same Hilbert space.

A free stable one-particle state belongs to a unitary irreducible
representation of the Poincare group. For a massive particle, its spin
labels an irreducible representation of the little group $"SO"(3)$, or
its double cover. Write the states as $|p,sigma⟩$, with
$
    ⟨p',sigma'|p,sigma⟩
    =(2pi)^3 2E_bold(p)delta^3 (bold(p)-bold(p)')delta_(sigma sigma').
$
Multiparticle asymptotic states are tensor products, symmetrized for
identical bosons.

#definition[S Matrix][
    The transition amplitude defines the S matrix, where the in and
    out states are related by some index $alpha$ and $beta$:
    $
        S_(beta alpha)
        :=⟨beta,"out"|alpha,"in"⟩
        =⟨beta|hat(S)|alpha⟩
    $
    One understand the in and out states as the asymptotic states,
    while one understand the $ket(alpha)$ and $ket(beta)$ as a
    reference free particle states that the asymptotic states looks
    like at very early and late times.
]
The completeness assumption implies that:
$
    |alpha,"in"⟩
    =sum_beta |beta,"out"⟩S_(beta alpha),
$
where the sum also includes momentum integration. One may understand
the matrix $S_(alpha beta)$ as a unitary basis transformation between
the in and out states. And the matrix $hat(S)$ is a unitary operator
on the Hilbert space of free particle states.

We focus on $2->2$ scattering of *identical massive spinless
particles*. We will mainly focus on this case, cause it is the
simplest case. And it do illustrate the main ideas of S matrix
bootstrap. We need the to make further assumptions on the S matrix:

- *Stability of Asymptotic State* this means that the asymptotic state
    won't decay, which implies that $1->n>=2$ decay amplitudes vanish.
    The one-particle S-matrix element is
$
    S_(1->1) (p',p)
    =2E_bold(p)(2pi)^3 delta^3 (bold(p)-bold(p)').
$
the normalization choice is such that the S matrix element is identity
operator on Hilbert space.

- *Cluster Decomposition* this means that the scattering of two widely
    separated clusters of particles is independent. Mathematically the
    S-matrix element factorizes into a product of S-matrix elements
    for each cluster:
$
    S_(m -> n) = S_(m -> n)^c + sum_pi product_k S_(m_k -> n_k)^c
$
the first term is called connected part is non-perturbatively defined
as the part of S matrix that cancels out the all possible disconnected
subparts.

For example, the two-particle element contains disconnected and
connected pieces,
$
    S_(12->34)=S_(1->3)S_(2->4)+S_(1->4)S_(2->3)+S_(12->34)^c.
$
Define the invariant amplitude by:
$
    S^c = ⟨p_3,p_4|i hat(T)|p_1,p_2⟩
    =i (2pi)^4 delta^4 (p_1+p_2-p_3-p_4)T(s,t).
$
the delta function on the right hand side is given by assuming
translation invariance. The connected S-matrix element has an
additional factor of $i$.
#remark([
    Notice that here we don't have $S = 1 + i T$ in general cause the
    $T$ here not only exclude the vaccum process (no scattering
    exist), but also exclude the disconnected process (the scattering
    of two widely separated clusters of particles).

    However, in the $2->2$ scattering we discuss here, it do hold that
    $S = 1 + i T$ since the disconnected part is just the identity
    operator on the Hilbert space.
])

=== Kinematics

For $p_1+p_2->p_3+p_4$, scattering process define *Madelstam
invariants*
$
    s=-(p_1+p_2)^2,
    quad t=-(p_1-p_3)^2,
    quad u=-(p_1-p_4)^2.
$
For equal masses,
$
    s+t+u=4m^2.
$
In the center-of-mass frame, let $k$ be the magnitude of each spatial
momentum and $theta$ the angle between $bold(p)_1$ and $bold(p)_3$.
Then
$
    s=4E^2=4(m^2+k^2),
    quad k=frac(sqrt(s-4m^2), 2),
$
$
    t=2k^2 (cos theta-1),
    quad u=-2k^2 (cos theta+1),
$
$
    cos theta=1+frac(2t, s-4m^2).
$
The physical $s$-channel region is
$
    s>=4m^2,
    quad 4m^2-s<=t<=0,
    quad u<=0.
$
These are kinematical conditions. In particular, $t$ has no universal
lower bound $-4m^2$, which we will see later. Poincare symmetry
implies that the scalar amplitude depends on the invariants,
$T=T(s,t)$.

We can also consider the scattering of $1,3 -> 2,4$ and $1,4 -> 2,3$
which are called $t$ and $u$ channel scattering (notice we just change
the label of momentum for the in and out state and fix the definition
of Madelstam inavriants). Then we can talk about 3 channels:

- *s-channel:* $1,2 -> 3,4$ with $s>=4m^2$ and $t,u<=0$.

- *t-channel:* $1,3 -> 2,4$ with $t>=4m^2$ and $s,u<=0$.

- *u-channel:* $1,4 -> 2,3$ with $u>=4m^2$ and $s,t<=0$.

In further discussion, we will see that the amplitude can be
analytically continued to the complex plane and taken as a boundary
value of the analytic function on a branch cut:
$
    T_"phys" (s,t):=lim_(epsilon->0^+) T(s+i epsilon,t).
$
where $T(s,t)$ is the analytic continuation of the physical amplitude.
Moreover, in fact the same analytical function can describe the three
channels of scattering.

=== Unitarity

With enough set up we can consider a strong constraint on the
S-matrix, which is unitarity. From $hat(S)^dagger hat(S)=bold(1)$, and
the ansatz of $hat(S)=bold(1)+i hat(T)$, we have:
$
    hat(T)-hat(T)^dagger=i hat(T)^dagger hat(T).
$
For identical scalar states, completeness is
$
    bold(1)=ket(0) bra(0)
    +sum_(n=1)^infinity frac(1, n!)
    integral d Pi_n ket(q_1 ... q_n) thin bra(q_1 ... q_n),quad
    d Pi_n:=product_(a=1)^n frac(d^3 bold(q)_a, (2pi)^3 2E_(bold(q)_a)).
$
#remark([Here we assume that the free particle state forms a complete
    basis of part of Hilbert space we mainly concern.])
The factor $1/n!$ accounts for indistinguishable particles. With
$|i⟩=|p_1,p_2⟩$ and $|f⟩=|p_3,p_4⟩$,
$
    ⟨f|hat(T)-hat(T)^dagger|i⟩
    =i sum_(n>=2) frac(1, n!)integral d Pi_n
    ⟨q_1,dots,q_n|hat(T)|f⟩^*
    ⟨q_1,dots,q_n|hat(T)|i⟩.
$
For physical $2->2$ scattering, a single intermediate particle of mass
$m$ cannot carry the total momentum, so the sum starts at $n=2$ due to
momentum conservation (or translation symmetry). Also notice we use
that the adjoint matrix element satisfies
$
    ⟨f|hat(T)^dagger|i⟩=⟨i|hat(T)|f⟩^*.
$
Then under the rotation symmetry we have the identity that:
$
    bra(i)hat(T)ket(f)=bra(f)hat(T)ket(i)
$
This equation is the symmetry restriction of S matrix with rotation
symmetry of identical spinless particles for a certain angle.
Therefore we have:
$
    "LHS" = bra(f)hat(T)ket(i)-bra(f)hat(T) ket(i)^* = 2i Im bra(f)hat(T)ket(i)
$

After removing the conservation delta function, the left-hand side is
$2i Im T(s,t)$. The relation of unitarity implies:
$
    2i Im T_(2 -> 2) = sum_(n>=2) frac(1, n!)integral d Pi_n
    T_(2 -> n)^* T_(2 -> n) quad T_(2 -> n):=⟨q_1,dots,q_n|hat(T)|i⟩.
$<eq-unitarity>
Now we start to do a analytic continuation of the amplitude. We define
a analytic function on UHP that satisfies:
$
    T (s,t):=lim_(epsilon->0^+)T(s+i epsilon,t).
$
Then we can also continue it to the LHP. One notice that from the
relation @eq-unitarity that if we want this equation to be true for
non-physical region, we can have the RHS to be 0 when LHS has
$s <= 4m^2$. This means that the analytic continuation is real in an
interval of $s$ below the two-particle threshold. One can do the
following continuation from the UHP to the LHP:
$
    T(s^*,t) = T(s,t)^*.
$
This is called *hermitian analyticity*. Therefore, we can use the
analytic continued amplitude to see what unitary means.

// Define
// $
//     T^- (s,t):=lim_(epsilon->0^+)T(s-i epsilon,t),
//     quad "Im" T:=frac(T-T^*, 2i).
// $
// Hermitian analyticity gives $T^-=(T^+)^*$, hence
We can realize that the imaginary part of the amplitude that is
defined as:
$
    Im T(s,t):=frac(T^+(s,t)-T^-(s,t), 2i).
$
through the hermitian analyticity, we have:
$
    "Disc"_s T:= lim_(epsilon->0^+) (T(s+i epsilon,t)-T(s-i epsilon,t)) = 2i Im T(s,t).
$
therefore one find the LHS of @eq-unitarity is just the discontinuity
of the analytic continued amplitude across the cut.

- *Elastic unitarity:* An $n$-particle intermediate state requires
    $s>=(n m)^2$. Thus only two-particle states contribute for
$
    4m^2<s<s_("inel"),
$
where $s_("inel")=9m^2$ for a possible $2->3$ channel. If we assume an
exact $ZZ_2$ symmetry $phi->-phi$, odd-particle production vanishes
and the first possible channel is $2->4$, at $s_("inel")=16m^2$. In
the elastic region, two-body phase-space integration gives
$
    "Im" T(s,t)
    =frac(rho(s), 32(2pi)^2)
    integral d Omega_bold(ell) T(s,t')T(s,t'')^*. quad
    rho(s):=sqrt(frac(s-4m^2, s)).
$
Here $bold(ell)$ is the intermediate momentum direction,
$d Omega_bold(ell)$ is solid angle, and
$
    t'=2k^2 (bold(n) dot bold(ell)-1),
    quad t''=2k^2 (bold(n)' dot bold(ell)-1),
$
with $bold(n),bold(n)'$ the initial and final relative momentum
directions.

#figure(
    image("../assets/elastic.png", width: 40%),
) <fig-elastic>


In the forward limit $t=0$,
$
    2 Im T(s,0)=2sqrt(s(s-4m^2))sigma_("tot") (s)>=0.
$
this is called the *optical theorem*. Above the inelastic threshold,
additional intermediate states contribute. Their contributions are
nonnegative in the forward limit.

=== Crossing Symmetry

Remember the three physical channels are
$
    s " channel:" quad s>=4m^2, quad t,u<=0,
$
$
    t " channel:" quad t>=4m^2, quad s,u<=0,
$
$
    u " channel:" quad u>=4m^2, quad s,t<=0.
$
One can find that exchanging the label of identical particle gives a
restriction on the amplitude. For example, exchanging identical
outgoing bosons, $3<->4$, sends $t<->u$ and $theta->pi-theta$, so
$
    T(s,t,u)=T(s,u,t).
$
One can prove a general theorem of such kind of crossing:
#theorem[Crossing Symmetry][
    For the identical real scalar, the three channels are described by
    the same analytic function, satisfying the constraint:
    $
        T(s,t)=T(t,s)=T(u,t),
        quad s+t+u=4m^2.
    $
]
Crossing for $2->2$ amplitudes can be established from the QFT axioms
under the appropriate assumptions.


The primary use of crossing symmetry is *Dispersion Relations*. At
fixed real $t$, the two standard cuts are
$
    s>=4m^2,
    quad u>=4m^2 quad <=> quad s<=-t.
$
we have such branch cut due to the fact that the same analytic
function describes the three channels, and both have branch cut. For
the simple derivation, take $-4m^2<t<=0$, assume this cut structure
with no additional poles, and suppose $T(s,t)$ vanishes sufficiently
fast as $abs(s)->infinity$.

Cauchy's formula is
$
    T(s,t)=frac(1, 2pi i)integral.cont_(C_s)
    d s' frac(T(s',t), s'-s),
$
where $C_s$ circles the evaluation point counterclockwise. Deforming
the contour to the cuts gives

#figure(
    image("../assets/deform.png", width: 40%),
) <fig-deform>
$
    T(s,t)
    =frac(1, 2pi i)integral_(4m^2)^infinity
    d s' frac("Disc"_(s') T(s',t), s'-s)
    +frac(1, 2pi i)integral_(-infinity)^(-t)
    d s' frac("Disc"_(s') T(s',t), s'-s).
$
On the left cut set $x=4m^2-t-s'$. Crossing reverses the bank of the
cut,
$
    T(s'+i 0,t)=T(x-i 0,t).
$
we then can do an integral varianble change to get
$
    integral_(-infinity)^(-t)
    d s' frac("Disc"_(s') T(s',t), s'-s)
    =integral_(4m^2)^infinity
    d x frac("Disc"_(x) T(x,t), x-u).
$

Using hermitian analyticity, the result is
$
    T(s,t)=frac(1, pi)integral_(4m^2)^infinity
    d x Im T(x+i 0,t)
    lr((frac(1, x-s)+frac(1, x-u))).
$
This is the unsubtracted dispersion relation under the assumed
falloff. If the amplitude does not decay sufficiently fast,
subtraction terms are required.

