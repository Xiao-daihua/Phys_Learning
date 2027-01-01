#import "../env/lib.typ": *

= QCD and Chiral Symmetry Breaking

// - Donoghue, Golowich and Holstein
// - Cheng and Li, Chapter 5 and Section 10.1
// - Srednicki, Chapter 83
// - A. Zee, _Group Theory in a Nutshell_, Part V

== Quantum Chromodynamics

The last missing part of the SM is Quantum ChromoDynamics (QCD). QCD
is a gauge theory with gauge group $"SU"(3)$, with the charges
referred to as "color". Quarks are color triplets, while leptons are
singlets. So under the SM group
$
  "SU"(3)_c times "SU"(2)_L times "U"(1)_Y
$
the matter content is
$
    q_L & in (bold(3), bold(2), frac(1, 6)),
          quad
          u_R in (bold(3), bold(1), frac(2, 3)),
          quad
          d_R in (bold(3), bold(1), -frac(1, 3)), \
  ell_L & in (bold(1), bold(2), -frac(1, 2)),
          quad
          e_R in (bold(1), bold(1), -1), \
      H & in (bold(1), bold(2), frac(1, 2)).
$

QCD is a vector-like gauge theory, with L and R quarks in the same
$bold(3)$ representation.


Since $"SU"(3)$ has 8 generators, QCD contains 8 real spin-1 force
carriers, the gluons. Using the fundamental representation
$
  T^a = frac(1, 2) lambda^a,
$
with $lambda^a$ being 8 $3 times 3$ matrices (Gell-Mann matrices),
defining
$
  G_mu equiv G_mu^a T^a
$
and the gluon field strength
$
  G_(mu nu) = partial_mu G_nu - partial_nu G_mu - i [G_mu, G_nu],
$
we have
$
  cal(L)_"QCD"^"gluons"
  = - frac(1, 2 g_s^2) tr[G_(mu nu) G^(mu nu)]
  + theta_"CP" tr[G_(mu nu) tilde(G)^(mu nu)],
$
with $tilde(G)_(mu nu) = epsilon_(mu nu rho sigma) G^(rho sigma)$.

- $g_s$ is a new parameter of the QCD Lagrangian, the "strong coupling
  constant".
- The second term breaks $C P$. It is in principle allowed, but
  experimentally $theta_"CP" < 10^(-10)$. So for the rest of the
  lectures we will ignore it. Since we do not understand why it is
  so small, this is a puzzle of the SM referred to as the "strong CP
  problem".


The quark–gluon interaction is the one dictated by gauging,
$
  (D_mu q)_i = partial_mu q_i - i g_s G_mu^a (T^a)_(i j) q_j,
$
with Feynman rule of quark gluon interaction:
$
  overline(q)_i q^j G_mu^a : quad i g_s gamma^mu (T^a)_(i j),
$
with $i$, $j$ color indices in the triplet and $a$ an adjoint index.

== Running of the Coupling

=== Running in QED

The QCD sector is _very_ different from the QED and EW sectors. The
reason is that QCD runs into strong coupling in the IR. Let's look at
QED first. The electromagnetic coupling $alpha_"em"$ is different at
different scales. At low energies, i.e. in atomic experiments, we have
$
  alpha_"em" (q^2 = 0) = frac(1, 137.036 dots).
$
At high energies,
$
  alpha_"em" (q^2 = m_Z^2) approx frac(1, 128).
$
So the electromagnetic interaction is stronger at high energies.
Remember that
$alpha = e^2/4 pi$
the coefficient of $F_(mu nu) F^(mu nu)$ runs with the scale,
$
  cal(L) supset - frac(1, 4 g^2 (mu)) F_(mu nu) F^(mu nu).
$

The dependence on $mu$ is calculable from vacuum polarization
diagrams, which lead to
$
  beta(g) equiv mu frac(d g, d mu) = - b_0 frac(g^3, 16 pi^2) + dots,
$
where $b_0$ depends on the matter content.
#remark([
  It is quite interesting why the vaccum polarization diagram alone
  lead to the renormalized coupling. But I won't discuss in detail
  here.
])

We can integrate the definition of beta function to get how the
renormalized coupling follows with the scale. We have
$
  mu frac(d (1 \/ g^2), d mu)
  = - 2 frac(beta, g^3) = frac(b_0, 8 pi^2)
  quad -> quad
  frac(d alpha^(-1), d log mu) = frac(b_0, 2 pi),
$
$
  => frac(1, alpha(mu))
  = frac(1, alpha(mu_0)) + frac(b_0, 2 pi) log frac(mu, mu_0).
$

- If $b_0 < 0$, the coupling grows at short distances, like in QED.

- If $b_0 > 0$, the coupling grows at large distances.

In QED,
$
  b_0 = - frac(4, 3),
  quad
  beta(e) = frac(e^3, 12 pi^2),
  quad
  frac(1, alpha(mu))
  = frac(1, alpha(m_e)) - frac(2, 3 pi) log frac(mu, m_e)
$
If we only consider one single kind of electron coupled to the photon.

=== Beta Function from Vaccum Polarization

The standard route to compute $b_0$ is through renormalization.
However, for $b_0$ at one loop there is a cute shortcut that makes the
result physically transparent (see Cheng–Li 10.1).
#remark([
  This is a calculational and pictorial shortcut, but it is not
  rigorous or general.
])

The idea is to treat the vacuum as a medium. A medium changes the
electric and magnetic fields as
$
  cal(L) supset frac(1, 2) (epsilon arrow(E)^2 - frac(arrow(B)^2, mu)),
$
with $epsilon$ the dielectric constant and $mu$ the magnetic
permeability. The lagrangian should be Lorentz invariant, only
allowing the following combination of $arrow(E)$ and $arrow(B)$:
$
  F_(mu nu) F^(mu nu) = - 2 (arrow(E)^2 - arrow(B)^2),
$
so
$
  epsilon mu = 1,
$
and the magnetic response determines the electric one:

- diamagnetic vacuum ($mu < 1$) $->$ charge screening ($epsilon > 1$),

- paramagnetic vacuum ($mu > 1$) $->$ charge antiscreening
  ($epsilon < 1$).

