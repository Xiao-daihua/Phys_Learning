#import "../env/lib.typ": *

= Meson Mixing

// - Donoghue, Golowich, Holstein IX.

QED & QCD conserve the individual quark numbers, in particular, strangeness, which we define as:
$
  S = - (N_s - N_overline(s))
$
where $N_s$ and $N_overline(s)$ are the number of strange and anti-strange quarks, respectively.
Now we focus on the Kaons, there are 4 of them:
$
  K^+ = u overline(s), quad K^0 = d overline(s), quad
  K^- = overline(u) s, quad overline(K)^0 = overline(d) s.
$
In QCD and QED, the strangeness is conserved, so if they want to decay to pions, they need to change the strangeness by 1 unit. This is forbidden in QCD and QED, so the only way to decay is through weak interactions.

// Therefore $K^0$, $overline(K)^0$ are stable, and fundamentally distinct due to different flavour components.

However, charged currents change strangeness by 1 unit, at a cost of $G_F$. This generates kaon decay, e.g. the semileptonic $K^0 -> pi^- ell^+ nu$ (the $overline(s)$ turns into $overline(u)$ emitting $ell^+ nu$), and $K^0 -> pi^0 pi^0$, $overline(K)^0 -> pi^0 pi^0$ (the $W$ emitted by the strange quark produces a $u overline(d)$ pair).

#align(center, image("/assets/image-4.png", width: 80%))

== Neutral Kaon Mixing

// === Mass Matrix

=== Lagrangian Picture of Kaon Mixing

Note that in above decays, $K^0$ & $overline(K)^0$ decay to the same channel. In particular, this means that loops can generate a $Delta S = 2$ term that mixes $K^0$ & $overline(K)^0$. If such a term was present, the effective lagrangian would have a modified mass term as:
$
  - cal(L)_"mass" = frac(1, 2) mat(overline(K)^0, K^0) mat(m_K^2, Delta^(* 2); Delta^2, m_K^2) mat(K^0; overline(K)^0).
$
$Delta^*$ means complex conjuation.
The mass matrix has eigenvalues
$
  lambda = m_K^2 plus.minus |Delta|^2.
$
For $Delta != 0$, eigenvectors maximally mix $K^0$ & $overline(K)^0$:
$
  mat(m^2, Delta^(* 2); Delta^2, m^2) mat(a; b) = (m^2 plus.minus |Delta|^2) mat(a; b)
$
$
  -> m^2 a + Delta^(* 2) b & = (m^2 plus.minus |Delta|^2) a \
          -> Delta^(* 2) b & = plus.minus |Delta|^2 a \
                    -> |b| & = |a|.
$
The eigenvectors are written as
// $
//    mat(tilde(a); tilde(a)^*) quad mat
// $
$
  mat(tilde(a); tilde(a)^*), quad mat(tilde(a); - tilde(a)^*),
  quad
  tilde(a) = frac(e^(- i phi), sqrt(2)),
  quad
  Delta = |Delta| e^(i phi),
$
We can see that the eigenvectors are maximally mixed of Kaon fields.

// === Constraints from CPT

=== Hamiltonian Picture of Kaon Mixing

Let's work with the Hamiltonian formalism. We assume an effective Hamiltonian of the theory. And we consider its matrix elements between the $K^0$ & $overline(K)^0$ states, which are the Kaon states in the rest frame:

- First the Hamiltonian should give out the energy, at rest frame we have: $chevron.l K^0|H|K^0 chevron.r = m_K^2$,

- Second, the theory should have the CPT symmetry. Therefore:
$
  chevron.l overline(K)^0|H|overline(K)^0 chevron.r = chevron.l overline(K)^0|Theta^dagger Theta H Theta^dagger Theta|overline(K)^0 chevron.r = chevron.l Theta overline(K)^0|H^dagger|Theta overline(K)^0 chevron.r = chevron.l K^0|H|K^0 chevron.r = m_K^2
