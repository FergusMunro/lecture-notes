#import "preamble.typ": *

= What is a Markov Chain?

#def[
  A stochastic process $X_0,X_1,...$ taking values in $I$, called the statespace, is called a *Markov Chain* if for all $n >= 0$ and all $i_0,...,i_(i+1) in I$ we have
  $ PP(X_(n+1) = i_(i+1) | X_n = i_n, X_(n-1) = i_(n-1), ..., X_0 = i_0) = PP(X_(n+1) = i_(i+1) | X_n = i_n) $
  whenever the event in the conditioning has positive probability.

  A markov chain is *time homogenous* if the right hand side only depends on $i_(n+1)$ and $i_n$, and is independent of $n$.
]

Because of this definition, it means that the distribution of $X_(n+1)$ only depends $X_n$. This means a markov chain can be specified uniquely by three elements:
+ the *statespace* $I$ of possible values
+ the *one-step transition matrix* $P=(p_(i j) : i, j in I )$ with $p_(i j) >= 0$ for all $i,j in I$ and $ sum_(j in I) p_(i j) = 1 quad "for all" i in I $ such that $ PP(X_(n+1) = j | X_n = i) = p_(i j) $
+ The *initial distribution* on the statespace defining $X_0$ given by probability mass function $PP(X_0 = i) = w_i$.

#theorem[
  The law of evolution of the Markov chain $X$ specified above is given by
  $ PP[X=i_0, X_1=i_1,...,X_n=i_n] = w_(i_0)p_(i_0 i_1) ... p_(i_(n-1) i_n) quad "for all" i_0,...,i_n in I. $
]
#proof[
  $
    PP[X=i_0, X_1=i_1,...,X_n=i_n] & = PP[X_0=i_0] times PP[X_1=i_1|X_0 =i_0] times ... \
                                   & times PP[X_n=i_n | X_0=i_0,...,X_(n-1)=i_(n-1)] \
                                   & = PP[X_0=i_0] times ... times PP[X_n=i_n|X_(n-1)=i_(n-1)] \
                                   & = w_(i_0) p_(i_0 i_1) ... p_(i_(n-1) i_n)
  $
]

= m-step Transition Probabilities

Let $(X_n)_(n>=0)$ is a M.C. with transition matrix $P$.

#lemma[
  Let $B$ be any event depending on $X_0,...,X_(n-1)$ only. Then
  $ PP(X_(i+1)=j | X_n = i, B) = P_(i j) = PP(X_(n+1) = j | X_n = i). $
]
#proof[
]

== Two-step Transitions

#theorem[
  The two step transition probability $PP(X_(n+2) = j | X_n = i)$ is $(P^2)_(i j)$.

]
#proof[
  $
    PP[X_(n+2) = j | X_n = i] & = sum_(k in I) PP(X_(n+2) = j, X_(n+1) = k | X_n = i) \
                              & = sum_(k in I) PP(X_(n+1) = k | X_n = i)PP(X_(n+2) = j | X_(n+1)= k, X_n = i) \
                              & = sum_(k in I) PP(X_(n+1) = k |X_n = i) PP(X_(n+2) = j | X_(n+1) = k) \
                              & = sum_(k in I) P_(i k) P_(k j) \
                              & = (P^2)_(i j)
  $

]

#corollary[
  For any Markov Chain we have, for any $0 <= n_1 < n_2 < n_k$:
  $
    PP(X_(n_1) = i_1, ..., X_(n_k) = i_k) = (underline(w) p^(n_1))_(i_1) ( p^(n_2 - n_1))_(i_1, i_2)...(p^(n_k - n_(k-1)))_(i_(k-1), i_k)
  $
]

== Tricks for Diagonalisation

#lemma[
  Let $P$ be a diagonalisable matrix and $|lambda_2|, ..., |lambda_m| < 1$. Then there exists a unique row vector $underline(pi)$ such that $underline(pi) P = underline(pi)$ with no negative entries and $sum_(i=1)^n pi_i = 1$. Then also
  $ U_1 = mat(pi_1, ..., pi_m; dots.v, , dots.v; pi_1, ..., pi_m) $
  where $U_1$ is the matrix such that
  $ P = lambda_1 U_1 + ... + lambda_m^m U_m $
]
#proof[
  $P = S Lambda S^(-1)$ so the columns of $S$ are the right eigenvectors of $P$. Arrange $S$ so that it's first column is the $1-$eigenvector (which has all entries equal to $1$) and let $pi$ equal the first row of $S^(-1)$. Then $S^(-1) P = Lambda S^(-1)$ so $pi P = pi$.
]

