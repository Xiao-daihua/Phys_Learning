#import "../env/lib.typ": *

= Electroweak Physics at the Z Pole

// - Cheng–Li, Section 12.1

// == Introduction

// === $e^+ e^-$ Collisions and the $Z$ Propagator

We will study processes in a collider involving $e^+ e^-$ collisions. For $E << m_Z$, we can employ the Fermi theory to study the process. However, at $E tilde m_Z$ we shall use the full SM.

We will be interested in $e^+ e^- -> mu^+ mu^-$ at $s ≃ m_Z^2$. We immediately encounter the issue that the $Z$ propagator (with momentum $k$)
$
    frac(i, k^2 - m_Z^2) (-eta_(mu nu) + frac(k_mu k_nu, m_Z^2))
$
diverges for $k^2 = m_Z^2$. Then, the amplitude of $e^+ e^- -> Z -> mu^+ mu^-$ ($s$-channel $Z$ exchange) seems to diverge at $(p_(e^-) + p_(e^+))^2 = m_Z^2$.
#align(center, image("/assets/image-10.png", width: 30%))

== Unstable Particles and Resummation

// === Divergence and Instability

The solution is that the "true" $Z$ boson propagator is not the one above.

Consider a generic process in a theory with a scalar $phi$ of mass $m$ and fermions $psi$ with mass $mu$, and Yukawa coupling $overline(psi) psi phi$: a process producing $psi (p_1) psi (p_2)$ through an intermediate $phi$ has a divergence at $(p_1 + p_2)^2 = m^2$.
#align(center, image("/assets/image-11.png", width: 70%))

Notice that this is only possible if $m > 2 mu$:
$
    (p_1 + p_2)^2 = 2 mu^2 + 2 (E_1 E_2 - arrow(p)_1 dot arrow(p)_2),
$
and
$
    E_1^2 E_2^2
    &= (abs(arrow(p)_1)^2 + mu^2) (abs(arrow(p)_2)^2 + mu^2) \
    &= mu^4 + mu^2 (abs(arrow(p)_1)^2 + abs(arrow(p)_2)^2) + abs(arrow(p)_1)^2 abs(arrow(p)_2)^2 \
    &= (mu^2 + abs(arrow(p)_1) abs(arrow(p)_2))^2 + mu^2 (abs(arrow(p)_1) - abs(arrow(p)_2))^2 \
    &>= (mu^2 + abs(arrow(p)_1) abs(arrow(p)_2))^2,
$
$
    => (p_1 + p_2)^2 >= 4 mu^2 + 2 (abs(arrow(p)_1) abs(arrow(p)_2) - abs(arrow(p)_1) abs(arrow(p)_2) cos theta) >= 4 mu^2.
$
So the divergence appears if and only if the particle can decay, i.e. is unstable. This is because the mass of boson are largen than that of 2 fermions. So with the Yukawa coupling, the boson can decay into 2 fermions.
 The solution of divergence is also related to this.

=== Resummation of the Boson Propagator

For the boson propagator in the diagram,
we need to remember to add the radiative corrections: the $phi$ line in the process above receives any number of self-energy insertions, (tree) + (one insertion) + (two insertions) + $dots$ .

#align(center, image("/assets/image-12.png",width: 80%))

The all-order boson propagator is given by:
$
    "(full boson propagator)"
    = frac(i, A) + frac(i, A) (-i B) frac(i, A) + frac(i, A) (-i B) frac(i, A) (-i B) frac(i, A) + dots,
$
where $A = k^2 - m^2$ and $-i B$ is the sum of the self-energy diagrams (one-loop bubble, two-loop diagrams, $dots$).
#align(center, image("/assets/image-13.png", width: 70%))
 Summing the full series,
$
    "(full propagator)" = frac(i, A) sum_(n = 0)^infinity (B dot frac(1, A))^n = frac(i, A - B),
$
which does not diverge as $A -> 0$!

This is a trick: we cannot resum it if we are outside the convergence radius. The correct expression is defined in Euclidean space, resummed, and continued to Minkowski space. The true two-point function is
$
    frac(i, A - B) = frac(i, k^2 - m^2 - B(k^2)).
