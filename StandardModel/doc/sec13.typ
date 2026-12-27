#import "../env/lib.typ": *

= Light Meson Decays

// - Fermi theory: Cheng–Li 12; Schwartz 29.4.
// - Meson decays: Cheng–Li; Donoghue, Golowich, Holstein.

Light mesons decay via weak interactions. Their study will allow us to better understand how EW interactions are constrained by these low energy processes, in particular the flavor structure as dictated by the CKM.

== Fermi Theory

We can finally turn towards the Fermi theory. The goal is to find the leading operators in an EFT of fermion theories that modify QED and encode the dynamics of the $W$ & $Z$ bosons (the EFT given by intergating out the W and Z Bosons). The theory will hold for $E << m_W, m_Z$. The relevant Lagrangian of the high energy theory is:
$
  cal(L)_"SM" = m_W^2 |W|^2 + frac(1, 2) m_Z^2 Z^2
  + frac(g, 2 sqrt(2)) W_mu^+ J^(- mu) + frac(g, 2 sqrt(2)) W_mu^- J^(+ mu)
  + frac(g, c_W) Z_mu J^(0 mu) + dots
$
We neglected the boson kinetic terms, since we will use the EoM method and the kinetic terms will not give the leading order of the EoM calculation.
We neglected $W \/ Z$ self-interactions, since they will give operators with higher powers of $1 \/ M$. We now use the EOM method to get the low energy EFT.
The EOMs are:
$
  m_W^2 W_mu^+ + frac(g, 2 sqrt(2)) J_mu^+ = 0
  quad & -> quad
         W_mu^+ = - frac(g, 2 sqrt(2) m_W^2) J_mu^+, \
  m_Z^2 Z_mu + frac(g, c_W) J_mu^0 = 0
  quad & -> quad
         Z_mu = - frac(g, c_W m_Z^2) J_mu^0,
$
which leads to
$
  cal(L)^"F.T." & = frac(g^2, 8 m_W^2) J^+ dot J^- - 2 frac(g^2, 8 m_W^2) J^+ dot J^-
                  + frac(g^2, 2 c_W^2 m_Z^2) J_0 dot J_0 - frac(g^2, c_W^2 m_Z^2) J_0 dot J_0 \
                & = - frac(g^2, 8 m_W^2) J^+ dot J^- - frac(g^2, 2 m_W^2) J_0 dot J_0
                  quad (c_W^2 m_Z^2 = m_W^2).
$

Defining
$
  frac(G_F, sqrt(2)) equiv frac(g^2, 8 m_W^2) = frac(1, 2 v^2),
$
we obtain the EFT
$
  cal(L)^"F.T."
  = sum_i underbrace(overline(psi)_i i cancel(D) psi_i, "QED:" partial_mu - i q_f e A_mu)
  - underbrace(frac(G_F, sqrt(2)) J_mu^+ J^(- mu), "charged current")
  - underbrace(frac(4 G_F, sqrt(2)) J_mu^0 J^(0 mu), "weak current"),
$
with the currents being those already introduced,
$
  J^(- mu) = (J^(+ mu))^* = sum_"fam." (overline(nu) gamma^mu (1 - gamma^5) e + overline(u) gamma^mu (1 - gamma^5) d),
$
$
  J^(0 mu) = sum_i overline(psi)_i gamma^mu (g_V^i - g_A^i gamma^5) psi_i,
$
with
$
  g_V^i = frac(1, 4) [2 T_i^3 - 4 s_W^2 Q_i],
  quad
  g_A^i = frac(1, 4) [2 T_i^3].
$
We will study the low energy phenomenon of these interactions.

#remark([
    Remember that the charged current are only coupling of the left handed Weyl fermions. The neutral current contains both left handed and right handed.
])

=== Muon Decay and $G_F$

