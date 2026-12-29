#import "../env/lib.typ": *

= Deep Inelastic Scattering

// - Cheng–Li, Chapter 7
// - Peskin, Chapter 18


We have indirect evidence that QCD is the correct theory of strong interactions. It has the correct symmetries that lead to the patterns of meson masses, quantum numbers and decays observed in data.

However, how can we know that QCD is the "correct" theory, among a vast space of possible theories? Moreover, QCD leads to only a qualitative picture of confinement and chiral symmetry breaking.

In order to test QCD, we should "see" its fundamental degrees of freedom: quarks and gluons. They are not asymptotic states, but neither is the $Z$ boson. Still, the $Z$ boson leads to a very particular effect in $e^+ e^- -> mu^+ mu^-$ scattering. We shall see how quarks and gluons lead to a particular pattern in the final state of high-energy collisions.

== $e^+ e^- ->$ Hadrons

// === Inclusive Cross Section

Consider $e^+ e^-$ collisions at energies well above $1 thin "GeV"$, but below $m_Z$, so that electroweak interactions are weak. We define
$
    sigma(e^+ e^- -> "hadrons") equiv sigma_h (s)
$
as the total cross section to produce _any_ hadronic state ($pi pi$, $pi pi pi$, $p overline(p)$, $K overline(K)$, $pi pi pi p overline(p)$, $dots$). This is an _inclusive_ cross section, as it is the sum of all cross sections of each individual state.

It is unclear how to compute this, since for $E >> 1 thin "GeV"$ the typical states in $sigma_h$ contain _dozens_ of hadrons in the final state. Moreover, the chiral Lagrangian is an EFT which breaks down for $E gt.tilde 4 pi f_pi tilde 1 thin "GeV"$.

However, the combination of QCD being a weakly coupled gauge theory at high energies and $sigma_h$ being an inclusive observable makes $sigma_h$ calculable.

=== Optical Theorem, Photon Self-Energy and Hadronic Cross Section

Let us first relate $sigma_h$ to another observable. Using the optical theorem,
$
    -i [cal(A) (a -> b) - cal(A)^* (b -> a)] = sum_I integral d Phi cal(A) (a -> I) cal(A)^* (b -> I),
$
let's apply it to $e^+ e^- -> mu^+ mu^-$. Assuming both $e^-$ and $mu^-$ massless, muons and electrons then have the same physics, so we can write (given the same momentum and polarization):
$
    cal(A) (e^+ e^- -> I) = cal(A) (mu^+ mu^- -> I),
$
where $I$ are hadronic states. Then, since the total cross section is
$
    sigma(e^+ e^- -> I) = frac(1, 2 s) dot integral d Phi abs(cal(M))^2,
$
the right-hand side of the optical theorem is $2 s sigma(e^+ e^- -> I)$ (given that we think muon and electron have the same physics). Here "$I$" means asymptotic QCD states, so hadrons, not quarks and gluons.

Now we focus on the LHS, due to we think of  muons and electrons have the same physics. We have:
$
  cal(A) (e^+ e^- -> mu^+ mu^-) = cal(A) (mu^+ mu^- -> e^+ e^-)
$
 The left-hand side is the imaginary part of the $e^+ e^- -> mu^+ mu^-$ amplitude, with the *same momentum and polarization* (we call it the forward amplitude). The full optical theorem gives:
$
   sigma(e^+ e^- -> I)   = frac(1, s) op("Im") (cal(A) (e^+ e^- -> mu^+ mu^-)_"forward").
$<eq-opticalcross>
Now our problem is transformed into calculating the imaginary part of the $e^+ e^- -> mu^+ mu^-$ amplitude at a high energy scale. 

At tree level, $i cal(A)$ is given by $s$-channel photon exchange, which is purely imaginary, so $op("Im") cal(A) = 0$. 
#align(center, image("/assets/image-26.png", width: 30%))

