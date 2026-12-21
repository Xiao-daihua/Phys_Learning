#import "../env/lib.typ": *
= Electroweak Theory

- Peskin 20.2
- Cheng--Li 11.2
- Schwartz 29

In this lecture we will describe the electroweak sector of the SM.

== The $"SU"(2)$ Model

=== Charged Vectors

We just saw how SSB for an $"SO"(3)$ gauge theory leads to two massive vector bosons charged under the unbroken $"U"(1)$.

This is compatible with muon decay, as it may be explained by the existence of heavy charged massive vectors.

The fact that the $"SU"(2)$ ($≃ "SO"(3)$ perturbatively) model contains charged vectors can be seen from the algebra. Under $"SU"(2)$, $Omega = e^(i alpha_a (x) tau^a)$,
$
    W_mu -> Omega W_mu Omega^(-1) + i Omega partial_mu Omega^(-1).
$

Write the $W_mu$ matrix as
$
    W_mu = frac(1, 2) mat(
        W_mu^3, W_mu^1 - i W_mu^2;
        W_mu^1 + i W_mu^2, -W_mu^3
    ).
$

Focus on transformations with $alpha_1 = alpha_2 = 0$. Taking $alpha_3 equiv alpha$ constant,
$
    W_mu -> e^(i alpha tau^3) W_mu e^(-i alpha tau^3)
    &approx W_mu + i alpha [tau^3, W_mu] \
    &= W_mu + i alpha frac(1, 2) mat(
        0, W_mu^1 - i W_mu^2;
        -(W_mu^1 + i W_mu^2), 0
    ).
$

Some of the $W$'s transform under this $"U"(1) subset "SU"(2)$ subgroup, since $tau^3$ does not commute with all $"SU"(2)$ generators:
$
    W_mu^3 &: quad delta W_mu^3 = 0
        && quad -> quad "neutral", \
    W_mu^+ equiv frac(W_mu^1 - i W_mu^2, sqrt(2)) &: quad delta W_mu^+ = i alpha W_mu^+
        && quad -> quad "charge +1", \
    W_mu^- equiv frac(W_mu^1 + i W_mu^2, sqrt(2)) &: quad delta W_mu^- = -i alpha W_mu^-
        && quad -> quad "charge -1".
$

One can check that the field strength
$
    W_(mu nu) = W_(mu nu)^a tau^a
    = partial_mu W_nu - partial_nu W_mu - i [tau^a, tau^b] W_mu^a W_nu^b
$
can be written in terms of a "photon" $W_mu^3$ and two charged vectors with $D_mu = partial_mu - i W_mu^3$.

=== Coupling to Matter

We can introduce a Dirac fermion in the fundamental of $"SU"(2)$:
$
    psi = vec(psi_1, psi_2)
    quad "with" quad
    psi -> e^(i alpha_a tau^a) psi.
$

The free Lagrangian is
$
    cal(L)
    &= i overline(psi)_1 cancel(partial) psi_1 + i overline(psi)_2 cancel(partial) psi_2
        - m overline(psi)_1 psi_1 - m overline(psi)_2 psi_2 \
    &= i overline(psi) cancel(partial) psi - m overline(psi) psi.
$

So $m_1 = m_2 = m$ is consistent with $"SU"(2)$. Fermion interactions are fully specified by
$
    D_mu psi = partial_mu psi - i g W_mu^a tau^a psi,
$
which leads to
$
    cal(L)_"int"
    &= g overline(psi) gamma^mu tau^a psi W_mu^a \
    &= g (tau^a)_i^j overline(psi)^i gamma^mu psi_j W_mu^a,
$
leading to the vertex:
$
    overline(psi)^i psi_j W_mu^a : quad i g (tau^a)_i^j gamma^mu.
$

We can write it more explicitly in terms of $W^±, W^3$. Note that the two components have charge
$
    Q(psi_1) = + frac(1, 2),
    quad
    Q(psi_2) = - frac(1, 2).
$

So, using
$
    W_mu = frac(1, 2) mat(
        W^3, sqrt(2) W^+;
        sqrt(2) W^-, -W^3
    ),
$
$
    cal(L)_"int"
    &= frac(g, 2) overline(psi)_1 cancel(W)^3 psi_1
        - frac(g, 2) overline(psi)_2 cancel(W)^3 psi_2 \
    &quad + frac(g, sqrt(2)) overline(psi)_1 cancel(W)^+ psi_2
        + frac(g, sqrt(2)) overline(psi)_2 cancel(W)^- psi_1.
$