Though being irrelevant in the RG sense, these current coupling terms have important effects since they break many symmetries of QED. In particular, they allow for the decay of particles, like the muon and neutron. For instance, the muon decay is given by
$
  Gamma (mu^- -> e^- nu_mu overline(nu)_e) = frac(G_F^2, 192 pi^3) m_mu^5,
$
which leads to an approximate determination of $G_F$,
$
  G_F = 1.1664 dot 10^(-5) "GeV"^(-2),
$
or,
$
  G_F = frac(1, sqrt(2) v^2) quad -> quad v approx 246 "GeV".
$

== Meson Decays

=== Charged Currents with CKM

Light meson decays are mediated by weak interactions. Taking into account the CKM dependence, the charged current interactions are given by
$
  cal(L)^"c.c." = frac(g, 2 sqrt(2)) W_mu^+ J^(- mu) + "h.c.",
$
$
  J^(- mu) & = (V_"CKM")_i^j overline(u)^i gamma^mu (1 - gamma^5) d_j
             + overline(nu)_e gamma^mu (1 - gamma^5) e + overline(nu)_mu gamma^mu (1 - gamma^5) mu \
           & equiv J_"had"^(- mu) + J_"lep"^(- mu).
$

#remark([
    Here we explicitly see the CKM matrix in the current, this shows that our left handed fields are in the mass eigenstates basis instead of the gauge eigenstates basis.
])

We also saw that, to a good approx,
$
  V_"CKM" = mat(cos theta_c, sin theta_c, 0; - sin theta_c, cos theta_c, 0; 0, 0, 1).
$
So the charged hadronic current for 3 flavor is:
$
  J_"had"^(- mu) = cos theta_c overline(u) gamma^mu (1 - gamma^5) d + sin theta_c overline(u) gamma^mu (1 - gamma^5) s.
$
At low energies, the current enters in the Fermi theory as
$
  cal(L)^F = - frac(G_F, sqrt(2)) J_mu^+ J^(- mu) - frac(4 G_F, sqrt(2)) J_mu^0 J^(0 mu).
$

=== Factorization of $pi^+ -> ell^+ nu_ell$

Since QCD interactions are non-perturbative, writing the full Lagrangian as
$
  cal(L) = cal(L)^"QCD" + cal(L)^"Fermi" + cal(L)^"QED"
$
is not very useful. But we will see that in some cases one can factorize the correlator in a perturbative times a non-perturbative part.

Take the example of
$
  pi^+ -> ell^+ nu_ell.
$
This is necessarily mediated by the weak force. Under QCD, $pi^+$ would be stable.
We want to compute the width, i.e. the matrix element
$
  chevron.l ell^+ nu_ell|S|pi^+ chevron.r.
$
We can extract it from the correlator
$
  chevron.l 0|T{overline(psi)_e (x_e) psi_nu (x_nu) cal(O)_pi^dagger (x_pi)}|0 chevron.r,
$
where $cal(O)_pi$ is a local operator interpolating pion states. The path integral is
$
  & integral cal(D) q cal(D) overline(q) cal(D) G cal(D) ("lept.") thin overline(psi)_e psi_nu cal(O)_pi^dagger e^(i (S_"QCD" + S_"lep" + S_"Fermi")) \
  &= integral cal(D) ("lep") thin overline(psi)_e psi_nu e^(i S_"lep")
  integral cal(D) q cal(D) overline(q) cal(D) G thin cal(O)_pi^dagger e^(i S_"QCD" + i S_"Fermi").
$
We can do, at least formally, the QCD part & then the leptonic part. The Fermi term mixes both, but we are interested in the perturbative expansion,
$
  e^(i S_"Fermi") & = 1 + i S_"Fermi" + dots \
                  & = 1 + i integral d^4 x (- frac(G_F, sqrt(2)) J_mu^+ J^(- mu)) + dots