At one loop we have (photon exchange with a lepton loop in the photon propagator) + (box diagrams) + (photon exchange with a quark loop in the photon propagator) + $dots$ .

#figure(
  image("/assets/image-27.png", width: 90%),
  caption: [Hadronic diagrams.],
) <fig-hadrondiag>


The optical theorem gives us a full cross section $sigma(e^+ e^- -> I) $, but we mainly care about the hadron final states. To separate out the contribution from the hadron final state. We perform a trick, we think of $Q_ell$ which is the charge of the lepton vertex as a small quantity and expand the amplitude in powers of $Q_ell$. 
One notice that in the amplitude contributing to the LHS of @eq-opticalcross, we consider order $e^2$ have three types of contributions:
$
    cal(A) (e^+ e^- -> q overline(q)) &prop e^2 Q_e Q_q, quad
    &abs(cal(A))^2 &prop e^4 Q_ell^2 Q_q^2, \
    cal(A) (e^+ e^- -> ell^+ ell^-) &prop e^2 Q_e Q_ell, quad
    &abs(cal(A))^2 &prop e^4 Q_ell^4, \
    cal(A) (e^+ e^- -> gamma gamma) &prop e^2 Q_e^2, quad
    &abs(cal(A))^2 &prop e^4 Q_ell^4.
$
The hardron final state have the lowest power in terms of the lepton charge $Q_ell$. So this expansion allows us to separate out the hadron final state from the lepton final state and photon final state. If at order $e^2$ we only keep the $Q_ell^2$ term, then we will get the contribution from the hadron final state. 

// #remark([
//   Remember that the amplitude is of $e^2$ therefore the cross section is of $e^4$. So in the RHS of @eq-opticalcross, we have order $e^4$ amplitudes. 
// ])

// We then match the RHS of @eq-opticalcross.
// The first two types of diagrams in @fig-hadrondiag are proportional to the fourth power of the lepton charges. The third diagram is proportional to the second power of the lepton charges. So if we expand the amplitude in powers of $Q_ell$, the leading contribution to the hadron final statecomes from the quark loops of the third diagram.


// // Expanding the parameter $Q_ell$, the leading contribution comes from the quark loops of the third diagram. 

// // More formally, keeping lepton loops is equivalent to keeping leptonic final states in the total cross section. Including both in the optical theorem doesn't change our conclusions, since they can be matched order by order in perturbation theory (P.T.).


// We now consider the third diagram in @fig-hadrondiag. The blob should not be a single quark loop. This is due to at $mu tilde.op Lambda_"QCD"$ the QCD is strongly coupled. We cannot do a perturbative expandion in $alpha_s$ but have to resum over all orders in $alpha_s$. But we have to match the order in $e$ cause this is a small quantity, so the third diagram is in fact, to all order  in $alpha_s$:

// #figure(
//   image("/assets/image-28.png", width: 40%)
// )

// To all orders in $alpha_s$, the types of diagrams that enter are $s$-channel photon exchange (momentum $q$) with a full QCD blob inserted in the photon propagator. 


#remark[
  The cross section is $sigma tilde abs(cal(A) (e^+ e^- -> I))^2 tilde e^4$, so on the right-hand side of Equation (18.6) we need the $cal(O) (e^4)$ part of $cal(A) (e^+ e^- -> mu^+ mu^-)$, i.e. the one-loop diagrams, not the $cal(O) (e^2)$ tree amplitude.
]

We then match the right-hand side of Equation (18.6). The first two types of diagrams in Figure 8 are proportional to the fourth power of the lepton charges, while the third diagram is proportional to the second power. So, expanding in powers of $Q_ell$, the hadronic contribution is exactly given by the quark loops of the third diagram.

We now consider the third diagram in Figure 8. The blob is not just a single quark loop: gluon exchanges inside it are not suppressed, since $alpha_s$ is not small in general (QCD is strongly coupled at $mu tilde Lambda_"QCD"$), so we have to keep all orders in $alpha_s$. In contrast, we keep only the lowest order in $e$, since $alpha$ is small: the leptons couple to the quarks through a single photon on each side, and no further photons appear inside the blob. So the third diagram is in fact, to all orders in $alpha_s$:

