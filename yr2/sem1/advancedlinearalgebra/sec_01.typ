#import "preamble.typ": *
#show math.phi: math.phi.alt

= Sums and Quotients

We assume all vector spaces are over the same field $FF$.

== Sums of Subspaces

#def[
  Let $V_1,...,V_k <= V$. The *sum $V_1 + ... + V_k$* is the new set defined
  $ V_1 + ... + V_k := {v_1 + ... + v_k | v_i in V_i, 1 <= i <= k}. $
]

#prop[
  Let $V_1,...,V_k <= V$. Then
  - $V_1 + ... + V_k <= V$
  - If $W <= V$ and $V_1,...,V_k <= W$. Then
  $ V_1,...,V_k <= V_1 + ... + V_k <= W $
  Thus $V_1 + ... + V_k$ is the smallest subspace of $V$ containing each $V_i$.
]
#proof[
  Since $W$ is a subspace, $V_1+...+V_k subset.eq W$. It's also trivial that $V_i subset.eq V_1+...+V_k$.

  Then, if $v_1 + ... + v_k, w_1 + ... + w_k in V_1+...+V_k$, with $v_i,w_i in V_i$, then
  $ v_1 + ... + v_k + lambda(w_1 + ... + w_k) = (v_1 + lambda w_1) + ... + (v_k + lambda w_k) in V_1 + ... + V_k $
  since $(v_i + lambda w_i) in V_i$ so it is a subspace of $V$ and thus $W$ as it's a subset of it.
]

#remark[
  $union.big_(i=1)^n V_i$ is almost never a subspace - sums are an equivalent concept that generally replaces them in linear algebra.
]

== Direct Sums

We distinguish the case where an element in $V_1 + ... + V_k$ can be written uniquely as $v = v_1 + ... + v_k$.

#def[
  Let $V_1,...,V_k <= V$. The sum $V_1 + ... + V_k$ is *direct* if each $v in V_1 + ... + V_k$ can be written
  $ v = v_1 + ... + v_k quad "for unique" v_i in V_i. $
  In this case we write $V_1 plus.o ... plus.o V_k$
]

#prop[
  Let $V_1 + ... + V_k <= V$. Then $v_1+...+V_k$ is direct if and only if whenever $v_1 + ... + v_k = 0$ with $v_i in V_i$, then each $v_i = 0$.
]
#proof[

  $(=>)$ $0 = 0 + ... + 0$ so no other combination of $v_i$s possible to make $0$ as direct.

  $(arrow.l.double)$ Let $v = v_1 + ... + v_k = w_1 + ... + w_k$. Then
  $ 0 = v - v = (v_1 - w_1) + ... + (v_k - w_k) $
  then for all $i$, $v_i - w_i = 0$ thus both ways to write $v$ are identical and $V_1 + ... + V_k$ direct.
]

#prop[
  Let $V_1, V_2 <= V$. Then $V_1 + V_2$ is direct if and only if
  $ V_1 inter V_2 = {0}. $
]
#proof[

  $(=>)$ Let $v in V_1 inter V_2$ so $v - v = 0 in V_1 + V_2$ but as direct $v = 0$ so intersection trivial.

  $(arrow.l.double)$ If $v_1 + v_2 = 0$ with $v_1 in V_1, v_2 in V_2$ then $v_1 = -v_2$, thus $v_1 in V_2$ so $v_1 = 0$ and vice versa so the sum is direct.
]


#def[
  Let $V_1,V_2 M= V.$ We say that $V$ is *the (internal) direct sum* of $V_1$ and $V_2$ if $V = V_1 plus.o V_2$.

  In this case we say $V_2$ is a *complement* of $V_1$ in $V$.
]

#prop[
  Let $V_1,...,V_k <= V$. Then the sum is direct if and only if
  $ V_i inter (sum_(i eq.not j) V_j) = {0} $
]

#remark[
  This condition is much stronger than $V_i inter V_j = {0}$ for all $i,j$.
]


#lemma[
  Let $V_1,...,V_k <= V$. Then $V_1 + ... + V_k$ is direct if and only if $V_1 + ... + V_(k-1)$ is direct and $(V_1 + ... + V_(k-1)) + V_k$ (two summands) is direct.
]
#proof[
  Trivial.
]

#prop[
  Let $V_1,V_2 <= V$ be subspaces with bases $cal(B)_1:v_1,...,v_k$ and $cal(B)_2:w_1,...,w_l$. Then $V_1 + V_2$ is direct if and only if the concatenation $cal(B)_1 cal(B)_2:v_1,...,v_k,w_1,...,w_l$ is a basis of $V_1 + V_2$.
]
#proof[
  $cal(B)_1 cal(B)_2$ always spans as $v + w = v_1 + ...+v_k+w_1+...+w_l$, so can reduce to independence.

  $(=>)$ $0 = v_1+...+v_k+w_1+...+w_k = v + w$ so $v, w= 0$ so $v_i,w_j = 0$ so concatenation independent.

  $(arrow.l.double)$ $0 = v + w = v_1+...+v_k+w_1+...+w_l$ so $v_i,w_j = 0$ so $v,w= 0$ so direct.
]

