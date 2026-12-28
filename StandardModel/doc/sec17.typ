#import "../env/lib.typ": *

= QED Radiation

// - Andrea Wulzer's GGI Lectures on Collider Physics
// - Peskin 17.5

// == Initial-State Radiation at the Z Pole

// === Discrepancy with Data

We have seen how the study of the $Z$ boson resonance allows for a very precise determination of its properties. However, if we compare the result we obtained with data, we get a huge discrepancy.

#align(center, image("/assets/image-16.png", width: 80%))


//  (Figure: $sigma_"had"$ as a function of $E_"CM"$ from ALEPH, DELPHI, L3, OPAL. The $Z$ boson resonance as computed by just resumming the $Z$ propagator has a much higher and narrower peak than the data.)

Why is our calculation so wrong? We neglected higher-order corrections. But these are expected to be quite small
$
    frac("(one-loop virtual correction)", "(tree)") tilde frac(e^2, 16 pi^2), quad
    frac(integral d Phi abs("(real emission)")^2, abs("(tree)")^2) tilde frac(e^2, 16 pi^2),
$
so $tilde 10^(-3)$, which should be small! It turns out that this estimate is wrong, and radiative corrections may be larger.

== IR Enhancement

Consider the $e^-$ emitting a photon before entering into the "hard" process: the incoming $e^- (p)$ emits a photon $gamma (k)$, and the internal electron with momentum $q = p - k$ enters the hard process. In our case, the hard part is $e^+ e^- -> mu^+ mu^-$, but the discussion is general.

#align(center, image("/assets/image-17.png", width: 30%))

The fermion propagator contains a factor of $frac(1, q^2 - m_e^2)$. Let us use light-cone coordinates. We write
$
    p^mu = (p^0, p^1, p^2, p^3) quad -> quad
    p^+ = p^0 + p^3, quad p^- = p^0 - p^3, quad arrow(p)_perp = (p^1, p^2),
$
and we have
$
    p dot q = frac(1, 2) p^+ q^- + frac(1, 2) p^- q^+ - arrow(p)_perp dot arrow(q)_perp.
$
The momenta of the incoming $e^-$ and of the photon in these coordinates are
$
    p &= (p^+ = E + p^3, quad p^- = frac(m_e^2, p^+), quad arrow(p)_perp = 0), \
    k &= (k^+ = (1 - x) p^+, quad k^- = frac(abs(arrow(p)_perp)^2, k^+), quad arrow(p)_perp).
$
From this,
$
    q = (x p^+, quad frac(m_e^2, p^+) - frac(abs(arrow(p)_perp)^2, (1 - x) p^+), quad -arrow(p)_perp).
$
Since the incoming $e^-$ and the outgoing photon are on-shell, the "internal" electron is necessarily off-shell. This is general, consider an ingoing electron with momentum $p_1$ and an outgoing photon with momentum $p_2$. The internal electron has momentum $p_3 = p_1 - p_2$, so:
$
    p_3^2 = (p_1 - p_2)^2 = m_1^2 - 2 p_1 dot p_2,
$
the on shell condition for internal electron only holds for two limites:
$
    p_3^2 -> m_1^2 quad "only if" quad cases(p_1 dot p_2 = 0 quad "(collinear)", p_2 -> 0 quad "(soft)").
$
Therefore, whenever the virtuality of the internal electron is small, namely for collinear and soft radiation, the propagator for the internal electron $p_3$ is very large. These are configurations that 1) dominate, and 2) the enhancement violates the naive counting we had before, since we were only considering a power counting in $alpha$ before, while now we see that kinematic configurations may be enhanced by big ratios of scales.

// === Soft and Collinear Regions

In terms of the previous variables, the virtuality (how on shell it is) of the interal electron is:
$
    q^2 - m_e^2 = -frac(abs(arrow(p)_perp)^2, 1 - x) - (1 - x) m_e^2.
$<eq-virtuality>
Now we discuss the two regions of interest in this expression:

- Soft photon: $p_perp tilde epsilon p^+$ and $1 - x tilde epsilon$ $=>$ virtuality $tilde epsilon$.

- Collinear photon: $x = cal(O) (1)$ and $p_perp tilde epsilon p^+$ $=>$ virtuality $tilde m_e^2$.

