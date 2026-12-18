#import "preamble.typ": *

#pagebreak()

= One-way Analysis of Variance



#def[
  Consider the case where we have $k$ groups or *treatments*, with $n_i$ observations in group $i$ with total observations $n = sum_(i=1)^k n_i$. We let $X_(i j)$ represent the observation of the $j$-th sample in the $i$-th group. This is a *one way layout*.

  We assume that random variables $X_(i j)$ are given by the model
  $ X_(i j) = mu_i + epsilon_(i j) $
  where the $mu_i$ are unknown parameters and the $epsilon_(i j)$ are mutually independent $epsilon_(i j) tilde cal(N)(0, sigma^2)$. This is a *one-way analysis of variance (ANOVA) model*.
]

Notation:

- $overline(x)_(i dot)$ is the average over all $j$s of $x_(i j)$
- $overline(x)_(dot dot)$ is the average over all $i,j$ of $x_(i j)$
#def[(Sum of Squares)

  For the observations $x_(i j)$, the *total sum of squares* is
  $ S S_("tot") = sum_(i=1)^k sum_(j=1)^(n_1) (x_(i j) - overline(x)_(dot dot) )^2 $
  where $overline(x)..$ is the mean of all $X$s.

  The *sum of squares within treatments*, also known as the *residual sum of squares*, is
  $ S S_W = sum_(i=1)^k sum_(j=1)^(n_1) (x_(i j) - overline(x)_(i dot))^2 $
  where $overline(x)_i.$ is the mean within $X_j$.

  The *sum of squares between treatments* is defined to be
  $ S S_B = sum_(i=1)^k n_i (overline(x)_(i dot) - overline(x)_(dot dot))^2 $
]

#theorem[(Partition Sum of Squares)

  $ S S_("Tot") = S S_W + S S+B $
]
#proof[
  TODO.
]

== Expectations of Sum of Squares

#theorem[
  For the one way analysis of variance model
  $ 1/(sigma^2) S S_W tilde chi_(n-k)^2 $
  and
  $ EE[(S S_W) / (n - k)] = sigma^2 $
]
#proof[
  $(S S_W)/sigma^2$ is the sum of $k$ $chi_(n_i - 1)^2$ distributions, so has distribution $chi_(n - k)^2$. Then the second result follows from the expectation of $chi^2$.
]

#theorem[
  For a one way analysis of variance model
  $ EE[S S_B] = (k-1) sigma^2 + sum_(i=1)^k n_i (mu_i - overline(mu))^2. $

  Thus $EE[(S S_B)/(k-1)] >= sigma^2$ with equality if and only if $mu_i$ does not depend on $i$.
]
#proof[
  TODO.
]

== Hypothesis Testing for Equality of Means

We test the hypothesis
$ H_0: mu_i = mu quad forall i quad "versus" quad H_1 : mu_i eq.not mu_j "for at least one pair" i,j $

If $H_0$ is true then we have $n$ i.i.d observations $X_(i j) tilde cal(N)(mu, sigma^2)$ so that
$ 1/(sigma^2) S S_("Tot") tilde chi_(n-1)^2. $

#theorem[
  For the one-way analysis of variance model, $S S_W$ and $S S_B$ are independent. If $H_0$ is true then $1/(sigma^2) S S_B tilde chi_(k-1)^2$.
]

#corollary[
  For the ANOVA model, if $H_0$ is true then
  $ F = (S S_B \/ (k-1))/(S S_W \/ (n - k)) tilde F_(k-1, n-k) $
]
