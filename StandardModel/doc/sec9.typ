#import "../env/lib.typ": *
= Quarks and Leptons

// - Peskin and Schroeder, Section 20.3
// - Cheng and Li, Section 11.3
// - Schwartz, Chapter 29

== Matter Fermions

The SM contains a number of spin-$frac(1, 2)$ fermionic fields,
collectively denoted as "matter fermions". Only a few of them are
actual constituents of ordinary matter; the majority needs to be
produced at colliders. There are two types of matter fermions:

- quarks (charged under $"SU"(3)$),

- leptons (neutral under $"SU"(3)$).

It is a fact of life that they both contain three copies with
identical quantum numbers.

=== Leptons

One generation (there are three generations) of leptons consists of 3
Weyl spinors, represented by Dirac spinors $psi_(L, R)$ with
$
    gamma^5 psi_L = - psi_L, quad gamma^5 psi_R = + psi_R.
$
#remark([
    Dirac spinors are 4 components, but here in fact we only consider
    two components are non-zero, which will be left handed and right
    handed Weyl fermions.
])

The lepton fields are
$
    ell_L, quad ell_R, quad nu_L.
$

It is possible that a right-handed neutrino $nu_R$ also exists, but we
don't know. Therefore we do not include it in our SM definition.

Focusing on the electroweak part of the SM, so
$"SU"(2)_L times "U"(1)_Y$, we should specify how the fields
transform. The left-handed fields form an $"SU"(2)$ doublet,
$
    L_L equiv vec(nu_L, ell_L),
$
which transforms under the fundamental representation of $"SU"(2)$. We
want to identify $ell_L$ with the electron, so we should choose the
hypercharge so that $Q(ell_L) = -1$ (residue U(1) gauge symmetry
charge -1). Using $Q = T^3 + Y$, we need
$
    Y(L_L) = - frac(1, 2).
$
Note that this implies $Q(nu_L) = 0$, so the neutrinos are neutral. We
are obliged to assign the same hypercharge to $nu_L$ and $ell_L$
because they are part of the same doublet, and $Y$ must commute with
the $"SU"(2)_L$ generators. Due to the Schur's lemma the Hypercharge
$Y$ must be proportional to the identity in the space of the doublet,
so both components must have the same hypercharge.

The right-handed electron $ell_R$ is instead a singlet of $"SU"(2)_L$,
so
$
    Y(ell_R) = -1.
$
To ensure that the electron has the same charge as its left-handed
counterpart (well naively this is due to the electron have a mass term
and it should preserve the gauge symmetry, however, later we will see
masses come from Higgs.). If $nu_R$ exists, it must be a total singlet
of the group, $T^a (nu_R) = Y(nu_R) = 0$. This is why we are unsure of
its existence: it does not participate in weak interactions and it is
extremely weakly coupled to other interactions.

In summary,
$
    L_L = vec(nu_L, ell_L) in bold(2)_(-frac(1, 2)),
    quad
    ell_R in bold(1)_(-1),
$
where the bold number denotes the $"SU"(2)$ representation and the
subscript the $"U"(1)_Y$ charge. Remember the notation we use, the
bold number denotes the representation of SU(2), and the subscript
denotes the U(1) hypercharge.

=== Quarks

One generation (also 3 generations) of quarks is made of
$
    q_L = vec(u_L, d_L) in bold(2)_(frac(1, 6)),
    quad
    u_R in bold(1)_(frac(2, 3)),
    quad
    d_R in bold(1)_(-frac(1, 3)).
$

#remark([
    due to the SU(2) symmetry left handed quarks should have the same
    hypercharge, and right handed quarks can have different
    hypercharges. The hypercharges are chosen to ensure that the
    electric charges of the quarks are correct.
])

The fractional charges are determined by the requirement that they are
constituents of the proton and neutron. Note that here $u_L,...$ are
NOT a single Weyl fermion, but a collection of 3 Weyl fermions, one
for each color. The quarks have an additional quantum number, the
"color". Each $u$ and $d$ field has an extra index $i = 1, 2, 3$, so
that they are in the fundamental of the gauge group $"SU"(3)$. We will
discuss this when introducing QCD interactions.