For a massive electron, in the collinear region the virtuality is always of order $m_e^2$. Still, if the typical scale of the process is $s >> m_e^2$, this is still a small ratio.

In our case, the soft region is not particularly interesting, since a soft photon emitted from the electron line ($p -> tilde p$) will not change the kinematics at leading order (LO).
#align(center, image("/assets/image-18.png", width: 30%))

 But in the collinear region, where the incoming electron with $p^+$ splits into a photon with $(1 - x) p^+$, $p_perp << p^+$, and an electron with $x p^+$, the energy that enters the hard process is $cal(O) (1)$ different.

 #align(center, image("/assets/image-19.png", width: 60%))

== Correction to the Cross Section

=== Factorization of the Amplitude

The Feynman amplitude for low-virtuality photon emissions has a factorized and universal form:
#align(center, image("/assets/image-20.png", width: 90%))
$
    cal(A) ≃ ("emission vertex") times ("on-shell hard amplitude")
    = cal(A)_"split" times cal(A)_"hard" times frac(1, q^2 - m_e^2).
$
The splitting "amplitude" is independent of the hard process.

A way to see it is to write the internal momentum in terms of an on-shell momentum,
$
    overline(q) = (x p^+, quad frac(m_e^2 + abs(arrow(p)_perp)^2, x p^+), quad -arrow(p)_perp),
$
plus an off-shell correction,
$
    q^mu = overline(q)^mu + frac(q^2 - m_e^2, x p^+) n_-^mu,
$
with $n_-^mu$ being $(0, 1, arrow(0))$, the null vector in the $-$ direction. The full amplitude of the process is:
$
    cal(A) = [cal(M)_"hard"] frac(cancel(q) + m_e, q^2 - m_e^2) [e gamma^mu epsilon_mu^* u(p)]
$
 For low virtuality, $q ≃ overline(q)$. Substituting this in the numerator of the fermion propagator, we can write
$
    cancel(q) + m_e ≃ cancel(overline(q)) + m_e = sum_lambda u_lambda (overline(q)) overline(u)_lambda (overline(q)),
$
using the completeness relation for on-shell momenta. Then, the propagator splits the amplitude in two: the emission vertex, ending with $overline(u)_lambda (overline(q))$, times the hard amplitude with the incoming spinor $u_lambda (overline(q))$, summed over $lambda$.
$
    cal(A) ≃ sum_lambda underbrace([cal(M)_"hard" u_lambda (overline(q))], cal(A)_"hard") frac(1, q^2 - m_e^2) underbrace([overline(u)_lambda (overline(q)) e gamma^mu epsilon_mu^* u(p)], cal(A)_"split")
$
Pictorially:
#align(center, image("/assets/image-21.png", width: 90%))

In the hard process, $arrow(p)_perp$ is small and negligible compared with the other scales. So in the hard part,
$
    overline(q)^mu -> overline(q)^mu_"coll" = (x p^+, 0, 0) quad "if" m_e "is also neglected"
$
is a good approximation.

=== Cross Sections as an Average

We now calculate the splitting amplitudes. 
Just to make the calculation easier, we can take $m_e -> 0$:
$
    cal(A)_"split"^((h)) = e overline(u)_h (overline(q)) gamma^mu u(p) epsilon_mu^* (k).
$
here the $h$ on $cal(A)_"split"^((h))$ stands for the helicity of the outgoing electron (or the incoming one to the hard scattering). The $(+,-)$ under the particle denotes its helicity. 

One can compute explicitly these splitting amplitudes in terms of $x$ and $p_perp$,
$
    cal(A)_"split"^((+)) (e_+ -> gamma_+ e_+) &= sqrt(2) e p_perp^* frac(1, sqrt(x) (1 - x)), quad p_perp^* = abs(p_perp) e^(-i phi), \
    cal(A)_"split"^((-)) (e_+ -> gamma_+ e_-) &prop m_e, \
    cal(A)_"split"^((+)) (e_+ -> gamma_- e_+) &= sqrt(2) e p_perp frac(sqrt(x), 1 - x), quad p_perp = abs(p_perp) e^(i phi), \
    cal(A)_"split"^((-)) (e_+ -> gamma_- e_-) &prop m_e.
