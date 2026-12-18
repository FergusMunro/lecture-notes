#import "preamble.typ": *
#show math.phi: math.phi.alt

#pagebreak()

= Structure of Linear Operators
== Normal Forms

Let $phi in L(V)$. Is there a basis with respect to which $phi$ has a "nice" basis. What does "nice" mean?

And is $A in M_n (FF)$ similar to a "nice" matrix.

Given $A,B$, where are $A$ and $B$ similar?

#claim[
  $A$ and $B$ are similar if and only if they have the same eigenvalues and multiplicities.
]


== Invariant Subspace

#def[
  Let $phi in L(V)$. Then $U <= V$ is *$phi-$invariant* if $phi(u) in U$ for all $u in U$.
]

#lemma[
  Let $phi, psi in L(V)$ and suppose $phi$ and $psi$ commute ($phi compose psi = psi compose phi$). Then $ker psi$ and $"Im" psi$ are $phi-$invariant.
]
#proof[
  - Let $v in ker psi$ so $psi(v) = 0$. Then $psi (phi(v)) = phi(psi(v)) = phi(0) = 0$ so $phi(v) in ker psi$.
  - Let $v = psi(w)$. Then $phi(v) = phi (psi(v)) = psi (phi(v)) in "Im" psi$ .
]

#remark[
  - $ker phi$ and $im phi$ are $phi$-invariant (as it commutes with itself).
  - $ker p(phi), im p(phi)$ are also $phi$-invariant ($x p = p x$ so $phi(p)(phi) = p(phi) phi$).
  - $"span"{v}$ is $phi-$invariant, so any $U <= E_phi (v)$ is also $phi-$invariant. Thus the restriction $phi|_U in L(U)$
]

#def[
  Let $V_1,...,V_k <= V$ with $V = V_1 plus.o ... plus.o V_k$ and let $phi_i in L(V_i)$.

  Define $phi: V -> V$ by
  $ phi(v) = sum_(i=1)^k phi_i (v_i) $
  called the *direct sum of $phi_1,...,phi_k$*, written $phi = phi_1 plus.o ... plus.o phi_k$.
]

#def[
  Let $A_1,...,A_k$ be square matrices with $A_i in M_(n_i) (FF)$. The *direct sum of $A_1,...,A_k$*, $A$ is defined
  $ A_1 plus.o ... plus.o A_k = mat(A_1, , , , 0, 0; , A_2, , , , 0; 0, , dots.down; 0, 0, , , A_k) in M_n (FF) $
  where $n = n_1 + ... + n_k$.
]

#prop[
  Let $V_1,...,V_k$ with $V = V_1 plus.o ... plus.o V_k$ and $phi in L(V_i)$. Let $phi = phi_1 plus.o ... plus.o phi_k$. Then
  - $phi$ is linear
  - Each $V_i$ is $phi-$invariant and $phi|_(V_i) = phi_i$.
  - Let $phi_i$ have matrix $A_i$ wrt basis $cal(B)_i$ of $V_i$. Then $phi$ has matrix $A_1 plus.o ... plus.o A_k$ wrt $cal(B) = cal(B_1)...cal(B_k)$.
]
#proof[
  - Trivial.
  - Let $v in V_i$. Then $phi(v) = phi_i (v) in V_i$ as $V_i ->^(phi_i) V_i$.
  - Let $v_j$ be a basis vector in $cal(B)_i$. Then as $phi_i$ is $phi$ invariant $phi(v_j)$ must be writable as only basis vectors of $cal(B)_i$ so $A_(k j)$ is zero outside that so is the columns of $A_i$ and so $A = A_1 xor ... xor A_n$.
]

#prop[
  Let $phi in L(V)$ and $V_i <= V$ such that $V = V_1 plus.o ... plus.o V_k$. Suppose that each $V_i$ is $phi-$invariant. Then
  $ phi = phi_1 plus.o ... plus.o phi_k $
  where $phi_i = phi|_(V_i) in L(V_i)$.
]
#proof[
  $
    phi(v) & = phi(v_1 + ... + v_k) quad "for" v_i in V_i \
           & = phi(v_1) + ... + phi(v_k) \
           & = phi_1 (v_1) + ... + phi_i (v_k) quad "as" V_i "is" phi-"invariant" \
           & = (phi_1 plus.o ... plus.o phi_k)(v)
  $
]