#remark([
    One should notice that the SU(2) gauge group couple chirally to
    the fermions. The left handed and right handed fermion forms
    different representations of the SU(2) gauge group.

    However, the SU(3) gauge group couple vectorially to the fermions.
    The left handed and right handed fermion forms the same
    fundamental representations of the SU(3) gauge group.
])

=== Families

Both quarks and leptons come in 3 copies, or families:
$
    mat(
        delim: #none,
        "I", "II", "III";
        nu_e\, e, nu_mu\, mu, nu_tau\, tau;
        u\, d, c\, s, t\, b
    ).
$

Families are identical from the viewpoint of gauge interactions.

== Gauge Interactions of Matter

=== Charged Currents (W Bosons)

By the minimal gauging prescription we can work out the matter
couplings to $W^plus.minus$, $Z$, $A$. Recall that
$
    W_mu = frac(1, 2) mat(W_mu^3, sqrt(2) W_mu^+; sqrt(2) W_mu^-, - W_mu^3).
$

For a doublet (2 left handed Weyl fermions together)
$psi_L = vec(psi_u, psi_d)$,
$
    D_mu psi_L
    = (partial_mu bb(1) - i g W_mu - i g' Y(psi_L) B_mu bb(1)) psi_L,
$
and for a singlet (every right-handed Weyl fermion) $psi_R$,
$
    D_mu psi_R = (partial_mu - i g' Y(psi_R) B_mu) psi_R.
$

This gives "charged current" interactions for
$psi_L = vec(psi_u, psi_d)$:
$
    cal(L) supset
    frac(1, sqrt(2)) g overline(psi)_(u, L) gamma^mu W_mu^+ psi_(d, L)
    + frac(1, sqrt(2)) g overline(psi)_(d, L) gamma^mu W_mu^- psi_(u, L).
$

If we want to express this in terms of
$psi_u = psi_(u, L) + psi_(u, R), psi_d = psi_(d, L) + psi_(d, R)$, we
can use a projector to project the fermions to the left-handed
component, $psi_L = (1 - gamma^5) slash 2 psi$. Then we can write the
interaction as:
$
    cal(L) supset frac(g, 2 sqrt(2))
    overline(psi)_u gamma^mu (1 - gamma^5) W_mu^+ psi_d
    + frac(g, 2 sqrt(2))
    overline(psi)_d gamma^mu (1 - gamma^5) W_mu^- psi_u,
$
which gives the vertices ($psi_u = nu \/ u$, $psi_d = ell \/ d$)
$
    overline(psi)_u psi_d W_mu^+ &: quad
    i frac(g, 2 sqrt(2)) gamma^mu (1 - gamma^5), \
    overline(psi)_d psi_u W_mu^- &: quad
    i frac(g, 2 sqrt(2)) gamma^mu (1 - gamma^5).
$

Note the universality of the couplings, it doesn't care which family
or if we couple to leptons or quarks, or which color of quarks.

We can write it in terms of a "charged current"
$
    J_mu^+
    &= sum_"doublets" overline(psi)_d gamma_mu (1 - gamma^5) psi_u \
    &= overline(ell) gamma_mu (1 - gamma^5) nu
    + overline(d) gamma_mu (1 - gamma^5) u
    + "other families",
$
#remark([
    The notation may be confusing, we take $ell = ell_L + ell_R$ and
    $nu = nu_L$, we don't have a right handed neutrino in the SM.
    For the quarks, everything have left handed and right handed
    components, so we can write them as $u = u_L + u_R$ and
    $d = d_L + d_R$.

    However, though we write like this, the W boson only interacts with the left handed components, the right handed fermions are projected out. 
])
and we define the conjugate current
$
    J_mu^- = (J_mu^+)^dagger,
$
Therefore the interaction of W bosons with matter fermions can be
written as:
$
    => cal(L) supset
    frac(g, 2 sqrt(2)) W_mu^+ J^(- mu)
    + frac(g, 2 sqrt(2)) W_mu^- J^(+ mu).
$

=== Neutral Currents (Z Boson and Photon)

Neutral currents follow the same logic, the covariant derivative gives
out the interaction terms for Hypercharge and the third component of
SU(2) gauge fields.


