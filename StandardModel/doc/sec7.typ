#import "../env/lib.typ": *

= The Higgs Mechanism

// References: Peskin and Schroeder, Chapter 20; Schwartz, Sections 28.3 and 28.4. We use the Minkowski metric $(+,-,-,-)$.

// == Why massive vectors suggest a Higgs description

Gauge transformations describe a redundancy in field variables. For example, configurations related by $A_mu->A_mu+partial_mu alpha$ represent the same local gauge physics when the matter fields are transformed accordingly. The Higgs mechanism uses scalar fields to describe massive vectors within a gauge-invariant theory.

A massive vector has a longitudinal polarisation whose high-energy behaviour is
$
  epsilon_L^mu (p)=frac(p^mu,m)+cal(O)(frac(m,E)).
$

Generic interacting massive-vector theories can then have amplitudes growing with powers of $E/m$. Without the appropriate additional structure, perturbation theory breaks down at a scale parametrically of order
$
  Lambda_"cutoff" ≲ frac(4pi,g)m.
$

This estimate concerns the interacting theories discussed here, not a claim that a free Proca field is inconsistent. In a Higgs theory, relations among masses and couplings supply cancellations in longitudinal-vector scattering compatible with renormalisability.

== The Abelian Higgs model

=== Gauge conventions and the potential

Begin with the normalisation used at the start of the lecture:
$
  cal(L)
  =(D_mu phi)^* D^mu phi-V(phi)
    -frac(1,4e^2)F_(mu nu)(A)F^(mu nu)(A),
$
$
  D_mu=partial_mu-i A_mu,
  quad F_(mu nu)(A)=partial_mu A_nu-partial_nu A_mu,
$
$
  phi->e^(i alpha(x))phi,
  quad A_mu->A_mu+partial_mu alpha.
$

The scalar potential is
$
  V(phi)=-mu^2|phi|^2+lambda|phi|^4,
  quad mu^2>0,
  quad lambda>0.
$

If the quadratic sign is reversed, the perturbative vacuum is $phi=0$: there is a massive charged complex scalar and a massless photon. In the Higgs regime, define
$
  v^2=frac(mu^2,lambda),
  quad V(phi)=lambda(|phi|^2-frac(v^2,2))^2+"constant".
$

In a chosen gauge the vacuum can be represented by $⟨phi⟩=v/sqrt(2)$. This expectation value is gauge dependent; the physical conclusions concern the spectrum and gauge-invariant observables.

=== Polar variables and the gauge-invariant combination

Use
$
  phi(x)=frac(v+rho(x),sqrt(2))e^(i theta(x)/v).
$

The radial field is invariant under the local transformation, while
$
  rho->rho,
  quad theta->theta+v alpha(x).
$

The covariant derivative is
$
  D_mu phi
  &=frac(e^(i theta/v),sqrt(2))
    (partial_mu rho+i frac(v+rho,v)partial_mu theta-i(v+rho)A_mu) \
  &=frac(e^(i theta/v),sqrt(2))
    (partial_mu rho-i(v+rho)(A_mu-frac(partial_mu theta,v))).
$

Thus, dropping a vacuum constant,
$
  cal(L)
  &=frac(1,2)(partial rho)^2
    +frac(1,2)(v+rho)^2
       (A_mu-frac(partial_mu theta,v))
       (A^mu-frac(partial^mu theta,v)) \
    &quad -lambda v^2 rho^2-lambda v rho^3-frac(lambda,4)rho^4
    -frac(1,4e^2)F_(mu nu)(A)F^(mu nu)(A).
$

The combination in the vector term is invariant because
$
  A_mu-frac(partial_mu theta,v)
  ->A_mu+partial_mu alpha
       -frac(partial_mu (theta+v alpha),v)
  =A_mu-frac(partial_mu theta,v).
$

The isolated term $A_mu A^mu$ is not gauge invariant; its completion with $theta$ is. The expansion contains vector-scalar mixing proportional to $A_mu partial^mu theta$.

=== Canonical normalisation and unitary gauge

To read physical masses, introduce the canonically normalised field $B_mu$:
$
  A_mu=e B_mu,
  quad F_(mu nu)(A)=e F_(mu nu)(B).
$

Then
$
  cal(L)
  &=-frac(1,4)F_(mu nu)(B)F^(mu nu)(B)
    +frac(1,2)(partial rho)^2-V(rho) \
    &quad +frac(1,2)(v+rho)^2
       (e B_mu-frac(partial_mu theta,v))
       (e B^mu-frac(partial^mu theta,v)),
$
$
  V(rho)=lambda v^2 rho^2+lambda v rho^3+frac(lambda,4)rho^4.
$

