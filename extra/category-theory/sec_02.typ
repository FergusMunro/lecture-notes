#import "preamble.typ": *
#import "@preview/commute:0.3.0": arr, commutative-diagram, node

= Functors

#def[
  Let $C$ and $D$ be categories. A *functor* $F : C -> D$ is a map taking each $C$-object $A$ to a $D$-object $F(A)$ and each $C$-arrow $f : A -> B$ to a $D$-arrow $F(f) : F(A) -> F(B)$, such that for all $C$-objeccts $A$ and composable arrows $f$ and $g$
  - $F(id_A) = id_(F(A))$
  - $F(g compose f) = F(g) compose F(f)$
]

#example[
  The functor $C(A, -) : C -> "Set"$ takes each $C$-object $B$ to the set $C(A,B)$ of arrows from $A$ to $B$ and each $C$-arrow $B ->^f C$ to the function $C(A,f) : C(A,B) -> C(A,C)$ defined by
  $ C(A, f)(g : A -> B) = f compose g $
  where the composition occurs in $C$. This functor is called the *hom-functor*.
]

= Natural Transformations

#def[
  Let $C$ and $D$ be categories and let $F$ and $G$ be functors from $C$ to $D$. A *natural transformation* $eta$ from $F$ to $G$, written $eta: F -> G$, is a function that assigns to every $C$-object a $D$-arrow $eta_A : F(A) -> G(A)$ such that for any $C$-arrow $f : A -> B$ the following diagram commutes in $D$:
  #align(center)[#commutative-diagram(
    node((0, 0), $F(A)$),
    node((0, 1), $G(A)$),
    node((1, 0), $F(B)$),
    node((1, 1), $G(B)$),
    arr($F(A)$, $G(A)$, $eta_A$),
    arr($F(B)$, $G(B)$, $eta_B$),
    arr($F(A)$, $F(B)$, $F(f)$, label-pos: right),
    arr($G(A)$, $G(B)$, $G(f)$),
  )]
  If each composent $eta_A$ of $eta$ is an isomorphism then in $D$ then $eta$ is called a *natural isomorphism*.
]

Composition of natural transformations is associative and there is  an identity transformation for each functor. For categories $C$ and $D$, the *functor category* category $D^C$ has functors from $C$ to $D$ as objects and natural transformations as arrows.

#def[
  Let $D$ be a locally small category. A functor $F : D -> "Set"$ is *representable* if there is a $D$-object $R$ such that the hom-functor $D(R, -)$ is naturally isomorphic to $F$. The object $R$ is then called the representing object.
]

== Adjoints

#prop[
  Let $S ->^f M$ be any function from a set $S$ to the underlying set $M$ of a monoid $(M, dot, e)$, and let $i$ be the injection taking an element $s in S$ to the singleton list $[s]$. Then there is exactly one monoid homomorphism
  $ f^(\#) : ("List"(S), *, []) -> (M, dot, e) $
  for which $f = f^\# compose i$
]

#def[
  An *adjunction* consists of
  - a pair of categories $cal(C)$ and $cal(D)$
  - a pair of functors $F : cal(C) -> cal(D)$ and $g : cal(D) -> cal(C)$
  - a natural transformation $eta : I_C -> (G compose F)$
  such that for each $cal(C)$-object $X$ and $cal(C)$-arrow $f : X -> G(Y)$, there is a unique $cal(D)$-arrow $f^\# : F(X) -> Y$ such that the following triangle commutes:
  #align(center)[#commutative-diagram(
    node((0, 0), $X$),
    node((0, 1), $G(F(X))$),
    node((1, 1), $G(Y)$),
    arr($X$, $G(F(X))$, $eta_X$),
    arr($X$, $G(Y)$, $f$, label-pos: right),
    arr($G(F(X))$, $G(Y)$, $G(f^\#)$),
  )]
  We say that $(F,G)$ is an *adjoint pair* of functors; F is the *left adjoint* of $G$ and $G$ is the *right adjoint* of $F$. The natural transformation $eta$ is called the *unit* of the adjunction.
]

Associated with each adjunction is another natural transformation $epsilon : (F compose G) -> I_D$, called the *co-unit* of the adjunction, with the property that for each $cal(D)$-arrow $g:F(X) -> Y$ there is a unique $cal(C)$-arrow $g^* : X -> G(Y)$ for which the following diagram commutes:
#align(center)[#commutative-diagram(
  node((0, 0), $F(G(Y))$),
  node((0, 1), $Y$),
  node((1, 0), $F(X)$),
  arr($F(G(Y))$, $Y$, $epsilon_Y$),
  arr($F(X)$, $F(G(Y))$, $F(g^*)$, "dashed"),
  arr($F(X)$, $Y$, $g$, label-pos: right),
)]

The existence of a unit implies the existence of a co-unit and vice-versa.