#prop[
  Let $V_i <= V$ for $i in {1,...,k}$ with $V = V_1 plus.o ... plus.o V_k$ with $phi_i in L(V_i)$. and $phi = phi_1 plus.o ... plus.o phi_n$. Then
  - $ker phi = ker phi_1 plus.o ... plus.o ker phi_k$
  - $im phi = im phi_1 plus.o ... plus.o im phi_k$
  - $p(phi) = p(phi_1) xor ... xor p(phi_k)$
  - $Delta_phi = product_(i=1)^k Delta_(phi_i)$
]
#proof[
  - Let $v in ker phi$. Then $v = v_1 + ... + v_k$ and as the sum of $V_i$s is direct then $phi_i (v_i) = 0$ also, so $ker phi subset.eq ker phi_1 plus.o ... plus.o ker phi_k$, and the reverse is trivial so they are equal.
  - Similar to the kernel.
  - $phi(v_i) = phi_i (v_i)$ so $phi^n (v_i) = phi_i^n (v_i)$ so $p(phi)(v_i) = p(phi_i)(v_i)$ for all $i$.
  - Let $A_i$ be a matrix of $phi_i$ wrt a basis of $V_i$. Then this matrix is in upper block-diagonal form so $Delta_phi$ is the product of each $Delta_(phi_i)$
]


#prop[
  Let $phi in L(V)$ with $V$ finite-dimensional over $FF$ and let $lambda_1,...,lambda_k$ be the distinct eigenvalues of $phi$. Then $phi$ is diagonalizable if and only if
  $ V = plus.o.big_(i=1)^k E_phi (lambda_i). $
]
#proof[

  $(arrow.l.double)$ Let $cal(B)_i$ be a basis of $E_phi (lambda_i)$. Then $cal(B) = cal(B_1)...cal(B_n)$ is a basis of $V$ of eigenvectors, hence $V$ has an eigenbasis so $phi$ is diagonalizable.

  $(=>)$ $V$ has an eigenbasis $v_1,...,v_n$ with $phi(v_i) = mu_i v_i$ and let the space $U_i = "span"{v_j | mu_j = lambda_i}$. Then $U_i <= E_phi (lambda_i)$ and $E_phi (lambda_i) <= U_i$ because if $v in E_phi (lambda_i)$ it can be written as $v_1,...,v_n$ and all the $v_i$ with wrong $mu_i$s must be $0$. Then $cal(B)_i = {v_j | mu_j = lambda_i}$ is a basis of $E_phi (lambda_i)$ and $cal(B) = cal(B_1)...cal(B)_k$ so $V$ is a direct sum.

]

To summarize, take $V_i = E_phi (lambda_i)$ and $phi_i = phi|_(V_i)$. Then $V = V_1 xor ... xor V_k$ so $phi = phi_1 xor ... xor phi_k$ with $phi_i = lambda_i id_(V_i)$.

== Jordan Decomposition

#prop[(Increasing Kernels, decreasing images)

  Let $phi in L(V)$.
  - $ker phi^k <= ker phi^(k+1)$ for all $k in NN$ and $ker phi^k = ker phi^(k+1) => ker phi^k = ker phi^n$ for all $n >= k$
  - $im phi^k >= im phi^(k+1)$ for all $k in NN$ and $im phi^k = im phi^(k+1) => im phi^k = im phi^n$ for all $n >= k$
]
#proof[
  The first part of both statements is trivial.

  - By induction let $ker phi^k = ker phi^(k+1) = ker phi^(k+m)$. Then let $phi^(k+m+1) (v) = 0$ so $phi^(k+1) (phi^m (v)) = 0$ so $phi^m (v) in ker phi^(k+1) = ker phi^k$ so $phi^k (phi^m (v)) = 0$ so $phi^(k+m)(v) = 0$, so $ker phi^(k+m+1) <= ker phi^(k+m)$ so are equal.
  - By induction let $im phi^k = im phi^(k+1) = im phi^(k+m)$. Then let $v in im phi^(k+1)$ so $v = phi^(k+1) (w) = phi (phi^k (w))$ and $w in im phi^k = im phi^(k+m)$ so $phi^k (w) = phi^(k+m) (u)$ and $v = phi^(k+m+1) (u)$ so $v in im phi^(k+m+1)$.

]