$
The first term "1" gives zero in the PI. This is due to the QCD part we are calculating the one point function of the pion, which is zero (we can generate a pion from vaccum). So we need to take the second term. Writing
$
  J_mu^+ J^(- mu) = J_"had"^+ dot J_"lep"^- + J_"lep"^+ dot J_"had"^- + J_"lep"^+ dot J_"lep"^- + J_"had"^+ dot J_"had"^-,
$
we see that only the first term is relevant for the decay. Remember that the pions as pesudo Goldstone bosons are interporlated by the axial current, so we can find the term that have non-trivial correlation with the pion field. The relevant correlator is:
$
  & chevron.l 0|T{overline(psi)_e (x_e) psi_nu (x_nu) cal(O)_pi^dagger (x_pi)}|0 chevron.r \
  & approx - frac(i G_F, sqrt(2)) integral d^4 x thin chevron.l 0|T{overline(psi)_e (x_e) psi_nu (x_nu) J_("lep", mu)^- (x)}|0 chevron.r
    times chevron.l 0|T{J_"had"^(+ mu) (x) cal(O)_pi^dagger (x_pi)}|0 chevron.r.
$
The hadronic term is evaluated with $S_"QCD"$, while the others with $S_"QED"$, $S_"lept."$. The S-matrix element is then
$
  chevron.l ell^+ nu|S|pi^+ chevron.r & equiv i cal(A) (pi^+ -> ell^+ nu_ell) (2 pi)^4 delta^4 (p_"in" - p_"out") \
                                      & = - frac(i G_F, sqrt(2)) integral d^4 x thin (chevron.l ell^+ nu|J_"lep"^- (x)|0 chevron.r)_"free"
                                        times (chevron.l 0|J_"had"^(+ mu) (x)|pi^+ chevron.r)_"QCD".
$
Using $cal(O)(x) = e^(i P dot x) cal(O)(0) e^(- i P dot x)$, one can write the integral over $x$ as
$
  integral d^4 x thin e^(i (p_"out" - p_"in") dot x) = (2 pi)^4 delta^4 (p_"out" - p_"in").
$
Therefore the amplitude is the product of two "form factors",
$
  cal(A) (pi^+ -> ell^+ nu_ell) = - frac(G_F, sqrt(2)) L^mu H_mu,
$
with
$
  L^mu & = chevron.l ell^+ nu_ell|J_"lep"^(- mu) (0)|0 chevron.r_"free", \
  H^mu & = chevron.l 0|J_"had"^(+ mu) (0)|pi^+ chevron.r_"QCD".
$
This factorized structure is general for semileptonic decays of mesons due to weak interactions.

=== Leptonic and Hadronic Tensors

The leptonic tensor is just a correlator of free theory, which we can explicit calculate:
$
  L^mu = overline(u) (p_nu) gamma^mu (1 - gamma^5) v(p_e).
$
For the hadronic tensor, we use symmetries. Since the pion state has no strangeness $s$, we have
$
  H^mu & = chevron.l 0|J_"had"^(+ mu) (0)|pi^+ chevron.r \
       & = cos theta_c chevron.l 0|overline(d) gamma^mu (1 - gamma^5) u|pi^+ chevron.r
         + sin theta_c underbrace(chevron.l 0|overline(s) gamma^mu (1 - gamma^5) u|pi^+ chevron.r, 0) \
       & equiv cos theta_c tilde(H)^mu.
$
// This could be guessed from a Feymann diagram: the $u overline(d)$ pair of the $pi^+$, dressed by gluons, annihilates at the four-fermion vertex into $ell^+ nu_ell$, giving
// $
//   - frac(G_F, sqrt(2)) cos theta_c L^mu tilde(H)_mu,
//   quad
//   "with" quad tilde(H)^mu = chevron.l 0|overline(d) gamma^mu (1 - gamma^5) u|pi^+ chevron.r.
// $
// 

The Full amplitude is:
$
  - frac(G_F, sqrt(2)) cos theta_c L^mu tilde(H)_mu,
  quad
  "with" quad tilde(H)^mu = chevron.l 0|overline(d) gamma^mu (1 - gamma^5) u|pi^+ chevron.r.