#corollary[
  When $P$ is diagonalisable and $|lambda_2|,...,|lambda_k|$ then $forall i,j in I$
  $ PP[X_n = j | X_0 = i] = (P^n)_(i,j) ->^(n -> infinity) pi_j $
]


#prop[
  If $A$ is a square matrix s.t. $lim_(n -> infinity) A^n = 0$ and if $I - A$ is invertible, then
  $ I + A + A^2 + ... = (I - A)^(-1) $
]
#proof[
  $ (I - A)(I + A + ... + A^N) = I - A^(N+1) $
  thus
  $ sum_(i = 1)^N A^i = (I - A)^(-1) (I - A^(N+1)) ->^(N->infinity)(I - A)^(-1) $
]

#lemma[
  If $P$ is a transition matrix on a finite state space, then all eigenvalues of $P$ have absolute values $<= 1$.
]
Thus if $|theta| < 1$, we have:
- $theta^n P^n = (theta P)^n ->^(n -> infinity) 0$
- $(I - theta P)^(-1)$ exists: $theta P$ has eigenvalues of the form $theta lambda$
$ |theta lambda| = |theta||lambda| <= |theta| < 1 $
so $I - theta P$ has eigenvalues $1 - theta lambda eq.not 0$ so $I - theta P$ is invertible.

Therefore $I + theta P + theta^2 P^2 + ... = (I - theta P)^(-1)$.

You can compare the $i,j$ entry on both sies:
$ sum_(n=0)^infinity theta^(n) p_(i j)^((n)) = (I - theta P)^(-1) $

= Hitting Probabilities and Hitting Times

We write $PP_w [dot]$ for the law of the Markov Chain with initial distribution $w$. Thus $PP_w [X_0 = i_0,...,X_n=i_w] = w_(i_0) p_(i_0 i_1) ... p_(i_(n-1) i_n)$

We write $PP_i [dot]$ for the law when the initial state is $i$ with probability $1$. We can think of $PP_i$ as the law conditioned on ${X_i = 1}$:
$ PP_i[A] = PP[A | X_0 = i] $
Then $PP_w$ is a *mixture* of the $PP_i's$:
$ PP_w [A] = sum_(i in I) PP_w [{X_0 = i} inter A] = sum_(i in I) PP_w [X_0 = i]PP_i [A] = sum_(i in I) w_i PP_i [A] $

== Hitting Probabilities

#def[
  The *hitting time* of $j$ is
  $
      T_j & := inf {n >= : X_n = j}   && in {1,2,...} union {infinity} \
    T_j^0 & := inf {n >= 0 : X_n = j} && in {0,1,2,...} union {infinity}
  $
  The *hitting probability* of $j$ is $F_(i j) = PP_i [T_j < infinity]$
]

#theorem[
  Fix $b in I$. Then $x_i = F_(i,b), i in I$ are the *minimal non-negative solution* to the system of equations
  $ x_i = p_(i b) + sum_(j eq.not b) p_(i j) x_j, quad i in I $
]
#proof[
  - We show $x_i = F_(i b)$ is a solution.:
  $
    x_i & = PP_i[ T_b < infinity] = PP_(i) [X_1 = b, T_b < infinity] + sum_(j eq.not b) PP_i [X_1 = j, T_b < infinity] \
        & = p_(i b) + sum_(j eq.not b) PP_i [X_1 = j] PP[T_b < infinity | X_1 = j] \
        & = p_(i b) + sum_(j eq.not b) PP_i [X_1 = j] PP_j [T_b < infinity] \
        & = p_(i b) + sum_(j eq.not b) p_(i b) x_j x_j
  $
]

== Expected Hitting Times

For this unit, $a + infinity = infinity + a = infinity$ and $a * infinity = 0$ if $a = 0$ and $infinity$ otherwise.

#def[
  We define the *expected hitting time of $b$ from $i$*, $EE_i [T_b]$ as
  $ EE_i [T] = sum_(n=0)^infinity n PP_i [T_b = n] + infinity dot PP_i [T_b = infinity] $

  If $A$ is an event with positive probability, we define
  $ EE[T_b|A] = sum_(n=0)^infinity n PP[T_b = n | A] + infinity dot PP[T_b = infinity | A] = EE[T_b bb(1)_A]/(PP[A]) $
]

#prop[
  Let $T$ be a discrete random variable taking values in ${0,1,...} union {infinity}$ and suppose that $A_1, A_2$ is a countable partition of the sample space. Then we have that
  $ EE[T} = sum_k PP[A_k]EE[T|A_k]]. $
]

#theorem[
  Fix a state $b in I$ and let $y_i := EE_i [T_b]$. Then
  $ y_i = 1 + sum_(j eq.not b) p_(i j) y_j $
  and $y$ is the minimal nonnegative solution to this equation.
]