$
With this, we can write the cross section for $e^+ e^-$ to produce $mu^+ mu^-$ plus a collinear photon, which might go unobserved along the beam:
$
    sigma(e^+ e^- -> mu^+ mu^- gamma) = frac(1, 2 s) integral d Phi_(mu mu) integral frac(d^3 k, (2 pi)^3 2 E_k) abs(cal(A))^2,
$
$
    cal(A) ≃ cal(A)_"split" times frac(1, q^2 - m_e^2) times cal(A)_"hard"
$
with the photon phase space
$
    integral frac(d^3 k, (2 pi)^3 2 E_k) = frac(d k^+ d^2 p_perp, (2 pi)^3 2 k^+)
    = frac(d x  abs(p_perp) d abs(p_perp) d phi, (2 pi)^3 2 (1 - x)).
$

// === Electron Distribution Function

The splitting amplitude does depend on $p_perp$. But when calculating the hard amplitude, we negelect the $p_perp$, so it won't depend on the perpendicular momentum. But it depends on $x$. We can integrate all varianbles instead of $x$. And the total cross section will take the following form:

$
    sigma(e^+ e^- -> mu^+ mu^- gamma) = integral d x f_e (x) hat(sigma) (e^- e^+ -> mu^+ mu^-).
$

The cross section $hat(sigma) (e^- e^+ -> mu^+ mu^-)$ is the cross section for the hard scattering process, with ingoing electron $(x p^+,0,0)$. We can see that the collinear photon emission can be wiewed as a weight average of the hard scattering cross section, with certain initial energy. 

#remark([
  This picture is quite the same as QCD in low energy and the function $f_e$ is the same as the parton distribution function (PDF) in QCD. In QCD, we have protons scattering each other, which is a combination of quarks and gluons. Here we have a combination of electrons and photons. 
])

// So the $e^-$ in the hard scattering does not have a fixed energy.

The discussion so far is used to compute only part of the "pdf" $f_e$, given by the real photon emission contributions, we may also have a virtual vertex correction to discuss later. Here the real photon emission contribution to $f_e$ is given by:
$
    f_e (x) &= integral frac(abs(p_perp) d abs(p_perp) d phi, (2 pi)^3 2 (1 - x)) dot underbrace((frac(1, q^2 - m_e^2))^2, frac((1 - x)^2, abs(p_perp)^4)) dot underbrace(x, "flux factor") dot 2 e^2 abs(p_perp)^2 (frac(1, x (1 - x)^2) + frac(x, (1 - x)^2)) \
    &= frac(e^2, 8 pi^2) frac(1 + x^2, 1 - x) integral_(m_e^2)^(Q^2) frac(d abs(p_perp)^2, abs(p_perp)^2) integral frac(d phi, 2 pi) \
    &= frac(alpha, 2 pi) frac(1 + x^2, 1 - x) log frac(Q^2, m_e^2).
$<eq-singleemission>
$Q^2$ is the factorization scale. We need a cut off in the phases space of the photon emission to ensure we only consider the colinear region. We may find that this cut off will ensure that the seemingly small correction from radiative emission is actually enhanced.
//  It is the maximal energy up to which we integrate the radiation. 
 For
$
    Q^2 ≃ m_Z^2, quad log frac(Q^2, m_e^2) tilde 25, \
    Q^2 ≃ (10 thin "GeV")^2, quad log frac((10 thin "GeV")^2, m_e^2) tilde 20.
$
So the log is a large number that depends on the kinematical configuration of our scattering. Perturbation theory is then an expansion in $alpha$ (hard expansion), but also in $alpha dot log$. So though $alpha$ is small, the log can be large, and the product $alpha dot log$ may not be small. This is why we need to consider this contribution to the cross section, even though it is a higher order correction.

// #YL([till here])

=== Virtual Correction

We still need to compute the virtual contribution to $f_e$. For example, vertex diagrams:
#align(center, image("/assets/image-22.png", width: 30%))
 However, this can be fixed by requiring that $f_e$ is a probability distribution, so
$
    integral_0^1 d x f_e (x) = 1.
$
Having a virtual correction won't take away energy from the electon, so it only contribute to $x = 1$ point of the distribution. Therefore, we can write:
// The virtual correction shifts the $x = 1$ point,
$
    f_e (x) = f_v delta(1 - x) + frac(alpha, 2 pi) frac(1 + x^2, 1 - x) log frac(Q^2, m_e^2).