$
with $Theta$ the CPT operator. In the second equality we used a property of anti unitary operators (remember that the T is represented by an anti unitary operator, and the CPT is a combination of C, P, T, so it is also anti unitary). It satisdies:
$
  chevron.l alpha|Theta^dagger X Theta|beta chevron.r = chevron.l Theta beta|X^dagger|Theta alpha chevron.r
$
And in the final line C exchanges particles with antiparticles, so we have $Theta overline(K)^0 = K^0$.
In conclusion, CPT implies that diagonal entries are equal.

- Now we assume a nondiagonal mixing term:
$
  chevron.l overline(K)^0|H|K^0 chevron.r = Delta^2
$

- We can similarly use the CPT symmetry to relate the off-diagonal entries:
$
  chevron.l K^0|H|overline(K)^0 chevron.r = chevron.l K^0|Theta^dagger Theta H Theta^dagger Theta|overline(K)^0 chevron.r = chevron.l K^0|H^dagger|overline(K)^0 chevron.r = (chevron.l overline(K)^0|H|K^0 chevron.r)^dagger = Delta^(* 2)
$
where CPT exchanges particle $<->$ antiparticle and in $<->$ out.

CPT implies the off-diagonal entries are complex conjugates. This is consistent with the Hermiticity of the Hamiltonian, which implies $H_(12) = H_(21)^*$. So we have an effective Hamiltonian for the Kaon system, conventionally, we write it as:
// [Uncertain: strictly, $H_(12) = H_(21)^*$ follows from the Hermiticity of $H$; CPT fixes the diagonal entries.]
$
  H_"eff" = mat(m_K, Delta^(* 2) \/ 2 m_K; Delta^2 \/ 2 m_K, m_K).
$

// === CP Eigenstates

For $Delta = Delta^*$, mass eigenstates are CP-eigenstates:
$
  |K_1^0 chevron.r & = frac(1, sqrt(2)) (|K^0 chevron.r + |overline(K)^0 chevron.r) quad -> quad "CP-even", \
  |K_2^0 chevron.r & = frac(1, sqrt(2)) (|K^0 chevron.r - |overline(K)^0 chevron.r) quad -> quad "CP-odd".
$
// #remark([
//     To be more precise, C transformation flip the fields. And it have an arbitrary phase, we can choose to compremise the phase from P.
// ])

#remark([
  To be more precise, C exchanges particles and antiparticles, $C|K^0 chevron.r = eta_C |overline(K)^0 chevron.r$, with an arbitrary phase $eta_C$. Since the kaons are pseudoscalars, P gives $P|K^0 chevron.r = - |K^0 chevron.r$ at rest. We choose $eta_C = -1$ to compensate the sign from P, so that $"CP"|K^0 chevron.r = |overline(K)^0 chevron.r$.
  // With the other choice the signs in $K_1^0$ and $K_2^0$ are exchanged, but the physics (which state decays to $pi pi$) is unchanged.
])

So, if $Delta$ is real, there is mixing between $K^0$ & $overline(K)^0$, but CP is conserved, cause the CP and Hamiltonian are diagonalized simultaneously.

// In other words,
Also if we assume CP conservation at the first place:
$
  chevron.l K^0|H|overline(K)^0 chevron.r
  &= chevron.l K^0|("CP")^(-1) ("CP") H ("CP")^(-1) ("CP")|overline(K)^0 chevron.r \
  &= chevron.l overline(K)^0|H|K^0 chevron.r.
$
So CP conservation implies $Delta = Delta^*$.

How can we observe this mixing? Due to parity, $K_1^0$ decays to $pi pi$, but $K_2^0$ to $pi pi pi$, so we should observe two very different decay rate for the Kaon decays, if the mixing is presented. Experimentally, we have:
$
  frac(Gamma (K_1^0 -> pi pi), Gamma (K_2^0 -> pi pi pi)) tilde 500,