$
So, no matter how small the loop correction $B$ is, at $k^2 = m^2$ the "tree"-level term vanishes and $B$ dominates.

=== Optical Theorem and Imaginary Pole

// Notice that this is a solution of our problems only if $B$ has an imaginary part. If $B$ is real, the singularity is still on the real axis and the divergence remains. So we need to show that $B$ has an imaginary part. We can do this by using the optical theorem.

Notice that this is a solution of our problems only if $B$ has an imaginary part. If $B$ is real, it only shifts the pole to $k^2 = m^2 + B$, which is still on the real axis, so the divergence remains. We therefore need to show that $B$ has an imaginary part. We can do this by using the optical theorem, which relates $op("Im") B$ to the decay width of $phi$.

We can use the optical theorem. The $S$-matrix is unitary,
$
    S^dagger S = bb(1).
$
This means that the transition matrix $T$, $S = bb(1) + i T$, obeys
$
    -i (T - T^dagger) = T^dagger T.
$
Consider a generic "$a -> b$" process,
$
    i chevron.l b|T|a chevron.r = i cal(A) (a -> b) (2 pi)^4 delta^4 (p_a - p_b).
$
Using
$
    bb(1) = sum integral product_i frac(d^3 q_i, (2 pi)^3 2 E_i) |q_i chevron.r chevron.l q_i|,
$
we get
$
    chevron.l b|T^dagger bb(1) T|a chevron.r
    &= sum integral underbrace(chevron.l b|T^dagger|q_i chevron.r, (chevron.l q_i|T|b chevron.r)^*) chevron.l q_i|T|a chevron.r \
    &= sum integral cal(A) (a -> q_i) cal(A)^* (b -> q_i) (2 pi)^(4 + 4) delta^4 (p_a - q_i) delta^4 (p_b - q_i) \
    &= (2 pi)^4 delta^4 (p_a - p_b) underbrace(sum integral tilde(d) q_i (2 pi)^4 delta^4 (p_a - p_(q_i)), integral d Phi_n) cal(A) (a -> q_i) cal(A)^* (b -> q_i).
$
So the optical theorem gives
$
    -i (cal(A) (a -> b) - cal(A)^* (b -> a)) = sum_I integral d Phi_I cal(A) (a -> I) cal(A)^* (b -> I),
$
where $I$ denotes any intermediate state.

// === Imaginary Part and the Decay Width

Now consider two particles $alpha, overline(alpha)$ and $beta, overline(beta)$, with coupling $epsilon$ to $phi$. We apply the optical theorem to $alpha overline(alpha) -> beta overline(beta)$ scattering. The amplitude is just $s$-channel $phi$ exchange,
$
    i cal(A) (alpha overline(alpha) -> beta overline(beta))
    = i (i epsilon)^2 frac(1, k^2 - m^2 - op("Re") B - i op("Im") B) + cal(O) (epsilon^4),
$
and the inclusive amplitude ($phi$ exchange followed by $phi -> I$) is (Notice that lowest level of epsilon we only have this possible process, and here we only match at the lowest order of epsilon, so we can ignore the higher order of epsilon):
$
    i cal(A) (alpha overline(alpha) -> I) = i cal(A) (beta overline(beta) -> I)
    = i (i epsilon) frac(1, k^2 - m^2 - B) dot cal(A) (phi -> I).
$
The optical theorem leads to
$
    -i (i epsilon)^2 [frac(1, k^2 - m^2 - B) - frac(1, k^2 - m^2 - B^*)]
    &= (i epsilon) (-i epsilon) sum integral d Phi_n abs(cal(A) (phi -> I))^2 abs(frac(1, k^2 - m^2 - B))^2 \
    => i frac(2 i op("Im") B, abs(k^2 - m^2 - B)^2)
    &= frac(1, abs(k^2 - m^2 - B)^2) underbrace(sum_I integral d Phi_n abs(cal(A) (phi -> I))^2, = 2 m Gamma_"tot") \
    => op("Im") B &= -m Gamma_"tot".
