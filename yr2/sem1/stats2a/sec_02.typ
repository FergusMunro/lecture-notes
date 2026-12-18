#import "preamble.typ": *

= Confidence Intervals

We want to be able to communicate uncertainty about our estimators and estimates.

#def[
  - Suppose the random interval
  $ (g_1(X_1,...,X_n), g_2(X_1,...,X_n)) $
  contains $theta$ with probability $1 - alpha$, then it is called a $100(1- alpha)$% *confidence interval* for $theta$.

  - It has *coverage* $100(1-alpha)$% for $theta$.

  - With observed data $x_1,...,x_n$
  $ (g_1(x_1,...,x_n), g_2(x_1,...,x_n)) $
  is the *realised confidence interval*.
]

#def[
  If $X_1,...,X_n$ is a random sample from $f( dot|theta)$ with unknown $theta$, we call a random variable $phi.alt(X_1, ..., X_n, theta)$ a *pivot* if its distribution does not depend on $theta$.
]

The idea is to use a pivot $phi.alt(dot|theta)$ to find a confidence interval. We want to find $c_1, c_2$ such that
$
                        PP(c_1 < &phi.alt(X_1, ..., X_n, theta) < c_2) && = 1- alpha \
  PP(f(x_1 | theta) < &phi.alt(X_1, ..., X_n, theta) < f(x_2 | theta)) && = 1- alpha \
$
which we rearrange to
$ PP(g_1(X_1,...,X_n) < theta < g_2 (X_1,...,X_n)) = 1- alpha $
which is only possible if $f(dot | theta)$ does not depend on $theta$.


#def[($chi^2$ - distribution)

  If $Z in cal(N)(0,1)$, then $u = z^2$ is called a $chi^2$ distribution with $1$ *degree of freedom*.

  If $U_1,...,U_nu tilde^("i.i.d.") chi^2_1$, then $U_1 + ... U_nu tilde chi^2_nu$ with $nu$ degrees of freedom
]

#prop[
  $
       EE[chi_nu^2] & = nu \
    "Var"[chi_nu^2] & = 2 nu
  $
]

#theorem[

  If $X_1,...,X_n tilde^"i.i.d." cal(N)(mu, sigma^2)$  then
  - $overline(X)$ and $S^2$ are independent
  - $((n-1)S^2)/sigma^2 tilde chi_(n-1)^2$

  Then $ "Var"(((n-1)S^2)/ (sigma^2)) = 2(n-1) => "Var"(S^2) = (2 sigma^4)/(n-1) $
]

#def[($t$-distribution)

  If $Z tilde cal(N)(0,1)$ and $U tilde chi_nu^2$ are independent then
  $ Z / sqrt(U/nu) tilde t"-distribution with" v "degrees of freedom." $
]

== Confidence Intervals for the Normal Distribution

#example[(Estimating $sigma^2$ in normal distribution for unknown $mu, sigma^2$)

  Let $0 <= alpha < 1$ and let $c_1 = chi^2_(n-1, alpha\/2), c_2 = chi^2_(n-1, 1- alpha\/2)$ be the quantiles of $chi^2_(n-1)$ at $alpha/2, 1- alpha/2$ respectively. Then a $100(1 - alpha)$% confidence interval for $sigma^2$ is
  $ ( ( (n-1)S^2)/c_2, ( (n-1) S^2)/c_1 ) $
]
#explanation[
  If $((n-1) S^2)/sigma^2 tilde chi_(n-1)^2$, then
  $
             PP(c_1 < ( (n - 1)S^2)/sigma^2 < c_2) & = 1 - alpha \
    PP(((n-1)S^2)/c_2 < sigma^2 < ( (n-1)S^2)/c_1) & = 1 - alpha.
  $
]

#example[(Estimating $mu$ in normal distribution for unknown $mu, sigma^2$)
  Let $0 <= alpha < 1$ and let $c_2 = t_(n-1, 1- alpha\/2)$ be the quantiles of $t_(n-1)$ at $alpha/2, 1- alpha/2$ respectively. Then a $100(1 - alpha)$% confidence interval for $mu$ is
  $ (overline(X) - c_2 S/sqrt(n), overline(X) + c_2 S/sqrt(n)) $
]
#explanation[
  Consider that
  $
    (overline(X) - mu)/(sigma \/ sqrt(n)) & tilde cal(N)(0,1) \
                      ( (n-1)S^2)/sigma^2 & tilde chi_(n-1)^2.
  $
  Then
  $
    (overline(X) - mu)/(sigma sqrt(n)) div sqrt(((n-1)S^2)/((n-1)sigma^2)) = (overline(X) - mu)/(S sqrt(n)) tilde t_(n-1).
  $
  Thus, for $c_1, c_2$ as quantiles of $t_(n-1)$ we have
  $
                        PP(c_1 < (overline(X) - mu)/(S sqrt(n)) < c_2) & = 1- alpha \
    PP(overline(X) - c_2 S/sqrt(n) < mu < overline(X) - c_1 S/sqrt(n)) & = 1- alpha
  $
  but then as the $t$ distribution is symmetric we can take $c_2 = - c_1 = t_(n-1, 1-alpha \/ 2)$.

]

== Robustness to Model Misspecificiation

#theorem[(Central Limit Theorem)

  If $X_1,...,X_n tilde^"i.i.d." X$ where $EE[X] = mu, "Var"[X] = sigma^2 < infinity$ then
  $ (overline(X)_n - mu)/(sigma \/ sqrt(n)) tilde cal(N)(0,1) $
  as $n -> infinity$.
]