$
#align(center, image("/assets/image-5.png", width: 80%))
// so $K_1^0$ is short lived and $K_2^0$ is long lived, so we write:
$
  K_1^0 equiv K_S, quad K_2^0 equiv K_L.
$
So we can say that we see this Kaon mixing.

// In both decays the $s$ and $d$ exchange a $W$; for $K_S^0$ the quark lines form two pions ($pi^0 pi^0$ or $pi^+ pi^-$), for $K_L^0$ three pions.

== $K overline(K)$ Oscillations

// === Time Evolution

Assume you have $pi^-$ scattering against protons. If you observe $Lambda (u d s)$, then charge & strangeness conservation implies the production of $K^0$ at $t = 0$, through the strong process $pi^- p -> K^0 Lambda$.
#align(center, image("/assets/image-6.png", width: 30%))

The $|K^0 chevron.r$ produced is not a mass eigenstate, since $Delta S = 2$ interactions generate mixing,
$
  |K^0 chevron.r = frac(|K_1 chevron.r + |K_2 chevron.r, sqrt(2)),
  quad
  |overline(K)^0 chevron.r = frac(|K_1 chevron.r - |K_2 chevron.r, sqrt(2)).
$
We start with $|psi(t = 0) chevron.r = |K^0 chevron.r$. This evolves with
$
  i frac(d, d t) |psi(t) chevron.r = (M - frac(i, 2) Gamma)_(i j) |psi(t) chevron.r.
$
Here we assume a Hamiltonian or mass matrix $M$, and a $Gamma$ matrix that governs the decay of the Kaons.
This implies
$
  |psi(t) chevron.r = frac(1, sqrt(2)) (e^(- i m_1 t - frac(Gamma_1, 2) t) |K_1 chevron.r + e^(- i m_2 t - frac(Gamma_2, 2) t) |K_2 chevron.r).
$
If $Gamma_(1, 2) = 0$, so stable, for $(m_2 - m_1) t = n pi$ with $n$ odd, $|psi chevron.r = |overline(K)^0 chevron.r$ (up to a phase), so states oscillate one into the other.

// === Semileptonic Tagging

How do we measure $|psi(t) chevron.r$? We can look at semileptonic decays:
$
  K^0 (d overline(s)) -> pi^- e^+ nu_e,
  quad
  overline(K)^0 (overline(d) s) -> pi^+ e^- overline(nu)_e,
$
#align(center, image("/assets/image-7.png", width: 80%))
so
$
  N_(e^+) (t) prop N_(K^0) (t),
  quad
  N_(e^-) (t) prop N_(overline(K)^0) (t).
$
Counting the number of $e^-$ with respect to $e^+$ as a function of time we can be sensitive to oscillations. And we can calculate the time evolution of the number of $K^0$ and $overline(K)^0$. By definition we have:
$
  N_(K^0)(t) = |chevron.l K^0|psi(t) chevron.r|^2,
  quad
  N_(overline(K)^0)(t) = |chevron.l overline(K)^0|psi(t) chevron.r|^2
$
from the time evolution of $|psi(t) chevron.r$ we have:
$
  N_(K^0) (t) &= frac(1, 4) (e^(- Gamma_1 t) + e^(- Gamma_2 t) + 2 e^(- frac(Gamma_1 + Gamma_2, 2) t) cos Delta m t), \
  N_(overline(K)^0) (t) &= frac(1, 4) (e^(- Gamma_1 t) + e^(- Gamma_2 t) - 2 e^(- frac(Gamma_1 + Gamma_2, 2) t) cos Delta m t),
$
with $Delta m = m_1 - m_2$.

// === Experimental Values

Experimentally,
$
  m_(K_L) - m_(K_S) & = (0.5293 plus.minus 0.0009) dot 10^10 ħ "s"^(-1) \
                    & = (0.5293 plus.minus 0.0009) dot 6.58 dot 10^(-15) "GeV",