#figure(
  image("/assets/image-28.png", width: 40%)
)


The blob in the middle gives a term in the Feymann Diagram:
$
    i (i e)^2 Pi_h^(mu nu) (q^2)
    equiv (i e)^2 integral d^4 x e^(-i q dot x) chevron.l 0|T \{ J_"em"^mu (x) J_"em"^nu (0) \}|0 chevron.r |_"QCD",
$
where $J_"em"^mu$ is the QCD electromagnetic current:
$
    J_"em"^mu = sum_q Q(q) overline(q) gamma^mu q.
$
The correlator is evaluated in pure QCD. This cannot be calculated in perturbation theory. We just formally write this object down. 

The full diagram gives the *forward* amplitude for $e^+ e^- -> mu^+ mu^-$ (the ingoing and outgoing $e^+ e^-$ or $mu^+ mu^-$ have the same momentum and polarization):
$
    i cal(A)_h = (i e)^4 overline(v) (k_+) gamma^mu u(k_-) frac(-i, q^2) i Pi_(mu nu) frac(-i, q^2) overline(u) (k_-) gamma^nu v(k_+),
$
with $q^2 = (k_+ + k_-)^2 = s$. Using that $J_"em"^mu$ is conserved, we can write down an ansatz for the correlator:
$
    Pi_h^(mu nu) = Pi_h (q^2) (q^mu q^nu - q^2 eta^(mu nu)),
$

Notice pluging in $q^mu q^nu$ term and using Dirac equation, the contribution of this term vanishes. So we only need to keep the $-q^2 eta^(mu nu)$ term.
And using $overline(v) (k_+) gamma^mu u(k_-) overline(u) (k_-) gamma_mu v(k_+) = 2 s$, one gets
$
    i cal(A)_h = i 2 e^4 Pi_h (s),
$
which leads to a final result for the cross section:
$
    sigma(e^+ e^- -> "hadrons") = frac(e^4, s) op("Im") Pi_h (s),
$
so the total cross section can be written in terms of the hadronic contribution to the photon self-energy.

=== Quark–Hadron Duality

The correlator can be computed inserting a complete set of states,
$
    Pi(q^2) &= integral d^4 x e^(-i q dot x) chevron.l 0|J_"em"^mu (x) J_"em"^nu (0)|0 chevron.r \
    &= sum_"hadrons" integral integral d^4 x e^(-i q dot x) chevron.l 0|J_"em"^mu (x)|alpha_"had" chevron.r chevron.l alpha_"had"|J_"em"^nu (0)|0 chevron.r \
    &= sum_"had" integral (2 pi)^4 delta^4 (q - p_alpha) chevron.l 0|J_"em"^mu (0)|alpha_"had" chevron.r chevron.l alpha_"had"|J_"em"^nu (0)|0 chevron.r,
$
where $|alpha_"had" chevron.r$ are multiparticle hadronic states.

Now we use the *quark–hadron duality*. This is a hypothesis saying that, for inclusive quantities, we can replace the sum over hadronic states with a sum over quarks and gluons. Namely,
$
    sum_"had" integral -> sum_(q, g) integral.
$
Then,
$
    Pi(q^2) = sum_(q, g) integral (2 pi)^4 delta^4 (q - p_alpha) chevron.l 0|J_"em"^mu|alpha_(q, g) chevron.r chevron.l alpha_(q, g)|J_"em"^nu|0 chevron.r.
$
So instead of computing matrix elements with hadrons in the final state, we compute matrix elements of quarks and gluons. At large enough $q^2$, we can compute it perturbatively in terms of the strong coupling constant $alpha_s$.

=== The R Ratio