Pictorially, a screening medium ($epsilon > 1$) is made of virtual
dipoles oriented to reduce the source charge; after a boost, the
induced current is opposite to the source current ($mu < 1$). In an
antiscreening medium ($epsilon < 1$), the induced current adds to the
source current ($mu > 1$).

#figure(
  image("../assets/screen.png", width: 80%),
  caption: [The left dot have + charge.],
) <fig-screen>

// We define $g^2$ as the coupling at some scale $mu$. Then, at some
// scale $Lambda$ one needs to take into account the change to the
// dielectric constant, we think that the the coupling flows, however,
// the lagrangian should not change so we think that the dielectric
// constant shifted.
// $
//     cal(L) = - frac(1, 4 g^2 (mu)) F_(mu nu) F^(mu nu)
//     equiv - frac(epsilon, 4 g^2 (Lambda)) F_(mu nu) F^(mu nu),
// $
// so
// $
//     frac(g^2 (mu), g^2 (Lambda)) = frac(1, epsilon(mu)) = mu_m (mu).
// $

// Now we take a Wilsonian picture (remember this is a picture, in real
// calculation, we still follow the ordinary RG procedure). For example,
// at some cut off scale $Lambda$, we integrate out the modes with large
// energy to only consider physics around some scale $mu$.


Now we take a Wilsonian picture (remember this is a picture; in a real
calculation we still follow the ordinary RG procedure). We start from
the theory defined at some cutoff scale $Lambda$, with coupling
$g(Lambda)$. To describe physics around a lower scale $mu$, we
integrate out the modes with momenta between $mu$ and $Lambda$. These
virtual pairs are polarized by the external field, so after
integrating them out the vacuum behaves as a medium with dielectric
constant $epsilon(mu)$. The effective Lagrangian at the scale $mu$ is
then
$
  cal(L)_"eff" (mu)
  = - frac(epsilon(mu), 4 g^2 (Lambda)) F_(mu nu) F^(mu nu)
  equiv - frac(1, 4 g^2 (mu)) F_(mu nu) F^(mu nu),
$
where the last step defines the coupling at the scale $mu$. By
definition, we have:
// Both
// descriptions give the same low-energy physics, so
$
  frac(g^2 (mu), g^2 (Lambda)) = frac(1, epsilon(mu)) = mu_m (mu).
$
Screening ($epsilon > 1$) makes the coupling smaller at low energies,
as in QED; antiscreening ($epsilon < 1$) makes it larger, as in QCD.
We can then determine the running of the coupling from the response of
the magnetic field.

- *Gyromagnetic Couplings for Vector Fields*

First we determine the gyromagnetic coupling of a vector field (Dirac
fermion: $gamma_m^((F)) = 2$). We mean this by taking a unbroken U(1)
part as the U(1) gauge theory and other component as matter. We
calculate the gyromagnetic coupling of the matter field. Take
$"SU"(2)$ gauge theory, which had the "photon" $W^3$ and the "charged"
$W^plus.minus$. We assume that $W^3$ generates a magnetic field.

Before doing this let's remind ourselves of what is the gyromagnetic
coupling. For a matter interacting with a background magnetic field,
the interaction term is:
$
  H_"int" = - mu dot B, quad mu = gamma_m frac(q, 2 M) S,
$
where $q$ is the electric charge and $M$ is the mass of the matter. In
QFT, the interaction term is given by the amplitude of certain
coupling process with the magnetic field treated as background field
instead of particles. Here we consider the interaction between the
matter W boson and the background $W^3$ magnetic field. The coupling
between them comes from the cubic vertex:
$
  i V_(mu nu lambda)^(a b c)
  = i g epsilon^(a b c)
  (eta_(mu nu) (k_1 - k_2)_lambda
    + eta_(nu lambda) (k_2 - k_3)_mu
    + eta_(lambda mu) (k_3 - k_1)_nu),
$
with
$
  epsilon^(- + 3) = frac(1, 2) i (epsilon^(1 2 3) - epsilon^(2 1 3)) = i.
$

We now want to calculate a process where a W boson propergate in a
backgroun magenetic field given from $W^3$. Pick the momenta with the
all in convention (we can see that the second particle have negative
energy means that it is out going):
$
  k_1^mu approx (M, - frac(arrow(k), 2)),
  quad
  k_2^mu approx (- M, - frac(arrow(k), 2)),
  quad
  k_3^mu approx (0, arrow(k)).
