#import "../env/lib.typ": *

// = Intertwiners to Conformal Blocks
//
// To understand the crossing properties of Virasoro or more general
// Kac-Moody (KM) conformal blocks, we need tools for calculating or at
// least representing these special functions. The Chiral Vertex Operator
// (CVO) construction is a powerful method for doing this.
//
// Modernly, mathematicians may prefer some more abstract construction
// (VOA and intertwiners) and CVO are not quite commonly mentioned.
// However, for physicist, I think its an important tool for
// understanding the structure of conformal blocks and their crossing
// properties.
//
// == BPZ Conformal Blocks
//
// Let's first review the basic definition of BPZ conformal blocks.
// Mathematicians have generalized this definition to more general
// Riemann surfaces, but as far as we concern in this note, we only need
// definitions on punctured spheres and torus.
//
// === 4-Punctured Sphere Blocks
//
//
//
// === Torus 1 Point Blocks
//
//
//
//
// == Chiral Vertex Operators
//
// To calculate the BPZ conformal blocks, definition is hard to use and
// not very efficient for generalization. That's why the Chiral Vertex
// Operator (CVO) construction is introduced.
//
// === Construction of CVO
//
//
//
// === Duality Relations
//
//
// == Intertwiner Reformulation


// #set page(margin: (x: 2.2cm, y: 2cm))
// #set text(size: 10.5pt)
// #set par(justify: true, leading: 0.72em)
//
// #show heading.where(level: 1): set text(
//   size: 18pt,
//   weight: "bold",
// )
// #show heading.where(level: 2): set text(
//   size: 14pt,
//   weight: "bold",
// )
// #show heading.where(level: 3): set text(
//   size: 11.5pt,
//   weight: "bold",
// )

= Chiral vertex operators and duality matrices

The purpose of a chiral vertex operator (CVO) is to isolate the
holomorphic, representation-theoretic part of a vertex operator. The
CVO is powerful because it allows us to control the behavior of
conformal blocks algebraically, without detailed calculation of the
exact function.

== Chiral Vertex Operators

Let $cal(H)_i$ denote an irreducible module of the chiral algebra.

=== Virasoro CVO
If we assume the chiral algebra to be Virasoro, then we can understand
it as Verma modules (Mod out null vectors). For $beta in cal(H)_j$,
define

$
    Phi_(i k)^(j,beta)(z):
    cal(H)_k arrow.r cal(H)_i .
$

For the highest-weight vector $beta=ket(j)$, global conformal
invariance fixes the primary matrix element to be

$
    bra(i)Phi_(i k)^(j)(z)ket(k)
    =
    norm(Phi_(i k)^j)
    z^(-(Delta_j+Delta_k-Delta_i)).
$

All descendant matrix elements follow from the Ward identity

$
    [L_n, Phi_(i k)^(j,beta)(z)]
    =
    (
        z^(n+1) partial_z
        +
        (n+1) z^n Delta(beta)
    )
    Phi_(i k)^(j,beta)(z)
$

when $beta$ is primary, together with contour insertions for
descendants. If

$
    beta=L_(-n_1) dots L_(-n_s) ket(j),
$

one may write schematically

$
    Phi_(i k)^(j,beta)(z)
    =
    product_(a=1)^s integral.cont d xi_a
    (xi_a-z)^(1-n_a)
    T(xi_a)
    Phi_(i k)^j (z).