- Left Handed Fermions


We first consider the left handed part that both couple to SU(2) and
U(1) gauge fields. The interaction term is:
$
    cal(L) & supset sum_(i = u, d) overline(psi)_(i, L) gamma^mu
             (g T^3 (i) W_mu^3 + g' Y B_mu) psi_(i, L).
$

#remark([
    Here u,d means not the up and down quarks, but the upper and lower
    components of the SU(2) doublet. For example, for the lepton
    doublet, u means the neutrino and d means the electron. For the
    quark doublet, u means the up quark and d means the down quark.
    The notation is a bit confusing.

    We have $T^3(u_L) = 1/2$ and $T^3(d_L) = -1/2$, and
    $Y(u_L) = Y(d_L)$ for the doublet. And $T^3(u_R) = T^3(d_R) = 0$
    and $Y(u_R) = Y_u$, $Y(d_R) = Y_d$ for the right handed singlets.
])

Using that $Q = T^3 + Y$,
$
    cal(L)
    supset sum_i overline(psi)_(i, L) gamma^mu
    ((g W_mu^3 - g' B_mu) T^3 (i) + g' Q(i) B_mu) psi_(i, L).
$

Remembering that
$
    W^3 = c_W Z + s_W A, quad
    B = c_W A - s_W Z,
$
and $e = g s_W = g' c_W$, we find the photon interactions arise purly
from the
$g' Q(i) B_mu$
term:
$
    cal(L)^((A))
    = sum_i e Q(i) overline(psi)_(i, L) gamma^mu A_mu psi_(i, L)
    = cal(L)_"QED".
$
We recover left handed part of QED as it is the unbroken symmetry. Be
careful that the up and down components may have different charges
$Q(i)$.

For the Z Bosons the interaction term is:
$
    cal(L)^((Z))
    = frac(g, c_W) sum_i overline(psi)_(i, L) gamma^mu Z_mu
    [T^3 (i) - s_W^2 Q(i)] psi_(i, L).
$

- Right Handed Fermions

Now we consider the right-handed fields, which are singlets of SU(2)
but still couple to U(1). The interaction term is:
$
    cal(L) & = g' B_mu Y(psi_R) overline(psi)_R gamma^mu psi_R \
           & = e Q(psi) overline(psi)_R cancel(A) psi_R
             - frac(g, c_W) s_W^2 Q(psi) overline(psi)_R cancel(Z) psi_R.
$

- Combined Left and Right Handed Fermions

For the photon we recover QED, where the left handed and right handed
components together couple to the same gauge field with the same
coupling:
$
    cal(L)^((A)) = e Q(psi) overline(psi) gamma^mu A_mu psi
$
Here we combine the left-handed and right-handed components together
to form a Dirac fermion $psi = psi_L + psi_R$. Notice that we always
choose the left-handed component and right handed component to have
the same electric charge $Q(psi)$ in the standard model, so that the
photon couples to the vector current $overline(psi) gamma^mu psi$.

$
    Q(e_L) &= Q(e_R) = -1 quad (e, mu, tau), \
    Q(u_L) &= Q(u_R) = frac(2, 3) quad (u, c, t), \
    Q(d_L) &= Q(d_R) = - frac(1, 3) quad (d, s, b), \
    Q(nu_L) &= 0 quad (nu_e, nu_mu, nu_tau; " a possible " nu_R " also has " Q = 0).
$

#remark([
    Remember there is a bug that right handed neutrinos may not exist.
    However, left and right handed neutrinos do not have electric
    charge, so they do not couple to the photon. However, it do couple
    to Z Bosons and W Bosons.
])

For the $Z$ it couples to the neutral current, which for left-handed
and right-handed components is generally different (we don't require
this to be the same). And the current is in fact a mixture of the
vector and axial currents.
$
    cal(L)^"N.C." = frac(g, c_W) Z_mu J^(0 mu),
    quad
    J^(0 mu)
    = sum_("all" psi"'s") overline(psi)_i gamma^mu
    (g_V^i - g_A^i gamma^5) psi_i,
$
with axial and vector couplings
$
    g_V^((i)) & = frac(1, 4) (2 T^3 (i) - 4 s_W^2 Q(i)), \
    g_A^((i)) & = frac(1, 4) (2 T^3 (i)),