#corollary[
  Let $V_1,...,V_k <= V$ be finite-dimensional subspaces with $cal(B)_i$ a basis of $V_i$. Then $V_1 + ... + V_k$ is direct if and only if the concatenation $cal(B)_1...cal(B)_k$ is a basis for $V_1 + ... + V_k$.
]
#proof[
  Use induction.
]

#corollary[
  Let $V_1,...,V_k <= V$ be subspaces of a finite dimensional vector space $V$ with $V_1 plus.o ... plus.o V_k$. Then
  $ dim (V_1 plus.o ... plus.o V_k) = dim V_1 + ... + dim V_k. $
]
#proof[
  Let $cal(B)_i$ be a basis of $V_i$. Then $cal(B)_1...cal(B)_k$ is a basis of $V_1 + ... + V_k$ so its length is the sum of the dimensions of each $V_i$.
]

#prop[
  Let $U <= V$ be a finite dimensional vector space. Then there is a complement to $U$ in $V$.
]
#proof[
  Let $cal(B)$ be a basis of $U$. Then $cal(B)$ can be extended by $gamma$ so $cal(B) gamma$ is a basis of $V$. Then let $W$ have basis $gamma$ and $V = U plus.o W$.
]

== Quotients


#def[
  Let $U <= V$. Then $v, w in V$ are *congruent modulo $U$* if and only if $v - w in U$. In this case, $ v equiv w "mod" U. $
]

#lemma[
  Congruence modulo $U$ is an equivalence relation on $V$.
]
#proof[
  - $v - v = 0 in U$
  - If $v - w in U$ then $w - v = -(v - w) in U$
  - If $a - b, b - c in U$, then $a - c = (a - b) + (b - c) in U$
]

We note that $w equiv v mod U <==> w - v in U <==> w = v + u$ for some $u in U$.

#def[
  For $v in V, U <= V$, then the *coset* of $U$ with *coset representative* $v$ is defined
  $ v + U := {v + u | u in U}. $
  Thus, $[v] = v + U$.
]

#remark[
  In geometry, cosets of vector subspaces are called affline subspaces.
]

#example[
  (Fibres of a linear map)

  For $phi : V -> W$ which is linear, and $w in im phi$, the fibre of $phi$ over $w$
  $ phi^(-1) {w} := {v in V | phi(v) = w} subset.eq V. $

  Then
  - unless $w = 0$, $0 in.not phi^(-1){w}$ so it is not a subspace
  - $v,v'$ are in the same fibre if and only if $phi(v) = phi(v')$ if and only if $phi(v-v') = 0$

  Thus $v - v' in ker phi$ so $v equiv v' mod ker phi <= V$ if they are in the same fibre.

]

#def[
  Let $U <= V$. The *quotient space* of $V$ by $U$ is the set $over(V, U)$ ($V$ mod $U$) of cosets of $U$:
  $ over(V, U) := {v + U | v in V} subset.eq cal(P)(V) $

  The *quotient map* $q : V -> over(V, U)$ is defined by
  $ q(v) = v + U. $
]

#remark[

  $q(v) = q(v')$ if and only if $v equiv v' mod U$ if and only if $v - v' in U$ so $q(u) = 0$ for $u in U$.
]

#theorem[
  Let $U <= V$. Then for $v, w in V$, $lambda in FF$
  $
    (v + U) + (w + U) := (v + w) + U \
    lambda(v + U) := lambda v + U
  $
  give well defined addition and scalar multiplication on $over(V, U)$ with respect to which $over(V, U)$ is a vector space and $q:V -> over(V, U)$ is a linear map.

  Morover, $ker q = U$ and $"Im" q = over(V, U)$.
]
#proof[
  The vector space axioms and linearity of $q$ are trivial. Then
  $ ker q = {v | q(v) = 0 + U} = {v | v equiv 0 mod U} = U $
  and $v + U = q(v)$ so $q$ surjects trivially.
]


#corollary[
  If $V$ is finite dimensional so is $over(V, U)$ and
  $ dim over(V, U) = dim V - dim U $
]
#proof[
  $"Ker" q = U$ and $"Im" q = over(V, U)$ so true by rank nullity.
]

#remark[
  - Any $U <= V$ is $"ker" phi$ for some linear map (make $phi = q$)
  - Any coset $v + U$ is a fibre of some linear map
  $ v + U = q^(-1){q(v)} $
]

#theorem[(First Isomorphism Theorem)
  Let $phi : V -> W$ be a linear map of vector spaces. Then
  $ over(V, "Ker" phi) tilde.equiv "Im" phi $
  with linear isomorphism defined $overline(phi) : over(V, "Ker" phi) -> "Im" phi$ by
  $ overline(phi)(q(v)) mapsto phi(v). $
]
#proof[
  To prove that $overline(phi)$ is well defined, let $q(v) = q(w)$ so $v = w mod "Ker" phi$. Then $v - w in "Ker" phi$ so $phi(v) = phi(w)$. Now suppose $overline(phi)(q(v)) = overline(phi)(q(w))$, so $phi(v) = phi(w)$ and $phi(v - w) = 0$, so $v = w mod "Ker" phi$, so $overline(phi)$ is injective. $overline(phi)$ also clearly surjects.

  $overline(phi)$ is linear as $q$ and $phi$ are linear.
]

#remark[
  - $phi = i compose overline(phi) compose q$ where $"Im" phi ->^i V$
]