$
Therefore, we inverse the relation and get:
$
    f_v = 1 - frac(alpha, 2 pi) log frac(Q^2, m_e^2) integral_0^1 d x frac(1 + x^2, 1 - x).
$
There is a nice way to write this using the plus distributions. Write
$
    1 + x^2 = (1 - x)^2 - 2 (1 - x) + 2,
$
then
$
    integral_0^1 d x frac(1 + x^2, 1 - x) = integral_0^1 d x frac(2, 1 - x) - frac(3, 2).
$
So we write
$
    f_e (x) = delta(1 - x) [1 + frac(alpha, 2 pi) log frac(Q^2, m_e^2) times frac(3, 2)]
    + frac(alpha, 2 pi) frac(1 + x^2, [1 - x]_+) log frac(Q^2, m_e^2),
$<eq-singledf>
where the plus distribution is defined as
$
    integral_0^1 d z g(z) [frac(1, 1 - z)]_+ = integral_0^1 d z frac(g(z) - g(1), 1 - z).
$
Extracting the $alpha$ correction to $f_v$ in this way seems like a trick. However, one could compute it, as it comes from the virtual diagram, as it contributes to $x = 1$. If we were to compute it, we would get the same result above.

In dimensional regularization (dim-reg), the $frac(1, epsilon)$ singularity of the virtual contribution cancels with the $frac(1, epsilon)$ of the collinear one, giving a finite contribution. This cancellation generates the plus distribution, and it is guaranteed by the KLN theorem. 

// Time permitting, we'll revisit this explicitly for QCD.

=== Comparison with Data

Using the above expression for $f_e$, one has
$
    sigma(e^+ e^- -> mu^+ mu^- gamma) = integral d x_1 d x_2 f_e^((e)) (x_1) f_(overline(e))^((overline(e))) (x_2) dot hat(sigma) (e^+ e^- -> mu^+ mu^-),
$
with the partonic center-of-mass energies in the cross section $hat(sigma)$ given by:
$
    hat(s) = x_1 x_2 s.
$
Using this with the partonic cross section we computed before, we get a qualitative matching with data and a much better quantitative comparison.

#align(center, image("/assets/image-23.png", width: 60%))

//  (Figure: the Breit–Wigner (B-W) curve lies well above the data near the peak, while the curve with the $f_e$ convolution reproduces the data.)


== DGLAP Evolution

We can consider the emission of not only one photon, but multiple: (tree) + (one real emission) + (one virtual correction) + (two real emissions) + $dots$ . 

#align(center, image("/assets/image-24.png", width: 90%))

The correction of emitting multipole photons and having multipole vertex corrections is important cause though it is of the order $alpha^n$ but still may be proportional to $log(Q/m_e)$ that will give a large enhancement for this correction. 

The question is how do we calculate all these contributions? We cannot consider all possible diagrams and add up together. But we can make a resumation using the following technique.  

=== Two Photon Emsission

We consider a multiple splitting process, for example, split out two photon from a electron.
#align(center, image("/assets/image-25.png", width: 80%))


- *$p_(2 perp) << p_(1 perp)$ Case*

We now make an assumption that the first splitted out photon have much smaller transverse momentum that the second one. In the labelling of above diagram $p_(2 perp) << p_(1 perp)$. 

In this case, in the perspective of the second photon, the electron after emitting out the first photon is almost on-shell. Remember the virtuality of emitting out a photon is given by @eq-virtuality and is proportional to the transverse momentum of the emitted photon.
$
      q^2 - m_e^2 = -frac(abs(arrow(p)_perp)^2, 1 - x) - (1 - x) m_e^2.
$
Now we treat the electron after the first emission as a on-shell particle, then we can copy the calculation in the above section twice and calculate the effect of emitting out two photons on the full amplitude. 
And as expected it should also give a form of:
$
  sigma  = integral f_e (x) hat(sigma)
$
But now the $f_e$ function is modified. We can make explicit calculation just as @eq-singleemission but now integrating two photons and the result is proportional to:
$
    (frac(alpha, 2 pi))^2 integral_(m^2)^Q frac(d p_(1 perp)^2, p_(1 perp)^2) integral_(m^2)^(p_(1 perp)^2) frac(d p_(2 perp)^2, p_(2 perp)^2)
    = frac(1, 2) (frac(alpha, 2 pi))^2 log^2 frac(Q, m^2).
