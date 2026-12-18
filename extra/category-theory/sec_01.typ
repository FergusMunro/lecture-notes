#import "preamble.typ": *
#import "@preview/commute:0.3.0": arr, commutative-diagram, node

= Basic Definitions

#def[
  A *category $C$* consists of
  - a collection of *objects*
  - a collectoin of *arrows*
  - operations dom and cod assigning each arrow to an object - their domain and codomain
  - a composition operator assigning a pair of arrows $f$ and $g$ with $"cod" f = "dom" g$ to $g compose f: "dom" f -> "cod" g$ satisfying
  $ h compose (g compose f) = (h compose g) compose f $
  for all arrows $A ->^f B, B ->^g C, C ->^h D$.
  - for each object $A$, an identity arrow $id_A : A -> A$ satisfying
  $ id_B compose f = f quad "and" quad f compose id_A = f $
  for all arrows $A ->^f B$.
]

#def[
  An arrow $B ->^f C$ in a category $C$ is a *monomorphism* (or is *monic*) if, for all arrows $g, h: A -> B$,
  $ f compose g = f compose h => g = h. $
]

#def[
  An arrow $A ->^f B$ is a category $C$ is an *epimorphism* (or is *epic*) if, for all arrows $g, h: B -> C$,
  $ g compose f = h compose f => g = h. $
]

#def[
  An arrow $A ->^f B$ is an *isomorphism* if there is an arrow $f^(-1) : B -> A$ such that $f compose f^(-1) = id_A$ and $f^(-1) compose f = id_B$. The objects $A$ and $B$ are said to be isomorphic if there is an isomorphism between them.
]

#def[
  Two objects that are isomorphic are *identical up to isomorphism*. Similarly, and object $A$ with some property $P$ is said to be *unique up to isomorphism* if every object satisfying $P$ is isomorphic to $A$.
]

= Universal Constructions

#def[
  An object $0$ is called an *initial object* if, for every object $A$, there is exactly one arrow $0 -> A$.
]

#def[
  An object $1$ is called a *terminal* object if, for every object $A$, there is exactly one arrow $A -> 1$.
]

Arrows from initial or terminal objects are often labeled as $!$ to highlight their uniqueness.
#align(center)[#commutative-diagram(
  node((0, 0), $A$),
  node((0, 1), $1$),
  arr($A$, $1$, "!"),
)]

#def[
  A *product* of two objects $A$ and $B$ is an object $A times B$ with two projection arrows $A times B ->^(pi_A) A$, $A times B ->^(pi_B) B$ such that for any object $C$ with arrows $C ->^f A$ and $C ->^g B$, there is a unique arrow $chevron.l f, g chevron.r$ such that the following diagram commutes.
  #align(center)[#commutative-diagram(
    node((0, 1), $C$),
    node((1, 0), $A$),
    node((1, 2), $B$),
    node((1, 1), $A times B$),
    arr($C$, $A$, $f$, label-pos: right),
    arr($C$, $B$, $g$),
    arr($C$, $A times B$, $chevron.l f, g chevron.r$, "dashed"),
    arr($A times B$, $A$, $pi_A$),
    arr($A times B$, $B$, $pi_B$, label-pos: right),
  )]
]

#def[
  An arrow $X ->^e A$ is an *equalizer* of a pair of arrows $f : A -> B$ and $g: A -> B$ if
  - $f compose e = g compose e$
  - whenever $X' ->^(e') A$ satisfies $f compose e' = g compose e'$, there is a unique arrow $k : X' X$ such that $e compose k = e'$.
  #align(center)[#commutative-diagram(
    node((0, 0), $X$),
    node((0, 1), $A$),
    node((0, 2), $B$),
    node((1, 0), $X'$),
    arr($X$, $A$, $e$),
    arr($A$, $B$, $f, g$, "two"),
    arr($X'$, $A$, $e'$),
    arr($X'$, $X$, $k$, "dashed"),
  )]
]

#def[
  A *pullback* of the pair of arrows $A ->^f C$ and $B ->^g C$ is an object $P$ and pair of arrows $P ->^(g') A$ and $P ->^(f') B$ such that $f compose g' = g compose f'$.
  #align(center)[#commutative-diagram(
    node((0, 0), $P$),
    node((0, 1), $B$),
    node((1, 0), $A$),
    node((1, 1), $C$),
    arr($P$, $B$, $f'$),
    arr($P$, $A$, $g'$, label-pos: right),
    arr($A$, $C$, $f$, label-pos: right),
    arr($B$, $C$, $g$),
  )]
  and $P$ is the terminal object for all objects satisfying the initial condition.
]

== Limits
#def[
  Let $C$ be a category and $D$ a diagram of $C$. A *cone* for $D$ is a $C$-object $X$ and arrows $X ->^(f_i) D_i$ for each object $D_i$ in $D$ such that for every arrow $g$ in $D$, the diagram
  #align(center)[#commutative-diagram(
    node((0, 1), $X$),
    node((1, 0), $D_i$),
    node((1, 2), $D_j$),
    arr($X$, $D_i$, $f_i$, label-pos: right),
    arr($X$, $D_j$, $f_j$),
    arr($D_i$, $D_j$, $g$, label-pos: right),
  )]
  commutes. We use the notation ${ f_i : X -> D_i}$ for cones.
]

#def[
  A *limit* for a diagram $D$ is a cone ${f_i : X -> D_i}$ with the property that if ${f'_i : X' -> D_i}$ is another cone, then there is a unique arrow $k : X' -> X$ such that, for all $i$, $f'_i = f_i compose k$.
]

The cones in a diagram $D$ form a category with the limit of the diagram as a terminal object. Therefore as terminal objects are unique up to isomorphism so are limits.

Products are limits for a diagram with two objects with no morphisms between them.

Terminal objects are the limit of an empty diagram.

Pullbacks are limits for the diagram:
#align(center)[#commutative-diagram(
  node((1, 0), $A$),
  node((0, 1), $B$),
  node((1, 1), $C$),
  arr($A$, $C$, $f$, label-pos: right),
  arr($B$, $C$, $g$),
)]

#theorem(name: "Limit Theorem")[
  Let $D$ be a diagram in a category $C$. If every possible collection of objects in $D$ has a product and every pair of arrows has an equalizer, then $D$ has a limit.
]

#def[
  Let $C$ be a category with all binary products and let $A$ and $B$ be objects of $C$. An object $B^A$ is an *exponentiation object* if there is an arrow $e v a l_(A B) : (B^A times A) -> B$ such that for any object $C$ and arrow $g: (C times A) -> B$ there is a unique arrow $c u r r y(g) : C -> B^A$ making
  #align(center)[#commutative-diagram(
    node((0, 0), $B^A times A$),
    node((0, 1), $B$),
    node((1, 0), $C times A$),
    arr($B^A times A$, $B$, $e v a l_(A B)$),
    arr($C times A$, $B^A times A$, $c u r r y(g) times id_A$),
    arr($C times A$, $B$, $g$, label-pos: right),
  )]
  commute.
]

#def[
  A *cartesian closed category (CCC)* is a category with a terminal object, binary products and exponentiation.
]