The canonical gauge field transforms as $B_mu->B_mu+partial_mu alpha/e$. Choosing $alpha=-theta/v$ sets
$
  theta'=0,
  quad phi'=frac(v+rho,sqrt(2)),
  quad B'_mu=B_mu-frac(partial_mu theta,e v).
$

This is unitary gauge, locally around the chosen nonzero scalar background. In this gauge, relabelling $B'_mu$ as $B_mu$,
$
  cal(L)_"unitary"
  &=-frac(1,4)F_(mu nu)(B)F^(mu nu)(B)
    +frac(1,2)(partial rho)^2
    +frac(e^2,2)(v+rho)^2 B_mu B^mu \
    &quad -lambda v^2 rho^2-lambda v rho^3-frac(lambda,4)rho^4.
$

There is one massive vector and one physical radial scalar, with
$
  m_B^2=e^2 v^2=frac(e^2 mu^2,lambda),
  quad m_rho^2=2lambda v^2=2mu^2.
$

Thus $m_rho=sqrt(2)mu$. The handwritten $m_rho^2=sqrt(2)mu^2$ confuses a mass with a mass squared. The field rescaling above also explains the otherwise implicit change from $-F^2/(4e^2)$ to $-F^2/4$ in the notes.

=== Interactions and degrees of freedom

Expanding the vector coupling,
$
  frac(e^2,2)(v+rho)^2 B_mu B^mu
  =frac(1,2)m_B^2 B_mu B^mu
    +e^2 v rho B_mu B^mu
    +frac(e^2,2)rho^2 B_mu B^mu.
$

With vertex factors obtained from $i cal(L)_"int"$, the interactions are
$
  cal(V)_(rho B_mu B_nu)
  =2i e^2 v eta_(mu nu)=2i e m_B eta_(mu nu),
$
$
  cal(V)_(rho rho B_mu B_nu)=2i e^2 eta_(mu nu),
  quad cal(V)_(rho rho rho)=-6i lambda v,
  quad cal(V)_(rho rho rho rho)=-6i lambda.
$

For the displayed metric and Lagrangian, the two vector-scalar vertex signs are positive. The negative signs written for them in the handwritten notes are inconsistent with the positive $e^2 (v+rho)^2 B_mu B^mu/2$ term.

The radial scalar is neutral, but its coupling to the vector is fixed by the same parameters that determine the vector mass. These correlations are essential to the high-energy behaviour.

The physical degrees of freedom match:
$
  "unbroken description:" quad 2 " real scalar modes"+2 " vector polarisations"=4,
$
$
  "Higgs description:" quad 1 " real scalar mode"+3 " vector polarisations"=4.
$

The angular field supplies the longitudinal polarisation of the massive vector. It is not an additional physical massless scalar. In the general case, unitary gauge removes the scalar coordinates along the gauge orbit $G/H$; gauge transformations in the stabiliser $H$ remain and may require further gauge fixing.

== A general group $G->H$

Take real scalar components $phi_i$ with kinetic term $frac(1,2)(D_mu phi)_i (D^mu phi)_i$. Use canonical gauge fields and
$
  (D_mu phi)_i
  =partial_mu phi_i-i g A_mu^A (T^A)_(i j)phi_j.
$

Let $bold(v)=⟨bold(phi)⟩$. As in the Goldstone discussion,
$
  T^a bold(v)=0,
  quad T^(hat(a))bold(v)!=0.
$

Define real tangent vectors
$
  bold(w)^A=i T^A bold(v).
$

For a constant vacuum,
$
  D_mu bold(v)=-g A_mu^A bold(w)^A.
$

Hence the scalar kinetic term contains
$
  frac(1,2)(D_mu bold(v)) dot (D^mu bold(v))
  =frac(1,2)A_mu^A (M^2)_(A B)A^(B mu),
$
$
  (M^2)_(A B)=g^2 bold(w)^A dot bold(w)^B.
$

This is a positive semidefinite Gram matrix. Unbroken generators have $bold(w)^a=0$. On the broken subspace, the vectors are independent and the mass matrix has full rank:
$
  "rank"(M^2)=dim(G)-dim(H).
$

Therefore the tree-level vector spectrum contains
$
  dim(H) " massless vectors",
  quad (dim(G)-dim(H)) " massive vectors".
$

The Goldstone fields along the gauge orbit become their longitudinal modes. Other scalar directions remain physical. Their masses depend on the potential; the removal of gauge Goldstones does not rule out additional physical massless scalars from other symmetries or flat directions.

If there are $n$ real scalar components and $r=dim(G)-dim(H)$ broken gauge directions, the degree count is
$
  2dim(G)+n
  =2dim(H)+3r+(n-r).
$

== Example: an $"SO"(3)$ real triplet

=== Generators, Lagrangian, and the vacuum