$
where $k_1$ is the incoming W boson, $k_2$ is the outgoing W boson and
$k_3$ is the photon. One should notice that the photon is not on
shell, it is not a particle but a background field doing a fourier
transformation. For $M >> abs(arrow(k))$,
$
  epsilon_1^mu approx (- frac(arrow(k) dot arrow(e), 2 M), arrow(e)),
  quad
  epsilon_2^mu approx (frac(arrow(k) dot arrow(e)', 2 M), arrow(e)'),
$
so $k_1 dot epsilon_1 approx k_2 dot epsilon_2 approx 0$ and
$arrow(e)$ is some chosen polarization vector. Then we can calculate
the "amplitude" of the process, the W bosons can be treated as
particles with certain polarization, however, the photon is just a
number instead of polarization vector, we just plug in the background
field strength:
$
  i cal(M) = V_(mu nu lambda)^(- + 3) epsilon_1^mu epsilon_2^nu A^lambda
  = -i 2 M [g arrow(e) dot arrow(e)' A_0
    + frac(g, M) (arrow(e) times arrow(e)') dot (arrow(k) times arrow(A))],
$
We interpret the amplitude as
$i cal(M) = -i bra("out") H_"int" ket("in")$ so we can read off the
gyromagnetic coupling. $g$ is the analogue of electric charge and
$g slash M$ the magnetic moment, $k times A$ is the magnetic field,
from this amplitude we use the analogue of interaction to read off the
gyromagnetic coupling $gamma_m^((V)) = 2$.

Though we calculate in a SU(2) Higgsed gauge theory case, this
gyromagnetic coupling result is general for vector fields. Therefore,
we can just use it in QCD, where we only have massless SU(3) gauge
fields.


- *Beta Function from Vaccum Energy*


We can now compute the vacuum energy density in the presence of a
magnetic field,
$
  u_0 = frac(1, 2 mu) arrow(B)^2,
$
from which $mu$ can be extracted (see Nielsen (1981), Hughes (1981):
solve the Dirac equation with a magnetic field $->$ read the Landau
levels $->$ compute the vacuum energy). It leads to
$
  u(B) = frac(1, 2) B^2
  (1 - c frac(q^2, 16 pi^2) log frac(Lambda^2, abs(q B)) + dots),
$
with
$
  c = eta sum_(s_3) (- frac(1, 3) + gamma^2 s_3^2),
  quad
  eta = plus.minus 1 " for bosons/fermions".
$
$s_3$ is the spin of particles along the magnetic field. Since
$
  frac(1, mu) = frac(g^2 (Lambda), g^2 (mu)),
$
we can derive the running of the coupling with the scale from magnetic
permeability $mu$:
$
  frac(1, g^2 (mu))
  = frac(1, g^2 (Lambda)) - c frac(q^2, 16 pi^2) log frac(Lambda^2, mu^2)
  quad -> quad
  b_0 = sum_"fields" c q^2,
$
with $c$ number for each field as:
$
   "scalar" & : quad - frac(1, 3), \
  "fermion" & : quad - 2 (- frac(1, 3) + 2^2 (frac(1, 2))^2) = - frac(4, 3), \
   "vector" & : quad + 2 (- frac(1, 3) + 2^2 dot 1^2) = + 2 dot frac(11, 3).
$
Notice that in front of the fermions and vectors we have a additional
$2$ factor. Cause we have spin up and spin down ($plus.minus 1/2$ for
fermions and $plus.minus 1$ for massless vectors), each should
contribute once.

The $b_0$ in the beta function is
$
  b_0 = frac(11, 3) N_c - frac(4, 3) T_F n_f - frac(1, 3) T_S n_s,
$
which is the result obtained via renormalization! Here $N_c$ is the
number of colors (the Dynkin index of the adjoint representation, from
the gluon loop), $T_F$ and $T_S$ are the Dynkin indices
$tr(T^a T^b) = T(R) delta^(a b)$ of the fermion and scalar
representations ($T_F = frac(1, 2)$ for quarks in the fundamental),
and $n_f$ and $n_s$ are the numbers of Dirac fermions and complex
scalars.

=== RG Running in QED and QCD

In QED, $N_c = 0$, $T_F = Q^2$ and $b_0 = - frac(4, 3)$, as already
seen. Then
$
  alpha(mu) = frac(alpha(m_e), 1 - frac(2 alpha, 3 pi) log frac(mu, m_e)).
$

The coupling increases at high energies, and it has a "Landau pole" at
_very_ high energies.

Instead, in QCD one has
$
  beta(g) = - frac(g^3, 16 pi^2) (frac(11, 3) N_c - frac(2, 3) n_f),
$
where $n_f$ is the number of Dirac fermions. In this calculation we've
assumed $N_c = 3$, so $"SU"(3)$, and that the fermions are in the
fundamental. Notice that if $n_f < 17$, then $beta(g) < 0$. The fact
that the beta function is negative means that QCD becomes
non-perturbative at low energies.

=== Strong Coupling and Confinement

Taking $alpha_s = frac(g_s^2, 4 pi) approx 0.12$ at $mu_0 approx m_Z$,
then $g_s approx 4 pi$ at
$mu equiv Lambda_"QCD" tilde 100 thin "MeV"$. So at low energies the
theory becomes strongly coupled, we can effectively use a potential to
describe the interaction between two quarks:
$
  g << 1 : quad V(r) tilde - frac(e^2, r)
  quad ("field lines spread out"),
  quad
  g >> 1 : quad V(r) tilde sigma r
  quad ("flux tube").
$

#remark[mass gap][
  It is assumed (not proven!) that pure Yang–Mills theories generate
  a mass gap. This means that though seemingly in the lagrangian the
  theory describe massless gluons. However, the strong coupling
  makes them confined and we only see massive bound states.

  Notice that I'm now discussing pure Yang Mills theory. Of course
  in QCD if we assume quark being massless, even in strong coupling
  we can have massless pions in the spectrum.
]

The dynamically generated scale $Lambda_"QCD"$ changes the potential
between two charges from $frac(1, r)$ to a confining potential
$tilde r$,
$
  V(r) approx underbrace(sigma, tilde Lambda_"QCD"^2) r,
$
with $sigma$ being the "string tension". Given that the energy grows
drastically with the quark separation in this strong coupling regime,
eventually there is enough energy stored to create a $q overline(q)$
pair to break the string:
$
  q - overline(q)
  quad -> quad
  q dash.em dash.em overline(q)
  quad -> quad
  (q - overline(q)) + (q - overline(q)),
$
so the quarks are confined. Thus, asymptotic states in QCD are not
quarks and gluons, but bound states we call hadrons (Baryons +
Mesons).

== Chiral Symmetry

=== Light Mesons

The mesons are pseudoscalar states with the quantum numbers of a
$q overline(q)$ pair. There are 8 of them that look lighter than the
rest of the resonances (bound states):
$
  mat(
    delim: #none,
    phi, tilde 1020 thin "MeV";
    p\, n, tilde 940 thin "MeV";
    rho\, omega^0, tilde 770 thin "MeV";
    eta, tilde 548 thin "MeV";
    K^plus.minus\, K^0\, overline(K)^0, tilde 498 thin "MeV";
    pi^plus.minus\, pi^0, tilde 140 thin "MeV"
  ),
$
where the last three lines are the light mesons.

Moreover, studying scattering, decays, etc., it seems that strong
interactions preserve two quantum numbers: isospin ($I$) and
strangeness ($S$). If we plot these resonances in terms of these
quantum numbers $(I_3, S)$, one gets a hexagon,
$
  K^0 : (- frac(1, 2), 1),
  quad
  K^+ : (frac(1, 2), 1),\
  \
  pi^- : (-1, 0),
  quad
  pi^0, eta : (0, 0),
  quad
  pi^+ : (1, 0),\
  \
  K^- : (- frac(1, 2), -1),
  quad
  overline(K)^0 : (frac(1, 2), -1),
$
which certainly looks as if the mesons were organized in the adjoint
of $"SU"(3)$, with isospin and strangeness being the two diagonal
generators.

This seems odd: while the quantum numbers fall in an $"SU"(3)$
representation, the masses of the mesons are different, so if there is
a symmetry, it cannot be exact. To understand what this symmetry might
be, let's look at the global symmetries of the QCD Lagrangian in terms
of quarks and gluons.


=== One Flavour QCD

We first consider a baby model. The QCD Lagrangian with one flavour,
$n_f = 1$, is
$
  cal(L)_(n_f = 1)^"QCD"
  = - frac(1, 2) tr(G_(mu nu) G^(mu nu))
  + overline(q) i cancel(D) q - m_q overline(q) q.
$

This theory has a global $"U"(1)$ symmetry
$
  q -> e^(i alpha \/ 3) q
$
acting on the Dirac spinor. This is baryon number.

There is another approximate symmetry called $"U"(1)_A$, where A
stands for "axial". Writing the Lagrangian in terms of L and R fields,
$
  cal(L)_(n_f = 1)^"QCD"
  supset overline(q)_L i cancel(D) q_L + overline(q)_R i cancel(D) q_R
  - m_q (overline(q)_L q_R + overline(q)_R q_L).
$

If $m_q -> 0$, then
$
  q_L -> e^(i beta) q_L,
  quad
  q_R -> e^(- i beta) q_R
$
would be a symmetry. So the $m_q = 0$ theory has a global symmetry
$
  "U"(1)_L times "U"(1)_R
  quad "with" quad
  q_L -> e^(i alpha_L) q_L,
  quad
  q_R -> e^(i alpha_R) q_R.
$

So $"U"(1)_B$ is the vector subgroup, $alpha_L = alpha_R$, while
$"U"(1)_A$ is for $alpha_L = - alpha_R$. The $"U"(1)_L times "U"(1)_R$
is called "chiral symmetry", and it is of use only if the parameter
breaking (mass term) it is small.

If we look at the quark masses,
$
  m_u tilde 2 thin "MeV",
  quad
  m_d tilde 4 thin "MeV",
  quad
  m_s tilde 100 thin "MeV",\
  m_c tilde 1.3 thin "GeV",
  quad
  m_b tilde 4.2 thin "GeV",
  quad
  m_t tilde 173 thin "GeV",
$
with $Lambda_"QCD" tilde 300 thin "MeV"$, it seems that, compared with
the confinement scale $Lambda_"QCD"$, the up and down quark masses are
much smaller, so their associated chiral symmetry is a good
approximation. Also for the s quark the chiral symmetry is worth
considering.

=== Two Flavours

The first relevant case is when $n_f = 2$, so keeping only $u$ and
$d$. The doublet
$
  q_alpha = vec(u, d)
$
can be used to write the Lagrangian as
$
  cal(L)_(n_f = 2)^"QCD"
  = - frac(1, 2) tr(G_(mu nu) G^(mu nu))
  + overline(q)^alpha i cancel(D) q_alpha
  - overline(q)^alpha (M_q)_(alpha beta) q_beta.
$

Note that the doublet has _nothing_ to do with the EW doublet, though
it looks exactly the same. In QCD, we only consider quarks as dirac
fermions that couple to the SU(3) gauge field. The left handed SU(2)
symmetry and U(1) symmetries are global symmetry and are not being
gauged by the EW gauge fields.

This theory, in the $m_q -> 0$ limit, has a larger global symmetry,
$
  q_(L, alpha) -> (Omega_L)_alpha^beta q_(L, beta),
  quad
  q_(R, alpha) -> (Omega_R)_alpha^beta q_(R, beta);
  quad
  Omega_L^dagger Omega_L = Omega_R^dagger Omega_R = bb(1),
$
which is the chiral $"U"(2)_L times "U"(2)_R$.

We can isolate an $"SU"(2)$ subgroup, the isospin group,
$
  Omega_L = Omega_R = Omega_I = e^(i alpha_a tau^a)
  in "SU"(2)_I subset "U"(2)_L times "U"(2)_R,
$
so it is the vector subgroup.

The chiral symmetry is broken by the quark masses. The isospin
symmetry is also broken by the mass difference between the $u$ and $d$
quarks,
$
  m_u tilde 2 thin "MeV",
  quad
  m_d tilde 4 thin "MeV",
  quad
  m_d - m_u tilde 2 thin "MeV".
$

Moreover, isospin is broken by EW interactions, and in particular by
QED (which we negelect here). This is in fact the leading source of
isospin breaking.

=== Three Flavours

One can also take into account the $s$ quark. While
$
  m_s tilde 100 thin "MeV",
$
one still has
$
  m_s lt.tilde Lambda_"QCD".
$

The quarks are now in a triplet
$
  q_alpha = vec(u, d, s)
$
with the mass matrix
$
  M_q = op("diag")(m_u, m_d, m_s),
$
and the chiral symmetry is
$
  "U"(3)_L times "U"(3)_R.
$

// Isospin is the vector $"SU"(2)$ acting on $u$ and $d$. While EW
// interactions still break the chiral symmetry, now the breaking from
// $m_s$ dominates. This is due to the fact that we have $m_s$ very
// large, the chiral symmetry is dominatedly break by this mass term. So
// we can approximately think that the isospin $"SU"(2)$ is a good
// symmetry.

Isospin is the vector $"SU"(2)$ acting on $u$ and $d$. While EW
interactions still break the chiral symmetry, now the breaking from
$m_s$ dominates, since $m_s$ is much larger than $m_u$ and $m_d$.
However, this breaking preserves isospin: $m_s$ only appears for the
$s$ quark and does not distinguish $u$ from $d$. Isospin is broken
only by $m_u != m_d$ and by electromagnetism, both of which are small
effects, so we can approximately treat isospin $"SU"(2)$ as a good
symmetry.


The $n_f = 3$ case has a $"U"(3)_L times "U"(3)_R$ chiral symmetry, or
$
  "U"(1)_B times "U"(1)_A times "SU"(3)_L times "SU"(3)_R
$
global symmetry. The $"U"(1)_B$ symmetry is the baryon number
symmetry. The associated conserved charge is the baryon number.

// We know what $"U"(1)_B$ does to asymptotic states: it separates mesons
// ($q overline(q)$) from baryons ($q q q$).

== SSB of Chiral Symmetry


=== Spontaneous Breaking

Even if we negelect the masses of the quarks, the chiral symmetry is
an exact symmetry. However, there is strong evidence that chiral
symmetry is *spontaneously broken* by strong interactions. The vacuum
contains an indefinite number of $q overline(q)$ pairs. To preserve
Lorentz invariance, these pairs must form a scalar, so one has the
true vaccum satisfying:
$
  ⟨overline(q)_(L i) q_(R j)⟩ = v delta_(i j) approx Lambda_"QCD"^3 delta_(i j).
$
#remark([
    Remember that here we have chiral quark gives a nontrivial expectation value. This means that the chiral symmetry is SSB. If the left handed and right handed quark transform as the same matrix, then the vacuum expectation value is preserved and if not then the symmetry is spontaneously broken.
])