$
Notice the for the first photon we integrate the transverse momentum from $m^2$ to $p_(1 perp)^2$ this is due to that we assume $p_(2 perp) << p_(1 perp)$. 
We can see this result is proportional to $log^2(Q/m^2)$, which is a large enhancement, so we should keep it in the resummation. 


- *$p_(1 perp) << p_(2 perp)$ Case*

We then consider an opposite case $p_(1 perp) << p_(2 perp)$. We can perform the same calculation as above. But we may find result of the order 
$
  f_e tilde.op alpha^2  log frac(Q, m^2).
$
This is because we don't have a double integral that the upper limit of the second integral is the variable of the first. 

So such term should be negelected in the resummation and won't effect the final result at the leading order. 

Now we can see if we want to consider the leading order contribution of emitting all numbers of photon, the photons emitted should satisfy:
$
  p_(1 perp) >> p_(2 perp) >> p_(3 perp) >> ... >> p_(n perp).
$
where we first emit the n th photon and last emit the 1st photon. 

#remark([
  Here we only discuss the emission of real photons. We will later include effect of vertex corrections and other virtual photon effects. 
])

=== Resumming Multipole Emissions

Now we can do a resummation of all the leading order contributions of emitting multipole photons and other radiative corrections and study their correction to the distribution function $f_e$.

Here is the picture, we imagine a physical electron in QED is a combination of photons and component electrons. We want to get the probability distribution of having a component electron of the momentum fraction $x$, which means the component electron has a momentum $(x p^+,0,0)$ if the physical electron has a momentum $(p^+,0,0)$ (I'm being hand waivey and negelect the electron mass). Given a cut off on the transverse momentum $Q$, we can define two quantity:
$
 & f_(e) (x,Q) quad "probability of having a component electron at fraction" x \
 & f_(gamma) (x,Q) quad "probability of having a photon at fraction" x
$

#remark([
  For photon having a momentum fraction $x$, it means the photon has a momentum $(x p^+,0,0)$ if the physical electron has a momentum $(p^+,0,0)$.
])

One should understand $f_(e) (x,Q) $ as the resummed result of $f_e (x)$ if we consider all possible number of photon emission and radiative corrections.

We want to calculate these function at any $Q$. We can use a trick, cause we notice that the derivative of these function to the cut off transverse momentum $Q$ is known. We consider a slight increase of the cut off $Q -> Q + Delta Q$. With this increase, a new photon may be emitted with the transverse momentum $Q < p_perp < Q+ Delta Q$.

We first calculate the change of $f_gamma (x, Q)$. The differential probability for an electron to split off a photon that carries away a fraction $z$ of its energy is:
$
    frac(alpha, 2 pi) frac(d p_perp^2, p_perp^2) frac(1 + (1 - z)^2, z).
$
#remark([
  I just present this relation, but one can see it really close to the relation in @eq-singleemission. I think it can be derived in a similar style. 
])
Therefore the distribution function at $Q+Delta Q$ can be split into two parts: the original distribution function at $Q$ and the contribution from the new photon emission:
$
    f_gamma (x, Q + Delta Q)
    &= f_gamma (x, Q) + integral_0^1 d x' integral_0^1 d z [frac(alpha, 2 pi) frac(Delta Q^2, Q^2) frac(1 + (1 - z)^2, z)] f_e (x', Q) delta(x - z x') \
    &= f_gamma (x, Q) + frac(Delta Q, Q) integral_x^1 frac(d z, z) [frac(alpha, pi) frac(1 + (1 - z)^2, z)] f_e (frac(x, z), Q).
$
The first term is the original distribution function, and the second term is the contribution from the new photon emission. If we write it into a differential equation, it will be:
$
    frac(d, d log Q) f_gamma (x, Q) = integral_x^1 frac(d z, z) [frac(alpha, pi) frac(1 + (1 - z)^2, z)] f_e (frac(x, z), Q).
$

We also can calculate the change of $f_e (x, Q)$ with the increase of $Q$. Using similar discussions:
$
    frac(d, d log Q) f_e (x, Q) = integral_x^1 frac(d z, z) [frac(alpha, pi) (frac(1 + z^2, (1 - z)_+) + frac(3, 2) delta(1 - z))] f_e (frac(x, z), Q).
$
We naturally include the correction of the vertex correction and other virtual photon effects in the function:
$
  [frac(alpha, pi) (frac(1 + z^2, (1 - z)_+) + frac(3, 2) delta(1 - z))]
$
One can find this exactly the $log (Q/m)$ coefficient in @eq-singledf. We can understand this term given by the differential probability of an electron emit off a photon and become another electron with a new fraction. Our calculation of 1 photon emission is just the a single such process. 

#remark([
  Here I didn't derive in detail this differential equation and justify each equation. However, one can have a feeling of where each term possibly come from. 
])