#corollary[
  Let $V$ be finite dimensional with $dim V =n$ and let $phi in L(V)$. Then for all $k in NN$
  $
     ker phi^n & = ker phi^(n+k) \
    im phi^(n) & = im phi^(n+k).
  $
]
#proof[
  If not true, there must be a smallest $m >= n$ such that $phi^m eq.not phi^(m+1)$. Then all $ker phi^i lt.nequiv ker phi^(i+1)$ which as $m >= n$ causes at least one $ker phi^i$ to have dimension larger than $n$, which is impossible.

  Then $im phi^n = im phi^(n+k)$ by rank nullity.
]

#theorem[(Fitting's Lemma)

  Let $phi in L(V)$ and $V$ be finite-dimensional over $FF$ with $dim V = n$. Then
  $ V = ker phi^n plus.o im phi^n $
]
#proof[
  Suppose $v eq.not 0 in ker phi^n inter im phi^n$. Then $v = phi^n (w)$ and $phi^(2 n)(v) = 0$ but then $ker phi^n eq.not ker phi^(2 n)$, a contradiction.

  Then as they have trivial intersections the dimension of their sum must be the dimension of $V$ so they must be equal.
]

#def[
  Let $phi in L(V)$ be a linear operator on an $n$-dimensional vector space $V$ over $FF$. A *generalized eigenvector of $phi$ with eigenvalue $lambda$* is a non-zero $v in V$ such that
  $ (phi - lambda id_phi)^n (v) = 0. $
  The set of all such generalized eigenvectors and $0$ is called the *generalized eigenspace of $phi$ with eigenvalue $lambda$*, denoted $G_phi (lambda)$. Thus
  $ G_phi (lambda) = ker(phi - lambda id_phi)^n <= V $
]

#lemma[
  $ E_phi (lambda) <= G_phi (lambda) <= V $ and $G_phi (lambda)$ is $phi$-invariant.
]
#proof[
  - $ker (phi - lambda id_phi) <= ker (phi - lambda id_phi)^n <= V$
  - $G_phi (lambda) = ker p(phi)$ where $p = (1-lambda)^n$ which is $phi-$invariant as $p(phi)$ and $phi$ commute.
]

#lemma[
  Let $phi in L(V)$ be a linear operator over a finite dimensional vector space over $FF$ and let $lambda_1,lambda_2 in FF$ be distinct eigenvalues of $phi$. Then
  $ G_phi (lambda_1) inter G_phi (lambda_2) = {0}. $
]
#proof[
  First, if $U$ is $phi$-invariant then $E_phi (lambda) inter U = {0}$ if and only if $(phi - lambda I)|_U$ has a trivial kernel so is injective, thus $(phi - lambda I)^n|_U$ also injects so $G_phi (lambda) inter U = {0}$.

  Then as $E_phi (lambda_1) inter E_phi (lambda_2) = {0}$ we can apply twice to find $G_phi (lambda_1) inter E_phi (lambda_2) = {0}$ and then $G_phi (lambda_1) inter G_phi (lambda_2) = {0}$.
]

