#import "../env/lib.typ": *

= Effective Field Theory

// - Tim Cohen's lectures on EFT (1903.03622), Ch. 1, 2, 3.

// for instance we can consider the proton to be point-like in the
// hydrogen atom. In this case, $r_B tilde 10^(-10) "m"$, while
// $r_p tilde 10^(-15) "m"$, so there is a ratio of scales
// $r_p \/ r_B tilde 10^(-5)$.
//
// Similar will be true for meson decays, that we study next. Meson
// masses are $lt.tilde "GeV"$, while the decays are mediated via EW
// interactions, with characteristic scale $tilde 100 "GeV"$, so
// $m_pi^2 \/ m_W^2 << 1$.

We are familiar with the idea that one does not need to know the
detailed microscopic properties of a system to describe it.
An Effective Field Theory is a description of a system where these
type of approximations are systematically used and organized.



Reminder of some terminology used, for three types of couplings:

- relevant coupling: positive mass dim ($m^2 phi^2$, $mu phi^3$),

- marginal coupling: zero mass dim ($lambda phi^4$),

- irrelevant coupling: negative mass dim ($frac(1, M^2) phi^6$).

The names refer to the fact that we will be interested in the low
energy, and the typical strength of each operator is controlled by
their mass dimension.

In the theory of EFT, we consider an operator that have term:
$
    cal(L) supset lambda integral d^d x cal(O)
$
If the operator $cal(O)$ have mass dimension $delta$, then the coupling $lambda$ have mass dimension $d-delta$. We define the coupling to have:
$
  lambda tilde.op c / Lambda^(delta - d)
$
#remark([
    The scale $Lambda$ is an intrinsic scale of the coupling, this is a data of the theory and will not depend on the process. Please don't be confused with the energy scale of the process $E, mu$.
])

Then consider a process with energy $E$, then the contribution of this operator in this process can be estimated. Casue the only energy scale that can appear in the operator's $cal(O)$ is the energy scale $E$. Then the total contribution of this term is:
$
    lambda integral d^d x cal(O)  tilde.op c (E / Lambda)^(delta - d)
$
We can then see that this contribution:

- For relevant operator, $delta - d < 0$, then the contribution is enhanced at low energy, $E << Lambda$.

- For irrelevant operator, $delta - d > 0$, then the contribution is suppressed at low energy, $E << Lambda$.


- For marginal operator, $delta - d = 0$, then the contribution is independent of energy scale. But in fact we need more delicate considerations.

#remark([
    One may confused with the runing of coupling in RG. The above introduction is view from Polchinski's point of view. The coupling $lambda$ is a data of the theory, and it will not change with the energy scale. This lecture will follow this idea. 
    
    In the idea of Wilsonian RG flow, we consider an effective theory of the low energy process. And it turns out to describe a low energy process, the coupling should flow and relevant operator will be enhanced and irrelevant operator will be suppressed. This is consistent with the above discussion. And we commenly use the RG to describe the flow of the coupling. 
])

== General Idea of EFT

Take real fields $phi$ & $eta$, with $m_phi << m_eta$. Assume a
$ZZ_2$: $phi -> - phi$, $eta -> eta$. Then the most general Lagrangian
is
$
    cal(L) = frac(1, 2) (partial phi)^2 - frac(1, 2) m_phi^2 phi^2
    + frac(1, 2) (partial eta)^2 - frac(1, 2) m_eta^2 eta^2 - V,
$
$
    V = frac(lambda, 4!) phi^4 + frac(g, 2) phi^2 eta + frac(g', 3!) eta^3
    + frac(lambda', 4) phi^2 eta^2 + frac(lambda'', 4!) eta^4.
$
The path integral to compute $phi$ corr. functions is given by
$
    Z[J] = integral cal(D) phi cal(D) eta thin e^(i S[phi, eta] + integral J phi).
$
We include a source for $phi$, but not for $eta$. This is because
$eta$ is assumed to be heavy enough so that it only affects processes
by virtual effects (This means that it won't appear as real particles
in real processes).

#remark([
    For a heavy particle in the theory, it need high energy to produce
    it. Therefore if we only consider low energy processes, we can
    ignore the heavy particles in the correlator or in the asymptotic
    states.
])

We can define the EFT path integral
$
    Z_"eff" [J] = integral cal(D) phi thin e^(i S_"eff" [phi] + integral J phi),
$
so that
$
    e^(i S_"eff" [phi]) = integral cal(D) eta thin e^(i S[phi, eta]).
