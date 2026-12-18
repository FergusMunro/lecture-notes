#import "preamble.typ": *
#show math.phi: math.phi.alt

#pagebreak()


= Polynomials

#def[
  A *polynomial* in a variable $x$ with coefficients in a field $FF$ is a formal expression
  $ p = sum_(k=0)^infinity a_k x^k $
  with polynomials $a_k in FF$ such that only finitely many are non-zero.
]

#def[
  The *degree* of a polynomial $p$ is defined
  $ deg p := max {k | a_k eq.not 0}. $
  The corresponding $a_k$ is called the *leading coefficient*.
]

The polynomial $p = 0$ has $deg p = -infinity$

#def[
  A polynomial $p$ is *monic* if its leading coefficient is $0$.
]

Polynomials can be added and multiplied together - $FF[x]$ is a ring. It is also a vector space.

#def[
  For a polynomial $p$, we can *evaluate $p$ at $t$*, $p(t)$ defined as
  $ p(t) := a_0 + a_1 t + ... + a_n t^2 in FF $
  We say that $t$ is a *root* of $p$ if $p(t) = 0$.
]

- For fixed $t in FF$:
$
  (p + q)(t) & = p(t) + q(t) \
    (p q)(t) & = p(t) q(t)
$
- Each $p in FF[X]$ gives a function $FF -> FF, t mapsto p(t)$.

#remark[
  For some fields, different polynomials give the same function. This means a polynomial cannot be simply viewed as a function, defined entirely in terms of its outputs.
]

#theorem[ (Remainder Theorem)

  Let $p, q in FF[x]$. Then there exists unique $s,r in FF[x]$ such that
  $
        p & = s q + r \
    deg r & < deg q.
  $
  If $t$ is a root, $p = (x - t) s$ for some $s in FF[x]$.
]

#theorem[(Fundamental Theorem of Algebra)

  Let $p in CC[x]$ with $deg p >= 1$. Then $p$ has a root i.e. $exists t in CC$ such that $p(t) = 0$.
]

#theorem[
  Let $p in CC[x]$ and $lambda_1,...,lambda_k in CC$ be the distinct roots of $p$. Then
  $ p = a product_(i=1)^k (x - lambda_i)^(n_i) "for some" a in CC "and" n_i >= 1 $
]
We call $n_i$ the *multiplicity of the root* $lambda_i$ in $p$.

== Polynomials in Linear Operators

#def[
  Let $p in FF[x]$, $p = a_0 + a_1 x + ... + a_n x^n$ and let $phi in L(V), A in M_k (FF)$. Then
  $
    p(phi) & := a_0 id_V + a_1 phi + ... + a_n phi^n quad && in L(V) \
      p(A) & := a_0 I_k + a_1 A + ... + a_n A^n quad      && in M_k (FF)
  $
]

#remark[
  If $phi$ has matrix $A$ then $p(phi)$ has matrix $p(A)$ with respect to $cal(B)$.
]

#prop[
  For $p, q in FF[x]$, $phi in L(V)$, $A in M_k (FF)$ then
  $
    (p + q)(phi) & = p(phi) + q(phi) \
      (p q)(phi) & = p(phi) q(phi) = q(phi) p(phi) = (q p) phi
  $
]
#proof[
  Write $p = sum_(i=1)^k a_k x^k, q = sum_(i=1)^k b_k x^k$. Then
  - $
      (p + q)(phi)(v) = sum_(i=1)^k (a_i + b_i) phi^i (v) = sum_(i=1)^k a_i phi^i (v) + sum_(i=1)^k b_i phi^i = p(phi)(v) + q(phi)(v)
    $
  - $
      (p q)(phi)(v) & = sum_(k=1)^n (sum_(i + j = k) a_i b_j) phi^k (v) = sum_(i=1)^n sum_(j=1)^n a_i b_i phi^(i+j)(v) \
                    & = sum_(i=1)^n a_i phi^i (sum_(j=1)^n b_j phi^j (v)) \
                    & = (sum_i a_i phi^i (v))(sum_j b_j phi^j (v)) = (p(phi) compose q(phi))(v)
    $
]

#remark[
  This says that $p mapsto p(phi) : FF[x] -> L(V)$ is a *homomorphism of rings*.
]

#prop[
  Let $A in M_n (FF)$. Then there exists a monic polynomial $p in FF[x]$ such that
  $ p(A) = 0 $
  Similarly for $phi in L(V)$ with $V$ finite dimensional, there exists $p in FF[x]$ such that $p(phi) = 0$.
]
#proof[
  $dim M_n (FF) = n^2$ so $I_n, A, ..., A^(n^2)$ are $n^2 +1$ matrices in $n^2$-dimensional space. Thus they must be dependent so there must be $a_0,...,a_n$ such that $a_0 I_n + ... + a_n A^n = 0$.
]

