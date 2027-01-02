#import "../env/lib.typ": *

= Fermion Masses and Mixings

// - Cheng and Li, Section 11.3
// - Schwartz, Chapter 29


For now, we have interacting fermions, but they are massless. The fact
that the left and right fermions transform under different
representations of the SM group forbids any mass term.

Moreover, there is a large $"U"(3)^5$ global symmetry, given by
rotating the 3 copies of each fermion $q_L$, $u_R$, $d_R$, $ell_L$,
$e_R$.

But there are missing operators in the Lagrangian, involving two
fermions and a Higgs. By power counting, these types of operators
(Yukawa operators) are the only missing terms with $dim <= 4$. Due to
color $"SU"(3)_c$, there are no Yukawas with a quark and a lepton.

== Fermion Mass Terms

We first review what is the mass term for a fermion.

=== Dirac Mass Terms

Reminder: the bilinear $overline(psi) psi$, in terms of L and R
fields, is
$
    overline(psi) psi
    = overline(psi)_L psi_R + overline(psi)_R psi_L,
$
with
$
    psi_(L, R) = P_(L, R) psi,
    quad
    P_(L, R) = frac(1 minus.plus gamma^5, 2).
$

For $overline(psi)$,
$
    overline(psi)_L
    = (psi_L)^dagger gamma^0
    = psi^dagger P_L gamma^0
    = psi^dagger gamma^0 P_R
    = overline(psi) P_R,
$
and similarly for $psi_R$,
$
    overline(psi)_R = overline(psi) P_L.
$

Therefore, expanding $overline(psi) psi$, only cross terms survive. A
term like
$
    cal(L) supset - m overline(psi) psi
$
or
$
    cal(L) supset - m overline(psi)_L psi_R + "h.c."
$
is called a Dirac mass term. It requires both chiralities.

=== Majorana Mass Terms

There is a second type of mass term for fermions. Recall the conjugate
$
    psi^c = cal(C) overline(psi)^T,
$
where $cal(C) = i gamma^2 gamma^0$ is the charge conjugation matrix.
Note that terms like
$
    cal(L) supset - m overline(psi) psi^c
$
are allowed by Lorentz invariance. Notice that for a Majorana fermion,
we don't have the U(1) symmetry. If $psi$ is charged under a U(1)
gauge group, Majorana mass terms are forbidden. Therefore, in the SM,
there are no Majorana mass terms. We will eventually discuss Majorana
mass terms and $nu_R$.

=== Two-Component Spinors

In terms of two-component left handed spinors $chi_alpha$,
$eta_alpha$,
$
    psi = vec(chi_alpha, eta^(dagger dot(alpha))), quad
    overline(psi) P_L psi = eta chi,
    quad
    overline(psi) P_R psi = chi^dagger eta^dagger,
$
so
$
    overline(psi) psi = eta chi + chi^dagger eta^dagger:
$
the Dirac mass mixes $eta$ and $chi$. If we want the mass term to be
gauge invariant in case the left handed and right handed fermions are
charged under gauge transformations. We need to have $eta$ and $chi$
in conjugate representations of the gauge group.


For the Majorana mass, we have
$
    psi^c = vec(eta_alpha, chi^(dagger dot(alpha))).
$

If $chi = eta$, then $psi^c = vec(eta, eta^dagger) = psi$ is a
Majorana fermion, and the mass term is:
$
    overline(psi^c) psi = eta eta + "h.c."
$
Then if we want to have a Majorana mass term, we need $eta$ to be a
singlet or in a real representation of the gauge group.

#remark([
    Remember the assumption that that $psi$ have transform under gauge
    group as a whole in the same representation? We now see that this
    is needed to have a gauge invariant mass term. If $psi_L$ and
    $psi_R$ are in different representations, then we cannot write a
    mass term. However, this is exactly the case for the SM, so we
    don't have mass terms for the fermions.
])

== Yukawa Couplings

=== Lepton Yukawas

We must form an $"SU"(2) times "U"(1)$ invariant from
$
    ell_L in bold(2)_(-frac(1, 2)),
    quad
    e_R in bold(1)_(-1),
    quad
    H in bold(2)_(frac(1, 2)).