There is no proof that this condensate forms, but as we shall see, the
consequences of it are in agreement with data.

We find that under a chiral symmetry transformation, the above vaccum
expectation value is only preserved the symmetry of:
$
  "SU"(3)_L times "SU"(3)_R times "U"(1)_B times "U"(1)_A -> "SU"(3)_V times "U"(1)_B.
$

// The above vaccum expectation value means that the chiral symmetry is
// spontaneously broken to the diagonal subgroup,
// $
//     "SU"(3)_L times "SU"(3)_R -> "SU"(3)_V.
// $


The Goldstone theorem predicts the existence of 8+1 massless Goldstone
bosons. Well in fact we only have 8 light mesons, not 9. The reason is
that the $"U"(1)_A$ symmetry is anomalous, so it is not a true
symmetry of the quantum theory.

Since the symmetry is approximate, the mass of the Goldstones is not
exactly zero. Such a light octet of pseudo-Goldstone bosons exists,
and it is identified with the octet of light mesons.


=== Axial Currents and Goldstones

We shall explore some of the consequences of identifying the light
mesons with the (pseudo-)Goldstone bosons of chiral symmetry. First we
do it from the current algebra.

There are eight spontaneously broken axial charges given from
$"SU"(3)_A$:
$
  Q^(5 a), quad a = 1, dots, 8,