At leading order in $alpha_s$, this is just the production of a $q overline(q)$ pair. If we perturbatively calculate this amplitude (we assume perturbation theory is valid), we can compute the cross section $sigma(e^+ e^- -> q overline(q))$.

Normalizing it to the $mu^+ mu^-$ cross section, one may find that the only difference is the quark charge. Therefore, the ratio is given by
$
    R_"had" equiv frac(sigma(e^+ e^- -> "hadrons"), sigma(e^+ e^- -> mu^+ mu^-)) = N_c sum_q (Q(q))^2 + cal(O) (alpha_s).
$
The sum runs over the "active" quarks. For $E gt.tilde 2 thin "GeV"$,
$
    R = N_c [frac(4, 9) + frac(1, 9) + frac(1, 9)] = N_c frac(2, 3),
$
so for $N_c ≃ 3$, $R ≃ 2$. Above the charm threshold, we add $N_c dot frac(4, 9)$, so $R ≃ N_c frac(10, 9)$.
Around the $c overline(c)$ threshold, there are large corrections due to the presence of resonances.

In conclusion, in the $e^+ e^-$ scattering experiment we can directly see the contribution from the quarks. And this may be a evidence for the quark model.

//  (Figure: $R$ as a function of $sqrt(s)$, showing the $rho$, $omega$, $phi$, $J\/psi$, $psi(2 S)$, $Upsilon$ and $Z$ resonances, and the plateaus for $u, d, s$, then $+c$ and $+b$.)

== Deep Inelastic Scattering

// === Kinematics

We can also see the quarks in the so-called Deep Inelastic Scattering (DIS) experiments. This consists of scattering an electron on a proton at sufficiently high energies. The final state consists of an electron plus a bunch of hadrons,
$
    e^- p -> e^- X.
$
The scattering is mediated by electroweak interactions. At leading order, the incoming $e^- (k)$ scatters into $e^- (k')$ by exchanging a $gamma\/Z$ with momentum $q$ with the proton $p(p)$, which turns into the hadronic final state $X$ with momentum $p_X$.

#figure(
  image("/assets/image-29.png", width: 50%)
)