$
Lorentz symmetry implies that
$
  tilde(H)^mu (p) = c(p^2) p^mu,
$
but at $p^2 = m_pi^2$, $c(p^2)$ is just a constant, so
$
  tilde(H)^mu (p) = - i f_pi p^mu.
$
This is indeed the pion decay constant. One can explicit see this result through calculating the strong coupled matrix elememt, and use symmetry arguments:
$
  tilde(H)^mu = chevron.l 0|overline(d) gamma^mu u|pi^+ chevron.r - chevron.l 0|overline(d) gamma^mu gamma^5 u|pi^+ chevron.r.
$
So there is the vector & axial part. Given that $|pi^+ chevron.r$ is pseudoscalar, and that $tilde(H)^mu$ must be a vector, the only nonvanishing part is
$
  tilde(H)^mu = - chevron.l 0|overline(d) gamma^mu gamma^5 u|pi^+ chevron.r = - i f_pi p^mu.
$

#remark([
    Why the Goldstone boson is a Pesudo Scalar (Parity odd Scalar). One argument is that it is interporlated by the axial current, which is a Pesudo vector.  
])
// #YL([why pesudo scalar, I don't think we discuss is clearly before])

=== The Decay Width and Phenomenology result

In summary, the amplitude is
$
  cal(A) (pi^+ -> ell^+ nu_ell) = i frac(G_F, sqrt(2)) cos theta_c f_pi overline(u) (p_nu) gamma^mu (1 - gamma^5) v(p_e) p_mu.
$

- $G_F$ is obtained from $mu$ decay in the Fermi theory.

- $cos theta_c$ is a fundamental parameter we want to determine.

- $f_pi$ is a "phenomenological" parameter, calculable in principle within QCD. Using lattice to do the path integral, one gets
  $
    f_pi = 130.2 "MeV" quad (plus.minus 1.7 "MeV").
  $
  We can also determine $f_pi$ from another measurement.

Using momentum conservation & Dirac equation, the amplitude can be written as
$
  cal(A) (pi^+ -> ell^+ nu_ell) = - i frac(G_F, sqrt(2)) cos theta_c f_pi m_ell overline(u) (p_nu) (1 + gamma^5) v(p_e),
$
so the amplitude is proportional to the lepton mass $m_ell$ (this is given from certain properties of the $u,v$ matrix, following from the Dirac equation). The final result of the decay rate is:
$
  Gamma (pi^+ -> ell^+ nu_ell)
  = underbrace(frac(m_pi, 8 pi), "estimate")
  underbrace((1 - frac(m_ell^2, m_pi^2))^2, "phase space")
  underbrace((G_F^2 f_pi^2 cos^2 theta_c m_pi^2), "dimensionless coupling")
  underbrace(frac(m_ell^2, m_pi^2), "suppression factor").
$

The reason why we have the dacy rate proportional to the lepton mass is physical. I comes from a need of a "chirality flip". 
To be more precise, if the lepton is massless, then just as the neutrino, then, due to the fact that for Weyl fermion chirality coincides with helicity (for antiparticle should flip). Both out going particles are 1. left handed neutrino ($h = 1 slash 2$), 2. left handed anti Weyl fermion ($h = - 1 slash 2$). So we have:
// #image("/assets/image-1.png", width: 80%)
#align(center, image("/assets/image-1.png", width: 70%))

If so, we get inconsistencies. In the rest frame of meson, the angular momentum should be 0. However, the meson is a scalar field by being a pesudo Goldstone boson, so it can't have angular momentum. But the two out going particles, due to helicity properties should have non-zero angular momentum. So the massless lepton channel can't happen. This is why the decay rate is proportional to the lepton mass. 