Let
$
  bold(phi)=vec(phi_1,phi_2,phi_3).
$

Use real antisymmetric generators $(t_A)_(i j)=epsilon_(A i j)$, for example
$
  t_3=mat(0,1,0;-1,0,0;0,0,0).
$

Hermitian generators are $T_A=-i t_A$. The covariant derivative can be written in either convention:
$
  D_mu bold(phi)
  =partial_mu bold(phi)-e A_mu^A t_A bold(phi)
  =partial_mu bold(phi)-i e A_mu^A T_A bold(phi).
$

With canonical gauge kinetic terms,
$
  cal(L)
  =-frac(1,4)F_(mu nu)^A F^(A mu nu)
    +frac(1,2)D_mu bold(phi) dot D^mu bold(phi)-V(bold(phi)),
$
$
  F_(mu nu)^A
  =partial_mu A_nu^A-partial_nu A_mu^A
    +e epsilon^(A B C)A_mu^B A_nu^C,
$
$
  V(bold(phi))
  =-frac(m^2,2)bold(phi)^2+frac(lambda,8)(bold(phi)^2)^2,
  quad m^2>0,
  quad lambda>0.
$

For a nonzero extremum,
$
  frac(partial V,partial phi_i)
  =(-m^2+frac(lambda,2)bold(phi)^2)phi_i=0,
$
$
  bold(v)^2=v^2=frac(2m^2,lambda).
$

The power of $lambda$ is in the denominator; this follows from the potential and corrects the handwritten vacuum relation. The minimum can also be written as $m^2/2=lambda v^2/4$.

The possible vacuum representatives form $S^2$. Choose
$
  bold(v)=vec(0,0,v),
  quad "SO"(3)->"SO"(2)≃"U"(1).
$

The generators $t_1,t_2$ are broken and $t_3$ is unbroken. In a gauge theory, these different orientations are gauge-related vacuum representatives.

=== Unitary gauge and the spectrum

Locally, a general fluctuation can be parametrised as
$
  bold(phi)
  =e^(xi_1 t_1+xi_2 t_2)vec(0,0,1)(v+sigma)
  =R(xi_1,xi_2)vec(0,0,1)(v+sigma).
$

The dimensionless coordinates $xi_1,xi_2$ describe the gauge-orbit directions. Unitary gauge sets them to zero:
$
  xi_1=xi_2=0,
  quad bold(phi)=vec(0,0,v+sigma).
$

The covariant derivative then gives
$
  D_mu bold(phi)
  =vec(e(v+sigma)A_mu^2,-e(v+sigma)A_mu^1,partial_mu sigma),
$
$
  frac(1,2)(D_mu bold(phi)) dot (D^mu bold(phi))
  =frac(1,2)(partial sigma)^2
    +frac(e^2,2)(v+sigma)^2
       (A_mu^1 A^(1 mu)+A_mu^2 A^(2 mu)).
$

The scalar kinetic term is positive in the metric convention used here. The negative sign on this term in the handwritten unitary-gauge expression is a typo.

Subtracting the vacuum energy,
$
  V(v+sigma)-V(v)
  =frac(lambda,8)(2v sigma+sigma^2)^2
  =frac(lambda v^2,2)sigma^2
    +frac(lambda v,2)sigma^3+frac(lambda,8)sigma^4.
$

Thus
$
  cal(L)_"unitary"
  &=-frac(1,4)F_(mu nu)^A F^(A mu nu)
    +frac(1,2)(partial sigma)^2 \
    &quad +frac(e^2,2)(v+sigma)^2
       (A_mu^1 A^(1 mu)+A_mu^2 A^(2 mu)) \
    &quad -frac(lambda v^2,2)sigma^2
    -frac(lambda v,2)sigma^3-frac(lambda,8)sigma^4.
$

The fields $A_mu^1,A_mu^2$ have equal mass. Combine them into charged vector fields of the residual $"U"(1)$:
$
  W_mu^±=frac(A_mu^1±i A_mu^2,sqrt(2)).
$

Their charge labels depend on the convention for the residual generator, and their masses are
$
  m_W^2=e^2 v^2,
  quad m_(A^3)=0,
  quad m_sigma^2=lambda v^2=2m^2.
$

The remaining massless gauge field $A_mu^3$ plays the role of a photon. There are two massive charged vectors and one massive radial scalar. The radial coupling to the vectors is fixed by the mass term:
$
  frac(e^2,2)(v+sigma)^2
    (A_mu^1 A^(1 mu)+A_mu^2 A^(2 mu))
  =m_W^2 (1+frac(sigma,v))^2 W_mu^+ W^(-mu).
$

Finally, the physical degrees of freedom match the original description:
$
  3 times 2+3=2 times 3+2+1=9.
$