$
//
// The operator must descend from the Verma module to the irreducible
// quotient. Consequently every null vector must decouple. This forces
// some couplings to vanish and defines the fusion multiplicities
//
// $
//     N_(j k)^i = dim cal(V)_(j k)^i,
// $
//
// where $cal(V)_(j k)^i$ is the space of admissible three-point
// couplings.
//
// #align(
//     center,
//     pants-vertex(labels: ($j$, $k$, $i$)),
// )
//
// #exercise("2.1", "Null vectors at work", [
//
//     (a) If $phi$ has non-zero conformal weight, show that the vacuum
//     null vector $L_(-1)ket(0)=0$ forces
//
//     $
//         norm(Phi_(0 0)^phi)=0.
//     $
//
//     (b) In the Ising model, use the level-two null vector of $psi$ to
//     show
//
//     $
//         norm(Phi_(psi psi)^psi)=0.
//     $
// ])
//
// #solution([
//     For (a), translation invariance and the vacuum null vector give
//
//     $
//         0
//         =
//         bra(0)[L_(-1),Phi_(0 0)^phi (z)]ket(0)
//         =
//         partial_z
//         bra(0)Phi_(0 0)^phi (z)ket(0).
//     $
//
//     Thus the one-point matrix element is constant. Scaling covariance
//     gives the same matrix element as
//
//     $
//         C z^(-Delta_phi).
//     $
//
//     For $Delta_phi != 0$, both statements are compatible only when
//     $C=0$.
//
//     For (b), the null-vector differential equation is the BPZ equation
//     for a three-point block. Its indicial equation allows only the
//     identity in $psi times psi$. Inserting the candidate intermediate
//     representation $psi$ gives a non-zero coefficient multiplying the
//     three-point constant. Hence
//
//     $
//         C_(psi psi psi)
//         =
//         norm(Phi_(psi psi)^psi)
//         =
//         0,
//     $
//
//     equivalently
//
//     $
//         psi times psi = 1.
//     $
//
//     With ordinary, undivided Virasoro descendants the standard Ising
//     null vector is
//
//     $
//         (
//             L_(-2)
//             -
//             3/4 L_(-1)^2
//         )
//         ket(psi)
//         =
//         0.
//     $
//
//     The scanned lecture prints $3/2$. That value corresponds to a
//     divided-power normalization of the level-two descendant, or else
//     is a factor-of-two typo.
// ])
//
// For an affine Lie algebra $hat(g)$, let $W^i subset cal(H)_i$ be the
// finite-dimensional ground-state representation. A primary three-point
// coupling is an invariant tensor
//
// $
//     t
//     in
//     op("Inv")(
//         (W^i)^*
//         ⊗
//         W^j
//         ⊗
//         W^k
//     ),
// $
//
// and null-vector decoupling selects the subspace
//
// $
//     cal(V)_(j k)^i
//     subset
//     op("Inv")(
//         (W^i)^*
//         ⊗
//         W^j
//         ⊗
//         W^k
//     ).
// $
//
// Unlike Virasoro minimal models, $N_(j k)^i$ may be larger than one and
// the representations need not be self-conjugate. The vacuum obeys
//
// $
//     N_(i 0)^j=delta_i^j,
//     quad
//     N_(i j)^0=delta_(overline(i),j).
// $
//
// == Fusion and Braiding of Conformal Blocks
//
// === braiding matrix
//
// In a fixed channel, a four-point block is a matrix element of two
// CVOs:
//
// $
//     cal(F)_p^(i j k l)(z_2,z_3)
//     =
//     bra(i)
//     Phi_(i p)^j(z_2)
//     Phi_(p l)^k(z_3)
//     ket(l).
// $
//
// #align(
//     center,
//     four-block(
//         channel: "s",
//         labels: ($i$, $l$, $j$, $k$),
//         internal: $p$,
//     ),
// )
//
// In a diagonal theory the full correlator is a single-valued
// sesquilinear combination
//
// $
//     chevron.l
//     phi^i|
//     phi^j (z_2)
//     phi^k (z_3)
//     |phi^l chevron.r
//     =
//     sum_p d_p abs(cal(F)_p)^2.
// $
//
// Exchanging the two middle fields gives another basis of the same space
// of blocks. Therefore
//
// $
//     Phi_(i p)^j(z_1)
//     Phi_(p l)^k(z_2)
//     =
//     sum_q
//     B_(p q)
//     mat(
//         delim: "[",
//         j, k;
//         i, l
//     )
//     Phi_(i q)^k(z_2)
//     Phi_(q l)^j(z_1).
// $
//
// The blocks have branch cuts. The overlap of the two domains has two
// connected components, so in general there are two matrices $B(+)$ and
// $B(-)$, corresponding to
//
// $
//     Im(z_1-z_2)>0
//     quad "and" quad
//     Im(z_1-z_2)<0.
// $
//
// #exercise("2.2", "A linear-algebra fact", [
//
//     Suppose $f_i,g_i$ and $h_a,k_a$ are linearly independent analytic
//     functions and
//
//     $
//         sum_(i=1)^N f_i (x)g_i (y)
//         =
//         sum_(a=1)^M h_a (x)k_a (y).
//     $
//
//     Show that $N=M$ and, for an invertible matrix $A$,
//
//     $
//         bold(f)=A bold(h),
//         quad
//         bold(g)=(A^(-1))^T bold(k).
//     $
// ])
//
// #solution([
//     The displayed kernel defines a finite-rank element of
//
//     $
//         cal(O)(X) ⊗ cal(O)(Y).
//     $
//
//     Apply linear functionals on the $y$-space that are dual to the
//     independent family $g_i$. Every $f_i$ lies in $op("span"){h_a}$.
//     Reversing the argument gives the opposite inclusion. Therefore the
//     two spans agree and $N=M$.
//
//     Writing $bold(f)=A bold(h)$ and substituting into the kernel gives
//
//     $
//         A^T bold(g)=bold(k),
//     $
//
//     hence
//
//     $
//         bold(g)=(A^(-1))^T bold(k).
//     $
// ])
//
// #exercise("2.3", "Relation to BPZ conformal blocks", [
//
//     Show that CVO matrix elements give the same conformal blocks as
//     the BPZ definition.
// ])
//
// #solution([
//     CVO matrix elements satisfy the conformal Ward identities because
//     of the Virasoro commutator. They satisfy every null-vector
//     differential equation because the CVO is defined on irreducible
//     modules. Their OPE asymptotic as two punctures collide is fixed by
//     the intermediate highest weight $p$.
//
//     Conversely, a BPZ solution with this asymptotic determines all
//     descendant coefficients recursively from the Ward identities. It
//     therefore reconstructs the matrix element of
//
//     $
//         Phi_(i p)^j Phi_(p l)^k.
//     $
//
//     The two definitions have the same equations, boundary conditions,
//     and dimension, so they are canonically the same space.
// ])
//
// For non-trivial multiplicities, braiding is the linear isomorphism
//
// $
//     B_(p q)
//     mat(
//         delim: "[",
//         j, k;
//         i, l
//     ):
//     cal(V)_(j p)^i
//     ⊗
//     cal(V)_(k l)^p
//     arrow.r
//     cal(V)_(k q)^i
//     ⊗
//     cal(V)_(j l)^q.
// $
//
// === fusion matrix
//
// The CVO OPE changes the intermediate channel. With $K$ a basis of
// $cal(H)_k$,
//
// $
//     Phi_(l p)^i (z_1)
//     Phi_(p r)^j (z_2)
//     =
//     sum_k
//     F_(p k)
//     mat(
//         delim: "[",
//         i, j;
//         l, r
//     )
//     sum_(K in cal(H)_k)
//     Phi_(l r)^(k,K) (z_2)
//     bra(K)
//     Phi_(k j)^i (z_1-z_2)
//     ket(j).
// $
//
// On four-point blocks, this is the change of pants decomposition
//
// $
//     #four-block(
//         channel: "s",
//         labels: ($i$, $r$, $l$, $j$),
//         internal: $p$,
//         scale: 0.47,
//     )
//     =
//     sum_q
//     F_(p q)
//     mat(
//         delim: "[",
//         i, j;
//         l, r
//     )
//     #four-block(
//         channel: "t",
//         labels: ($i$, $r$, $l$, $j$),
//         internal: $q$,
//         scale: 0.47,
//     ).
// $
//
// In the presence of multiplicities,
//
// $
//     F_(p q)
//     mat(
//         delim: "[",
//         j, k;
//         i, l
//     ):
//     cal(V)_(j p)^i
//     ⊗
//     cal(V)_(k l)^p
//     arrow.r
//     cal(V)_(q l)^i
//     ⊗
//     cal(V)_(j k)^q.
// $
//
// #exercise("2.4", "Defining the F matrix", [
//
//     Derive the OPE above from translation and scale covariance, and
//     show that its representation-theoretic coefficient is the same $F$
//     that changes the four-point channel.
// ])
//
// #solution([
//     Insert a complete set of states between the two operators after
//     fusing the punctures $z_1$ and $z_2$. Translation invariance makes
//     the coefficient depend only on
//
//     $
//         z_12=z_1-z_2.
//     $
//
//     Scaling fixes its power for every descendant. The Ward identities
//     then identify the coefficient with the three-point matrix element
//
//     $
//         bra(K)
//         Phi_(k j)^i (z_12)
//         ket(j).
//     $
//
//     Only the finite-dimensional choice of an admissible intermediate
//     coupling is left undetermined. Compose the OPE with a third CVO.
//     Braiding the insertions before or after performing the OPE must
//     produce the same block. Thus the remaining coefficient is
//     independent of descendants and is precisely the change-of-basis
//     matrix between the two sewings, namely $F_(p k)$.
// ])
//
// == Fusion-rule algebra
//
// Since $B$ and $F$ are isomorphisms, the dimensions of their source and
// target spaces agree:
//
// $
//     N_(j p)^i N_(k l)^p
//     =
//     N_(k p)^i N_(j l)^p
// $
//
// after summing over $p$ for braiding, and
//
// $
//     sum_p
//     N_(j p)^i
//     N_(k l)^p
//     =
//     sum_q
//     N_(q l)^i
//     N_(j k)^q
// $
//
// for fusing.
//
// #exercise("2.5", "Fusion-rule algebra", [
//
//     Let
//
//     $
//         (phi_k)^i_j=N_(k j)^i.
//     $
//
//     Show that the matrices $phi_k$ form a commutative associative
//     algebra.
// ])
//
// #solution([
//     Braiding gives
//
//     $
//         N_(i j)^k=N_(j i)^k,
//     $
//
//     hence commutativity. The associativity equality above is exactly
//     equality of the multiplicity of $l$ in
//
//     $
//         (i times j) times k
//     $
//
//     and in
//
//     $
//         i times (j times k).
//     $
//
//     In matrix form,
//
//     $
//         phi_i phi_j
//         =
//         sum_k N_(i j)^k phi_k,
//         quad
//         phi_i phi_j=phi_j phi_i,
//         quad
//         phi_0=1.
//     $
//
//     Non-negative integral structure constants and
//
//     $
//         N_(i j)^0=delta_(overline(i),j)
//     $
//
//     make this a based fusion ring.
// ])
//
// #exercise("2.6", "Examples of fusion-rule algebras", [
//
//     (a) Rational torus.
//
//     (b) Ising and rank-three self-conjugate fusion rings.
//
//     (c) $upright("SU")(2)_k$.
//
//     (d) $upright("SU")(3)_2$.
// ])
//
// #solution([
//     *(a) Rational torus.*
//
//     Label primaries by $a in ZZ_N$. Momentum conservation gives
//
//     $
//         phi_a phi_b
//         =
//         phi_(a+b mod N),
//     $
//
//     so the fusion ring is the group ring $ZZ[ZZ_N]$, often abbreviated
//     as the $ZZ_N$ fusion algebra.
//
//     *(b) Ising.*
//
//     $
//         psi^2=1,
//         quad
//         psi sigma=sigma,
//         quad
//         sigma^2=1+psi.
//     $
//
//     More generally, for three self-dual basis elements $1,x,y$,
//     Frobenius reciprocity forces the form
//
//     $
//         x^2=1+a x+b y,
//         quad
//         x y=b x+c y,
//         quad
//         y^2=1+c x+d y,
//     $
//
//     with
//
//     $
//         a,b,c,d in ZZ_(>=0).
//     $
//
//     Associativity is equivalent to
//
//     $
//         b^2+c^2=1+a c+b d.
//     $
//
//     This classifies the rank-three *based rings* up to
//     $x arrow.l.r y$. Additional $F,B,S$ consistency is needed for an
//     actual RCFT.
//
//     Familiar realizable examples include:
//
//     - Ising: $(a,b,c,d)=(0,0,1,0)$;
//     - the $op("Rep")(S_3)$ ring: $(a,b,c,d)=(0,0,1,1)$;
//     - the $upright("SO")(3)_5$ ring: $(a,b,c,d)=(1,1,1,0)$.
//
//     *(c) $upright("SU")(2)_k$.*
//
//     Integrable spins are
//
//     $
//         ell=0,1/2,dots,k/2.
//     $
//
//     Ordinary Clebsch–Gordan addition is truncated by the affine null
//     vector, giving
//
//     $
//         phi_(ell_1) phi_(ell_2)
//         =
//         sum_(
//         ell=abs(ell_1-ell_2)
//         )^(
//         min(
//             ell_1+ell_2,
//             k-ell_1-ell_2
//         )
//         )
//         phi_ell,
//     $
//
//     where $ell$ increases in unit steps. The second upper bound is the
//     affine Weyl reflection of the forbidden representations beyond
//     level $k$.
//
//     *(d) $upright("SU")(3)_2$.*
//
//     The six primaries are
//
//     $
//         1,
//         3,
//         overline(3),
//         6,
//         overline(6),
//         8.
//     $
//
//     The complete multiplication table is
//
//     #block(
//         breakable: false,
//         table(
//             columns: 7,
//             align: center,
//             inset: 4pt,
//             stroke: 0.4pt,
//
//             [*times*],
//             [$1$],
//             [$3$],
//             [$overline(3)$],
//             [$6$],
//             [$overline(6)$],
//             [$8$],
//
//             [$1$],
//             [$1$],
//             [$3$],
//             [$overline(3)$],
//             [$6$],
//             [$overline(6)$],
//             [$8$],
//
//             [$3$],
//             [$3$],
//             [$6+overline(3)$],
//             [$1+8$],
//             [$8$],
//             [$overline(3)$],
//             [$3+overline(6)$],
//
//             [$overline(3)$],
//             [$overline(3)$],
//             [$1+8$],
//             [$overline(6)+3$],
//             [$3$],
//             [$8$],
//             [$overline(3)+6$],
//
//             [$6$],
//             [$6$],
//             [$8$],
//             [$3$],
//             [$overline(6)$],
//             [$1$],
//             [$overline(3)$],
//
//             [$overline(6)$],
//             [$overline(6)$],
//             [$overline(3)$],
//             [$8$],
//             [$1$],
//             [$6$],
//             [$3$],
//
//             [$8$],
//             [$8$],
//             [$3+overline(6)$],
//             [$overline(3)+6$],
//             [$overline(3)$],
//             [$3$],
//             [$1+8$],
//         ),
//     )
//
//     Here $6$ is an order-three simple current. In particular,
//
//     $
//         8 times 8=1+8,
//     $
//
//     so
//
//     $
//         N_(8 8)^8=1
//     $
//
//     rather than the classical tensor-product multiplicity two.
// ])
//
// == Monodromy and the vacuum leg
//
// Taking $z_1$ once counterclockwise around $z_2$ performs two
// exchanges. Thus the monodromy is represented by a product of two $B$
// matrices.
//
// #exercise("2.7", "Monodromy of the blocks", [
//
//     Show that analytic continuation along a full loop gives
//
//     $
//         cal(F)_p^(i j k l)(
//             gamma(2 pi),
//             z_2
//         )
//         =
//         sum_q
//         (
//             B
//             mat(
//                 delim: "[",
//                 k, j;
//                 i, l
//             )
//             B
//             mat(
//                 delim: "[",
//                 j, k;
//                 i, l
//             )
//         )_(p q)
//         cal(F)_q^(i j k l)(
//             gamma(0),
//             z_2
//         ).
//     $
// ])
//
// #solution([
//     On the upper half of the loop, $z_1$ crosses $z_2$ using the
//     chosen $B(+)$ continuation and the ordering becomes $k,j$. On the
//     lower half it must be exchanged back, now using the $B$ matrix
//     appropriate to the reversed ordering.
//
//     Summing over the intermediate channel after the first exchange
//     gives exactly the displayed matrix product. This is $B^2$ only
//     when the suppressed external labels and the two branch conventions
//     make the two $B$ matrices identical.
// ])
//
// #exercise("2.8", "B and F with the identity", [
//
//     Evaluate the special cases in which one external representation is
//     the vacuum. Define
//
//     $
//         Omega_(j k)^i
//         :=
//         B
//         mat(
//             delim: "[",
//             i, j;
//             0, k
//         ):
//         cal(V)_(j k)^i
//         arrow.r
//         cal(V)_(k j)^i
//     $
//
//     and determine its square.
// ])
//
// #solution([
//     The vacuum fusion rules
//
//     $
//         0 times a=a
//     $
//
//     fix every channel touching a vacuum leg. After choosing the
//     canonical unit normalization, an $F$ move containing a vacuum
//     trivalent vertex is the corresponding identity map; the only
//     entries are Kronecker deltas fixing the allowed intermediate
//     labels.
//
//     $Omega_(j k)^i$ exchanges the two non-vacuum legs of a three-point
//     block. Doing it twice rotates the local coordinate through $2 pi$.
//     Therefore
//
//     $
//         (Omega_(j k)^i)^2
//         =
//         exp(
//             2 pi i(
//                 Delta_j
//                 +
//                 Delta_k
//                 -
//                 Delta_i
//             )
//         )
//         1,
//     $
//
//     and, on a one-dimensional coupling space,
//
//     $
//         Omega_(j k)^i
//         =
//         xi_(j k)^i
//         exp(
//             pi i(
//                 Delta_j
//                 +
//                 Delta_k
//                 -
//                 Delta_i
//             )
//         ),
//         quad
//         xi_(j k)^i in {+1,-1}.
//     $
//
//     For ordinary $upright("SU")(2)$ Clebsch–Gordan conventions,
//     exchanging the two incoming legs gives
//
//     $
//         xi_(j k)^i=(-1)^(j+k-i),
//     $
//
//     equivalently the permutation sign of the invariant three-tensor.
//
//     The scan prints $(-1)^(2(i+j+k))$. For every admissible
//     $upright("SU")(2)$ triple that expression is identically $+1$, so
//     it cannot encode the claimed symmetric/antisymmetric distinction
//     and should be treated as a typo.
// ])
//
// == Mathematical Definition of a CVO
//
// The CVO is more intrinsically a single intertwiner associated with a
// three-holed sphere:
//
// $
//     I_z in cal(V)_(j k)^i:
//     cal(H)_j
//     ⊗
//     cal(H)_k
//     arrow.r
//     cal(H)_i.
// $
//
// Put the outgoing circle at infinity and the incoming circles at $z$
// and $0$. Contour deformation gives
//
// $
//     L_n^(infinity)
//     =
//     L_n(0)
//     +
//     sum_(m=0)^infinity
//     binom(n+1, m)
//     z^(n+1-m)
//     L_(m-1)(z).
// $
//
// Equivalently the Virasoro algebra acts on the tensor product through
// the $z$-dependent coproduct
//
// $
//     Delta_z (L_n)
//     =
//     1 ⊗ L_n
//     +
//     sum_(m=0)^infinity
//     binom(n+1, m)
//     z^(n+1-m)
//     L_(m-1) ⊗ 1.
// $
//
// The intertwining and translation conditions are
//
// $
//     L_n I_z (beta ⊗ gamma)
//     =
//     I_z (
//         Delta_z (L_n)
//         (beta ⊗ gamma)
//     ),
// $
//
// $
//     partial_z I_z (beta ⊗ gamma)
//     =
//     I_z (
//         L_(-1)beta
//         ⊗
//         gamma
//     ).
// $
//
// Finally,
//
// $
//     I_z(beta ⊗ dot)
//     =
//     Phi_(i k)^(j,beta)(z).
// $
//
// #exercise("2.9", "Equivalence of the two definitions", [
//
//     Prove that the family of operators $Phi_(i k)^(j,beta)(z)$ and the
//     pair-of-pants intertwiner $I_z$ are equivalent definitions.
// ])
//
// #solution([
//     Given $I_z$, define
//
//     $
//         Phi^(j,beta)(z)gamma
//         =
//         I_z (beta ⊗ gamma).
//     $
//
//     The intertwining equation gives the Virasoro Ward identity, and
//     the translation equation gives the $L_(-1)$ descendant rule and
//     the full $z$ dependence. Thus one recovers the local CVO
//     definition.
//
//     Conversely, if $Phi^(j,beta)(z)$ is linear in $beta$, define
//
//     $
//         I_z(beta ⊗ gamma)
//         =
//         Phi^(j,beta)(z)gamma.
//     $
//
//     The commutator and descendant relations imply the intertwining and
//     translation equations. The two constructions are inverse,
//     including null-vector quotients, so their finite-dimensional
//     spaces of solutions are naturally isomorphic.
// ])
//
// == Sewing, arbitrary surfaces, and the S move
//
// For a four-holed sphere, the space of blocks can be decomposed in
// different ways:
//
// $
//     cal(V)_(j k l)^i
//     ≅
//     plus.o_p
//     cal(V)_(j p)^i
//     ⊗
//     cal(V)_(k l)^p
//     ≅
//     plus.o_q
//     cal(V)_(q l)^i
//     ⊗
//     cal(V)_(j k)^q.
// $
//
// The two decompositions are two pants decompositions of the same
// intrinsic vector space; $F$ is their transition map.
//
// More generally, thickening a trivalent dual graph gives a surface, and
// every internal edge carries a representation summed over when the two
// adjacent pairs of pants are sewn.
//
// Sewing two legs of a CVO produces a one-holed torus. A torus one-point
// block is
//
// $
//     chi_i^(j,beta)(z|tau)
//     =
//     op("Tr")_(cal(H)_i)
//     (
//         q^(L_0-c/24)
//         Phi_(i i)^(j,beta)(z)
//     )
//     (d z)^(Delta(beta)),
//     quad
//     q=exp(2 pi i tau).
// $
//
// The modular $S$ transformation exchanges the two elementary torus
// sewings:
//
// #align(
//     center,
//     table(
//         columns: 3,
//         align: horizon,
//         stroke: none,
//         inset: 7pt,
//
//         torus-block(
//             channel: "a",
//             external: $j$,
//             internal: $i$,
//         ),
//
//         [$arrow.l.r$],
//
//         torus-block(
//             channel: "b",
//             external: $j$,
//             internal: $i'$,
//         ),
//     ),
// )
//
// $
//     S(j):
//     plus.o_i cal(V)_(j i)^i
//     arrow.r
//     plus.o_i cal(V)_(j i)^i.
// $
//
// Together with braiding and twists, all changes of sewing are generated
// by the four-holed-sphere $F$ move and the one-holed-torus $S$ move. In
// CVO language one usually keeps $B$ explicitly as well.
//
// #exercise("2.10", "The two-point torus S move", [
//
//     Decompose the modular $S$ transformation of a torus two-point
//     block into simple moves.
// ])
//
// #solution([
//     First use $F$ to fuse the two external insertions into an
//     intermediate channel $p$. The surface is then a one-point torus,
//     so apply the elementary one-point matrix $S(p)$. Finally undo the
//     fusion with $F^(-1)$.
//
//     Hence, in the convention where $F$ maps the original two-point
//     basis to the fused basis,
//
//     $
//         S(j_1,j_2)
//         =
//         F^(-1)
//         (
//             plus.o_p S(p) ⊗ 1
//         )
//         F.
//     $
//
//     If the opposite direction is chosen for the definition of $F$, the
//     same geometric sequence is written
//
//     $
//         F(S ⊗ 1)F^(-1).
//     $
//
//     The invariant geometric content is
//
//     #align(
//         center,
//         [
//             *fuse*
//             $arrow.r$
//             *apply the elementary torus* $S$
//             $arrow.r$
//             *unfuse*.
//         ],
//     )
// ])
//
// == Logical summary
//
// #enum(
//     [
//         Null-vector decoupling selects the finite coupling spaces
//         $cal(V)_(j k)^i$ and hence the fusion rules.
//     ],
//     [
//         Compositions of CVOs give bases of conformal blocks associated
//         with pants decompositions.
//     ],
//     [
//         The matrices $B$ and $F$ compare different orderings and
//         sewings; their existence already implies a commutative
//         associative fusion ring.
//     ],
//     [
//         The coordinate-independent CVO is an intertwiner for the
//         deformed coproduct $Delta_z$ of the chiral algebra.
//     ],
//     [
//         Sewing produces higher-point and higher-genus blocks; the
//         elementary torus change of sewing is $S$.
//     ],
// )