// The suppression factor comes from the need of a "chirality flip". Since the leptons couple to a vector current but the pion is a scalar, the $pi^+$ at rest has $J_z = S = 0$, while the back-to-back $ell^+$ and $nu_(ell, L)$ with the chiralities selected by the $V - A$ current have $J_z = +1 != 0$. The decay requires a "chirality flip", since the wrong chirality component of a helicity eigenstate is suppressed by the mass.


Finally we discuss some phenomenology results.

- From these, one gets
$
  frac(Gamma (pi^+ -> e^+ nu_e), Gamma (pi^+ -> mu^+ nu_mu))
  = (frac(m_e, m_mu))^2 frac((1 - m_e^2 \/ m_pi^2)^2, (1 - m_mu^2 \/ m_pi^2)^2)
  approx 1.28 dot 10^(-4).
$
Experiment:
$
  "BR"(mu^+ nu_mu) = 99.9877 %,
  quad
  "BR"(e^+ nu_e) = 1.230 dot 10^(-4).
$
BR stands for branching ratio, which is the ratio of the decay width of a specific channel to the total decay width.

- Using the lattice QCD value of $f_pi$, one can extract $cos theta_c$.

- The $cos theta_c$ can also be accessed via
  $
    K^+ -> ell^+ nu_ell,
  $
  which is a very similar decay, but with $f_pi -> f_K$ & $cos theta_c -> sin theta_c$. Assuming $f_pi = f_K$, and one can get $theta_c$ from the $pi^+$ and $K^+$ leptonic decays. To do this we can extract $frac(sin theta_c, cos theta_c)$ from $frac(Gamma (K^+ -> e nu), Gamma (pi^+ -> e nu))$ and the $f$s exactly cancels. 



== The Semileptonic Decay $pi^+ -> pi^0 e^+ nu_e$

=== Form Factors

The last decay to be discussed is the semileptonic 3-body process
$
  pi^+ -> pi^0 e^+ nu_e
$
that gives an alternative determination of $cos theta_c$. We can write the amplitude as
$
  cal(A) (pi^+ -> pi^0 e^+ nu_e) = - frac(G_F, sqrt(2)) cos theta_c L^mu H_mu,
