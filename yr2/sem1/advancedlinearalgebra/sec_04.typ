#import "preamble.typ": *
#show math.phi: math.phi.alt

#pagebreak()

= Symmetric Bilinear Forms and Quadratic Forms

We aim to generalize real inner products to arbitrary $V$ over $FF$ and use this to study the simplest nonlinear functions.

== Bilinear Forms and Matrices

#def[
  Let $V$ be a vector space over a field $FF$. A map $B: V times V -> FF$ is *bilinear* if it is linear in each argument. This is, for all $lambda in FF, u,v,w in V$
  - $B(v + lambda u, w) = B(v,w) + lambda B(u,w)$
  - $B(v, w + lambda u) = B(v,w) + lambda B(v, u)$
  A bilinear map $V times V -> FF$ is called a *bilinear form* on $V$.
]

#def[
  Let $V$ be a vector space with basis $cal(B):v_1,...,v_n$ and $B:V times V -> FF$ a bilinear form.

  The matrix of $B$ with respect to $cal(B)$ is $A in M_n (FF)$ given by
  $ A_(i j) := B(v_i,v_j). $
]

#prop[
  Let $B: V times V -> FF$ be bilinear with matrix $A$ with respect to $v_1,...,v_n$. Then $B$ is uniquely determined by $A$: if $bold(x)$ and $bold(y)$ are coordinates of $v,w$ then
  $ B(v,w) = bold(x)^T A bold(y) $
]
#proof[
  $
    B(v, w) = B( sum_(i=1)^n x_i v_i, sum_(j=1)^n y_j v_j) = sum_(i=1)^n sum_(j=1)^n x_i y_j B(v_i, v_j) = sum_(i=1)^n sum_(j=1)^n x_i y_j A_(i j).
  $
]

#remark[
  With $V = FF^n$ and $cal(B):e_1,...,e_n$ is the standard basis then any bilinear form is $B_A$ where $A_(i j) = B(e_i,e_j)$.
]

#prop[
  Let $B : V times V -> FF$ be bilinear with matrices $A, A'$ with respect to bases $cal(B):v_1,...,v_n$ and $cal(B)^':v_1^',...,v_n^'$. Then
  $ A^' = P^T A P $
  where $P$ is the change of basis matrix from $cal(B)$ to $cal(B)^'$:
  $ v_j^' = sum_i P_(i j)' v_i $
]
#proof[
  $
    A_(i j)^' = B(v_i^',v_j^') & = B(sum_(k=1)^n P_(k i) v_k, sum_(h=1)^n P_(h j) v_h) \
                               & = sum_(k,h) P_(k i) P_(h j) B(v_k, v_h) = sum_k P_(k i) A_(k h) P_(h j) \
                               & = sum_(k,h) (P^T)_(i k) A_(k h) P(k j) = (P^T A P)_(i j).
  $
]

This prompts another definition:
#def[
  We say that two matrices are *congruent* if there exists $P in G L(n, FF)$ such that
  $ B = P^T A P. $
]

#def[
  A bilinear form $B$ is *symmetric* if, for all $v, w in V$
  $ B(v, w) = B(w,v). $
]

== Rank and Radical

#def[
  Let $B : v times V -> FF$ be symmetric and bilinear.

  The *radical*, $"rad" B$ of $B$ is
  $ "rad"B := {v in V | B(v, w) = 0, forall w in V} <= V. $

  $B$ is *nondegenerate* if $"rad" B = {0}$.

  If $V$ is $n-$dimensional, the *rank* of $B$ is defined
  $ "rank"B := n - dim "rad" B. $
]

#remark[
  Any real inner product is nondegenerate as
  $ chevron v, v chevron.r > 0. $
]

#lemma[
  Let $B$ be symmetric, bilinear on $V$ with matrix $A$ with respect to basis $cal(B):v_1,...,v_n$ on $V$.

  Then $v = sum x_i v_i in "rad" B$ if and only if $bold(x)^T A = 0$ if and only if $A bold(x) = 0$.
]
#proof[
  If $v in "rad" B$ then $B(v, v_j) = 0$ for all $j$. Thus
  $ sum_(i=1)^n x_i A_(i j) = 0 => bold(x)^T A = 0 $
  and $(bold(x)^T A)^T = 0 = A bold(x)$.
]