$
This is useful if $S_"eff"$ is local, meaning that $cal(L)_"eff"$ is a
polynomial in fields and in derivatives of fields.


=== Effective Action

The procedure to compute $S_"eff"$ is to "integrate out" the heavy
field $eta$. Can be done perturbatively, By definition the effective
action is given by a path integral of the heavy field $eta$, with
$phi$ treated as the background field. We can compute this path
integral perturbatively:
$
    i S_"eff" [phi] = i S[phi] + ("tree diagrams with internal" eta "lines and external" phi "legs") + dots
$

Focus on the 4-pt function. The full 4-pt amplitude is the $phi^4$
contact term plus the $eta$ exchange in the $s$, $t$ and $u$ channels:

#figure(
    image("../assets/fd4p.png", width: 80%),
) <fig-fd4p>

$
    i cal(M)_4
    = - i lambda - i g^2 [frac(1, s - m_eta^2) + frac(1, t - m_eta^2) + frac(1, u - m_eta^2)].
$
Assuming $E << m_eta$,
$
    frac(1, p^2 - m_eta^2 + i epsilon) = - frac(1, m_eta^2) - frac(p^2, m_eta^4) + dots
$
$
    => i dot (i cal(M)_4) = lambda - 3 frac(g^2, m_eta^2) - frac(g^2, m_eta^4) (s + t + u)
    - frac(g^2, m_eta^6) (s^2 + t^2 + u^2) + dots
$
Now we consider what effective Lagrangian would give the same
amplitude, at large $m_eta$ limit. We can derive the effective
Lagrangian as:
$
    => cal(L)_"eff"^((4))
    = - frac(1, 4!) (lambda - frac(3 g^2, m_eta^2)) phi^4
    - frac(g^2, 8 m_eta^4) phi^2 square.stroked phi^2
    - dots
$
// [Uncertain: the last term is schematic; the exact
// $cal(O)(1 \/ m_eta^6)$ operator is
// $frac(g^2, 8 m_eta^6) phi^2 square.stroked^2 phi^2$.]

So at low energies, $E \/ m_eta << 1$, the $eta$ propagator is
substituted by local derivative interactions of the low energy fields
$phi$. We can derive a general formula for the effective Lagrangian
caused by exchanging a heavy particle.


Formally, by writing
$
    frac(1, p^2 + M^2) = frac(1, M^2) frac(1, 1 + p^2 \/ M^2)
    = frac(1, M^2) sum_(n = 0)^infinity (frac(- p^2, M^2))^n,
$
the (Euclidean) Feynman propagator is
$
    Delta_F (x - y)
    &= integral frac(d^4 p, (2 pi)^4) e^(- i p dot (x - y)) frac(1, p^2 + M^2) \
    &= frac(1, M^2) sum_(n = 0)^infinity integral frac(d^4 p, (2 pi)^4) (frac(- p^2, M^2))^n e^(- i p dot (x - y)) \
    &= frac(1, M^2) sum_(n = 0)^infinity frac(square.stroked^n, M^(2 n)) underbrace(integral frac(d^4 p, (2 pi)^4) e^(- i p dot (x - y)), delta^4 (x - y)) \
    &= frac(1, M^2) sum_(n = 0)^infinity frac(square.stroked^n, M^(2 n)) delta^4 (x - y).
$
So for any diagram of the type where a heavy line connects two
subdiagrams $J_1 (x_1)$ and $J_2 (x_2)$,
$
    integral d x_1 d x_2 thin J_1 (x_1) Delta_F (x_1 - x_2) J_2 (x_2)
    = integral d x thin frac(1, M^2) sum_n J_1 (x) (frac(square.stroked, M^2))^n J_2 (x),
$
i.e. the heavy line shrinks to a point. So the effect of the
propagator is to generate a tower of operators in the low energy
theory.


#figure(
    image("../assets/truncateprop.png", width: 80%),
) <fig-truncateprop>

This is only useful if we can truncate the sum. This can be done if
the expression above is convoluted with slowly varying functions,
$frac(partial, partial x) f << M f$. This is the case of scattering
amplitudes at low energy, since it contains $e^(i p dot x)$, the
derivative gives out the energy scale, which should be much smaller
than the heavy mass scale $M$.

=== Equations of Motion

We can integrate out $eta$ by using the equations of motion:
$
    S_"eff" [phi] = S[phi, eta_"cl"] + underbrace(cal(O)(ħ), "loops"),
    quad
    "with" quad frac(delta S[phi, eta], delta eta) |_(eta = eta_"cl") = 0.