$
$
  m_(K^0) approx 0.498 "GeV"
  quad -> quad
  frac(Delta m_K, m_K) tilde 10^(-14) quad "tiny!"
$
// [Figure: LHCb decay-time distribution of tagged mixed and unmixed candidates, showing the oscillations.] This is for B-meson oscillations, $B^0$–$overline(B)^0$. The discussion applies to this system, as well as $D^0$–$overline(D)^0$ mixing.

== $K$–$overline(K)$ Mixing and the GIM Mechanism

// === Box Diagram

(GIM: Glashow–Iliopoulos–Maiani, 1970.)
The mixing in the SM is given by the box diagram, with two $W$'s and two internal up-type quarks $u_i$, $u_j$ connecting $s overline(d) -> d overline(s)$:

#align(center, image("/assets/image-8.png", width: 80%))
$
  prop (overline(s) gamma^mu (1 - gamma_5) d) (overline(s) gamma_mu (1 - gamma_5) d),
$
which gives a product of Flavor Changing Neutral Currents (FCNC)(We call this neutral cause it is a combination of $W^plus.minus$ that is neutral) with:
$
  Delta S = - Delta D = 2.
$
// This is a very important effect since it allows us to understand subtle implications of the SM. Note also that the CKM couplings that appear are
// $
//   V_(i s) V_(j s) V_(i d)^* V_(j d)^* quad -> quad "CP violation".
// $
The effective Lagrangian of this interaction at low energy is:
$
  cal(L)_"eff" = frac(1, 2) (frac(g, sqrt(2)))^4 integral frac(d^4 k, (2 pi)^4) D_(mu nu) D_(rho sigma)
  (overline(s)_L gamma^mu S gamma^rho d_L) times (overline(s)_L gamma^nu S gamma^sigma d_L),
$
with
$
  D_(mu nu) = frac(- eta_(mu nu) + frac(k_mu k_nu, m_W^2), k^2 - m_W^2),
$
$
  S equiv sum_i frac(xi_i, cancel(k) - m_i),
  quad
  xi_i = V_(i s) V_(i d)^*.
$
Here $V$ is the CKM matrix, and $i$ runs through the 3 generation of quarks.

=== CKM Unitarity and GIM Mechanism

Unitarity of the CKM implies that
$
  ( V_"CKM" V_"CKM"^dagger)_(i j) = bb(1)_(i j);
$
this implies that off-diagonal terms must cancel, in particular, for $i = s$, $j = d$:
$
  mat(dots.c, dots.c, dots.c; V_(u s), V_(c s), V_(t s); dots.c, dots.c, dots.c)
  mat(V_(u d)^*, dots.c, dots.c; V_(c d)^*, dots.c, dots.c; V_(t d)^*, dots.c, dots.c)
  = mat(1, , ; 0, 1, ; , , 1)
$
$
  -> sum_i xi_i = V_(u s) V_(u d)^* + V_(c s) V_(c d)^* + V_(t s) V_(t d)^* = 0.
$
This implies that the integral has a softer UV behaviour than naively anticipated:
$
  S = sum_i frac(xi_i, cancel(k) - m_i)
  limits(->)^(k >> m)
  (sum_i xi_i) times frac(1, cancel(k)) approx 0.
$
We can make it explicit by subtracting a term that vanishes by unitarity:
$
  S = S - sum_i frac(xi_i, cancel(k))
  &= sum_i xi_i (frac(cancel(k) + m_i, k^2 - m_i^2) - frac(cancel(k), k^2)) \
  &= sum_i xi_i (frac(k^2 (cancel(k) + m_i) - cancel(k) (k^2 - m_i^2), k^2 (k^2 - m_i^2))) \
  &= sum_i xi_i (frac(cancel(m_i k^2) + m_i^2 cancel(k), k^2 (k^2 - m_i^2))) \
  &= sum_i frac(xi_i m_i^2 cancel(k), k^2 - m_i^2) frac(1, k^2),