$
with the corresponding axial currents $A_mu^a$ (we use A but this is a
current not a gauge field). The Goldstones $pi^a$ are interpolated by
these currents as
$
  ⟨0|A_mu^a|pi^b (p)⟩ = i f^(a b) p_mu.
$<eq-ssbqcd>
#remark([
  Remember that in the current discussion of Goldstone theorem, we
  have seens that the a massless momentum eigenstate should exist
  and have:
  $
    ⟨0|j_mu (0)|pi (p)⟩ = i f p_mu.
  $
  the momentum comes from lorentz symmetry, it is the only lorentz
  covariant number in the discussion and the number $f$ is related
  to the vacuum expectation value of the commutator of the charge
  and the order parameter. And the massless momentum eigenstate is
  the Goldstone boson.
])
In our cases, 8 generators are broken leaving 8 goldstone bosons, so
we have the index of $a$. Remember that the axial currents are defined
as:
$
  A_mu^a = overline(q)_i gamma_mu gamma^5 T^a_(i j) q_j,
$
we can explicit see how they transform under the vector subgroup
$"SU"(3)_V$:
$
  A_mu^a -> (Omega_V)^a_b A_mu^b,
$
where $Omega_V$ is the adjoint representation of $"SU"(3)_V$. If we
insert the vector generator into the LHS of above expression
@eq-ssbqcd, we get:
$
  i f^(a b) p_mu & = chevron.l 0|A_mu^a (0)|pi^b (p) chevron.r
                   = chevron.l 0|U_V^dagger U_V A_mu^a (0) U_V^dagger U_V|pi^b (p) chevron.r \
                 & = (Omega_V)_c^a (Omega_V)_d^b chevron.l 0|A_mu^c (0)|pi^d (p) chevron.r
                   = i (Omega_V)_c^a (Omega_V)_d^b f^(c d) p_mu,
$
So $f^(a b)$ should be the invariant tensor of the adjoint
representation of $"SU"(3)_V$. The only choice is that
$f^(a b) = f delta^(a b)$, with $f$ being the scale associated to the
Goldstones.

#remark([
  Notice that this discussion is really general. Even if we don't
  have a axial $"SU"(3)_A$ symmetry, we can still consider such
  current interpolating possible modes. And the $"SU"(3)_V$ symmetry
  ensures that the $f^(a b)$ is proportional to $delta^(a b)$. This
  is a general result of group theory.
])

#remark([
  We often say that the Golstone bosons are mesons and are bound states of the quarks. Now we explicitly see that the $J tilde.op overline(q) q$ interpolate the meson or Goldstone boson state from the vaccum.
])

Taking the divergence,
$
  ⟨0|partial^mu A_mu^a (0)|pi^b (p)⟩ = delta^(a b) f m_pi^2,
$
so $m_pi^2 = 0$ if the symmetry is not explicitly broken, this means
that the Goldstone should be massless.

However, in fact the chiral symmetry is not an exact symmetry and we
should expect the mesons to be massive. Once the quark masses are
included, $"SU"(3)_V$ is also broken, this means that the "symmetry
breaking" relation in principle can be modified (there is in fact no
symmetry to be broken, but we still have a non-trivial expectation
value of the quarks):
$
  chevron.l overline(q)_(L,i) q_(R,j) chevron.r = op("diag")(v_u, v_d, v_s),
$
Also in principle, each meson has its own $f_a$ and $m_a$:
$
  chevron.l 0|partial^mu A_mu^a (0)|pi^b (p) chevron.r = delta^(a b) f_a m_a^2.
$