$<eq-threepiamp>
using the same type of manipulations as for the $pi^+$ leptonic decay. The momenta are $p$ for the $pi^+$, $q$ for the $pi^0$, $k$ for the $e^+$ and $k'$ for the $nu$. The leptonic matrix element is the same as before,
$
  L^mu = overline(u) (k') gamma^mu (1 - gamma^5) v(k),
$
while the hadronic matrix element is
$
  H^mu = chevron.l pi^0 (q)|(overline(d) gamma^mu (1 - gamma^5) u)(x = 0)|pi^+ (p) chevron.r.
$
Graphically, this comes from the $u overline(d)$ of the $pi^+$ emitting the $e nu$ pair, with either the $d overline(d)$ or the $u overline(u)$ forming the $pi^0$.

#align(center, image("/assets/image-2.png", width:70% ))

Now the form factor depends on both $q^mu$ and $p^mu$. Thus, we can in general write it as:
$
  H^mu = C(u^2) (p + q)^mu + D(u^2) u^mu,
$
where we have defined $u^mu equiv p^mu - q^mu$, the transfer momentum. So $H^mu$ is some linear combination of $p + q$ and $u$ (or $p$ and $q$). The coefficients $C$ & $D$ depend on a single invariant, chosen to be $u^2$ (notice that $(p+q)^2$ is related to $u^2$ and note that $p^2 = m_(pi^+)^2$ and $q^2 = m_(pi^0)^2$ are all constants).
$
    (p + q)^2 + (p - q)^2 = 2 p^2 + 2 q^2 = 2 m_(pi^+)^2 + 2 m_(pi^0)^2,
$

Next, we impose parity. Both $pi^+$, $pi^0$ are odd, while $H^mu$ is a vector (by proportional to momentum), so the axial current term should not contribute:
$
  H^mu &= chevron.l pi^0 (q)|overline(d) gamma^mu u|pi^+ (p) chevron.r\
  &= C(u^2) (p + q)^mu + D(u^2) u^mu.
$

// === Isospin Currents


Now notice that $overline(d) gamma^mu u$ is the current of an unbroken global symmetry, $"SU"(2)_I$. Therefore, we can use the properties of the symmetry to constaint the factor. 

Moreover, due to the fact that it is a current of the isospin generator instead of the full $"SU"(3)_V$ symmetry, this argument still holds even if we assume the  full $"SU"(3)_V$ symmetry is broken (due to the mass of the strange quark is too heavy) but the isospin preserves. 
// The argument applies to the isospin symmetry, and it is insensitive to the larger $"SU"(3)_V$ and the breaking due to the strange mass. 
So the prediction is more accurate than the $f_K = f_pi$ relation, which need the full $"SU"(3)_V$ symmetry.

Remember, the currents of the chiral $"SU"(3)_L times "SU"(3)_R$. We now restricted to the first three generators of the 8, $A = a = 1, 2, 3$, they are:
$
  J_(L, mu)^a & = frac(1, 2) overline(q) gamma^mu (1 - gamma^5) tau^a q, \
  J_(R, mu)^a & = frac(1, 2) overline(q) gamma^mu (1 + gamma^5) tau^a q,
$
where $q = (u, d, s)^T$ and $tau^a$ are the first three SU(3) generators, one may find that:
$
    tau^1 = frac(1, 2) mat(0, 1, 0; 1, 0, 0; 0, 0, 0),
    quad
    tau^2 = frac(1, 2) mat(0, - i, 0; i, 0, 0; 0, 0, 0),
    quad
    tau^3 = frac(1, 2) mat(1, 0, 0; 0, - 1, 0; 0, 0, 0),
$
One may find that they generate the $"SU"(2)_I$ subgroup of $"SU"(3)_V$ and do nothing to the strange quark. 
So $J_(V, mu)^a = overline(q) gamma^mu tau^a q$ is the vector associated with the vector $"SU"(2)_I$ subgroup. Therefore we can write the current that appears in the $H^mu$ as:
$
  overline(d) gamma^mu u = J_V^(mu, 1) - i J_V^(mu, 2) = overline(q) gamma^mu tau^- q,
  quad
  tau^- = mat(0, 0; 1, 0),
$
(here the we negelect the strange quark, and have $q = (u, d)^T$)
so the vector current that appears in the matrix element is a linear combination of the isospin currents.

=== Ward Identity

Due to the $H^mu$ is an element of a conserved current, we will be able to use a Ward identity to simplify our form factor $H^mu$. 
// You've probably seen the derivation in QFT III, but let's review it.

Consider a local *redefinition* of field:
$
  arrow(Phi) -> Omega_Phi (x) arrow(Phi) = e^(i alpha_A (x) T^A) arrow(Phi) (x),
$
and consider $alpha_A (x)$ s.t. $alpha_A (x) -> 0$ for $x -> infinity$. This does not change the boundary conditions. If this redefinition of field *coincides with a symmetry transformation*, then the action is invariant. If it is a local transformation, then the action changes by a term proportional to $partial_mu alpha_A (x)$, which is the definition of the current. So we have:
$
  S[arrow(Phi) + i alpha_A T^A arrow(Phi)] = S[arrow(Phi)] + integral d^4 x thin alpha_A (x) partial^mu J_mu^A (x)
$
#remark([
  This is the step that we use the symmetry property!! If the field redefinition is not a symmetry transformation localized, then that action will transform differently. It will in principle have a term like:
  $
    integral d^4 x Delta(x) alpha(x)
  $
])
We know that field redefinitions do not change the path integral, so we have (assuming the Jacobian is 1):
$
  & integral cal(D) arrow(Phi) thin cal(O)^(a_1) (x_1) dots cal(O)^(a_n) (x_n) e^(i S[arrow(Phi)]) \
  & = integral cal(D) arrow(Phi) thin [cal(O)^(a_1) (x_1) + i alpha_A (x_1) (T^A)_(b_1)^(a_1) cal(O)^(b_1) (x_1)] dots [n]
    times e^(i S[arrow(Phi)]) (1 + i integral d^4 x thin alpha_A (x) partial^mu J_mu^A (x)),
