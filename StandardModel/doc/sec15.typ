#import "../env/lib.typ": *
= Neutrino Oscillations

// - Donoghue, Golowich, Holstein VI.

== Neutrino Masses

// === The Dimension-5 Operator and Its UV Completion

We saw how neutrino masses can come from the dimension-5 operator
$
    cal(L)_5 = - frac(1, Lambda_nu) (overline(ell)_L tilde(H)) (ell_L^c tilde(H)) + "h.c.",
$
where:
$
    tilde(H) equiv i sigma^2 H^* = mat(H^(0*); -H^-), quad H = mat(H^+; H^0), quad H^0 = (H^+)^*.\
    ell_L = mat(nu_L; ell_L) quad  ell_L^c = C overline(ell)_L^T, quad C = i gamma^2 gamma^0
$
Here we use the notation $+,-,0$ for the electric charge of the Higgs field.

#remark([
    To be more detailed about this mass term. We can write the component explicitly out:
    // Since $overline(ell)_L$ is a row vector in $"SU"(2)$ space, the first factor reads
$
    overline(ell)_L tilde(H) = mat(overline(nu)_L, overline(e)_L) mat(H^(0*); -H^-)
    = overline(nu)_L H^(0*) - overline(e)_L H^-.
$
The charge conjugation $C$ and the transpose act only on Dirac indices, so $ell_L^c = mat(nu_L^c; e_L^c)$ is still a column vector in $"SU"(2)$ space. The second factor is therefore understood as $(ell_L^c tilde(H)) equiv ell_L^(c T) tilde(H)$, with the transpose acting in $"SU"(2)$ space:
$
    ell_L^(c T) tilde(H) = mat(nu_L^c, e_L^c) mat(H^(0*); -H^-)
    = nu_L^c H^(0*) - e_L^c H^-.
$
We may see that left handed leptons are all included in this term. However, after EWSB, this term only lead to a mass term for the neutrinos. 
])

This Higgs coupling leads to neutrino masses, after EWSB, given by
$
    cal(L)_5 = - frac(v^2, 2 Lambda_nu) overline(nu)_L nu_L^c + "h.c.",
$
which gives $m_nu tilde 0.1 "eV"$ for $Lambda_nu tilde 10^14 "GeV"$.

Note that this operator can be UV-completed by considering a right handed neutrino $nu_R$,
$
    cal(L)_(nu_R) = - g_nu overline(ell)_L tilde(H) nu_R - frac(m_M, 2) overline(nu)_R^c nu_R + "h.c."
$
Given that $nu_R$ is a SM singlet, we can write down a mass term for it. So, the Majorana mass $m_M$ is totally independent of the EW sector, and its value is unrelated to it. Integrating out $nu_R$, one gets $cal(L)_5$ with
$
    Lambda_nu equiv Lambda_M = m_M dot frac(2, g_nu^2),
$
so $g_nu tilde 1 -> m_M tilde 10^14 "GeV"$.

=== Three Generations

For 3 generations of neutrinos, instead of having a scalar coupling, we now have a matrix that possibly mix the generations. The dimension-5 operator is now:
$
    cal(L)_5 = - frac(1, Lambda_M) C_(i j) (overline(ell)_(L i) tilde(H)) (ell_(L j)^c tilde(H)) + "h.c."
$
Note that we had
$
    cal(L) supset - (Y_e)_i^j overline(ell)_L^i H e_(R j)
$
in the Yukawa sector, and we did
$
    Y_e -> U_L Y_e^"Diag" U_R^dagger
$
and absorbed the unitary matrices in
$
    e_R -> U_R e_R, quad ell_L -> U_L ell_L.
$
Therefore, the same unitary transformation should be applied to the dimension-5 operator simultaneously (cause the all fields should be redefined in the same way), so we have:
$
    cal(L)_5 -> - frac(1, Lambda_M) (U_L^dagger C U_L^*)_(i j) (overline(ell)_(L i) tilde(H)) (ell_(L j)^c tilde(H)) + "h.c.",
$
so the neutrino masses are in general *non-diagonal*,
$
    cal(L)_5 = - (M_nu)_(i j) overline(nu)_(L i)^c nu_(L j) + "h.c."
$
Note that $C$ is complex, but symmetric. This is due to the operator in $cal(L)_5$ being symmetric in the generation index $i, j$. 
#remark([
    To be more precise, for any two left-handed fields we have