#remark([
  We should keep in mind that the broken of chiral $"SU"(3)_A$
  symmetry (not spontaneous breaking) lead to a mass of the
  Goldstone bosons. And the broken of vector $"SU"(3)_V$ lead to the
  asymmetry of the masses and $f$ of the Goldstone bosons.


  We can think that if the chiral $"SU"(3)_A$ is broken but not the
  vector $"SU"(3)_V$, then the a SU(3) symmetry should preserve. And
  lead to the same $f$ for all Goldstone bosons, this is due to the
  argument of having the same $f$ is purely depend on the
  $"SU"(3)_V$ symmetry. And later we will see that the mass of the
  Goldstone bosons are also the same in this case, though not 0.
])

=== PCAC and Meson Masses

We can define a possible field that interpolates the pion state from
the vaccum that is called $phi^a$ and satisfies:
$
  ⟨0|phi^a (0)|pi^b (p)⟩ = delta^(a b).
$
If $m_pi^2 != 0$, we can rewrite the "conserved" current relation as:
$
  ⟨0|partial^mu A_mu^a (0)|pi^b (p)⟩
  = f_a m_a^2 ⟨0|phi^a (0)|pi^b (p)⟩.
$
The generalization of this to an operator relation is the partially
conserved axial-vector current (PCAC) hypothesis:
$
  partial^mu A_mu^a = f_a m_a^2 phi^a.
$
#remark([
  Naively we can think that we assume a interpolating field $phi^a$
  that creates the pion state from the vaccum. And then we assume
  that this is exactly the divergence of the axial current.
])

This relation between the divergence of the current and the pion
fields leads to many relations. For instance, using the equation above
and writing the state $|pi^b (p)⟩$ using LSZ like derivation, one gets
$
  delta_(a b) m_a^2 f_a & = ⟨0|partial^mu A_mu^a (0)|pi^b (p)⟩ \
                        & = frac(i (m_b^2 - k^2), f_b m_b^2) integral d^4 x thin e^(-i k dot x)
                          ⟨0|T(partial^mu A_mu^a (0) partial^nu A_nu^b (x))|0⟩ \
                        & = frac(i (m_b^2 - k^2), f_b m_b^2)
                          (i k_nu integral d^4 x thin e^(-i k dot x)
                          ⟨0|T(partial^mu A_mu^a (0) A_nu^b (x))|0⟩ \
                        & quad - integral d^4 x thin e^(-i k dot x)
                          ⟨0|delta(x_0) [A_0^b (x), partial^mu A_mu^a (0)]|0⟩),
$
where the second line we used
$
  T(partial^nu A_nu^a (x) cal(O)(0))
  = partial^nu T(A_nu^a (x) cal(O)(0))
  - delta(x^0) [A_0^a (x), cal(O)(0)],
$
with the second term coming from taking derivatives of the theta
function. The first term come after a intergration by parts, and it
gives a $k_nu$ from taking derivative of the exponential.

#remark([
  One should be careful that the derivative cannot simply take out
  of the time ordering product, cause the time ordering product is
  defined with a time dependent theta function.
])


Now we take the low energy limit of this relation, $k -> 0$. We have
only the second term left
$
  delta_(a b) m_a^2 f_a^2 & = i integral d^3 x ⟨0|[A_0^b (0, arrow(x)), partial^mu A_mu^a (0)]|0⟩ \
                          & = i ⟨0|[Q^(5 b), partial^mu A_mu^a (0)]|0⟩.
$

The part with the spatial part of the commutator is
$[A_0^a, partial^i A_i^b] tilde f^(a b c) V_i^c$, which vanishes due
to $delta^(a b)$.
#remark([
  The detailed calculation of the commutator is quite complicated.
  But we can indeed explicitly write out the commutator of quarks
  and the explicit form of the axial current. This will give us the
  commutator of above relation.
])
The rest can be written using the Hamiltonian density $cal(H)$, due to
the Hamiltonian generates the time translation symmetry:
$
  partial^0 A_0^a (0) & = i [H, A_0^a (0)] \
                      & = i integral d^3 y [cal(H)(0, arrow(y)), A_0^a (0)] \
                      & = i integral d^3 y [cal(H)(0), A_0^a (0, arrow(y))] \
                      & = i [cal(H)(0), Q^(5 a)].
$
The second and third line we use a trick of inserting
$I = e^(i P dot x) e^(- i P dot x)$. And do a change of variable
$arrow(y) -> - arrow(y)$. The operator will finally act on vaccum, so
the insertion of translation operator will just be $II$ when acting on
vaccum.

We finally get
$
  delta_(a b) m_a^2 f_a^2 = ⟨0|[Q^(5 a), [Q^(5 b), cal(H)]]|0⟩.
$

So the masses are given by a double commutator of the axial charge
with the Hamiltonian density.

=== Meson Masses

The part of $cal(H)$ that breaks the symmetry is given by the quark
mass terms,
$
  cal(H) & supset m_u overline(u) u + m_d overline(d) d + m_s overline(s) s \
         & = c^0 u^0 + c^3 u^3 + c^8 u^8.
$

The $u$'s are scalar densities,
$
  u^i = overline(q) lambda^i q,
$
with the $lambda^i$'s being Gell-Mann matrices and
$lambda^0 = sqrt(frac(2, 3)) bb(1)$. And $q$ defined as the triplet of
quarks:
$
  q = vec(u, d, s).
$
We also define
$
  v^i = - i overline(q) lambda^i gamma^5 q.
$

The double commutator can be computed using
$
  [Q^(5 a), u^i] = - i d_(a i k) v^k,
  quad
  [Q^(5 a), v^i] = - i d_(a i k) u^k,
$
with the symmetric symbol $d_(a b c)$ being
$
  {T^a, T^b} = frac(1, 3) delta^(a b) bb(1) + d^(a b c) T^c
$
where $T^a = lambda^a / 2$ which the generators of $"SU"(3)$. And
$d_(0 a b) = delta^(a b) sqrt(frac(2, 3))$.

In the quark model,
$
  u^0 & = sqrt(frac(2, 3)) (overline(u) u + overline(d) d + overline(s) s), \
  u^3 & = overline(u) u - overline(d) d, \
  u^8 & = sqrt(frac(1, 3)) (overline(u) u + overline(d) d - 2 overline(s) s),