$
where the transformation of each $cal(O)$ depends on their representation (given by how they are combined together from the local dynamical field $Phi(x)$). Consider the limit where $alpha_A (x) = delta_(A overline(A)) delta(x - overline(x))$. We obtain the Ward identity, written in an equivalent canonical formalism:
$
  & chevron.l 0|T{partial_mu J_(overline(A))^mu (overline(x)) cal(O)^(a_1) (x_1) dots cal(O)^(a_n) (x_n)}|0 chevron.r \
  & = - sum_(i = 1)^n delta^4 (x_i - overline(x)) (T^(overline(A)))_(a_i b_i)
    chevron.l 0|T{cal(O)^(a_1) (x_1) dots cal(O)^(b_i) (x_i) dots cal(O)^(a_n) (x_n)}|0 chevron.r.
$

We want to compute the matrix element of $partial_mu J_A^mu$ between two single-particle states. This is proportional to something like (we imagine some operator creating the in and out states, which we denote as $cal(O)^"in/out"$):
$
  chevron.l 0|T{partial^mu J_mu (overline(x)) cal(O)^"out" (x_"out") (cal(O)^"in" (x_"in"))^dagger}|0 chevron.r
$
in the limit $x_"in" -> - infinity$ and $x_"out" -> infinity$. This is proportional to a sum of $delta(x_"in" - overline(x))$ and $delta(x_"out" - overline(x))$ terms, which is zero for $x_"in/out" -> minus.plus infinity$ while keeping $overline(x)$ constant. Therefore, we conclude that
$
  chevron.l "1-part, out"|partial_mu J_A^mu (x)|"1-part, in" chevron.r = 0.
$
This is the same conclusion as if we naively applied the classical $partial_mu J^mu = 0$ relation.

// === Applying the Ward Identity

Going back to the matrix element, we notice that:
$
  chevron.l pi^0 (q)|(overline(d) gamma^mu (1 - gamma^5) u)(overline(x))|pi^+ (p) chevron.r
  = e^(i (q - p) dot overline(x)) chevron.l pi^0 (q)|(overline(d) gamma^mu (1 - gamma^5) u)(x = 0)|pi^+ (p) chevron.r,
$
where $q - p = - u$. So taking $frac(partial, partial overline(x)^mu)$, the LHS is $0$ given the Ward identity, while the RHS is $u_mu H^mu$
$
  u_mu H^mu = 0.
$
Therefore,
$
  0 = C(u^2) underbrace(u_mu (p + q)^mu, = p^2 - q^2 = m_(pi^+)^2 - m_(pi^0)^2 approx 0) + D(u^2) u^2.
$
Since we are deriving the sum rules imposing isospin, it would be meaningless to consider $m_(pi^0)^2 != m_(pi^+)^2$. We therefore get $D = 0$,
$
  H^mu = C(u^2) (p + q)^mu.
$
We now find that the Ward identity fixed out the form of $H^mu$. 

=== Fixing $C(0)$ by Symmetry

We want the value of $C$ at small $u^2$. Since
$
  m_(pi^+) = 139.57 "MeV", quad m_(pi^0) = 134.98 "MeV",
  quad
  delta m_pi = m_(pi^+) - m_(pi^0) tilde 5 "MeV" << Lambda_"QCD",
$
we have that, kinematically, for $pi^+ -> pi^0 + (e nu "with momentum" u^mu)$,
$
  m_(pi^+) > m_(pi^0) + sqrt(u^2)
  quad "and" quad
  sqrt(u^2) < delta m_pi << Lambda_"QCD".