$

#remark([
    The notation we use is that $ell_L = vec(nu_L, e_L)$ is the lepton
    doublet, and $e_R$ is the right handed charged lepton. This is
    different from the notation before, where we write $L_L$ as full
    left handed SU(2) doubets, don't be confused.
])

Due to Lorentz invariance, the fermion bilinear can be
$
    overline(e)_R ell_(L, alpha),
$
where $alpha$ is the $"SU"(2)$ index, this lorentz scalar transform
under SU(2) doubets; Another possibility is
$
    overline(ell)_L^alpha e_R
$
which is a lorentz scalar in the conjugate representation. This means
under SU(2) they transform as
$
    overline(e)_R ell_L & -> U (overline(e)_R ell_L), \
    overline(ell)_L e_R & -> (overline(ell)_L e_R) U^dagger.
$
The bilinears $overline(e)_R e_R^c$ and $overline(ell)_L ell_L^c$
cannot form a SU(2) singlet when coupling to one $H$, so we don't
consider them.

We can write
$
    "I": quad (H^dagger)^alpha overline(e)_R ell_(L alpha)
    &quad -> quad "hyp:" -frac(1, 2) + 1 - frac(1, 2) = 0, \
    "II": quad H_alpha epsilon^(alpha beta) overline(e)_R ell_(L beta)
    &quad -> quad "hyp:" frac(1, 2) + 1 - frac(1, 2) != 0.
$

So we have a unique operator in the lepton sector, given by the Yukawa
$
    cal(L) supset
    - y_e overline(e)_R H^dagger ell_L
    - y_e^* overline(ell)_L H e_R.
$

In the unitary gauge,
$
    H = vec(0, frac(v + h, sqrt(2))),
    quad
    ell_L = vec(nu_L, e_L),
$
$
    cal(L) supset - y_e frac(v + h, sqrt(2)) overline(e)_R e_L
    - y_e^* frac(v + h, sqrt(2)) overline(e)_L e_R
    = - frac(y_e v, sqrt(2)) overline(e) e
    - frac(y_e h, sqrt(2)) overline(e) e,
$
where in the last line we used that $y_e$ can be made real by
redefining the phase of, say, $e_R$. (as we usually do in Dirac
fermion mass terms.)

So the charged lepton gets a mass
$
    m_e = frac(y_e v, sqrt(2)),
$
and a coupling to the Higgs given by
$
    h overline(e) e : quad
    - i frac(y_e, sqrt(2)) = - i frac(m_e, v).
$


The neutral lepton, the $nu$, does not get a mass. Experimentally,
neutrinos have been observed to have a non-zero mass. So the above
seems to lead to wrong conclusions. The neutrino masses are much
smaller than the masses of the charged fermions, so we will just say
that at "leading order" the masslessness of $nu$'s is correct.
// Leading order in what, you might ask. Time permitting, we
// might go back to this point.

The masses of the charged leptons are an input of the SM; they cannot
be predicted within its framework. They are observed to be
$
    y_e = frac(sqrt(2) m_e, v)
    = (
        underbrace(3 dot 10^(-6), e),
        underbrace(6 dot 10^(-4), mu),
        underbrace(10^(-2), tau)
    ).
$

We do not understand the origin of these numbers, neither why they are
small.

=== Quark Yukawas

In this case we have
$
    q_L in bold(2)_(frac(1, 6)),
    quad
    u_R in bold(1)_(frac(2, 3)),
    quad
    d_R in bold(1)_(-frac(1, 3)).
$

There are two possible structures, the "down-type" and the "up-type"
Yukawas,
$
    cal(L)_y^((d))
    &= - y_d overline(q)_L^alpha H_alpha d_R + "h.c."
    &quad (- frac(1, 6) + frac(1, 2) - frac(1, 3) = 0), \
    cal(L)_y^((u))
    &= - y_u overline(q)_L^alpha H_alpha^c u_R + "h.c."
    &quad (- frac(1, 6) - frac(1, 2) + frac(2, 3) = 0),