$
with the coefficients being the quark masses
$
  c_0 & = frac(1, sqrt(6)) (m_u + m_d + m_s), \
  c_3 & = frac(1, 2) (m_u - m_d), \
  c_8 & = frac(1, sqrt(3)) (frac(m_u + m_d, 2) - m_s).
$

- *Isospin Limit*

We now assume the isospin limit, $m_u = m_d$ and $c_3 = 0$, and we
calculate the masses of the golstone bosons using the double
commutator relation. We classify the mesons into three classes, due to
the mass differences:
// In the isospin limit, $m_u = m_d$ and $c_3 = 0$. The breaking of
// chiral symmetry by $m_s$ leads to three different masses:
$
  pi : a = 1, 2, 3,
  quad
  K : a = 4, 5, 6, 7,
  quad
  eta : a = 8.
$

Then, the masses are:
$
    f_pi^2 m_pi^2 & = frac(m_u + m_d, 2) ⟨0|overline(u) u + overline(d) d|0⟩, \
      f_K^2 m_K^2 & = frac(m_u + m_s, 2) ⟨0|overline(u) u + overline(s) s|0⟩, \
  f_eta^2 m_eta^2 & = frac(m_u + m_d, 6) ⟨0|overline(u) u + overline(d) d|0⟩
                    + frac(4 m_s, 3) ⟨0|overline(s) s|0⟩.
$

// Assuming the vacuum to be $"SU"(3)$ symmetric,
We now assume the $"SU"(3)_V$ symmetry (assume quark mass different
little from each other). Remember that this means that the "symmetry
breaking" relation is not modified, and stays:
$
  ⟨overline(q)_(L,i) q_(R,j)⟩ = v delta_(i j).
$
We have an universal vaccum expectation value for the quarks:
$
  ⟨0|overline(u) u|0⟩ = ⟨0|overline(d) d|0⟩ = ⟨0|overline(s) s|0⟩
  equiv mu^3,
$
#remark([
Remember that  $overline(q) q = overline(q)_L q_R + overline(q)_R q_L$. And notice $overline(q)_R q_L = (overline(q)_L q_R)^dagger$, so the vaccum expectation of $overline(q)q$ is a fixed real number.
])
we also should have universal $f_pi = f_K = f_eta equiv f$ (as
discussed before, this is purely given by the $"SU"(3)_V$ symmetry),
we can explicitly calculate the masses of the mesons:
$
   m_(pi)^2 & = frac((m_u + m_d) mu^3, f^2),
              m_(K^plus.minus)^2 = frac((m_u + m_s) mu^3, f^2), \
  m_(K^0)^2 & = frac((m_d + m_s) mu^3, f^2),
              m_eta^2 = frac((m_u + m_d + 4 m_s) mu^3, 3 f^2).
$
(remember at isospin limit we have $m_u = m_d$) and we recover the
Gell-Mann–Okubo mass relation
$
  4 m_K^2 = 3 m_eta^2 + m_pi^2.
$

Moreover, we obtain the ratio of quark masses
$
  frac(m_u + m_d, 2 m_s) = frac(m_pi^2, 2 m_K^2 - m_pi^2)
  approx frac(1, 25).
$

So $m_s >> m_u, m_d$. In terms of the parameters in the Hamiltonian,
$
  frac(c_8, c_0) approx -1.25
$

// quad ("SU"(2)_L times "SU"(2)_R " symmetry: " - sqrt(2)).


- *Isospin Breaking*

Adding isospin breaking can be done by adding an $cal(H)_gamma$
contribution from QED. One gets
$
  f^2 m_(pi^plus.minus)^2 & = (m_u + m_d) mu^3 + mu_gamma^2, \
           f^2 m_(pi^0)^2 & = (m_u + m_d) mu^3, \
   f^2 m_(K^plus.minus)^2 & = (m_u + m_s) mu^3 + mu_gamma^2, \
            f^2 m_(K^0)^2 & = (m_d + m_s) mu^3, \
              f^2 m_eta^2 & = frac(1, 3) (m_u + m_d + 4 m_s) mu^3,
$
which leads to
$
  frac(m_d, m_u)
  = frac(
    m_(K^+)^2 - m_(K^0)^2 - m_(pi^+)^2,
    m_(K^0)^2 - m_(K^+)^2 + m_(pi^+)^2 - 2 m_(pi^0)^2
  )
  approx 1.8.
$

So the $u$ and $d$ quark masses are very different, but the isospin
breaking is small in experiment. This is because
$m_u, m_d << Lambda_"QCD"$ it is very small compare to the QCD scale.

== The Chiral Lagrangian

=== Goldstone Matrix

There is a different, perhaps more direct, way to understand the
relations above. The idea is to use what we learned from SSB. We saw
that we can have a model with $Sigma$,
$
  Sigma -> L Sigma R^dagger,
$
with $L in "SU"(3)_L$, $R in "SU"(3)_R$, and give a potential to
$Sigma$ to get SSB. We ended up with a Lagrangian where, using the
polar representation
$
  Sigma = (v + sigma) U,
  quad
  U = e^(i frac(tau dot pi, v)),
$
the Goldstones were decoupled from the potential.

In the case of QCD, we have the condensate
$
  ⟨overline(q)_(L i) q_(R j)⟩ tilde.op Lambda_"QCD"^3 delta_(i j),
$
Now we perform a trick. We assume that our UV theory is NOT QCD, which is an extremely complicated theory we don't know how to solve. But we assume the UV theory is a dynamical theory of the matrix:
// $
//   Sigma_(i j) = overline(q)_(L i) q_(R j)
// $
$
  Sigma_(i j) = overline(q)_(R j) q_(L i)
$
// (we choose a new combination here to match the discussion below, but it is just the complex conjugate of the previous one).
(we choose a new combination here to match the discussion below; component by component it is the Hermitian conjugate of the previous one, $(overline(q)_(L i) q_(R j))^dagger = overline(q)_(R j) q_(L i)$, so it describes the same condensate).
And it happen to have a SSB that break the chiral symmetry. This theory we can explicitly control (Remeber we have aleady discussed the SU(2) version of this theory). Under SSB we jus do a "field redefinition" as:
// $
//   ⟨overline(q)_(L i) q_(R j)⟩ = Lambda_"QCD"^3 U_(i j)
// $