We define the *splitting functions* as:
$
      P_(e <- e) &= frac(1 + z^2, (1 - z)_+) + frac(3, 2) delta(1 - z), \
    P_(gamma <- e) &= frac(1 + (1 - z)^2, z), \
$
And the above differential equations for the distribution equation can be written as:
$
    frac(d, d log Q) f_gamma (x, Q) &= frac(alpha, pi) integral_x^1 frac(d z, z) P_(gamma <- e) (z) f_e (frac(x, z), Q), \
    frac(d, d log Q) f_e (x, Q) &= frac(alpha, pi) integral_x^1 frac(d z, z) P_(e <- e) (z) f_e (frac(x, z), Q).
$

Then with these differential equations we can solve them with certain initial conditions. A physical initial condition is:
$
  f_e (x, m_e) = delta(1-x) ,quad  f_gamma (x, m_e) = 0
$
Therefore we solve the above equation and get the full resummed distribution function $f_e (x, Q)$ and $f_gamma (x, Q)$ at any scale $Q$. This will lead to the correction including all possible photon emission and radiative corrections to the distribution function.


=== Full QED distribution Function Evolution

In fact there is another effect we need to include, which is the photon splitting into an electron-positron pair. This will give a contribution to the distribution function of the electron.

There are 4 splitting functions:
$
    P_(e <- e) (z) &= frac(1 + z^2, (1 - z)_+) + frac(3, 2) delta(1 - z), \
    P_(gamma <- e) (z) &= frac(1 + (1 - z)^2, z), \
    P_(e <- gamma) (z) &= z^2 + (1 - z)^2, \
    P_(gamma <- gamma) (z) &= -frac(2, 3) delta(1 - z).
$

And the differential equations for the distribution functions:

$
    frac(d, d log Q) f_gamma (x, Q) &= frac(alpha, pi) integral_x^1 frac(d z, z) { P_(gamma <- e) (z) [f_e (frac(x, z), Q) + f_(overline(e)) (frac(x, z), Q)]  + P_(gamma <- gamma) (z) f_gamma (frac(x, z), Q) }, \
    frac(d, d log Q) f_e (x, Q) &= frac(alpha, pi) integral_x^1 frac(d z, z) { P_(e <- e) (z) f_e (frac(x, z), Q) + P_(e <- gamma) (z) f_gamma (frac(x, z), Q) }, \
    frac(d, d log Q) f_(overline(e)) (x, Q) &= frac(alpha, pi) integral_x^1 frac(d z, z) { P_(e <- e) (z) f_(overline(e)) (frac(x, z), Q) + P_(e <- gamma) (z) f_gamma (frac(x, z), Q) }.
$

We can solve them with the initial conditions:

$
    f_e (x, m_e^2) &= delta(1 - x), \
    f_gamma (x, m_e^2) &= 0, \
    f_(overline(e)) (x, m_e^2) &= 0.
$

This will give the full corrections. 

Besides, we can verify that these distributions satisfy the conservation of electron number and momentum:

$
    & integral_0^1 d x (f_e (x, Q) - f_(overline(e)) (x, Q)) = 1\
    & integral_0^1 d x x (f_e (x, Q) + f_(overline(e)) (x, Q) + f_gamma (x, Q)) = 1.
$



// == DGLAP Evolution

// === Splitting Functions

// We can consider the emission of not only one photon, but multiple: (tree) + (one real emission) + (one virtual correction) + (two real emissions) + $dots$ . 

// #align(center, image("/assets/image-24.png", width: 90%))

// We cannot consider all diagrams, but we can resum the contributions from the ones that are log-enhanced.