$
So the decay only happens for small $u^2 tilde 0$.
#align(center, image("/assets/image-3.png", width: 70%))

We can compute $C(0)$ from the following. Take $J_A^mu (x)$ to be a current operator of generator $A$ (don't be confused with the axial current). Its associated charge
$
  Q^A = integral d^3 x thin J_A^0 (arrow(x), 0)
$
acts on single particle states as
$
  Q^A |psi^a (arrow(p)) chevron.r = (T^A)_(b a) |psi^b (arrow(p)) chevron.r.
$
Moreover, we have that
$
  chevron.l psi_b (q')|Q^A|psi^a (p) chevron.r = (2 pi)^3 2 E_(arrow(p)) delta^3 (arrow(p) - arrow(q)') (T^A)_(b a)
$
Suppose you want to compute
$
  chevron.l psi_b (q)|J_A^mu (x)|psi^a (p) chevron.r
  &= e^(- i u dot x) chevron.l psi_b (q)|J_A^mu (0)|psi^a (p) chevron.r \
  &equiv e^(- i u dot x) (H_A^mu)_b^a
$
We can compute the $integral d^3 x$ of the $mu = 0$ component in the RHS,
$
  (H_A^0 (p, q))_b^a integral d^3 x thin e^(i arrow(u) dot arrow(x)) = (2 pi)^3 delta^3 (arrow(u)) (H_A^0 (p, q))_b^a,
$
while from the matrix element of $Q$ on the LHS one gets
$
  (2 pi)^3 delta^3 (arrow(u)) 2 E_(arrow(p)) (T^A)_(b a).
$
So we get the relation
$
  (H_A^0 (p, q)|_(p = q))_(b a) = 2 E_(arrow(p)) (T^A)_(b a)
$
in the zero-momentum limit. So the matrix element is fully determined by symmetry.

By applying the general relation to the case of $pi^+ -> pi^0 e^+ nu_e$, we should plug in the generator of isospin that act on the pion state. Pions are combination of quarks so they should form some representation of the isospin group. First our current is: 
$
    overline(d) gamma^mu u = J_V^(mu, 1) - i J_V^(mu, 2) = overline(q) gamma^mu tau^- q,
  quad
  tau^- = mat(0, 0; 1, 0),
$
Then we consider how the corresponding charge act on the pion states. The charge $Q^- = integral dif^3 x thin overline(d) gamma^0 u$ acts on each
constituent as $u -> d$ and $overline(d) -> -overline(u)$ (antiquarks
transform in the conjugate representation):
$
  Q^- |u⟩ = |d⟩, quad  Q^-|d⟩ = 0, quad
  Q^- |overline(d)⟩ = -|overline(u)⟩, quad  Q^- |overline(u)⟩ = 0.
$
One can verify this relation, for example the first one we have $tau^-_(1 0) = 1$ and the third one we have $- tau^(- T)_(0 1) = -1$. (take $0 = u, i = d$)

So on $|pi^+⟩ = |u overline(d)⟩$
it gives
$
  Q^- |pi^+⟩ = |d overline(d)⟩ - |u overline(u)⟩ = -sqrt(2) |pi^0⟩,
  quad "where"
  |pi^0⟩ = 1/sqrt(2) (|u overline(u)⟩ - |d overline(d)⟩).
$
By the general relation, $C(0)$ is the matrix element of this generator
between the pion states, hence
$
  C(0) = -sqrt(2).
$
Now we fixed the low energy form factor $C(0)$ by symmetry. At low energy we estimate $H^mu$ as:
$
  H^mu approx C(0) (p + q)^mu = - sqrt(2) (p + q)^mu,
$
We can plug the result back into the amplitude @eq-threepiamp.
So the $pi^+ -> pi^0 e^+ nu_e$ partial width is written exclusively in terms of the Cabibbo angle. So we can determine the Cabibbo angle again from the measurement. 