$
  chevron.l overline(q)_(R j) q_(L i) chevron.r = Lambda_"QCD"^3 U_(i j)
$

#remark([
  Notice that we don't consider the radial $sigma$ field here cause it is commonly extreme heavy and can be integrated out if we consider low energy dynamics.
])
with $U in "SU"(3)$, a manifold of vacua. We have the matrix
$
  U(x) = e^(2 i T^a pi^a (x) slash f)
$
parametrizing the Goldstones, transforming as
// $
//   U -> L^* U R^T
// $
$
  U -> L U R^dagger
$
under the chiral symmetry.

#remark([
  This looks extremely different from QCD. However, it should coinde with the low energy effective description of QCD. Cause we list out all low energy terms govern by symmetry. So no matter what UV theory is, the low energy theory should be correct.
])

// #YL([This part is unfinished, I want to discuss the relationship between quarks and mesons])

// #remark([
//     The discussion here is just doing analogue of the linear sigma
//     model chiral symmetry breaking. In that case we see the chiral
//     symmetry breaking leads to a following lagrangian of the Goldstone
//     bosons.

//     Here we just make an analogue and guess out the lagrangian of the
//     Goldstone bosons for chiral symmetry breaking in QCD.
// ])

We can try to write the most general Lagrangian that preserve the full chiral symmetry ($"SU"(3)_L times "SU"(3)_R$). It turns out that, at the lowest order in derivatives, there is a single operator,
$
  cal(L)_2 = frac(f^2, 4) tr(partial^mu U^dagger partial_mu U).
$

This includes the kinetic term for the Goldstones, but also derivative
interactions. The matrix of Goldstones is by convention given by
$
  pi^a T^a = frac(1, sqrt(2)) mat(
    frac(pi^0, sqrt(2)) + frac(eta, sqrt(6)), pi^+, K^+;
    pi^-, - frac(pi^0, sqrt(2)) + frac(eta, sqrt(6)), K^0;
    K^-, overline(K)^0, - frac(2, sqrt(6)) eta
  ).
$

From this matrix we casn also read of which meson corresponds to which quark combination. If we explicitly write out the quark matrix, we have:
$
    (q_i overline(q)_j) = mat(
        u overline(u), u overline(d), u overline(s);
        d overline(u), d overline(d), d overline(s);
        s overline(u), s overline(d), s overline(s)
    )
$
(This is in fact non-chiral, but in this discussion we don't care whether it is chiral or not) The matching result will be:
$
    pi^+ = u overline(d), quad pi^- = d overline(u), quad
    pi^0 = frac(u overline(u) - d overline(d), sqrt(2)), \
    K^+ = u overline(s), quad K^- = s overline(u), quad
    K^0 = d overline(s), quad overline(K)^0 = s overline(d), \
    eta = frac(u overline(u) + d overline(d) - 2 s overline(s), sqrt(6)).
$


=== Mass Term

The chiral symmetry is broken by quark masses. To explicitly have a
mass term into the chiral lagrangian, we need to introduce the
following trick. We think of the quark mass matrix $M$ as a spurion
field that transforms under the chiral symmetry as:
// $
//   M -> R^* M L^T,
// $
$
  M -> R M L^dagger
$
but it breaks the symmetry by taking a specific value. Then we write
down the most general coupling between the spurion and the Goldstone
matrix $U$ that preserves the symmetry. Then a term
$
  cal(L)_M = frac(sigma, 2) tr(M U + M^dagger U^dagger)
$
can be written. Finally, we take the spurion to its physical value as
the quark mass matrix.

This gives a mass to the pion proportional to
$
  m_pi^2 tilde frac(sigma, f^2) tr(M).
$

Explicitly, writing
$
  M = op("diag")(m_u, m_d, m_s),
$
one gets
$
  cal(L)_M
  = - frac(sigma, f^2) [ & frac(m_u + m_d, 2) ((pi^0)^2 + 2 pi^+ pi^-) \
                         & + (m_u + m_s) K^+ K^-
                           + (m_d + m_s) overline(K)^0 K^0 \
                         & + frac(1, 2) frac(m_u + m_d + 4 m_s, 3) eta^2
                           + frac(1, sqrt(3)) (m_u - m_d) pi^0 eta
                           ].
$

This is equivalent to the relations using current algebra. 

#remark([
  One may be confused by the meson mixing mass terms such as $pi^+ pi^-$. I think one should understand this as $phi^* phi$ mass term of the complex scalar field. Indeed, we can see this from the kinetic term of the chiral lagrangian. 
  we also can see from the quark picture that $pi^+, pi^-$ are complex conjugation of each other: $pi^+ = u overline(d), pi^- = d overline(u)$.
])

Now we can make some predictions:

- First, quark and meson masses cannot be directly related due to the
  unknown $sigma slash f^2$.
- However, squared meson masses scale linearly with quark masses.
- We get
  $
    frac(m_(K^+)^2 - m_(K^0)^2, m_pi^2) = frac(m_u - m_d, m_u + m_d)
  $
  and, for $m_u approx m_d$, the Gell-Mann–Okubo relation
  $
    4 m_(K^+)^2 approx 3 m_eta^2 + m_pi^2.
  $
  Experimentally,
  $
    m_K approx 495 thin "MeV",
    quad
    frac(1, 2) sqrt(3 m_eta^2 + m_pi^2) approx 480 thin "MeV".
  $

== The $"U"(1)_A$ Problem

So we learned what happens with the $"U"(1)_B$ and
$"SU"(3)_L times "SU"(3)_R$ of the global $"U"(3)_L times "U"(3)_R$.
What about $"U"(1)_A$? Why does its associated would-be Goldstone, the
$eta'$, have twice the mass of the $eta$, even if it has similar quark
content? The $eta'$,
$
  eta' = frac(1, sqrt(3)) (u overline(u) + d overline(d) + s overline(s)),
$
is a singlet under $"SU"(3)_V$.

It turns out that $"U"(1)_A$ is not a symmetry, and $eta'$ is not
massless in the chiral limit. We will not be able to explore this
further.