$
    overline(psi)_i chi_j^c = overline(chi)_j psi_i^c.
$
Proof: (here $cal(C)$ denotes the charge conjugation matrix, to distinguish it from the coefficient matrix $C_(i j)$):
$
    overline(psi)_i chi_j^c
    = overline(psi)_i cal(C) overline(chi)_j^T
    attach(=, t: "(1)") (overline(psi)_i cal(C) overline(chi)_j^T)^T
    attach(=, t: "(2)") -overline(chi)_j cal(C)^T overline(psi)_i^T
    attach(=, t: "(3)") overline(chi)_j cal(C) overline(psi)_i^T
    = overline(chi)_j psi_i^c,
$
where
+ the transpose of a number is the number itself;
+ exchanging two fermion fields (Grassmann numbers) gives a minus sign;
+ $cal(C)^T = -cal(C)$.
If we plug in this relation to the dimension-5 operator, we have that the operator coupling to $C_(i j)$ is symmetric in $i, j$, so $C_(i j) = C_(j i)$.
])

This implies that
$
    M_nu^T = (U_L^dagger C U_L^*)^T = U_L^dagger C^T U_L^* = U_L^dagger C U_L^* = M_nu
$
is symmetric as well. It is diagonalized by a single unitary matrix,
$
    M_nu = U_nu^T M_nu^"diag" U_nu, quad U_nu^dagger U_nu = bb(1),
$
and
$
    M_nu^"diag" = mat(m_1, 0, 0; 0, m_2, 0; 0, 0, m_3)
$
are the masses of the physical neutrinos. We can choose the mass eigenstates basis for the neutrinos, defined as:
$
    nu_(L i)^"mass" = U_(nu i j) nu_(L j)^"flavor"
$
The Dirac-conjugate and charge-conjugate fields then transform as
$
    overline(nu)_(L i)^"mass" &= (U_nu)_(i j)^* overline(nu)_(L j)^"flavor"
        = overline(nu)_(L j)^"flavor" (U_nu^dagger)_(j i), \
    nu_(L i)^(c, "mass") &= (U_nu)_(i j)^* nu_(L j)^(c, "flavor"), \
    overline(nu)_(L i)^(c, "mass") &= (U_nu)_(i j) overline(nu)_(L j)^(c, "flavor")
        = overline(nu)_(L j)^(c, "flavor") (U_nu^T)_(j i),
$
i.e. each bar and each charge conjugation introduces one complex conjugation of the coefficients.


=== The PMNS Matrix

We can work in the mass eigenbasis for the neutrinos, due to the unitarity of $U_nu$,
$
    nu_L^"flavor" = U_nu^dagger nu_L^"mass"\
    overline(nu)_L^"flavor" = overline(nu)_L^"mass" U_nu, \
$
if we plug this into the chaged current interaction term.
It will gives an off-diagonal coupling in the weak current, just as in quarks, working the mass eigenstate basis will bring the CKM matrix into the weak interation. 
$
    cal(L)^"cc" &supset overline(nu)_L^i cancel(W)^+ e_L^i \
    &= overline(nu)_(e L) cancel(W)^+ e_L + overline(nu)_(mu L) cancel(W)^+ mu_L + overline(nu)_(tau L) cancel(W)^+ tau_L \
    &-> "change into mass eigenbasis" quad overline(nu)_L^i U_(i j) cancel(W)^+ e_L^j \
    &= U_(1 e) (overline(nu)_1)_L cancel(W)^+ e_L + U_(2 e) (overline(nu)_2)_L cancel(W)^+ e_L + U_(3 e) (overline(nu)_3)_L cancel(W)^+ e_L \
    &+ U_(1 mu) (overline(nu)_1)_L cancel(W)^+ mu_L + dots
$
The matrix $U$ is the CKM-equivalent for the neutrino sector, called PMNS (Pontecorvo–Maki–Nakagawa–Sakata).

In the neutrino sector, one usually works in the gauge eigenstates $nu_e$, $nu_mu$, $nu_tau$, and considers the effect of an off-diagonal PMNS in the mass matrix, as a mixing.

== Neutrino Oscillations

// === Time Evolution