#corollary[
  For any basis, $"rank" B = "rank" A$.
]
#proof[
  $"rank" B = n - "dim" "rad" B = n - dim "ker" A = "rank" A$.
]

== Classification of Geometric Bilinear Forms

From now on, we assume that our field $FF$ is such that $2 eq.not 0$, for example $FF eq.not ZZ_2$.

#lemma[
  Let $B : V times V -> FF$ be symmetric and bilinear and suppose for all $v in V$
  $ B(v, v) = 0. $
  Then $B equiv 0$.
]
#proof[
  Let $v, w in V$. Then
  $
    0 & = B(v + w, v + w) = B(v, v) + B(v,w) + B(w,v) + B(w,w) \
      & = 2 B(v, w)
  $
  so $B(v,w) = 0$ as $2 eq.not 0$ for all $v, w in V$.
]

#theorem[(Diagonalisation Theorem)

  Let $B : V times V ->FF$ be symmetric and bilinear on a finite-dimensional $V$. Then there exists a basis $v_1,...,v_n$ on $V$ with respect to which $B(v_i,v_j) = 0$ for all $i eq.not j$. (i.e. $B$ has a diagonal matrix with respect to this basis)
]
#proof[
  We induct on $n = dim V$. This is vacuous on $n = 1$.
  - Suppose the result holds if $dim V <= n - 1$ and let $dim V = n$. If $B(v,v) = 0$ for all $v$, then $B$ has zero matrix for any basis. If there is a $v_1 in V$ such that $B(v_1, v_1) eq.not 0$. Then
  $ u := "span"{v_1}, quad w := {v in V | B(v_1, v) = 0}. $
  Then $U inter W = {0}$ and $V = U xor W$ as
  $ v = (B(v_1,v))/(B(v_1,v_1)) v_1 + (v - (B(v_1,v))/(B(v_1,v_1)) v_1) $
  with the first term in $U$ and second in $W$ as
  $ B(v_1, v - (B(v_1,v))/(B(v_1,v_1)) v_1) = B(v_1,v) - (B(v_1,v))/(B(v_1,v_1)) B(v_1,v_1) = 0. $
  Then by applying the induction hypothesis to $B|_(W times W)$ to get basis $v_2,...,v_n$ of $W$ with $B(v_i,v_j) = 0$ if $2 <= i .eq.not j <= n$ and $B(v_1, v_j) = 0$ is also clearly $0$ for any other $j$, so we have proven the result.
]

#remark[
  If $FF = RR$ or $CC$ then when $B(v_i, v_i) eq.not 0$ then
  - if $FF = CC$ we can divide $v_i$ by $sqrt(B(v_i,v_i))$ to get a basis with respect to which $B$ has the identity matrix.
  - if $FF = RR$ we can divide by $sqrt(|B(v_i,v_i)|)$ to get a basis with respect to which $B$ has diagonal entries $plus.minus 1$.
]

#corollary[
  Let $A in M_n(FF)$ be $n times n$ symmetric matrix. Then there exists $P in G L(n,FF)$ such that
  $ P^T A P $
  is diagonal.
]
#proof[
  TODO.
]

To find a diagonal basis wrt $B$ for any matrix:
- Find $v_1$ with $B(v_1,v_1) eq.not 0$
- Suppose have $v_1,...,v_(k-1)$ already
  - Find $y eq.not 0$ solving
  $ B(v_1,y) = ... = B(v_(k-1),y) = 0 $
- If $k = dim V$, set $v_k = y$ and you are done, else inspect $B(y,y)$ and there are three possibilities:
  - If $B(y,y) eq.not 0$ set $v_k = y$ and go back to $2$
  - If $B(y,y) = 0$ and $y in "rad" B$ again set $v_k = y$ and go back to $2$
  - If $B(y,y) = 0$ and $y in.not "rad" B$ then reject $y$ and find another solution

== Sylvester's Theorem

Take $FF = RR$. We know we can have a diagional basis $v_1,...,v_n$ with
$ B(v_i,v_i) in {-1, 0, 1}. $
but how many of each one?