$
where we introduced the notation
$
    H_alpha^c
    equiv epsilon_(alpha beta) (H^*)^beta
    = mat(0, 1; -1, 0) vec(h_u^*, h_d^*),
$
so $H^c$ is a doublet like $H$ but with hypercharge $-frac(1, 2)$. You
can show that:
$
    sigma_2 tau^(a *) sigma_2 = - tau^a
    quad => quad
    sigma_2 e^(- i alpha_a tau^(a *)) sigma_2 = e^(i alpha_a tau^a),
$
so
$
    H^c = i sigma_2 H^*
    -> i sigma_2 e^(- i alpha_a tau^(a *)) H^*
    = e^(i alpha_a tau^a) i sigma_2 H^*
    = e^(i alpha_a tau^a) H^c.
$

#remark([
    The leptons we don't have this problem due to the fact that we
    don't have up-type leptons. There are no right-handed neutrinos in
    the SM, so we don't have to worry about the up-type Yukawa for
    leptons.
])

In the unitary gauge,
$
    H^c = vec(frac(v + h, sqrt(2)), 0),
$
so that $cal(L)_y^((u))$ gives a mass to the up component of the
fermion doublet, while $cal(L)_y^((d))$ gives mass to the down
component, in the same way as for leptons:
$
    cal(L)_y^((d)) & = - frac(y_d v, sqrt(2)) overline(d) d
                     - frac(y_d h, sqrt(2)) overline(d) d, \
    cal(L)_y^((u)) & = - frac(y_u v, sqrt(2)) overline(u) u
                     - frac(y_u h, sqrt(2)) overline(u) u
                     quad -> quad
                     m_(u, d) = y_(u, d) frac(v, sqrt(2)).
$

The Yukawas are small for all quarks, except for the top quark, for
which
$
    m_t approx 173 thin "GeV" quad -> quad y_t approx 1.
$

The top Yukawa is the strongest coupling in the SM. For the up and
down quarks, $y tilde 10^(-5)$. Like for the leptons, we do not
understand the hierarchy of numbers.


#remark([
    Notice that the Leptons and quarks cannot mix with each other in
    the Yukawa couplings. For example, we cannot have a Yukawa term
    like $overline(q)_L H e_R$ because it is not gauge invariant. The
    quarks transform under SU(3) color, while the leptons do not.
])
== Lepton Flavor Structure

#remark([
    We may interchange the name of "generations" , "families" and
    "flavors" in the literature. Keep in mind that they are all the
    same thing.
])

The SM has 3 copies of each fermion. Therefore, the Yukawa couplings
are in fact $3 times 3$ matrices instead of a number as we discussed
in the above section. But not all entries of the matrix are physical:
we can do field redefinitions without changing the physical
observables. Just like in Dirac mass terms, we change the phase of the
fermion fields to make the mass real.


Take the most general lepton Yukawa matrix for 3 generation of
leptons:
$
    cal(L) supset
    - (Y_e)_i^j overline(ell)_L^i H e_(R j)
    - (Y_e^dagger)^i_j overline(e)_R^j H^dagger ell_(L i),
$
with $i = 1, 2, 3$. It seems that we have 9 complex parameters to
specify.

Note that the kinetic terms and gauge interactions are diagonal:
$
    cal(L) supset
    sum_(i = 1)^3 overline(ell)_L^i i cancel(D) ell_(L i)
    + sum_(j = 1)^3 overline(e)_R^j i cancel(D) e_(R j).
$

We can make a $"U"(3)_L times "U"(3)_e$ global transformation on the
fields that leave the Kinetic term and gauge coupling term invariant,
but change the Yukawa couplings:
$
    ell_(L i) &-> (V_L)_i^j ell_(L j),
    &quad ell_L in (bold(3), bold(1)), \
    overline(ell)_L^i &-> (V_L^dagger)^i_j overline(ell)_L^j,
    &quad overline(ell)_L in (overline(bold(3)), bold(1)), \
    e_(R i) &-> (V_e)_i^j e_(R j),
    &quad e_R in (bold(1), bold(3)), \
    overline(e)_R^i &-> (V_e^dagger)^i_j overline(e)_R^j,
    &quad overline(e)_R in (bold(1), overline(bold(3))),