#def[
  Let $(A_n)_(n in NN)$ be a sequence of random variables with cdf's $F_n (dot)$, and let $A$ has cdf $F(dot)$. If $F_n (a) -> F(a)$ at all points $a$ of $F(dot)$, then we say that $A_n$ *converges in law* to $A$, written as
  $ A_n ->^L A. $
]

Thus, the central limit theorem could also be expressed as
$ (overline(X)_n - mu)/(sigma \/ sqrt(n)) ->^L cal(N)(0,1). $

#def[(Slutsky's Theorem)

  If $Y_n ->^L Y$, $A_n ->^PP a$, $B_n ->^PP b$, then
  $ A_n + B_n Y_n ->^L a + b Y $
]

Then
$
  (overline(X)_n - mu)/(hat(sigma) \/ sqrt(n)) = hat(sigma)/sigma dot (overline(X)_n - mu)/(sigma \/ sqrt(n)) ->^L 1 dot Z = Z
$

#prop[
  Let $X_1,...,X_n tilde^"i.i.d." X$ with $EE[X] = mu, "Var"[X] = sigma^2 < infinity$. If $S$ is a consistent estimator for $sigma$, then the interval
  $ (overline(X) - Z_(1 - alpha\/2) S/sqrt(n), overline(X) + Z_(1 - alpha \/n) S/sqrt(n) ) $
  is asymptotically a $100(1-alpha)%$ confidence interval for $mu$.
]

#def[
  The *coverage probability* is the probability that a *procedure* for constructing confidence intervals will produce an interval containing, or covering, the true value.
]


= Hypothesis Testing


#def[
  Let $cal(T)$ be the sample space of $T$.
  - $C subset.eq T$ for which we *reject $H_0$* is called the *critical region*.
  - $cal(T) \\ C$ is the the *acceptance region*.

  The set
  $ T^(-1) (C) = {(X_1,...,X_n) : T(X) in C} $
  is also called the *critical region*.

  A *Type $1$ Error* occurs when $H_0$ is rejected when it is true.
  We denote
  $ alpha = PP("Type" 1 "Error"). $

  A *Type $2$ Error* occurs when $H_0$ is accepted even though it is false. We denote
  $ beta = PP("Type" 2 "Error") $
  and the *Power* of a hypothesis test as
  $ "Power" = 1 - beta. $

]

#def[
  Let $H_0: theta = theta_0$ and $H_1: theta = theta_1$. Then the *liklihood ratio* of two parameters $theta_1, theta_2$ with a realization of data $bold(x) = (x_1,...,x_n)$ is
  $ omega (bold(x); theta_0, theta_1) = (L(theta_0 | x))/ (L(theta_1 | x)) $
  where $L(theta | x) = f(x | theta)$ is the liklihood function given $x$, equal to the product of the pdfs if $x_1,...,x_n$ are i.i.d.
]

Is $omega (x; theta_0, theta_1)$ is low, then $H_1$ is more likely. Thus we often reject $H_0$ is the liklihood ratio is less than some $k$ corresponding to test size $alpha$.

#def[(Most Powerful Test)


  Consider the test of hypothesis
  $ H_0: theta = theta_0 quad "and" H_1: theta = theta_1. $
  A test with statistic $T^*$ and critical region $C^*$ is *the most powerful test of significance level $alpha$* if and only if all other tests with test statistic $T'$ and critical region $C'$ with significance level $alpha$ has smaller power. That is
  $
    alpha = PP(T^* in C^* | theta = theta_0) = PP(T' in C' | theta = theta_0) \
    1- beta = PP(T^* in.not C^* | theta = theta_1) > PP(T' in.not C^* | theta = theta_1)
  $
]

#lemma[(Neymann-Pearson Lemma)

  Let $X_1,...,X_n tilde^"i.i.d." f(x|theta)$, $H_0: theta = theta_0$ and $H_1: theta= theta_1$. Then the hypothesis test with critical region
  $ C^* = {(x_1,...,x_n) : omega (bold(x) ; theta_0, theta_1) <= k} $
  with $k$ chosen so it has significance $alpha$ is the most powerful test of significance $alpha$.
]

== Composite Tests

#def[
  A *composite hypothesis* $h_1$is of the form:
  - $h_1: theta < theta_0$
  - $h_1: theta > theta_0$
  - $h_1: theta eq.not theta_0$
  The first two are called *one-sided* and the last one is *two-sided*.
]

#def[
  Suppose that $h_1$ is composite. A test that is most powerful for every single hypothesis in $h_1$ is said to be *uniformly most powerful*.
]

#def[
  The *power function* of a test of $h_0: theta=theta_0$ is
  $
    pi(theta) & = PP("Reject" h_0 | theta) \
              & = 1 - PP("Accept" h_0 | theta)
  $
]

In a two-sided test, we combine the critcal regions for testing the two one-sided alternatives.

#prop[
  Let $mu_0$ be an estimate for $mu$. A $100(1-alpha)%$ confidence interval contains $mu_0$ if and only if a hypothesis test with size $alpha$ accepts $H_0: mu = mu_0$.
]

#def[
  Suppose that $T(X_1,...,X_n)$ is our test statistic, such that the larger the value of $T$ the stronger the evidence against $H_0$ in favour of $H_1$.  Let $t$ denote the observed value of $T$. Then the *$p$-value of $t$* is defined
  $ p(t) = PP(T >= t | H_0 "true"). $
]

#theorem[
  The test which rejects $H_0$ if and only if $ p(t) <= alpha $ is a valid test of size $alpha$.
]