#theorem[(Jordan Decomposition)

  Let $phi in L(V)$ be a linear operator on a finite-dimensional vector space over $CC$ with distinct eigenvalues $lambda_1,...,lambda_k$. Then
  $ V = plus.o.big_(i=1)^k G_phi (lambda_i). $
]
#proof[
  We induct on $n := dim V$. When $n = 1$, $phi = lambda id$ so $V = E_phi (lambda) = G_phi (lambda)$.

  Suppose now the theorem holds for dimensions $< n$. Then $phi$ has an eigenvalue $lambda_1$ as over $CC$ and $G_phi (lambda_1) = ker (phi - lambda_1 id)^n$ and so
  $ V = G_phi (lambda_1) plus.o im (phi - lambda_1 id)^n. $
  Let $U = im (phi - lambda_1 id)^n$ and $hat(phi) = phi|_U$. Any eigenvalue of $hat(phi)$ is also one of $phi$ and $lambda_1$ cannot be an eigenvalue of $hat(phi)$ as
  $ E_phi (lambda_1) inter U <= G_phi (lambda_1) inter U = {0}. $

  If $i >= 2$ then
  $
    G_phi (lambda_i) = ker(phi - lambda_i id)^n = (G_phi (lambda_i) inter G_phi (lambda_1)) plus.o (G_phi (lambda_i) inter U) = G_phi (lambda_i) inter U
  $
  so $G_phi (lambda_i) subset.eq U$ so every $lambda_i$ is an eigenvalue of $hat(phi)$ and since $G_(hat(phi)) (lambda_i) = U inter G_phi (lambda_i)$ we have that they are equal. Thus by inductive hypothesis we have
  $ U = plus.o.big_(i=2)^n G_phi (lambda_i) $
  so $V$ is the direct sum from $i=1$.
]

Then for any linear operator $phi$, we have
$ phi = phi_1 xor ... xor phi_k $
where $phi_i = phi|_(G_phi (lambda_i))$, which we can write as
$ phi_i = lambda_i id_(V_i) + (phi_i - lambda_i id_(V_i)) = lambda_i id_(V_i) + N_i $
where $N_i^n = 0$.

#def[
  A linear operator $phi in L(V)$ is *nilpotent* if $phi^k = 0$ for some $k in NN$ or $ker phi^k = V$.
]

#prop[
  Let $phi in L(V)$ be a linear operator on a finite $V$ over $FF$. Then $phi$ is nilpotent if and only if there exists a basis of $V$ for which $phi$ has matrix $A$ that is strictly upper triangular $A_(i j) = 0$ if $i >= j$, or in other words that
  $ A = mat(0, , *; , dots.down; 0, , 0). $
]
#proof[
  Note that $phi$ has upper triangular matrix wrt $cal(B):v_1,...,v_n$ if and only if $phi(v_j) in "span" {phi(v),...,phi(v_(j-1))$ and $phi(v_1) = 0$.

  $(arrow.l.double)$ With such a basis then $phi^n$ shifts each basis down by one $n$ times so must be $0$.

  $(=>)$ If $v in ker phi^k$, then $phi^k (v) = 0 = phi (phi^(k-1) (v))$ so $phi(v) in ker phi^(k-1)$. Furthermore ${0} <= ker phi <= ... <= ker phi^n = V$ so by making a basis of $ker phi$ and extending to $ker phi^(k+1)$ until covers $V$ we will have that $phi(v_1) = 0$ and $phi(v_k) in "span"{v_1,...,v_(k-1)}$ so this basis is diagonal.
]

We apply this to each $N_i$ on $V_i$ to get a basis of $V_i$ with respect to which $phi_i$ has matrix
$ mat(lambda_i, , *; , dots.down, ; 0, , lambda_i). $


#prop[
  Let $phi in L(V)$ with $V$ finite-dimensional with eigenvalue $lambda$. Then
  $ "am"(lambda) = dim G_phi (lambda) $
]
#proof[
  Decompose $V$ into $V_i = G_phi (lambda_i)$s where $phi_i = phi_|_V_i$. Then $phi_i - lambda_i I$ is nilpotent so $phi_i - x I$ is upper triangular and $Delta_phi_i = (x - lambda_i)^(dim V_i)$. Thus $Delta_phi = product_(i=1)^k (x - lambda_i)^(dim V_i)$ so $"am"(lambda_i) = dim G_phi (lambda_i)$.
]