$
// where the crossed-out term gives contributions $prop m_d, m_s$.
In the third line we cross out the first term due to the fact that if it is inserted in the effective action it will give 0 due to the chirality. The propagator is always inserted between two projectors, given by $d_L, overline(s)_L$ in the effective lagrangian, $m P_R P_L = 0$, so $m$ term gives 0.

Finally, we can see that CKM unitarity implies a softer behaviour of the integrand. This discussion is called the GIM mechanism. 

=== Evaluating the Box


Now we explicitly evaluate the box diagram given term in the effective lagrangian. 

- *Fermion Propagator*

Consider a fermion properator term in the effective lagrangian, we have:
$
  overline(s)_L gamma^mu S gamma^rho d_L quad S = sum_i frac(xi_i m_i^2 cancel(k), k^2 - m_i^2) frac(1, k^2),
$
where $S$ is given by above unitary discussion. We explicitly write out the projector to left handed quarks, $P_L = frac(1 - gamma^5, 2)$ (and correspondingly $overline(s)_L = overline(s) frac(1 + gamma^5, 2)$), and we have a propagator term as (remember that $gamma^5$ anti commute with $gamma^mu$):
$
  gamma^mu (1 - gamma^5) cancel(k) gamma^nu (1 - gamma^5)
  = gamma^mu cancel(k) (1 + gamma^5) gamma^nu (1 - gamma^5)
  = 2 gamma^mu cancel(k) gamma^nu (1 - gamma^5).
$
We plug it back into the lagrangian we have terms like:
$
    overline(s)_L gamma^mu  cancel(k) gamma^nu d_L
$

- * Mass Approximation*

// #YL([till here])
Since $m_u^2 << m_c^2$, we can set $m_u^2 approx 0$. 
Also different generation have CKM mixing at different scales, given that $xi_t = V_(t s) V_(t d)^* tilde 0$, we have
$
  xi_u = V_(u s) V_(u d)^* approx - xi_c, quad xi_c = V_(c s) V_(c d)^*,
$
So we can see that $xi_u tilde.op xi_c$. However, $m_u << m_c$, so $|xi_u| m_u^2 << |xi_c| m_c^2$, so the $u$ contribution is negligible compared. 


- *Final Result*

Under all these approximation and certain manipulation, we can write the effective lagrangian as:
// to a good approx, so $m_u^2 -> 0$ is a good approx. Then,
$
  cal(L)_"eff" = (xi_t^2 F_(t t) + xi_c^2 F_(c c) + 2 xi_t xi_c F_(c t)) (overline(s)_L gamma^mu d_L)^2
$
with
$
  F_(i j) = frac(g^4, 8) integral frac(d^4 k, (2 pi)^4)
  frac(1 - 2 k^2 \/ m_W^2 + (k^2)^2 \/ m_W^4, k^2 (k^2 - m_W^2)^2)
  frac(m_i^2, k^2 - m_i^2) frac(m_j^2, k^2 - m_j^2).
$
Take $|xi_c| >> |xi_t|$, then the contribution is dominated by $F_(c c)$. For $k << m_W$,
$
  F_(c c) &approx frac(g^4, 8) frac(1, m_W^4) underbrace(integral frac(d^4 k, (2 pi)^4) (frac(m_c^2, k^2 - m_c^2))^2 frac(1, k^2), tilde m_c^2) + dots \
  &approx underbrace(G_F, "weak supp.") underbrace(frac(alpha_W, 4 pi), "loop") underbrace((frac(m_c, m_W))^2, "GIM").
$
Both $G_F$ and $alpha_W$ here are related to the coupling $g$ of EW interaction. 

=== Estimate of $Delta m_K$