$
where $V^dagger V = bb(1)$.
// This does not change the kinetic or gauge
// couplings, but does change the Yukawas.
However, we can always write
$
    Y_e = U_L Y_e^D U_R^dagger
    quad "with" quad
    U_(L, R)^dagger U_(L, R) = bb(1),
$
by doing a singular value decomposition, with
$
    Y_e^D = mat(y_e, 0, 0; 0, y_mu, 0; 0, 0, y_tau)
$
diagonal and with positive eigenvalues. Then we write
$
    cal(L) supset
    - overline(ell)_L H U_L Y_e^D U_R^dagger e_R + "h.c."
$

We can always perform a $"U"(3)_L times "U"(3)_e$ transformation with
$V_(L, e) = U_(L, R)$ to get
$
    cal(L) supset - overline(ell)_L H Y_e^D e_R + "h.c."
$
So for leptons there always exist a basis where the Yukawa couplings
are diagonal.


This has important implications. Not only does it simplify the
Lagrangian, it tells us that the most general $d = 4$ Lagrangian is
diagonal in lepton generation space. No transitions between lepton
generations are allowed in the SM.

An equivalent argument is that. There is a subset of rotations that do
leave the Yukawa invariant, which is a global symmetry of the SM:
$
    ell_L = vec(nu_L, e_L) -> e^(i alpha_ell) vec(nu_L, e_L),
    quad
    overline(e)_R -> overline(e)_R e^(- i alpha_ell).
$

This $"U"(1)_ell$ symmetry lead to the conservation of "lepton
number". There is one for each family, so we have 3 conserved lepton
numbers: electron number, muon number, tau number.

These are accidental symmetries of the SM when working at $dim <= 4$.
They can be violated by $d > 4$ operators.

== Quark Flavor Structure

=== Quark Masses and Mixings

The analysis of the quark sector is very different. We have
$
    cal(L) supset
    sum_(i = 1)^3 overline(q)_L^i i cancel(D) q_(L i)
    + sum_(i = 1)^3 overline(u)_R^i i cancel(D) u_(R i)
    + sum_(i = 1)^3 overline(d)_R^i i cancel(D) d_(R i),
$
with a flavour group $"U"(3)_q times "U"(3)_u times "U"(3)_d$ that
leave the kinetic term invariant. So we can get rid of 3 unitary
matrices in the Yukawa Lagrangian by field redefinition as in Leptons.

The problem is that now have 2 Yukawa matrcies we would need 4 unitary
matrices to diagonalize both Yukawa matrices, but here we only have 3
U(3) freedom. This is because we have a single matrix for the left
fields, so the $u_L$ and $d_L$ rotations are identical.

We write the Yukawa matrices as a rotation of the diagonal real matrices:
$
    Y_u = U_(L, u) Y_u^D U_(R, u)^dagger,
    quad
    Y_d = U_(L, d) Y_d^D U_(R, d)^dagger,
$
we can rotate away $U_(R, u)$ and $U_(R, d)$ by a $"U"(3)$ rotation of
$u_R$, $d_R$. We cannot get rid of both $U_(L, u)$ and $U_(L, d)$.
Let's say we eliminate $U_(L, u)$, so that the Lagrangian is
$
    cal(L) supset
    - overline(q)_L H^c Y_u^D u_R
    - overline(q)_L H U_(L, u)^dagger U_(L, d) Y_d^D d_R
    + "h.c."
$

So we end up with 6 real parameters,
$
    Y_u^D & = op("diag")(y_u, y_c, y_t), \
    Y_d^D & = op("diag")(y_d, y_s, y_b),
$
and a unitary matrix of new parameters, called
$
    V_"CKM" equiv U_(L, u)^dagger U_(L, d),
$
the "Cabibbo–Kobayashi–Maskawa" matrix.
// (if you are from the Rome area,
// just the Cabibbo matrix).