So fermion interactions with $W^3$ are diagonal and proportional to fermion charge:
$
    overline(psi)_1 psi_1 W^3 : quad i frac(g, 2) gamma^mu,
    wide
    overline(psi)_2 psi_2 W^3 : quad -i frac(g, 2) gamma^mu,
$
and interactions with $W^±$ are off-diagonal:
$
    overline(psi)_1 psi_2 W^+ : quad i frac(g, sqrt(2)) gamma^mu,
    wide
    overline(psi)_2 psi_1 W^- : quad i frac(g, sqrt(2)) gamma^mu.
$

These are "charged current interactions", since they induce interactions among different components of the doublet.

However, this $"SU"(2)$ model fails at the experimental level: Nature has neutral currents as well, and it is chiral.

== Higgs Mechanism in the SM

=== The Gauge Group $"SU"(2)_L times "U"(1)_Y$

Since we must add a vector current which is neutral, we need at least another generator. The simplest option might be
$
    "SU"(2) times "U"(1),
$
which turns out to define the electroweak part of the SM:
$
    cal(G)_"SM" = "SU"(2)_L times "U"(1)_Y.
$

- $L$ stands for "left", for reasons that will be evident.
- $Y$ stands for "hypercharge". This name is historical, going back to the classification of hadrons.

Note that $"U"(1)_Y != "U"(1)_"em"$. In fact, the SM Higgs mechanism is defined by the symmetry breaking pattern
$
    "SU"(2)_L times "U"(1)_Y -> "U"(1)_"em".
$

=== The Higgs Doublet