Assuming that $Q^2 << m_Z^2$, so that we take into account only electromagnetic interactions, the amplitude is given by
$
    i cal(A) (e^- p -> e^- X) = i (i e)^2 overline(u) (k') gamma_mu u(k) frac(1, q^2) chevron.l X|J_"em"^mu (0)|p chevron.r,
$
with
$
    p_X = p + k - k' = p + q.
$

=== Kinematics

Given that baryon number is conserved, $X$ should contain at least one baryon. The proton being the lightest baryon,
$
    m_X = sqrt(p_X^2) >= sum_n m_n >= m_p,
$
with the equality saturated in elastic scattering (in coming and out going have the same particle content). In general, the out going state should contain many hadrons and have at least one baryon. This kinematically gives:
$
    (p + q)^2 = m_p^2 - Q^2 + 2 p dot q >= m_p^2
    quad -> quad Q^2 <= 2 p dot q quad (q^2 equiv -Q^2).
$
In the limit $frac(m_e, Q) -> 0$, the electron is massless and $k^2 = k'^2 = 0$, so:
$
    Q^2 = -(k - k')^2 = 2 k dot k' = 2 E_k E_(k') (1 - cos theta_(k k')) >= 0.
$
This suggests to define a dimensionless variable called Bjorken $x$:
$
    x equiv frac(Q^2, 2 p dot q), quad 0 <= x <= 1.
$
A third variable, besides $Q^2$ and $x$, is needed to describe the experiment. We can define
$
    y = frac(p dot q, p dot k).
$
In the lab frame, $p^mu = (M, arrow(0))$ and
$
    y = 1 - frac(E', E),
$
where $E$ and $E'$ are the energies of the incoming and outgoing electron. Since $0 < E' < E$, $0 <= y <= 1$.

In summary the kinematics of the DIS experiment is described by three variables: $Q^2$ (the negative of the square of the four-momentum transfer by photon), $x$ and $y$. The elastic limit corresponds to $x = 1$.

=== Hadronic Tensor and Structure Functions

The amplitude contains the matrix element
$
    chevron.l X|J_"em"^mu (0)|p chevron.r,
$
which may be a complicated object. However, consider the differential cross section, inclusive over hadronic states but as a function of the out going $e^-$ momenta,
$
    d^3 sigma &= frac(1, 4 k dot p) frac(d^3 k', (2 pi)^3 2 E') sum_X integral d Phi_X frac(1, 4) abs(cal(A) (e^- p -> e^- X))^2 \
    &= frac(1, 4 k dot p) frac(d^3 k', (2 pi)^3 2 E') frac(e^4, Q^4) ell^(mu nu) W_(mu nu),
$
where
$
    ell^(mu nu) &= tr(cancel(k)' gamma^mu cancel(k) gamma^nu) = 4 (k^mu k'^nu + k^nu k'^mu - frac(Q^2, 2) eta^(mu nu)), \
    W^(mu nu) &= frac(1, 4) sum_(h_p) sum_X integral d Phi_X (chevron.l X|J_"em"^mu|p chevron.r)^* (chevron.l X|J_"em"^nu|p chevron.r),
$
with the sum over $h_p$ being over the proton spin. $l^(mu nu)$ is given by the trick of summing over spins gives a trace of gamma matrices. 

Given that the observable is inclusive on hadronic states, $W^(mu nu)$ is a tensor that only depends on the initial proton momentum $p^mu$ and the final-state momentum $p_X = p + q$. Moreover, $W^(mu nu)$ is transverse with respect to the injected momentum $q^mu$,
$
    0 = partial_mu chevron.l X|J^mu (x)|p chevron.r = partial_mu (e^(i overbrace((p_X - p), q) dot x)) chevron.l X|J^mu (0)|p chevron.r,
$
so
$
    q_mu W^(mu nu) = q_nu W^(mu nu) = 0.
$
Then, we can write a general ansatz for $W^(mu nu)$ in terms of two scalar functions $F_1$ and $F_2$:
$
    W^(mu nu) (p, q) = -F_1 dot (eta^(mu nu) - frac(q^mu q^nu, q^2))
    + F_2 dot frac(2 x, Q^2) (p^mu - frac(p dot q, q^2) q^mu) (p^nu - frac(p dot q, q^2) q^nu),
$
with $F_(1, 2)$ being functions of the two scalars made from $p$ and $q$:
$
    q^2 = -Q^2 quad "and" quad p dot q = frac(Q^2, 2 x).
$
The $F_(1, 2)$ are dimensionless. Since $n$-particle states have dimension $-n$ and the current has $[J^mu] = 3$,
$
    [chevron.l X_n|J^mu|p chevron.r] = -n + 3 - 1 = 2 - n.
$
The dimension of the phase space is 2 for each particle, so $2 n$, plus $-4$ from the delta function, so $2 n - 4$. Therefore
$
    [W] = 2 n - 4 + 2 (2 - n) = 0 quad -> quad [F_(1, 2)] = 0.
$
By dimensional analysis, they have to be made of dimensionless combinations:
$
    F_(1, 2) = F_(1, 2) (x, frac(Q^2, Lambda_"QCD"^2)).
$
These are called *structure functions*. We can express the cross section in terms of them,
$
    frac(d^2 sigma, d x d y) = frac(4 pi alpha_"em"^2, x y Q^2) [x y^2 F_1 (x, frac(Q^2, Lambda_"QCD"^2)) + (1 - y) F_2 (x, frac(Q^2, Lambda_"QCD"^2))].
$

=== Elastic and Low-virtuality Limit Result

There is a kinematical regime where a prediction can be made: the elastic ($x ≃ 1$), low-virtuality ($frac(Q^2, Lambda_"QCD"^2) ≃ 0$) regime. 

- *Elastic Limit*

The relevant matrix element is
$
    chevron.l p(p_X)|J_"em"^mu (0)|p(p) chevron.r,
$
The elactic limit tells us that the out going state is a proton. In this limit, we can guess out a general form for this matrix element: 
$
    overline(u) (p_X) [A(q^2) gamma^mu + i B(q^2) frac(sigma^(mu nu) q_nu, 2 m_p)] u(p).
$
This is the most general form (similar result is in the calculation of anomalous magnetic moment in QED).


- *Low virtuality Limit*

We consider a trick of evaluating $A$ and $B$ at $q^2 = 0$. This will lead to a prediction for the low virtuality limit. The matrix element of a EM charge is:
//  At low virtuality, we also have:
$
    chevron.l p_X|Q|p chevron.r = +1 dot chevron.l p_X|p chevron.r = 2 E_p (2 pi)^3 delta^3 (arrow(p) - arrow(p)_X)
$
#remark([
  Remember the asymptotic states have the same normalization of free particle. And we now take protons as the asymptotic states. 
])
and this quantity is related to the matrix element of the EM current:
$
    chevron.l p_X|Q|p chevron.r &= integral d^3 x chevron.l p_X|J_"em"^0 (x)|p chevron.r \
    &= integral d^3 x e^(i (p_X - p) dot x) chevron.l p_X|J_"em"^0|p chevron.r \
    &= 2 E_p (2 pi)^3 delta^3 (arrow(p)_X - arrow(p)) A(0),
$
Here we don't have $B$ term because the delta function force it to vanish. So by matching the LHS and RHS, we find:
$
  A(0) = 1
$
By taking the square of the matrix element (or amplitude), one computes $W^(mu nu)$ in terms of $A$ and $B$. Now we take the *Low virtuality* limit. $B$ only appears with $frac(q^2, m_p^2)$ corrections, so we negelect its contribution at low virtuality limit. 
$
    F_1 ≃ frac(1, 2) delta(1 - x) underbrace(A^2 (0), = 1), quad
    F_2 ≃ delta(1 - x) underbrace(A^2 (0), = 1).
$
The result is the same as the one obtained by treating the proton as point-like. The reason is that in this regime the photon has a wavelength $tilde frac(1, Q)$ and it won't see the inner structure of a proton but see it as a whole particle or a fundamental dirac fermion: the electron scatters off the proton as a whole.

=== Deep Inelastic Regime

In the deep inelastic regime,
- $x > 0$ and of order 1,
- $Q^2 >> Lambda_"QCD"^2$,

the structure functions are sensitive to the proton's inner structure. Their measurement led to the discovery of Bjorken scaling: at large $Q^2$ but $x$ fixed, the structure functions only depend on $x$,
$
    F_(1, 2) (x, frac(Q^2, Lambda_"QCD"^2)) ≃ F_(1, 2) (x).
$
This implies that the theory of strong interactions should be, at least approximately, scale invariant at large $Q^2$. Since a class of scale-invariant theories are free theories, Feynman postulated that DIS was occurring by the scattering of a virtual photon with free particles inside the proton, called "partons".

== The Parton Model

// === Parton Distribution Functions

We can compute the hadronic tensor in the parton model. Now we know that the partons are identified with the quarks.

In the parton model, in the rest frame, the quarks have momentum $arrow(q)$, with $abs(arrow(q)) tilde Lambda_"QCD"$. In DIS, and in high-energy scattering in general, with $sqrt(s) >> Lambda_"QCD"$, we have
$
    k ≃ frac(sqrt(s), 2) (1, 0, 0, 1), quad p ≃ frac(sqrt(s), 2) (1, 0, 0, -1)
$
for the $e^-$ and proton $p$ momenta. If the quark had energy fraction $xi$, in the rest frame we have:
$
    p_q ≃ frac(sqrt(s), 2) xi (1, 0, 0, -1) = xi p,
$
with small transverse components, of order $Lambda_"QCD"$. The classical probability to find a quark with energy fraction $xi$ is $f_q (xi)$. $f_q$ is called the *parton distribution function*, and the DIS cross section is given by
$
    d^2 sigma(e^- (E, theta)) = integral_0^1 d xi f_q (xi) d^2 hat(sigma) (e^- q(xi p) -> e^- q').
$
Here $d hat(sigma)$ is the partonic cross section, written in terms of partons. The final state with a single $q$ is because we are working at leading order (LO) in $alpha_s$ in the partonic cross section. If we consider higher order process, we may have many out going particles. 
But notice that, at least formally, $f_q$ is a nonperturbative object, it doesn't care about the order in $alpha_s$. 

#remark([
  One remember the QED discussion in the last section. In fact we view the physical electron as a combination of photons and electrons. This is very similar to the partron description here, where we view the protons as combination of quarks and gluons. 
])