#remark([
    There is a very important subtlety, in fact, we cannot naively do the $"U"(3)_q times "U"(3)_u times "U"(3)_d$ rotation among generations. This is due to some rotation is anomalous and will give out extra terms. But here we negelect this problem. 
])


The presence of the CKM matrix has many important implications. One is
that there is no "quark family" number symmetry in the SM. The only
accidental symmetry is a global $"U"(1)_B$, baryon number, so the
total number of quarks is conserved. Also dimension 6 operators can
break this symmetry.

// == CP Violation

=== CP Violation

The second important implication of $V_"CKM"$ is that it allows for
the violation of $C P$. You remember that under $P$,
$
    psi limits(->)^P gamma^0 psi,
    quad
    H limits(->)^P H,
    quad
    H^c limits(->)^P H^c,
$
so that
$
    overline(psi)_1 H (frac(1 - gamma^5, 2)) psi_2
    limits(->)^P
    overline(psi)_1 H frac(1 + gamma^5, 2) psi_2,
$
because ${gamma^0, gamma^5} = 0$. So Yukawa interactions are not
invariant under $P$.

Under $C$,
$
    psi limits(->)^C cal(C) overline(psi)^T,
    quad
    H limits(->)^C H^*,
$
so $C P$ gives
$
    overline(psi)_1 H frac(1 - gamma^5, 2) psi_2
    &limits(->)^(C P)
    psi_1^T H^* cal(C) frac(1 + gamma^5, 2) cal(C) overline(psi)_2^T \
    &= - psi_1^T H^* frac(1 + gamma^5, 2) overline(psi)_2^T \
    &= + overline(psi)_2 H^* frac(1 + gamma^5, 2) psi_1
    quad ("spinors anticommute") \
    &= (overline(psi)_1 H frac(1 - gamma^5, 2) psi_2)^dagger
    quad ((overline(psi)_1 gamma^5 psi_2)^dagger
        = - overline(psi)_2 gamma^5 psi_1).
$

So the Yukawa operator goes to its conjugate.

The up-type Yukawa is
$
    cal(L)_y^((u))
    = - (Y_u^D)_(i j) overline(q)_L^i H^c u_R^j
    - underbrace(
        (Y_u^D)_(i j)^* overline(u)_R^j (H^c)^dagger q_L^i,
        "h.c. of first term"
    ).
$

Since $Y^D = (Y^D)^*$, under $C P$ the first term goes to the second
term and vice versa. So the up-type Yukawa is invariant under $C P$.

In the down type, instead,
$
    cal(L)_y^((d))
    = - (V_"CKM" Y^D)_(i j) overline(q)_L^i H d_R^j
    - (V_"CKM" Y^D)_(i j)^* overline(d)_R^j H^dagger q_L^i,
$
so the operators go to each other under $C P$, but we have a CKM
matrix. If also $V_"CKM"$ is real, then $V_"CKM" Y^D$ is real and
$C P$ is preserved. If (and only if) $V_"CKM"^* != V_"CKM"$, $C P$ is
broken. The phase of CKM matrix may violate $C P$ symmetry.



Since $V_"CKM"$ is unitary, it has in principle many complex entries,
so $C P$ is broken. But we did not exhaust all our field
redefinitions. The up-type Yukawa is diagonal. Similar to the lepton
sector, it is invariant under a $"U"(1)^3$ subgroup.
$
    q_L^i -> e^(i alpha_i) q_L^i,
    quad
    u_R^i -> e^(i alpha_i) u_R^i,
    quad
    i = 1, 2, 3 quad ("no sum"),
$
#remark([
    Be careful this is not a global symmetry of the SM, because the
    down-type Yukawa is not invariant under this transformation. But
    the kinetic term and up-type Yukawa are invariant.
])

Consider another $"U"(1)^3$ rotation for the $d_R$'s.
$
    d_R^j -> e^(i beta_j) d_R^j, quad j = 1, 2, 3,