#remark[
  Since $E_phi (lambda) <= G_phi (lambda)$ this explains $"gm"(lambda) <= "am" (lambda)$.
]

#prop[
  Let $phi$ be a linear operator on a finite-dimensional vector space over $CC$ with distinct eigenvalues $lambda_1,...,lambda_k$. Set $phi_i = phi|_(G_phi (lambda))$. Then

  - $m_phi_i = (x - lambda_i)^(s_i)$ for some $s_i <= dim G_phi (lambda_i)$
  - $m_phi = product_(i=1)^k m_(phi_i) = product_(i=1)^k (x - lambda_i)^(s_i)$
]
#proof[
  - $m_phi_i$ divides $Delta_phi_i = (lambda_i - x)^(dim G_phi (lambda_i))$
  - $m_phi$ divides $p = product_(i=1)^k (x - lambda_i)^(s_i)$ as $p(phi) = xor.big_(i=1)^k p(phi_i) = 0$ so $m_phi = product_(i=1)^k (x - lambda_i)^(k_i)$ with $k_i <= s_i$, however $m_phi_i$ divides $m_phi$ as $m_phi (phi_i) = 0$ so $s_i <= k_i$ so they are equal.
]

#corollary[
  $ G_phi (lambda_i) = ker(phi - lambda_i I)^(s_i) $
]
#proof[
  As $m_phi_i = (x - lambda_i)^(s_i)$ then $ker (phi - lambda_i I)^(s_i) = V_i = G_phi (lambda_i)$.
]

== Jordan Normal Form

#def[
  The *Jordan block* of size $n in ZZ_+$ and eigenvalue $lambda in FF$ is $J(lambda,n) in M_n (FF)$ given by
  $
    J(lambda, n) = mat(
      lambda, 1, , 0;
      0, lambda, dots.down, ;
      , , dots.down, 1;
      0, , 0, lambda
    )
  $
  is a matrix with $lambda$ on the diagonal and $1$ on the super diagonal. We define $J_n$ as
  $ J_n := J(0,n). $
]

#remark[
  - $ker J_n^K = "span"{e_1,...,e_k}$
  - $im J_n^k= "span"{e_1,...,e_(n-k)}$
  - $G_(J(lambda, n))(lambda) = FF^n$ with $lambda$ as the only eigenvalue so $E_(J(lambda,n)) (lambda) = "span"{e_1}$
  - $m_(J_(lambda,n)) = plus.minus Delta_(J(lambda,n)) = (x - lambda)^n$

]

#lemma[
  Let $V_1,...,V_n$ be a basis for $V$ and $phi in L(V)$. Then the following are equivalent:
  + $phi$ has matrix $J_n$ with respect to $v_1,...,v_n$
  + $phi(v_1) = 0$ and $phi(v_i) = v_(i-1)$ for $i >= 2$
  + $v_i = phi^(n-i)(v_n)$ for $1 <= i <= n -$ and $phi^n (v_n) = 0$
]
#proof[
  The equivalence of the first two come straight from their definitions. If $2$ is true, $phi^(n-i) (v_n) = phi^(n-i-1) (v_(n-1)) = ... = v_(n - (n - i)) = v_i$ and if $3$ is true $phi(v_i) = phi(phi^(n-i) (v_n)) = phi^(n - (i-1)) (v_n) = v_(n-1)$.
]

#theorem[
  Let $phi in L(V)$ be nilpotent over a finite vector space $V$ over $FF$. Then there are $v_1,...,v_k in V$ and $n_1,...,n_k in ZZ_+$ such that
  $ phi^(n_1 - 1)(v_1),...,phi(v_i), v_1,...,phi^(n_k - 1)(v_k),...,phi (v_k), v_k $
  is a basis of $V$ and $phi^(n_i) (v_i) = 0$ for all $1<=i <= k$.
]
#proof[
  Non-examinable.
]