=== Partonic Cross Section

The partonic amplitude $i cal(A)$ is given by the $t$-channel photon exchange between $e^- (k) -> e^- (k')$ and $q(xi p) -> q(p'_q)$.

The phase space factor
$
    d Phi_2 = frac(d^3 k', (2 pi)^3 2 E_(k')) frac(d^3 p'_q, (2 pi)^3 2 E_(q')) (2 pi)^4 delta^4 (p'_q - q - xi p)
$
has to be integrated over $arrow(p)'_q$. We can write
$
    frac(d^3 p'_q, (2 pi)^3 2 E_(q')) = frac(d^4 p'_q, (2 pi)^3) delta((p'_q)^2)
$
in order to do the integral with the $delta^4$. We are left with
$
    delta((p'_q)^2) &= delta((xi p + q)^2) = delta(q^2 + 2 xi p dot q) \
    &= frac(1, 2 p dot q) delta(xi + frac(q^2, 2 p dot q)) \
    &= frac(x, Q^2) delta(xi - x).
$
So at the order of only one parton in the final state, we find that the kinematics fixed that the fraction $xi$ is given by the Bjorken $x$ variable. This is a consequence of the fact that we are working at leading order in $alpha_s$, so the final state has only one parton. If we consider higher order corrections, then we may have more than one parton in the final state, and the kinematics will not fix $xi$ to be $x$.

// So the phase space, at this order, localizes the parton energy fraction $xi$ to be $x$, which is related to the outgoing $e^-$ kinematics.


The partonic cross section can be written in terms of the $x, y, Q^2$ kinematic parametrization. At the partonic level, with $xi = x$, the Mandelstam variables are
$
    hat(s) = (k + xi p)^2 = x s, quad
    hat(t) = q^2 = -Q^2 = -y hat(s), quad
    hat(u) = -hat(s) - hat(t) = -(1 - y) hat(s),
$
where we used $Q^2 = 2 x p dot q = 2 x y p dot k = x y s$. The spin-averaged squared amplitude is the one of $e mu -> e mu$ with $Q_mu -> Q_q$ (This is the EM charge of the quark):
$
    frac(1, 4) sum_"pols" abs(cal(A))^2
    = 2 e^4 Q_q^2 frac(hat(s)^2 + hat(u)^2, hat(t)^2)
    = 2 e^4 Q_q^2 frac(1 + (1 - y)^2, y^2).
$
Using $frac(d hat(sigma), d hat(t)) = frac(1, 16 pi hat(s)^2) frac(1, 4) sum_"pols" abs(cal(A))^2$ and $abs(d hat(t)) = hat(s) d y$, together with the phase-space constraint $delta(xi - x)$,
$
    d^2 hat(sigma) = frac(y, 16 pi Q^2) delta(xi - x) frac(1, 4) sum_"pols" abs(cal(A))^2 d x d y
    = frac(2 pi alpha_"em"^2 Q_q^2, y Q^2) [1 + (1 - y)^2] delta(xi - x) d x d y,
$
where we used $e^4 = 16 pi^2 alpha_"em"^2$ and $hat(s) y = Q^2$. This leads to
$
    frac(d^2 sigma(e p -> e X), d x d y)
    &= integral d xi f_q (xi) frac(d^2 hat(sigma) (xi), d x d y) \
    &= frac(2 pi alpha_"em"^2 Q_q^2, y Q^2) [1 + (1 - y)^2] f_q (x) \
    &= frac(4 pi alpha_"em"^2, x y Q^2) (x y^2 (frac(Q_q^2, 2) f_q (x)) + (1 - y) Q_q^2 x f_q (x)),
$
where in the last step we used $1 + (1 - y)^2 = 2 [frac(y^2, 2) + (1 - y)]$.
We compare this result with the general expression for the cross section in terms of the structure functions, and we find that the structure functions in the parton model are
$
    F_1 (x) &= frac(1, 2) Q_q^2 f_q (x), \
    F_2 (x) &= x Q_q^2 f_q (x),
$
which have Bjorken scaling, cause it only depends on $x$ and not on $Q^2$.

// The partonic cross section can be written in terms of the $x, y, Q^2$ kinematic parametrization:
// $
//     d^2 hat(sigma) = frac(1, 16 Q^2) frac(x y, 2 pi) delta(xi - x) frac(1, 4) sum_"pols" abs(cal(A))^2 d x d y.
// $
// This leads to
// $
//     frac(d^2 sigma(e p -> e X), d x d y) &= integral d xi f_q (xi) frac(d^2 hat(sigma) (xi), d x d y) \
//     &= frac(4 pi alpha_"em"^2, x y Q^2) (x y^2 (frac(Q_q^2, 2) f(x)) + (1 - y) Q_q^2 x f(x)).
// $
// So the structure functions in the parton model are
// $
//     F_1 (x) &= frac(1, 2) Q_q^2 f_q (x), \
//     F_2 (x) &= x Q_q^2 f_q (x),
// $
// which have Bjorken scaling.

- *Callan–Gross Relation*

Moreover, they satisfy the *"Callan–Gross" relation*
$
    F_2 = 2 x F_1,
$
which implies that quarks are spin-$frac(1, 2)$ particles. This relation would be violated if the quarks were scalars. Indeed, if the partons are scalars, the hadronic tensor would be an amplitude of scalar QED vertex, and behave like:
$
    &tilde chevron.l xi p|J^mu|xi p + q chevron.r chevron.l xi p + q|J^nu|xi p chevron.r \
    &tilde (2 xi p + q)^mu (2 xi p + q)^nu.
$
So, after $xi -> x$, one gets that
$
    (2 xi p + q)^mu -> (2 x p + q)^mu = (-frac(q^2, p dot q) p^mu + q^mu)
    quad -> quad F_1 = 0
$
for scalar partons.

- *Shape of the Quark Distribution*

It is natural to identify the spin-$frac(1, 2)$ partons with the quarks. From DIS experiments, one can measure $f_q (xi)$ and infer properties of the proton constituents. Experimentally, $f(x)$ is roughly flat at small $x$ and falls to zero as $x -> 1$.

#figure(
  image("/assets/image-30.png", width: 40%)
)

Imagine the proton was made of 3 quarks, so they carry roughly $frac(1, 3)$ of its momentum. In this case
$
    f(x) tilde delta(x - frac(1, 3)),
$
a narrow peak at $x = frac(1, 3)$, which is clearly not the observed one.

#figure(
  image("/assets/image-31.png", width: 70%)
)

Now include gluons. This will smear the distribution into a broader peak with a tail.

#figure(
  image("/assets/image-32.png", width: 70%)
)

Now add radiation of gluons and pair creation. Like in QED, the spectrum is $frac(d k, k)$, or $frac(d x, x)$, which produces a "$q overline(q)$ sea" at small $x$, giving a distribution that is large at small $x$ and falls off towards $x = 1$.

#figure(
  image("/assets/image-33.png", width: 70%)
)