$
where $T^3$ is that of the left-handed component of the Dirac field
$psi = psi_L + psi_R$, right handed compoment has $T^3 = 0$. And
remember that $Q(i)$ is the electric charge of the Dirac field $psi$,
which is same for left-handed and right-handed components.


-  *Interaction Vertices*

We list out some examples of the interactions.
$
    overline(psi) psi A_mu &: quad i e Q gamma^mu
    quad "like in QED", \
    overline(e) e Z_mu &: quad
    i frac(g, 4 c_W) gamma^mu ((-1 + 4 s_W^2) + gamma^5), \
    overline(nu) nu Z_mu &: quad
    i frac(g, 4 c_W) gamma^mu (1 - gamma^5)
    quad "only the left-handed neutrino interacts",
$
and similar for quarks, but the coupling should be different due to
the different charges.

All three families couple in the same way. This universality of
neutral couplings plays an important role in the phenomenology of the
SM.

=== Global Symmetry

At the moment, note that there is a large
$
    "U"(3)_L times "U"(3)_e times "U"(3)_q times "U"(3)_u times "U"(3)_d
$
global symmetry. The symmetry is just independently rotating the three
generations of each type of fermions, note there by $u,d,e$ we mean
the right handed components and by $L$ we mean the left handed
components of leptons and $q$ we mean the left handed components of
quarks (note that the left handed doublets should rotate together). We
will see how Yukawa interactions break it down to
$"U"(1)_B times "U"(1)_L$.

The fact that $"SU"(2)_L$ couples to left-handed fermions makes the
discussion of $P$ and $C$ symmetries nontrivial.

== Discrete Symmetries

=== Parity

- Gauge Field

For the photon,
$
    A_mu (x) limits(->)^P P_mu^nu A_nu (x^((P))),
    quad
    x^((P) mu) = P^mu_nu x^nu,
    quad
    P^mu_nu = op("diag")(+, -, -, -),
$
and for an arbitrary gauge theory,
$
    A_mu^a -> P_mu^nu A_nu^a (x^((P))).
$

So
$
    F_(mu nu)^a -> P_mu^lambda P_nu^rho F_(lambda rho)^a (x^((P))),
$
and the standard action
$
    & S = integral d^4 x (- frac(1, 4)) F_(mu nu)^a F^(a mu nu)\
    & -> integral d^4 x (- frac(1, 4))
    F_(mu nu)^a F^(a mu nu) (x^((P))) = integral d^4 y (- frac(1, 4)) F_(mu nu)^a F^(a mu nu) (y) = S,
$
is $P$ invariant (the Jacobian is 1 for $y = x^((p))$). Note that
$
    epsilon^(mu nu rho sigma) F_(mu nu) F_(rho sigma)
    limits(->)^P
    - epsilon^(mu nu rho sigma) F_(mu nu) F_(rho sigma),
$
but in perturbation theory this term has no effect, we currently don't
consider it.

- Higgs Field

The Higgs is a scalar, $H(x) limits(->)^P H(x^((p)))$, so the entire
bosonic sector preserves $P$.

- Fermion Fields

On Dirac fermion fields,
$
    psi(x) limits(->)^P gamma^0 psi(x^((P)))
    quad ("e.g. P–S 3.6").
$

So the vector current
$
    overline(psi)_1 gamma^mu psi_2
    limits(->)^P
    overline(psi)_1 gamma^0 gamma^mu gamma^0 psi_2
    = P^mu_nu overline(psi)_1 gamma^nu psi_2,
$
and the axial current
$
    overline(psi)_1 gamma^mu gamma^5 psi_2
    limits(->)^P
    overline(psi)_1 gamma^0 gamma^mu gamma^5 gamma^0 psi_2
    = - P^mu_nu overline(psi)_1 gamma^nu gamma^5 psi_2.
$

#remark([
    Remember that the position is also shifted under parity, cause it
    is a spacetime symmetry. But we just don't explicit write it down,
    don't be confused.
])

$P$ is a symmetry of QED because the photon couples to the vector
current. This is because both L and R fields have the same charges
under $"U"(1)_"em"$.