#def[
  A *minimum polynomial* for an operator $phi in L(V)$ with $V$ finite dimensional over $FF$ or $A in M_n (FF)$ is the monic polynomial $p in FF[x]$ of least degree with
  $ p(phi) = 0 quad "or" quad p(A) = 0. $
]

#remark[
  If $p(phi) = 0$ then $p(A) = 0$ also.
]

#prop[
  Let $phi in L(V)$ with $V$ finite dimensional over $FF$ and $A in M_n (FF)$. Then there exists a unique minimum polynomial for both $phi$ and $A$, denoted $m_phi$, $m_A$ respectively.
]
#proof[
  If $p_1, p_2$ are both minimum polynomials for $phi$ then
  $ r(phi)(v) = (p_1 - p_2)(phi)(v) = 0 = (a_(n-1) - b_(n-1)) phi^(n-1) (v) + ... + (a_0 - b_0). $
  If polynomials are not unique then this polynomial is nonzero with lower degree with $r(phi)(v) = 0$, a contradiction.
]

#remark[
  Unless $V = {0}$ then $deg m_phi > 1$ as the only degree $0$ monic polynomial is $1$ and $1(phi) = id_V eq.not 0$.
]

#prop[
  Let $phi in L(V)$ be a linear operator on a finite-dimensional vector space $V$ over $FF$ and $p in FF[X]$. Then $p(phi) = 0$ if and only if $m_phi | p$, that is
  $ exists s in FF[x], quad p = m_phi s $
]
#proof[
  $(=>)$ By dividing $p$ by $m_phi$, we obtain $s, r in FF[x]$ such that $p = m_phi s + r$ with $deg r < deg m_phi$. If $p(phi) = 0$ then $r(phi) = 0$ also but as $m_phi$ is minimal it must equal $0$, thus $m_phi | p$.

  $(arrow.l.double)$ $m_phi (phi) = 0$ so $p(phi) = (m_phi s)= m_phi (phi) s(phi) = 0 dot s(theta) = 0$.
]

== The Cayley-Hamilton Theorem

#prop[
  Let $phi in L(V)$ be a linear operator on a vector space $V$ over $FF$. Let $v$ be a $lambda$-eigenvector of $phi$. Let $p in FF[x]$. Then $v$ is also an eigenvector for $p(phi)$ with eigenvalue $p(lambda)$ such that
  $ p(phi)(v) = p(lambda) v $
]
#proof[
  $phi^n (v) = lambda^n v$ so if $p = sum a_k x^k$ then
  $ p(phi)(v) = sum a_k phi^k (v) = (sum a_k lambda^k) v $
]

#corollary[
  Any eigenvalue of $phi in L(V)$ is a root of $m_phi$ when $V$ is finite-dimensional.
]

#theorem[(Cayley-Hamilton Theorem)

  Let $phi in L(V)$ be a linear operator on a finite-dimensional vector space. Then
  $
    Delta_phi (phi) = 0 in L(V).
  $
]
#proof[
  Let $Delta_A (x) = a_0 + ... + a_n x^n$. The adjugate formula on $A - x I_n$ gives us
  $ "adj"(A - x I_n)(A - x I_n) = det (A - x I_n) I_n $
  and $"adj"(A - x I_n)$ has degree at most $x^(n-1)$ so can be written as sum of matrices $B_0 + ... + B_(n-1) x^(n-1)$. Then we have
  $ (B_0 + ... + B_(n-1) x^(n-1))(A - x I_n) =(a_0 + ... + a_n x^n) I_n $
  and comparing coefficients gives
  $
              B_k A - B_(k-1) & = a_k I_n \
    B_k A^(k+1) - B_(k-1) A^k & = a_k A^k quad "(mult by" A_k "on right)"
  $
  We can also observe that $B_(-1) =0 = B_n = 0$ also as they're not defined earlier. Then $Delta_A (phi) = sum_(i=1)^k a_k A^k$ and by subsituting the $B_i$s in we find they all cancel except the end-ones which are defined as $0$, thus the whole polynomial is $0$.

]

#corollary[
  - $m_phi | Delta_phi$
  - The roots of $m_phi$ are exactly the eigenvalues of $phi$.
]
#proof[
  - $Delta_phi (phi) = 0$ and so $m_phi | Delta_phi$
  - Any root of $m_phi$ is a root of $Delta_phi$ and is thus an eigenvalue. Any eigenvalues of $phi$ are a root of $m_phi$ too, so they are exactly equal.
]

#remark[
  $
    Delta_phi = product_(i=1)^k (x - lambda_i)^(r_i) \
    m_phi = product_(i=1)^k (x - lambda_i)^(s_i)
  $
  where $r_i = "am"(lambda)$ and $1 <= s_i <= r_i$.
]