So this effective lagrangian interaction leads to $Delta S = 2$ $K^0$–$overline(K)^0$ mixing, which we can estimate as
$
  cal(L)_"eff" = frac(G_F, sqrt(2)) frac(g_W^2, 16 pi^2) (V_(c s) V_(c d)^*)^2 frac(m_c^2, m_W^2) (overline(d)_L gamma^mu s_L)^2,
$
From this interaction we can formally calculate the matrix element between $K^0$ and $overline(K)^0$ state and get a mass matrix, and it lead to the mass difference in the mass eigenstate basis:
$
  Delta m = - 2 M_(K overline(K)) = + 2 "Re" chevron.l K^0|cal(L)^(Delta S = 2)|overline(K)^0 chevron.r.
$

// A precise estimate requires correct order 1 factors. However, we can get a quick order of magnitude estimate:

We now make a quick estimatet of the matrix element. Here we use factorization approximation, which we just insert the vacuum as a part of a complete basis:
$
  & chevron.l K^0|(overline(s) gamma^mu (1 - gamma^5) d) (overline(s) gamma_mu (1 - gamma^5) d)|overline(K)^0 chevron.r \
  & equiv underbrace(frac(8, 3) B_K, "order 1 factor")
    underbrace(chevron.l K^0|overline(s) gamma^mu gamma^5 d|0 chevron.r, - i p^mu f_K)
    underbrace(chevron.l 0|overline(s) gamma_mu gamma^5 d|overline(K)^0 chevron.r, i p_mu f_K) 
$
The normalized amplitude is:
$
     chevron.l K^0|(overline(s) gamma^mu (1 - gamma^5) d) (overline(s) gamma_mu (1 - gamma^5) d)|overline(K)^0 chevron.r slash chevron.l K|K chevron.r\
       = frac(8, 3) frac(f_K^2 m_K^2, 2 m_K) dot B_K
    quad ("lattice:" B_K = 0.737 plus.minus 0.02),
$
where the $2 m_K$ in the denominator comes from $chevron.l K|K chevron.r = 2 m_K$, we need to divide it in the finall result to normalize the amplitude. 
$
  -> frac(Delta m_K, m_K) approx frac(2, 3) frac(G_F, sqrt(2)) f_K^2 frac(alpha_W, 4 pi) (frac(m_c, m_W))^2 sin^2 theta_c cos^2 theta_c
  tilde 10^(-14),
$
This is in nice agreement with the experiment. 
// in nice agreement!

=== Historical Perspective

From the perspective of the low energy Fermi–Cabibbo theory, the contribution to $Delta S = 2$ is quadratic divergent. The diagram with two four-fermion vertices joined by a $u$ loop gives
#align(center, image("/assets/image-9.png", width: 70%))
$
  tilde frac(G_F^2 (sin theta_c cos theta_c)^2, 16 pi^2) integral frac(d^4 p, p^2)
  tilde frac(G_F^2 theta_c^2 Lambda_"UV"^2, 16 pi^2).
$
// Large $Lambda_"UV"$ gives a naturalness problem, gives $Delta S = 2$ too large.

If we plug in the energy scale that Fermi theory break down, we may get a too large gap of mass for Kaons. 

Gaillard and Lee (1974) argue this EFT should break down below the scale $Lambda_*$ that saturates the observed value:
$
  Lambda_* tilde 1.5 "–" 2 "GeV".
$
Glashow–Iliopoulos–Maiani constructed the explicit model with $u, d, s plus.o c$ and the GIM cancellation (The one we used to modify the fermion propagator S).
// [Figure: size of the contributions versus $k^2$; the $u$ and $c$ contributions grow separately, while the $u + c$ contribution with GIM (unitarity) peaks around $m_c$ and then decreases.]
The $J \/ psi$, a $c overline(c)$ state, was discovered a few months later.

// The quark virtuality of the leading contribution to $"Re"(chevron.l K|cal(L)|overline(K) chevron.r)$ is of the order of $m_c$, so close to the strong coupling scale. $Delta m_K$ is dominated by "long distance", and the lattice computation is difficult.