$
Their kinetic term is clearly invariant. The down-type Yukawas break
all 6 of these global symmetries down to $"U"(1)$, baryon number.
These are 5 phase rotations to remove phases in $V_"CKM"$:
$
    cal(L) & supset - overline(q)_L H (V_"CKM" Y_d^D) d_R + "h.c." \
           & -> - overline(q)_L H
             (e^(- i op("diag")(arrow(alpha))) V_"CKM"
                 e^(i op("diag")(arrow(beta))) Y_d^D) d_R + "h.c.",
$
so we can transform
$
    V_"CKM"
    -> e^(- i op("diag")(arrow(alpha))) V_"CKM"
    e^(i op("diag")(arrow(beta)))
$
and remove 5 phases.


We have an $N times N$ unitary matrix.

- $N$ diagonal generators are associated with phases,
    $e^(i alpha op("diag")(0, dots, 1, dots, 0))
    = op("diag") (1, dots, e^(i alpha), dots, 1)$.

- The rest, $frac(N(N - 1), 2)$ real symmetric generators and
    $frac(N(N - 1), 2)$ imaginary antisymmetric generators, are
    associated with both a phase and an angle.



So, for an $N times N$ unitary matrix (such as the CKM matrix), one
has
$
    frac(N(N - 1), 2) " angles",
    quad
    frac(N(N + 1), 2) " phases".
$

For 3 generations, $N = 3$: 3 angles and 6 phases. However, we argued
that we can remove 5 phases ($2 N - 1$ in general), so we are left
with one phase, i.e. $C P$ violation through $V_"CKM"$.


If we only have two families, one gets 1 angle and 3 phases, but we
can remove all 3 phases, and one would get
$
    V_"CKM" = mat(cos theta_c, sin theta_c; - sin theta_c, cos theta_c),
$
where $theta_c$ is the Cabibbo angle. Experimentally we find $C P$
violation, therefore, we need at least 3 families.

// At the time Cabibbo proposed this mixing, there was no evidence for a
// third family, so $C P$ is preserved. One day, $C P$ breaking was
// discovered experimentally, and Kobayashi and Maskawa counted the
// phases and said it could be explained by the existence of a third
// family.

// The third family was later discovered, and K and M got the
// Nobel prize. Cabibbo didn't, even if the K and M paper is a trivial
// generalization of Cabibbo's original work. People in Rome are still
// deeply frustrated by this.


=== Phenomenology of the CKM Matrix

The physical content of $V_"CKM"$ is then 3 angles and 1 phase. To
study its phenomenological consequences, we can work out the Feynman
rules.

There are two basis choices typically discussed. One is the *"gauge
eigenstate" basis*, where the $W$ couplings are diagonal in flavour
space and the up-quark masses are diagonal, but the down-quark Yukawas
$
    cal(L)
    supset - overline(q)_L H V_"CKM" Y_d^D d_R + "h.c."
    = - frac(v + h, sqrt(2)) overline(d)_L V_"CKM" Y_d^D d_R + "h.c."
$
are not diagonal, so the mass terms are not diagonal and the mixing
effects must be included in the propagators.

A preferred basis is the mass eigenstate basis, where we diagonalize
the down-type Yukawas,
$
    underbrace(vec(d_(L, 1), d_(L, 2), d_(L, 3)), "gauge eigenstates")
    = V_"CKM"
    underbrace(vec(d_L, s_L, b_L), "mass eigenstates").
$

While the gauge eigenstates have diagonal and universal couplings,
list as following (following left handed down quarks are in gauge
basis):
$
    cal(L) = frac(g, sqrt(2)) W_mu^+ overline(u)_L^i gamma^mu d_(L i)
    + frac(g, sqrt(2)) W_mu^- overline(d)_L^i gamma^mu u_(L i)
    + frac(g, c_W) Z_mu
    [c_L^d overline(d)_L^i gamma^mu d_(L i)
        + c_R^d overline(d)_R^i gamma^mu d_(R i) + dots],