Parity is instead maximally broken by EW interactions, where we have
explicit parity violating terms given by the charged and neutral
currents, coupling to the gauge bosons:
$
    J_mu^+ &= sum overline(psi)_d gamma_mu (1 - gamma^5) psi_u, \
    J_mu^0 &= sum_i overline(psi)_i gamma_mu (g_V^i - g_A^i gamma^5) psi_i.
$

So $P$ is not a symmetry of the SM. The SM is a chiral gauge theory.

=== Charge Conjugation

- Gauge Fields

Charge conjugation is a bit more involved because we need to
understand what it means to conjugate a non-abelian charge. What we
want is
$
    T^A -> - (T^A)^* = - (T^A)^T.
$

Commutation relations are preserved under charge conjugation:
$
                   [T^A, T^B] & = i f^(A B C) T^C \
        => [T^(A *), T^(B *)] & = - i f^(A B C) T^(C *) \
    => [- T^(A *), - T^(B *)] & = i f^(A B C) (- T^(C *)).
$

Complex conjugation can be shown to be always an automorphism. This
means
$
    exists C^(A B) quad "such that" quad - T^(A *) = C^(A B) T^B.
$

The proof (Georgi, Ch. 28) follows from the fact that the generators
can be chosen either pure imaginary or real. Then
$
    C^(A B) = mat(- bb(1)_"real", 0; 0, bb(1)_"im").
$
which is just flipping the sign of the real generators. In terms of
components, we define the charge conjugation transformation as just
flipping the sign of the gauge field in front of the real generators.

For instance, for $"SU"(2)$ we have (1,3 have real pauli matrices, 2
has imaginary Pauli matrix):
$
    W_mu^(1, 3) limits(->)^C - W_mu^(1, 3),
    quad
    W_mu^2 limits(->)^C + W_mu^2
    quad => quad
    W_mu^plus.minus -> - W_mu^minus.plus,
    quad
    W_mu^3 -> - W_mu^3.
$

In the abelian case, generators are just real numbers, so the gauge
field flips sign:
$
    B -> - B quad => quad Z limits(->)^C - Z, quad A limits(->)^C - A.
$

The kinetic term is always invariant:
$
    F_(mu nu) = partial_mu A_nu - partial_nu A_mu - i [A_mu, A_nu]
    -> - F_(mu nu)^* = - F_(mu nu)^T
    quad => quad
    tr(F^2) limits(->)^C tr(F^2).
$

- Higgs Field

For the Higgs, just as the charge conjugation of complex scalars
$H(x) limits(->)^C H^* (x)$:
$
    D_mu H &= partial_mu H - i W_mu H - frac(i, 2) B_mu H \
    limits(->)^C
    &partial_mu H^* + i W_mu^* H^* + frac(i, 2) B_mu H^* = (D_mu H)^*.
$

So the entire bosonic sector is $C$ invariant. It is also $P$
invariant, so it is $C P$ invariant.

If we keep all components of the Higgs doublet under the field
redefinition:
$
    H = frac(1, sqrt(2)) vec(- i sqrt(2) pi_+, v + h + i pi_0),
$
then under $C$,
$
    pi_+ -> - pi_- = - pi_+^*,
    quad
    pi_0 -> - pi_0,
    quad
    h -> h.
$

So the physical Higgs is $C P$ even and the Goldstones are $C P$ odd,
and transform as they need to be consistent with being the
longitudinal modes of $W^plus.minus \/ Z$.

- Fermion Fields

For Dirac fermions,
$
    psi limits(->)^C cal(C) overline(psi)^T,
    quad
    overline(psi) limits(->)^C psi^T cal(C),
    quad
    cal(C) = i gamma^2 gamma^0,
    quad
    cal(C)^* = cal(C),
    quad
    cal(C)^2 = - bb(1).
$

Using $cal(C) gamma^mu cal(C) = (gamma^mu)^T$ and
$[cal(C), gamma^5] = 0$,
$
    overline(psi)_i gamma^mu psi_j
    &limits(->)^C - overline(psi)_j gamma^mu psi_i, \
    overline(psi)_i gamma^mu gamma^5 psi_j
    &limits(->)^C + overline(psi)_j gamma^mu gamma^5 psi_i.