$
So the imaginary part of $B$ is nonzero, strictly negative, and indeed related to the decay width. Then, the singularity is moved away from the real axis and never reached for physical energies.

Notice that $Gamma$ contains information of all particles coupling to the resonance. Therefore, it is possible to measure the cross section of the process of fermion scattering at Z pole and get the total decay width of the boson, even if we don't have full knowledge of all the decay channels.

// Therefore, it is possible to infer couplings even if some states are not measured.

== $e^+ e^- -> mu^+ mu^-$ Scattering

// === Amplitude
Now we can consider the physical phenomenon of $e^+ e^- -> mu^+ mu^-$.
The amplitude is given by:
$
    i cal(A) = i cal(A)_gamma + i cal(A)_Z,
$
#align(center, image("/assets/image-14.png", width: 70%))
With the photon or the Z boson as the intermediate state.


the sum of $s$-channel photon exchange and $s$-channel $Z$ exchange, with vertices
$
    overline(ell) ell A_mu : quad -i e gamma^mu, quad quad
    overline(ell) ell Z_mu : quad i frac(g, 4 c_W) (g_V - g_A gamma^5) gamma^mu,
$
and propagators
$
    Z : quad &frac(i, p^2 - m_Z^2 + i m_Z Gamma_Z) (-eta_(mu nu) + frac(p_mu p_nu, m_Z^2)), \
    gamma : quad &-frac(i, p^2 + i epsilon) eta_(mu nu).
$
For the Z boson propagator, we have resummed the diagrams and include a finite width $Gamma_Z$ in the denominator.


// === Differential Cross Section

We compute the cross section as a function of the scattering angle $theta$ (the angle between the incoming $e^-$ and the outgoing $mu^-$), $frac(d sigma, d cos theta)$.
#align(center, image("/assets/image-15.png", width: 40%))
 Neglecting lepton masses, the result is
$
    frac(d sigma, d cos theta) = frac(pi alpha_"em"^2, 2 s) [A (1 + cos^2 theta) + B cos theta],
$
with
$
    A &= overbrace(1, gamma^2) - overbrace(frac(8 sqrt(2), e^2) g_V^2 s op("Re") [G_F K(s)], gamma "-" Z) + overbrace(frac(32, e^4) (g_V^2 + g_A^2)^2 s^2 abs(G_F K(s))^2, Z^2), \
    B &= -underbrace(frac(16 sqrt(2), e^2) g_A^2 s op("Re") [G_F K(s)], gamma "-" Z) + underbrace(frac(16 dot 16, e^4) g_V^2 g_A^2 s^2 abs(G_F K(s))^2, Z^2),
$
with
$
    frac(G_F m_Z^2, m_Z^2 - s - i m_Z Gamma_Z) equiv G_F K(s) = frac(g^2, 4 sqrt(2) c_W^2) frac(1, m_Z^2 - s - i m_Z Gamma_Z).
$

// === Parity Violation

In QED, $A = 1$, $B = 0$. This is because QED always couple to the vector current and the left handed and right handed fermions have the same coupling. But not the weak interaction. 

// , and the P-odd term $cos theta$ vanishes. 
// Due to the parity symmetry, 

// Under P, the $mu^-$ momentum changes sign, so $theta -> pi - theta$ and $cos theta -> -cos theta$.

// Weak interactions break parity, and this affects the differential distribution. (Figure: Phys. Rev. Lett. 51 (1983) 1941, showing $s frac(d sigma, d cos theta)$ for $e^+ e^- -> mu^+ mu^-$ and $e^+ e^- -> tau^+ tau^-$ at $sqrt(s) = 29 thin "GeV"$, and the ratio of the measured $e^+ e^- -> mu^+ mu^-$ distribution to the QED prediction.)

// === Total Cross Section and Forward–Backward Asymmetry