$
We can see that the gauge basis interaction will not have any mixing
between generations. However if we transform into the the mass
eigenstates, we will have non-diagonal, non-universal interactions.
#remark([
    Notice that different basis is a field redefinition. In the mass
    basis, the left handed fermion transform quite odd under SU(2) due
    to this redefinition: the $"SU"(2)_L$ doublet is in the gauge
    basis, so written in mass basis the doublet is:
    $
        q_L = vec(u_L, V_"CKM" d_L^"mass")
        -> e^(i alpha_a tau^a) vec(u_L, V_"CKM" d_L^"mass"),
    $
    so the SU(2) transformation is not diagonal in the mass basis,
    but:
    $
        vec(u_L, d_L^"mass")
        -> mat(bb(1), 0; 0, V_"CKM"^dagger)
        e^(i alpha_a tau^a)
        mat(bb(1), 0; 0, V_"CKM")
        vec(u_L, d_L^"mass"),
    $
])

// We introduce the mass basis due to the fact that we measure the mass
// eigenstates. And in the interactions we see mixing of flavors.
//
//
// Now we write all the left handed down quarks in the mass basis. The
// quark mass will not have a mixing (or lack of universality), but the
// mixing of generations will appear in the interation with gauge fields.

This mixing or lack of universality will only happen in the *charged
current* interaction but NOT the *neutral current* interaction. We can
see this by plugging in the mass basis and gauge basis transformation
into the interaction terms. Since $V_"CKM"^dagger V_"CKM" = bb(1)$,
$
    overline(d)_L^(i "gauge") gamma^mu d_(L i)^"gauge"
    &= overline(d_L) V_"CKM"^dagger V_"CKM" gamma^mu d_L \
    &= overline(d)_L gamma^mu d_L
    + overline(s)_L gamma^mu s_L
    + overline(b)_L gamma^mu b_L.
$
So the interaction with Z bosons (neutral current) will not change
under the basis change, and will still be diagonal and universal.
// $
//     overline(d)_L^(i "gauge") gamma^mu d_(L i)^("gauge")  = (overline(d)_L, overline(s)_L, overline(b)_L) gamma^mu
//                                        vec(d_L, s_L, b_L)
//                                       = overline(d)_L gamma^mu d_L
//                                        + overline(s)_L gamma^mu s_L
//                                        + overline(b)_L gamma^mu b_L.
// $
Also the Higgs couplings of down-type are diagonal in the mass basis.
Charged interactions, instead, are
$
    cal(L)  supset frac(g, sqrt(2)) (V_"CKM")_i^j W_mu^+
             overline(u)_L^i gamma^mu d_(L j) 
             + frac(g, sqrt(2)) (V_"CKM"^*)_i^j W_mu^-
             overline(d)_L^j gamma^mu u_(L i).
$
#remark([
    We have been a bit sloppy with the notation, the left handed down
    quarks are mainly in the mass eigenstate basis.
])

=== Wolfenstein Parametrization

Finally, some notation. We denote the entries of the CKM matrix as
$
    V_"CKM" = mat(
        V_(u d), V_(u s), V_(u b);
        V_(c d), V_(c s), V_(c b);
        V_(t d), V_(t s), V_(t b)
    ),
$
in order to remind that each entry corresponds to a quark transition.

We can write $V_"CKM"$ in a way that makes explicit the relations due
to unitarity and the removal of phases. A usual one is called the
Wolfenstein parametrization,
$
    V_"CKM" = mat(
        1 - frac(lambda^2, 2), lambda, A lambda^3 (rho - i eta);
        - lambda, 1 - frac(lambda^2, 2), A lambda^2;
        A lambda^3 (1 - rho - i eta), - A lambda^2, 1
    )
    + cal(O)(lambda^4),
$
with
$
    lambda approx sin theta_c approx 0.23,
    quad
    A approx 0.8,
    quad
    rho approx 0.14,
    quad
    eta approx 0.35.
$

- The parametrization shows that 1–2 transitions $>>$ 2–3 transitions
    $>>$ 1–3 transitions.
- Since $C P$ violation requires the 3rd family, the phase is
    associated with the 1–3 entries.
- It is often a good approximation to work with
    $
        V_"CKM" approx mat(V_"Cabibbo", 0; 0, 1),
    $
    i.e. to work with two families.