This implies that emission of $nu_e$ at $t = 0$, as it can be measured by observing an associated $e^-$, gives a neutrino in the gauge eigenstate $nu_e$, which is a linear combination of the mass eigenstates $nu_1$, $nu_2$, $nu_3$:
$
    |nu_e (0) chevron.r = U_(e 1)^* |nu_1 chevron.r + U_(e 2)^* |nu_2 chevron.r + U_(e 3)^* |nu_3 chevron.r,
$
so at time $t$,
$
    |nu_e (t) chevron.r = U_(e 1)^* |nu_1 chevron.r e^(- i E_1 t) + U_(e 2)^* |nu_2 chevron.r e^(- i E_2 t) + U_(e 3)^* |nu_3 chevron.r e^(- i E_3 t)
$
with
$
    E_i = sqrt(arrow(p)^2 + m_i^2).
$
Take $p >> m$, so
$
    E approx p + frac(m_i^2, 2 p) approx p + frac(m_i^2, 2 E).
$
Replacing time by distance, $t approx L$,
$
    |nu_e (L) chevron.r approx e^(- i E_1 L) (U_(e 1)^* |nu_1 chevron.r
    + U_(e 2)^* e^(- i frac(m_2^2 - m_1^2, 2 E) L) |nu_2 chevron.r
    + U_(e 3)^* e^(- i frac(m_3^2 - m_1^2, 2 E) L) |nu_3 chevron.r).
$

=== Two-Flavor Case

Assume only two flavors. Then
$
    cal(A) (nu_e -> nu_e) &= chevron.l nu_e (L)|nu_e (0) chevron.r \
    &= e^(i E_1 L) (|U_(e 1)|^2 + |U_(e 2)|^2 e^(i frac(m_2^2 - m_1^2, 2 E) L))
$
$
    -> P(nu_e -> nu_e) = |U_(e 1)|^4 + |U_(e 2)|^4 + 2 |U_(e 1)|^2 |U_(e 2)|^2 cos(frac(m_2^2 - m_1^2, 2 E) L).
$
If $U$ is unitary, then
$
    |U_(e 1)|^2 + |U_(e 2)|^2 = 1
    -> |U_(e 1)|^4 + |U_(e 2)|^4 = (|U_(e 1)|^2 + |U_(e 2)|^2)^2 - 2 |U_(e 1)|^2 |U_(e 2)|^2,
$
so, with $Delta_(21)^2 equiv m_2^2 - m_1^2$,
$
    P(nu_e -> nu_e) &= 1 - 2 |U_(e 1)|^2 |U_(e 2)|^2 (1 - cos frac(Delta_(21)^2, 2 E) L) \
    &= 1 - 4 |U_(e 1)|^2 |U_(e 2)|^2 sin^2 frac(Delta_(21)^2, 4 E) L.
$
Note that $|U_(e 2)|^2 = 1 - |U_(e 1)|^2$, so with $x = |U_(e 1)|^2$, $0 lt.eq x (1 - x) lt.eq frac(1, 4)$, and $P$ is explicitly $0 lt.eq P lt.eq 1$ due to unitarity of $U$. Then,
$
    P(nu_e -> nu_mu) = 4 |U_(e 1)|^2 |U_(e 2)|^2 sin^2 frac(Delta_(21)^2, 4 E) L.
$

// === Measuring the PMNS Matrix

=== Experimental Results

By producing a fixed type of neutrinos and measuring the decay products at different distances, one can get a measurement of the different PMNS entries, as well as $Delta m$'s. Currently,
$
    U_"PMNS" tilde mat(0.8, 0.55, 0.15; 0.3, 0.5, 0.7; 0.4, 0.6, 0.6),
$
very different from the CKM!

// === Absolute Mass Scale

- Oscillation experiments can only determine neutrino mass differences, they are not sensitive to the overall mass of the neutrinos.

- However, the observed $Delta m^2$ give a lower bound on $sum_i m_(nu_i)$, at around $gt.tilde 0.06 "eV"$ or $gt.tilde 0.1 "eV"$.

- Direct measurements from beta decay give $lt.tilde 0.5 "eV"$, but the experiment is still ongoing.

- Cosmological data can be interpreted as an upper bound on $sum m_nu$, and gives
  $
      sum m_nu lt.tilde 0.05 "eV".
  $

So $Delta m^2$ & cosmological interpretations are in slight tension. More data from both sides is expected soon.