#def[
  Let $B: V times V -> RR$ be a symmetric bilinear form, on a real vector space $V$. We say $B$ is *positive definite* on $V$ if
  $ B(v,v) > 0 $
  for all $v in V$. We say $B$ is *negative-definite* if $-B$ is positive definite.

  If $V$ is finite-dimensional, the *signature* of $B$ is $(p,q)$ where $ p := max {dim U | U <= V "and" B|_(U times U) "is positive definite"} $
  and
  $ q := max {dim W | W <= V, B|_(W times W) "is negative definite"}. $
  Over $RR$, $B$ is positive definite if and only if it is an inner product.
]

#theorem[(Sylvester's Law of Inertia)

  Let $B$ be a symmetric bilinear form on a real finite dimensional vector space $V$ over $FF$, and let $B$ have signature $(p,q)$. Then
  - $p + q = "rank" B$
  - any diagonal matrix representing $B$ has $p$ positive entries and $q$ negative entries.
]
#proof[
  Let $k = "rad" B$, $r = "rank" B$ and $n = dim V$ so $dim K = n -r$.

  Let $U <= V$ be $p-$dimensional with $B|_(U times U)$ positive definite and $W <= V$ be $p-$dimensional with $B_|_(W times W)$ negative definite. Then

  - $U inter K = {0}$ so $dim (U + K) = dim U + dim K = p + n -r$
  - $W inter (U + K) = {0}$ so $dim (W + (U + K)) = q + p + n - r <= n$ so $r >= p + q$.

  Now let $v_1,...,v_n$ be a diagonalising basis wrt to which $B$ has matrix $A$ with $hat(p)$ positive entries and $hat(q)$ negative entries.
  - $B$ is positive definite on $"span"{v_i | B(v_i,v_i)>0}$ is $hat(p)$ dimensional, so $hat(p) <= p$ and so $hat(q) <= q$.

  But $r = "rank" B = "rank" A =$ giving $r = hat(p) + hat(q) <= p + q <= r$ implies all equal.

]

#remark[
  - A symmetric bilinear form on an $n-$dimensional real vector space is an inner product if and only if it has signature $(n,0)$.
  - In Physics, special relativity is set in a $4-$dimensional real vector space (spacetime) with a symmetric bilinear form of signature $(3,1)$.
]

== Applications to Quadratic Forms

We consider a function on $V$ from symmetric bilinear $B$.

#def[
  A *quadratic form* on a vector space $V$ over $FF$ is
  $ Q: V -> FF $
  of the form
  $ Q(v) = B(v,v) $
  where $B$ is a symmetric bilinear form.
]

#remark[
  For $lambda in FF$, $ Q(lambda v) = B(lambda v,lambda v) = lambda^2 Q(v) $
]

We can recover the symetric bilinear $B$ from $Q$.

#lemma[
  Let $Q : V -> FF$ be a quadratic form with $Q(v) = B(v,v)$. Then
  $ B(v,w) = 1/2 (Q(v + w) - Q(v) - Q(w)). $
  We call this $B$ the *polarisation* of $Q$.
]
#proof[
  Simply expand the RHS.
]

Any quadratic form $Q : FF^n -> FF$ is of the form
$ Q(x) = sum_(i<=j) q_(i j) x_i x_j $
so the polarisation is $B_A$ where
$ A_(i j) = A_(j i) = cases(q_(i i) & "if" i = j, q_(i j) & "if" i < j) $ TODO: what????


#def[
  Let $Q$ be a quadratic form with polarisation $B$.
  - The *rank* of $Q$ is the rank of $B$.
  - If $FF = RR$, the *signature* of $Q$ is simply the signature of $B$.
]

#theorem[
  Let $Q$ be a quadratic form on a finite-dimensional vector space $V$ over $FF$. Let $"rank" Q = r$. Then
  - If $FF = CC$ then there exists a basis $v_1,...,v_n$ of $V$ such that
  $ Q(sum_(i=1)^n x_i v_i) = x_1^2 + ... x_n^2. $
  - If $FF = RR$ and $Q$ has signature $(p,q)$, then there exists a basis $v_1,...,v_n$ such that
  $ Q(sum_(i=1)^n x_i v_i) = x_1^2 + ... + x_p^2 - x_(p+1)^2 - ... - x_(p+q)^2. $
]