$
EOM:
$
    square.stroked eta + m_eta^2 eta + frac(g, 2) phi^2 + frac(g', 2) eta^2
    + frac(lambda', 2) eta phi^2 + frac(lambda'', 6) eta^3 = 0.
$
We can solve iteratively. Take the power counting
$
    m_eta tilde M, quad g tilde g' tilde M, quad "all coupling" lambda tilde 1.
$
Then, we rewrite the EOM as:
$
    eta_"cl" = underbrace(- frac(g, 2 m_eta^2) phi^2, 1 \/ M)
    underbrace(- frac(1, m_eta^2) square.stroked eta_"cl", 1 \/ M^3)
    underbrace(- frac(lambda', 2 m_eta^2) eta_"cl" phi^2, 1 \/ M^3)
    underbrace(- frac(g', 2 m_eta^2) eta_"cl"^2, 1 \/ M^3)
    underbrace(- frac(lambda'', 6 m_eta^2) eta_"cl"^3, 1 \/ M^5).
$
The first order solution is:
$
    eta_"cl"^((1)) approx - frac(g, 2 m_eta^2) phi^2 tilde cal(O)(frac(1, M)),
$
To go to order $1 \/ M^3$ we substitute $eta_"cl"^((1))$ to the EOM,
keeping terms up to $1 \/ M^3$:
$
    => eta_"cl"^((2))
    = - frac(g, 2 m_eta^2) phi^2 + frac(g, 2 m_eta^4) square.stroked phi^2
    + (frac(g lambda', 4 m_eta^4) - frac(g^2 g', 8 m_eta^6)) phi^4
    + cal(O)(frac(1, M^5)).
$
Substituting into $cal(L)_"UV" (eta, phi)$,
$
    cal(L)_"eff"
    = & frac(1, 2) (partial phi)^2 - frac(1, 2) m_phi^2 phi^2
    - frac(1, 4!) (lambda - frac(3 g^2, m_eta^2)) phi^4 \
    & - frac(1, 6!) (frac(45 lambda' g^2, m_eta^4) - frac(15 g' g^3, m_eta^6)) phi^6 \
    & + frac(g^2, 8 m_eta^4) (partial_mu phi^2) (partial^mu phi^2) + cal(O)(frac(1, M^4)),
$
which agrees with the previous diagrammatic approach.

=== Simplifying the Effective Lagrangian

Lagrangians, in particular when many derivative interactions are
involved, can be re-arranged & simplified by

- *integration by parts*

It is possible to classify all possible terms of the form
$partial^2 phi^n$. Using $partial phi^r = r phi^(r - 1) partial phi$,
we can write operator so that $partial$'s act on a single field. The
most general op is a linear combination of
$phi^(n - 1) square.stroked phi$ and
$phi^(n - 2) partial_mu phi partial^mu phi$. Using
$
    phi^(n - 2) partial_mu phi partial^mu phi
    &= frac(1, n - 1) partial^mu phi^(n - 1) partial_mu phi \
    &= - frac(1, n - 1) phi^(n - 1) square.stroked phi + "total der."
$
Therefore, there is a single indep. operator at a given $n$.


- *field redefinitions*

Field redefinitions. Do $phi -> phi + f(phi)$ and expand in powers of
$f$:
$
    cal(L) = frac(1, 2) (partial phi)^2 - V
    quad -> quad
    cal(L) = frac(1, 2) (partial phi)^2 - V - f(phi) underbrace((square.stroked phi + V'), "EOM") + cal(O)(f^2).
$
Let's simplify our previous example. Do
$
    phi -> phi + c frac(g^2, m_eta^4) phi^3
$
$
    => cal(L)_"eff" -> cal(L)_"eff"
    - frac(c g^2, m_eta^4) phi^3 [square.stroked phi + m_phi^2 phi + frac(lambda, 3!) phi^3] + dots
$
Taking $c = - frac(1, 6)$, we obtain
$
    cal(L)_"eff"
    -> & frac(1, 2) (partial phi)^2 - frac(1, 2) m_phi^2 phi^2
    - frac(1, 4!) (lambda - frac(3 g^2, m_eta^2) - frac(4 g^2 m_phi^2, m_eta^4)) phi^4 \
    & - frac(1, 6!) [frac(g^2 (45 lambda' - 20 lambda), m_eta^4) - frac(15 g' g^3, m_eta^6)] phi^6
    + cal(O)(frac(1, M^4)).
$
We have eliminated the $partial^2 phi^4$ term! All indirect effects
from $eta$ are captured by $phi^4$, $phi^6$ terms up to
$cal(O)(E^2 \/ M^2)$. That $partial^2 phi^4$ can be eliminated by
field redefinition means that it leaves no imprint on physical
observables. This could be seen in the amplitude. It leads to a term
$prop s + t + u$. But we have that
$
    s & = (p_1 + p_2)^2 = 2 p_1 dot p_2 + 2 m_phi^2, \
    t & = (p_1 - p_3)^2 = - 2 p_1 dot p_3 + 2 m_phi^2, \
    u & = (p_1 - p_4)^2 = - 2 p_1 dot p_4 + 2 m_phi^2,
$
$
    => s + t + u & = 2 p_1 dot (p_2 - p_3 - p_4) + 6 m_phi^2 \
                 & = - 2 p_1 dot p_1 + 6 m_phi^2 \
                 & = 4 m_phi^2.
$
So the derivative structure disappears by momentum conservation, and
the term is indeed equivalent to a redefinition of $phi^4$.


=== Universality

Different UV theories lead to the same IR theory. Example: take $N$
fields $eta_i$,
$
    V = frac(lambda, 4!) phi^4 + frac(g_i, 2) phi^2 eta_i
    + frac(g'_(i j k), 3!) eta_i eta_j eta_k
    + frac(lambda'_(i j), 4) phi^2 eta_i eta_j
    + frac(lambda''_(i j k l), 4!) eta_i eta_j eta_k eta_l.
$
Using the counting
$
    m_(eta_i) tilde g_i tilde M, quad lambda"'s" tilde 1,
$
one gets
$
    cal(L)_"eff" = frac(1, 2) (partial phi)^2 - frac(1, 2) m_phi^2 phi^2
    - frac(lambda_(4, "eff"), 4!) phi^4 - frac(lambda_(6, "eff"), 6! M^2) phi^6 + dots
$
with
$
    lambda_(4, "eff") = lambda - sum_i frac(3 g_i^2, m_(eta_i)^2), quad "etc."
$

=== Bottom-Up EFT

The above suggests another use of EFT's: to characterize the relevant
effects at low energies. We can just write down all operators allowed
by symmetries. Higher dimensional operators will be naturally
suppressed if the scale that generates it is sufficiently high with
respect to the experimental energies.

// #remark([
//     Notice here we don't need the theory to be renormalizable. We just write down all operators allowed by symmetries. And then we keep track of the mass dimension to learn which operators are more dominant at low energies.
// ])

=== Coupling Dimensions

So far we only kept track of mass dimensions and only keep the terms that relevant at low energies due to mass dimension counting.
 This obscures an important aspect of power counting. Cause every term have a coefficient that behaves like:
 $
    lambda_(cal(O)) tilde.op c/Lambda^(dim(cal(O)) - d)
 $
The mass dimensional counting only keep track how the $Lambda$ surpress the coupling. But the coupling $c$ also suppress or make relevant the operator. To keep track of this, we need to consider the "coupling dimensions".

 Techinically, to do this let's recover momentarily the $ħ$ dimensions.
The action $S$ has units of $ħ$, as it appears as $e^(frac(i, ħ) S)$
in the path integral. So the Lagrangian has dim
$
    [cal(L)] = [ħ] \/ L^4 = E dot T \/ L^4.
$
So the canonically normalized bosonic & fermionic fields have
dimension
$
    [phi] = [ħ]^(1 \/ 2) \/ L, quad [psi] = [ħ]^(1 \/ 2) \/ L^(3 \/ 2), quad
    [A_mu] = [ħ]^(1 \/ 2) \/ L, quad [F_(mu nu)] = [ħ]^(1 \/ 2) \/ L^2.
$
 Conventionally, we define the
*coupling dimensions* are given by the powers of $[ħ]^(- 1 \/ 2)$ of a given parameter. For instance,

- $lambda phi^4 -> lambda$ is dimensionless in mass, but has
    dimensions of coupling squared, $ħ^(-1)$.
    
- $e overline(psi) cancel(A) psi -> e$ has 1 dimension of coupling.

- The 2-to-2 amplitude has dimensions of coupling squared (for example, one can see from tree level $phi^4$ theory $i cal(M) = -i lambda$), and that is why it is proportional to $prop e^2$ & to $prop lambda$. 
// At loop level, extra powers of $ħ$ lead to extra couplings.

It might be confusing at this point why we do this counting and how this relate to the initial idea of controling the number $c$ in the coupling of the operator. The answer is that this extra *coupling dimension* control the size of the coupling $c$. 

If we assume that the theory have many mass dimensionless couplings $g, e,...$ but the number of these couplings are quite the same, and we know that they have the same coupling dimension, say $1$. Then if we have a coupling $lambda_O tilde.op c/Lambda^n$ and $c$ have coupling dimension $m$, then we know that $c$ is approximately the number $g^m$.

Why use plank constant? this is due to an observation that coupling is very related to the plank constant. To make the action to have certain dimension (not just mass dimension), the mass dimensionless coupling must have certain power of plank constant. 

// every coupling constant have an extra *coupling dimension* that can be related using $planck$. So if we control the coupling dimension, and we assume that in the theory we may have many coupling constants $e, lambda$, but they have similar quantities (not one being much larger than the others), then we control how large $c$ would be.

// This leads to an automatic power counting of the generated operators (operators in the effective lagrangian).


Now let's rewrite a possible effective lagrangian as following.
Take $m_*$ to be the only UV scale, and $g_*$ to be the only UV
coupling. Then, the generated Lagrangia (effective lagrangian in the EFT) takes the form:
$
    cal(L)_"EFT" = frac(m_*^4, g_*^2) cal(L)_"tree" [frac(partial, m_*), frac(g_* phi, m_*)].
$
Where we build operators out of dimensionaless combinations of the couplings and the mass. 

In complicated theories, this counting may allow us to understand
which operators are relevant for weakly ($g_* << 1$) and strongly
($g_* gt.tilde 1$) coupled theories. This help us to more delicately understand which operator is more relevant than the other, and which operator is more suppressed than the other.



== The Standard Model as an EFT

=== Neutrino Masses

// Now we understand why we've been ignoring operators of dim $> 4$. 
The SM is the low energy description, valid for energies $<< m_*$, with
$m_*$ being the characteristic scale of the (unknown) dynamics out of
which the SM emerges. Therefore operators of dim $lt.eq 4$ dominate
the low energy description. Considering higher dimensional operators
is equivalent to probing the leading effects of the microscopic
theory.

The leading class of operators are those of dimension 5. There is a
single structure, given by
$
    cal(L)_5 = frac(c_5, Lambda) (H overline(ell)_L^c) (H ell_L).
$
Note that each term $H ell_L$ & $H overline(ell)_L^c$ is a singlet
under the SM gauge group. After EWSB, one gets
$
    cal(L)_5 = frac(1, 2) frac(c_5, Lambda) v^2 overline(nu)_L^c nu_L,
$
so it is a mass term for the neutrino! The Majorana mass term that we
had to neglect last lecture, now it is generated by a dim 5 operator
after the Higgs takes a vacuum expectation value.

So the mechanism to generate $nu$ masses is similar to the other
fermions, but with the crucial difference that it originates from a
dim 5 operator. Given that
$
    m_nu tilde frac(c_5 v, Lambda) v,
$
if $m_nu tilde 0.1 "eV"$ (hasn't been measured though), then for
$c_5 tilde 1$ one gets
$
    Lambda tilde 10^2 "GeV" frac(10^2, 0.1 dot 10^(-9)) tilde 10^14 "GeV".
$
So we find that the typical scale of the dynamics that generates neutrino masses is very high.


// So the origin of the smallness of $nu$ masses is understood: they are
// associated with an irrelevant operator generated at a very high scale.

=== Accidental Symmetries

We've been emphasizing the importance of the accidental symmetries of
the SM. These appear because there are no operators of dim $lt.eq 4$
that break them. In general, these are broken by microscopic dynamics,
but the low energy theory will be sensitive to this breaking only at
higher orders in the EFT expansion. For instance,
$
    cal(L)_(mu e gamma)
    = & frac(c_(i j)^B, Lambda^2) overline(ell)_L^i sigma_(mu nu) e_R^j H B^(mu nu) \
    & + frac(c_(i j)^W, Lambda^2) overline(ell)_L^i sigma_(mu nu) tau^A H e_R^j W_(mu nu)^A
$
depend on a matrix of couplings $c_(i j)^B$ and $c_(i j)^W$ that can
be misaligned with the mass basis, and may lead to $mu -> e gamma$,
$mu -> e e e$ processes.

Baryon number is also broken by
$
    cal(L)_(cancel(B)) supset frac(c, Lambda^2) overline(d)_R^c u_R overline(q)_L^c ell_L,
$
which leads to proton decay.
Operators that are "irrelevant" in the RG sense may become quite
relevant, in the phenomenological sense, if they are the first ones
breaking a global symmetry.