// Before, we computed the DGLAP splitting function
// $
//     P_(e e) (z) = frac(alpha, 2 pi) [(1 + z^2) [frac(1, 1 - z)]_+ + frac(3, 2) delta(1 - z)],
// $
// after Altarelli, Parisi, and Dokshitzer, Gribov, Lipatov. Notice that the integral vanishes,
// $
//     integral_0^1 d z P_(e e) (z) = 0,
// $
// as it should be to keep
// $
//     integral_0^1 d x f_e (x) = 1.
// $
// The indices in $P_(e e)$ denote the splitting function of an $e^-$ going to an $e^-$ with energy fraction $z$. More explicitly, we write the above as $P_(e <- e) (z)$. At this order, we have
// $
//     P_(gamma <- e) (z) = frac(alpha, 2 pi) frac(1 + (1 - z)^2, z).
// $

// === Evolution Equation

// We add explicitly the $Q^2$ dependence on the probability distributions,
// $
//     f_e^((e)) (x, Q^2),
// $
// denoting the probability to "find" an electron in the hard scattering with energy fraction $x$, when starting with an electron and integrating over photon emission up to $abs(p_perp)^2 = Q^2$.

// If $Q^2 -> Q^2 + Delta Q^2$, we must consider the possibility of emitting an extra photon. This gives
// $
//     f_e^((e)) (x, Q^2 + Delta Q^2)
//     &= f_e^((e)) (x, Q^2) + integral_0^1 d x' integral_0^1 d z frac(Delta Q^2, Q^2) P_(e <- e) (z) f_e^((e)) (x', Q^2) delta(x - z x') \
//     &= f_e^((e)) (x, Q^2) + frac(Delta Q^2, Q^2) integral_x^1 frac(d z, z) P_(e <- e) (z) f_e^((e)) (frac(x, z), Q^2).
// $
// Passing to continuous evolution,
// $
//     frac(d, d log Q^2) f_e^((e)) (x, Q^2) = integral_x^1 frac(d z, z) P_(e <- e) (z) f_e^((e)) (frac(x, z), Q^2).
// $
// Solving this integro-differential equation allows us to resum the radiation of multiple photons from the $e^-$ due to collinear splitting, given that one accompanies it with boundary conditions, i.e.
// $
//     f_e^((e)) (x, m_e^2) = delta(1 - x).
// $

// === QED Evolution with Photon Splitting

// Adding the effect of photon splitting, $gamma -> e^+ e^-$, on top of the collinear radiation allows us to write a closed system of equations for the distributions in QED. Given
// $
//     P_(e <- e) &= frac(1 + z^2, (1 - z)_+) + frac(3, 2) delta(1 - z), \
//     P_(gamma <- e) &= frac(1 + (1 - z)^2, z), \
//     P_(e <- gamma) &= z^2 + (1 - z)^2, \
//     P_(gamma <- gamma) &= -frac(2, 3) delta(1 - z),
// $
// one has
// $
//     frac(d, d log Q) f_gamma (x, Q) &= frac(alpha, pi) integral_x^1 frac(d z, z) [P_(gamma <- e) (z) (f_e (frac(x, z), Q) + f_(overline(e)) (frac(x, z), Q)) + P_(gamma <- gamma) (z) f_gamma (frac(x, z), Q)], \
//     frac(d, d log Q) f_e (x, Q) &= frac(alpha, pi) integral_x^1 frac(d z, z) [P_(e <- e) (z) f_e (frac(x, z), Q) + P_(e <- gamma) (z) f_gamma (frac(x, z), Q)], \
//     frac(d, d log Q) f_(overline(e)) (x, Q) &= frac(alpha, pi) integral_x^1 frac(d z, z) [P_(e <- e) (z) f_(overline(e)) (frac(x, z), Q) + P_(e <- gamma) (z) f_gamma (frac(x, z), Q)],
// $
// with boundary conditions, for the $e^-$ case, given by
// $
//     f_e (x, m_e^2) &= delta(1 - x), \
//     f_gamma (x, m_e^2) &= 0, \
//     f_(overline(e)) (x, m_e^2) &= 0.
// $
// The evolution equations satisfy
// $
//     integral_0^1 d x (f_e (x, Q) - f_(overline(e)) (x, Q)) = 1
// $
// and momentum conservation
// $
//     integral_0^1 d x x (f_e (x, Q) + f_(overline(e)) (x, Q) + f_gamma (x, Q)) = 1.
// $