$
We may see that the vector current flips sign under $C$, while the
axial current does not. But remember that the neutral current and
charged current are linear combinations of vector and axial currents,
so they may not have definite transformation properties under $C$.
$
    cal(L)_"cc" & = W_mu^+ J^(- mu) + "h.c.", \
    cal(L)_"nc" & = Z_mu J^(0 mu),
$
So the SM gauge interactions also break $C$.

But, while they break both $P$ and $C$, the combined $C P$
transformation is in fact preserved, at least for now, just
considering the EW coupling to gauge bosons.

== Appendix: Two-Component Spinors

=== Weyl Spinors and Bilinears

The discussion on discrete symmetries was done in Dirac notation.
Two-component (Weyl) spinors make the discussion simpler.

Take a pair of left-handed fields,
$
    chi_alpha, quad eta_alpha.
$

The Hermitian conjugate
$
    chi_(dot(alpha))^dagger equiv (chi_alpha)^dagger
$
transforms as $(0, frac(1, 2))$.

#remark([
    The notation is that undotted indices are left-handed spinors and
    dotted indices are right-handed spinors. The Hermitian conjugate
    of a left-handed spinor is a right-handed spinor.
])

A Dirac field is
$
    psi = vec(chi_alpha, eta^(dagger dot(alpha))),
    quad
    overline(psi) = psi^dagger gamma^0 = (eta^alpha, chi_(dot(alpha))^dagger).
$
notice that by convention we raise the index of the right-handed
spinors, this is just a basis transformation in the space of
right-handed spinors using $epsilon$ tensor, it is just a choice of
conventions.

#remark([
    The epsilon tensor is defined as:
    $
        epsilon^(1 2) = - epsilon^(2 1) = epsilon_(2 1) = - epsilon_(1 2) = 1,
        quad
        epsilon^(1 1) = epsilon^(2 2) = 0,
    $
    and it is the same for dotted and undotted indices. It is used to
    raise and lower spinor indices.
])

If $psi$ transforms in the gauge representation $R$ (which is NOT true
in general in the standard model), then $chi$ and $eta^dagger$ do as
well, so $eta$ is the left-handed field with conjugate charges under
the gauge group. This is due to the fact that by definition we have
$eta^dagger$ transform the same way as $chi$ under the gauge group, so
$eta$ transforms in the conjugate representation.

#remark([
    However, the full dirac spinor in general may not transform under
    a single representation under the gauge group. The left handed
    component and right handed component may transform under different
    representations of the gauge group.
])

The bilinears are given by (we omit the spinor indices, but just
remember upper and lowe index are contracted):
$
    overline(psi)_1 psi_2
    &= eta_1 chi_2 + chi_1^dagger eta_2^dagger, \
    overline(psi)_1 gamma^5 psi_2
    &= - eta_1 chi_2 + chi_1^dagger eta_2^dagger, \
    overline(psi)_1 gamma^mu psi_2
    &= chi_1^dagger overline(sigma)^mu chi_2
    - eta_2^dagger overline(sigma)^mu eta_1, \
    overline(psi)_1 gamma^mu gamma^5 psi_2
    &= - chi_1^dagger overline(sigma)^mu chi_2
    - eta_2^dagger overline(sigma)^mu eta_1.
$

=== $P$, $C$ and $C P$

$
    P: quad
    chi_alpha (x) & -> i sigma_(alpha dot(beta))^0
                    eta^(dagger dot(beta)) (x_P), \
    eta_alpha (x) & -> i sigma_(alpha dot(beta))^0
                    chi^(dagger dot(beta)) (x_P),
$
$
    C: quad
    chi_alpha (x) & -> eta_alpha (x), \
    eta_alpha (x) & -> chi_alpha (x),
$
$
    C P: quad
    chi_alpha (x) & -> i sigma_(alpha dot(beta))^0
                    chi^(dagger dot(beta)) (x_P), \
    eta_alpha (x) & -> i sigma_(alpha dot(beta))^0
                    eta^(dagger dot(beta)) (x_P).
$

Numerically, $sigma^0 = bb(1)$, but it makes the indices match.