#corollary[
  Let $phi$ be a nilpotent operator on a finite dimensional $V$ over $FF$. Then there exists a basis of $V$ with respect to which $phi$ has matrix
  $ J_(n_1) xor ... xor J_(n_k) $
]
#proof[
  Split into $V_i$s with bases $u_1 = phi^(n_i-1)(v_i),...,u_(n_i)= v_i$. Then $phi(u_j) = u_(j-1)$ and $phi(u_1) = 0$ so $phi_i$ has $J_n_i$ as a matrix. Then $phi$ has matrix as the sum of them all.
]

#prop[
  Let $phi$ be nilpotent with matrix $J_(n_1) xor ... xor J_(n_k)$ then the $n_1,...,n_k$ are unique up to order. Indeed
  $ \#{i | n_i >= s} = dim ker phi^s - dim ker phi^(s-1) $
]
#proof[
  Consider $J_n^s$. Then $"null" J_n^s = min(s, n)$ so
  $ "null" J_n^s - "null" J_n^(s-1) = cases(1 quad & 1<= s <= n, 0 & s > n) $
  and as $phi$ is the sum of $J_n_i$s, $"null" phi^s - "null" phi^(s-1)$ is the number of $n_i$s $>= s$.
]

#prop[
  Let $phi$ be nilpotent. Then
  $ m_phi = x^s $
  where $s = max {n_1,...,n_k}.$
]
#proof[
  $m_phi | p$ where $p = x^s$ as $p(phi)$ = $p(phi_1) xor ... xor p(phi_k) = phi_1^s xor ... xor phi_k^s = 0 xor ... xor 0 = 0$ where $phi_i$ has matrix $J_n_i$. Suppose $m_phi = x^t$ with $t < s$. Then for one of the $phi_i$s, $ ker phi_i^(t+1) - ker phi_i^t eq.not 0 $
  so not the minimum polynomial.
]

#theorem[
  Let $phi in L(V)$ be a linear operator on a finite dimensional vector space over $CC$. Then there is a basis $V$ with respect to which $phi$ has matrix that is a direct sum of jordan blocks, unique up to order.

  Such a basis is called a *Jordan Basis* and the sum of the jordan blocks is called the *Jordan Normal Form (JNF)* of $phi$.
]
#proof[
  Let $lambda_i,...,lambda_k$ be the distinct eigenvalues of $phi$. Then
  $
    V = plus.o.big_(i=1)^k G_phi (lambda_i ) quad "and" quad phi_i := phi|_(G_phi (lambda_i)), thick phi_i = lambda id_V_i + N_i
  $
  where $N_i = phi_i - lambda id_V_i$ is nilpotent on $V_i$. Then there is a basis of $V_i$ such that $N_i$ has matrix $J_n_1 xor ... xor J_n_l$ with $n_1,...,n_l$ unique up to order. Thus $phi_i$ has matrix
  $ J(lambda_i,n_i) xor... xor J(lambda_i, n_l). $
  Then these basis can be concatenated to get a Jordan Basis of $V$.
]

This also gives up a complete account of the minimum polynomial:

#corollary[
  Let $phi$ be a linear operator on a finite dimensional complex vector space $V$ with distinct eigenvalues $lambda_1,...,lambda_k$.

  Then $ m_phi = product_(i=1)^k (x - lambda_i)^(s_i) $
  where $s_i$ is the size of the largest jordan block.
]

#remark[
  $phi$ is diagonalsable if and only if $ m_phi = product_(i=1)^n (x - lambda_i) $
  (i.e. $s_i = 1$ for all $i$).
]

#corollary[
  Any $A in M_n (CC)$ is similar to a direct sum of Jordan blocks, that is, there exists an invertible matrix $P$ such that
  $ P^(-1) A P = A_1 xor ... xor A_k $
  with each $A_i$ being a Jordan Block with the choice being unique up to order.
]
#proof[
  Let $A$ be the matrix wtr standard basis of $phi$ and $A_1 xor ... xor A_k$ the matrix wrt the jordan basis. Then they are similar via the change of basis matrix $P$.
]

#theorem[
  Matrices $A$ and $B$ are similar if and only if they have the same Jordan Normal Form up to order of the jordan blocks.
]