Instead of using "$A$" and "$B$", we can define two observables: the total cross section and the *forward–backward asymmetry*. Namely,
$
    sigma_F &= integral_0^1 d cos theta frac(d sigma, d cos theta) = frac(pi alpha^2, 2 s) (frac(4, 3) A + frac(1, 2) B), \
    sigma_B &= integral_(-1)^0 d cos theta frac(d sigma, d cos theta) = frac(pi alpha^2, 2 s) (frac(4, 3) A - frac(1, 2) B),
$
$
    => sigma_"tot" &= sigma_F + sigma_B = frac(4 pi alpha^2, 3 s) A, \
    A_"FB" &= frac(sigma_F - sigma_B, sigma_F + sigma_B) = frac(3, 8) frac(B, A).
$

=== Low-Energy Limit and the Weinberg Angle

At low energy, $K(s) ≃ 1$. The result coincides with the one in the Fermi theory. Since $G_F s << 1$, the effect of weak interactions is small compared with QED, and the leading contribution comes from the interference:
$
    A &= 1 - frac(8 sqrt(2), e^2) g_V^2 G_F s + dots, \
    B &= -frac(16 sqrt(2), e^2) g_A^2 G_F s + dots.
$
From $e^+ e^- -> mu^+ mu^-$ it was possible to complete the phenomenological study of $g_V^ell, g_A^ell$.
This led to the first measurement of $s_W^2$, due to the relation for electrons and muons ($T^3 = -1/2, Q = -1$):
$
    g_A = -frac(1, 4), quad g_V = -frac(1, 4) + s_W^2 quad => quad frac(g_V, g_A) = 1 - 4 s_W^2
$

With $s_W^2 ≃ 0.23$, together with $v ≃ 246 thin "GeV"$ from $mu$ decay and $e ≃ 0.3$ from atomic physics, since
$
    g s_W = g' c_W = e quad -> quad g = 0.63, quad g' = 0.34,
$
from which we could _predict_ the masses of the $W$ and $Z$ bosons:
$
    m_W &= frac(1, 2) g v ≃ 80 thin "GeV", \
    m_Z &= frac(m_W, c_W) ≃ 90 thin "GeV".
$

// == Physics at the $Z$ Pole

=== Experiment at the $Z$ Pole

The Large Electron–Positron collider (LEP) was built to study $e^+ e^-$ collisions near $sqrt(s) tilde 90 thin "GeV"$, in order to study the $Z$ boson properties.

Close to the $Z$ mass, the process is dominated by the $Z$ exchange, since the propagator
$
    frac(1, s - m_Z^2 + i m_Z Gamma_Z) tilde frac(1, i m_Z Gamma_Z)
$
is enhanced by the smallness of $Gamma_Z$, as it is of loop size.

// === Line Shape and Measurements

Close to the resonance,
$
    s = m_Z^2 (1 + epsilon), quad epsilon << 1,
$
we get
$
    A &≃ frac(g^4, e^4 c_W^4) (g_V^2 + g_A^2)^2 frac(1, epsilon^2 + frac(Gamma_Z^2, m_Z^2)), \
    B &≃ frac(8 g^4, e^4 c_W^4) g_V^2 g_A^2 frac(1, epsilon^2 + frac(Gamma_Z^2, m_Z^2)),
$
$
    => sigma_"tot" = frac(g^4, 12 pi c_W^4) (g_V^2 + g_A^2)^2 frac(1, Gamma_Z^2 + m_Z^2 epsilon^2),
$
where
$
    epsilon = frac(s - m_Z^2, m_Z^2).
$
By measuring $sigma_"tot"$ as a function of $s$, we can extract
+ the peak position: $m_Z$;
+ the half-width: $Gamma_Z$;
+ $sigma_"peak"$: $s_W$.

Experimentally, it leads to very accurate measurements:
$
    m_Z &= 91.1876(21) thin "GeV", \
    Gamma_Z &= 2.4952(23) thin "GeV", \
    s_W^2 &= 0.23116(12).
$
We can see that this matched the low energy measurements of $s_W^2$ and the prediction of $m_Z$ from low energy measurements of $G_F, e, s_W$.