This is achieved by a doublet of scalars, the Higgs doublet
$
    H = vec(h_u, h_d)
    quad
    vec(delim: #none, -> "up", -> "down").
$

We assign it a hypercharge $Y(H) = + frac(1, 2)$. This is purely conventional, as other assignments are equivalent up to a redefinition of the hypercharge coupling (except $Y(H) = 0$! Can you see why?).

The $"SU"(2)_L times "U"(1)_Y$ generators on $H$ are
$
    tau^a = frac(sigma^a, 2),
    quad
    Y = frac(1, 2) bb(1),
$
with couplings $g$ and $g'$, respectively.

=== Potential and Vacuum

We give $H$ a potential
$
    V(H) = lambda (abs(H)^2 - frac(mu^2, 2 lambda))^2
$
$
    => quad abs(⟨ H ⟩) = frac(mu, sqrt(2 lambda)) equiv frac(v, sqrt(2)) != 0.
$

We can expand the theory around
$
    ⟨ H ⟩ = vec(0, frac(v, sqrt(2))).
$

We can see that
$
    T_1 ⟨ H ⟩ &= frac(sigma_1, 2) ⟨ H ⟩
        = frac(1, 2) vec(frac(v, sqrt(2)), 0) != 0, \
    T_2 ⟨ H ⟩ &= frac(sigma_2, 2) ⟨ H ⟩
        = -i frac(1, 2) vec(frac(v, sqrt(2)), 0) != 0, \
    T_3 ⟨ H ⟩ &= frac(sigma_3, 2) ⟨ H ⟩
        = - frac(1, 2) vec(0, frac(v, sqrt(2))) != 0, \
    Y ⟨ H ⟩ &= frac(bb(1), 2) ⟨ H ⟩
        = frac(1, 2) vec(0, frac(v, sqrt(2))) != 0.
$

So all $T_i, Y$ are broken, but the combination
$
    Q equiv T^3 + Y = frac(1, 2) (sigma^3 + bb(1)) = mat(1, 0; 0, 0)
$
gives
$
    Q ⟨ H ⟩ = 0.
$

So $Q$ is unbroken and the corresponding gauge field is massless. The photon!

=== Photon and $Z$

Despite the fact that the unbroken generator is now $T^3 + Y$, we can recycle many results from the $"SU"(2)$ case. This is because $cal(G)_"SM"$ is a direct product $"SU"(2) times "U"(1)$, so
$
    Omega = Omega_2 times Omega_Y,
$
where
$
    Omega_2 = e^(i alpha_a tau^a),
    quad
    Omega_Y = e^(i alpha_Y frac(1, 2) bb(1)).
$

The gauge fields $W_mu^a$ and $B_mu$ (of $"SU"(2)_L$ and $"U"(1)_Y$, respectively) transform independently as
$
    W_mu equiv W_mu^a tau^a
    &-> Omega_2 W_mu Omega_2^(-1) + i Omega_2 partial_mu Omega_2^(-1), \
    B_mu &-> B_mu + partial_mu alpha_Y.
$

Therefore, a $"U"(1)_"em"$ transformation is
$
    Omega_Q
    &= lr(e^(i alpha_a tau^a + i alpha_Y frac(1, 2) bb(1)) |)_(alpha_(1, 2) = 0, thin alpha_3 = alpha_Y = alpha_Q) \
    &= e^(i alpha_Q frac(1, 2) (sigma^3 + bb(1))) \
    &= e^(i alpha_Q Q).
$

The transformation acts on the $W$'s like in the $"SU"(2)$ case. We can write
$
    W_mu = frac(1, 2) mat(
        W_mu^3, sqrt(2) W_mu^+;
        sqrt(2) W_mu^-, -W_mu^3
    ),
$
so $W^±$ is a charged field, $W^3$ is neutral, and under $"U"(1)_Q$
$
    W_mu^3 -> W_mu^3 + partial_mu alpha_Q,
$
and $B_mu$ is also neutral and transforms as
$
    B_mu -> B_mu + partial_mu alpha_Q.
$

So the linear combination transforming under $"U"(1)_Q$ will be identified with the photon $A_mu$:
$
    A_mu prop W_mu^3 + B_mu,
$
while the $W_mu^±$ _and_ the orthogonal combination of $W^3$ and $B_mu$ become massive and are identified with the $W$-bosons and the $Z$-boson,
$
    Z_mu prop W_mu^3 - B_mu.
$

=== Unitary Gauge

We can check this by direct calculation. Working in the unitary gauge (U.G.), which in the SM corresponds to the choice
$
    H = vec(h_u, h_d)
    limits(-->)^"U.G."
    vec(0, frac(v + h(x), sqrt(2)))
$
with $h$ real.

Out of the 4 real degrees of freedom of $H$, 3 are set to zero in U.G., and reappear as the longitudinal polarizations of $W^±, Z$. The fourth, $h$, is the physical Higgs boson.

The covariant derivative in U.G. is
$
    D_mu H
    &= partial_mu H - i (W_mu + frac(1, 2) bb(1) B_mu) H \
    &= vec(0, frac(partial_mu h, sqrt(2)))
        - i frac(v + h, 2 sqrt(2))
        vec(sqrt(2) W_mu^+, underbrace(B_mu - W_mu^3, prop Z_mu)).
$

By taking $abs(D_mu H)^2$ we get a mass for $W$ and $Z$.

== Gauge Boson Masses and Mixing

=== Canonical Normalization

Before computing the masses, recall that the gauge Lagrangian is
$
    cal(L) supset
    - frac(1, 2 g^2) tr(W_(mu nu) W^(mu nu))
    - frac(1, 4 g'^2) B_(mu nu) B^(mu nu).
$

Notice that the entire bosonic sector of the SM is controlled by 4 parameters:
$
    g, g', mu, lambda
    quad "or" quad
    g, g', v, lambda.
$

The gauge kinetic term is not canonical. We can rescale
$
    W_mu^(±, 3) -> g W_mu^(±, 3)
    quad "and" quad
    B_mu -> g' B_mu.
$

This makes all couplings reappear in the interactions.

=== The Weinberg Angle

We can determine the normalization of $Z_mu$ and $A_mu$ by requiring that their canonical term is properly normalized. Then
$
    Z_mu
    &= c (g underbrace(W_mu^3, "can.") - g' underbrace(B_mu, "can.")) \
    &= frac(1, sqrt(g^2 + g'^2)) (g W_mu^3 - g' B_mu) \
    &equiv cos theta_W W_mu^3 - sin theta_W B_mu,
$
with
$
    sin theta_W equiv s_W = frac(g', sqrt(g^2 + g'^2)),
    quad
    cos theta_W equiv c_W = frac(g, sqrt(g^2 + g'^2)),
$
where $theta_W$ is the Weinberg angle.

The orthogonal combination is the photon field
$
    A_mu = c_W B_mu + s_W W_mu^3.
$

=== The Electric Charge

We can relate the $"U"(1)_Q$ coupling to $g$ and $g'$! With canonical normalization, we have
$
    A_mu -> A_mu + frac(1, e) partial_mu alpha
$
under $"U"(1)$. Given that we have
$
    W_mu^3 -> W_mu^3 + frac(1, g) partial_mu alpha,
    quad
    B_mu -> B_mu + frac(1, g') partial_mu alpha,
$
it implies
$
    A_mu = c_W B_mu + s_W W_mu^3
    -> A_mu + (frac(c_W, g') + frac(s_W, g)) partial_mu alpha
$
$
    => quad
    frac(1, e)
    = frac(1, sqrt(g^2 + g'^2)) (frac(g, g') + frac(g', g))
    = frac(sqrt(g^2 + g'^2), g g')
    = sqrt(frac(1, g^2) + frac(1, g'^2)),
$
or
$
    frac(1, e^2) = frac(1, g^2) + frac(1, g'^2);
    quad
    e = frac(g g', sqrt(g^2 + g'^2)).
$

The electric charge was known much before the SM, so this combination of parameters is the first one being measured. The measurement of the 4 parameters chronologically was
$
    e &<-> "QED", \
    v &<-> "Weak decays", \
    s_W &<-> nu"-"e" scattering and "Z"-pole", \
    lambda &<-> "Higgs mass".
$

=== $W$ and $Z$ Masses

With properly normalized fields, the Higgs kinetic term is
$
    D_mu H
    = vec(0, frac(partial_mu h, sqrt(2)))
    - i frac(v + h, 2 sqrt(2))
    vec(sqrt(2) g W_mu^+, -sqrt(g^2 + g'^2) Z_mu)
$
$
    => quad
    abs(D_mu H)^2
    = frac(1, 2) (partial h)^2
    + frac((v + h)^2, 8) (2 g^2 abs(W)^2 + (g^2 + g'^2) Z^2),
$
from which we read
$
    m_W &= frac(1, 2) g v, \
    m_Z &= frac(1, 2) sqrt(g^2 + g'^2) v
        = frac(1, 2) g v frac(1, c_W)
        = frac(m_W, c_W).
$

Notice the important relation
$
    rho = frac(m_W^2, m_Z^2 c_W^2) = 1,
$
which holds at tree level in the SM.

This relation is a very important relation, that holds in the SM, but not necessarily if EWSB is driven by a sector more complex than a Higgs doublet. We shall come back to this point.

== Interactions

=== Higgs--Vector Interactions

From $(v + h)^2 = v^2 + 2 v h + h^2$ we also get interactions among the Higgs and vectors:
$
    h W_mu^+ W_nu^- &: quad frac(i, 2) g^2 v eta_(mu nu) = 2 i frac(m_W^2, v) eta_(mu nu), \
    h Z_mu Z_nu &: quad 2 i frac(m_Z^2, v) eta_(mu nu), \
    h h W_mu^+ W_nu^- &: quad i frac(g^2, 2) eta_(mu nu), \
    h h Z_mu Z_nu &: quad frac(i, 2) frac(g^2, c_W^2) eta_(mu nu).
$

=== Higgs Self-Interactions

From the Higgs potential we get Higgs self-interactions:
$
    V(H)
    limits(-->)^"U.G."
    lambda v^2 h^2 + lambda v h^3 + frac(lambda, 4) h^4
$
$
    => quad m_H = sqrt(2 lambda) v = sqrt(2) mu.
$

And Higgs self-interactions
$
    h h h : quad -6 i lambda v,
    wide
    h h h h : quad -6 i lambda.
$

=== Gauge Self-Interactions

Finally, the gauge self-interactions can be obtained from the $"SU"(2)$ discussion, as the $B_mu$ field is abelian. By inverting the $Z_mu$, $A_mu$ relations,
$
    W^3 &= c_W Z + s_W A, \
    B &= c_W A - s_W Z.
$

So the $"SU"(2)$ vertices become interactions for $Z_mu$ and $A_mu$:
$
    W^3 W^+ W^- quad -> quad
    Z W^+ W^- &: quad -i g c_W [(k_+ - k_-)^rho eta^(mu nu) + dots.h], \
    A W^+ W^- &: quad -i g s_W [dots.h].
$

Notice that $g s_W = e$, the electric charge. So the photon coupling strength is fixed by the e.m. charge of the $W^±$ bosons.

Similarly,
$
    W^3 W^3 W^+ W^- quad -> quad
    Z Z W^+ W^- &∼ g^2 c_W^2, \
    A A W^+ W^- &∼ g^2 s_W^2, \
    Z A W^+ W^- &∼ g^2 s_W c_W.
$

== Summary

As a summary, at tree level we have
$
    m_W &= frac(1, 2) g v = c_W m_Z, \
    m_H &= sqrt(2 lambda) v, \
    s_W &= frac(g', sqrt(g^2 + g'^2));
        quad
        e = frac(g g', sqrt(g^2 + g'^2)) = g s_W = g' c_W.
$

Experimentally
$
    m_W &≃ 80 thin "GeV" & quad s_W^2 &≃ 0.23 \
    m_Z &≃ 91 thin "GeV" & quad g &≃ 0.65 \
    m_H &≃ 125 thin "GeV" & quad g' &≃ 0.35 \
    v &≃ 246 thin "GeV" & quad lambda &≃ 0.13 \
    & & quad mu &≃ 88 thin "GeV"
$
