#import "preamble.typ": *

= Statistical Models and Inference

A *statistical model* of some data is a famility of distributions which we belive to approximate a true unknown distribution which generated the data. We will mostly work with parametric models.

#def[
  A *parametric model* for a random variable $X$ is a triple
  $ epsilon = {chi, Theta, f_X (x|theta)} $
  where
  - $chi$ denotes the sample space of $X$ (set of possible outcomes)
  - $Theta$ denotes the finite-dimensional *parameter space* of $X$
  - ${f_X (x | theta) : theta in Theta}$ is the family of distributions for $X$.
  and we assumpe there exists (an unknown) true parameter (vector) $theta in Theta$.
]
#remark[
  - Components of $theta$ are also called parameters.
  - If interest is only on a subset of $theta$ the other components are *nuisance parameters*.
]

= Point Estimation
#def[

  An *estimator* of a paramter $theta$ is a function $T(X_1,...,X_n)$ of the r.v.'s $X_1,...,X_n$.

  An *estimate* of $theta$ is the value $hat(theta) = T(x_1,...,x_n)$ for a realisation $x_n, ..., x_n$.
]

== Method of Moments
Let $X$ be a real-valued random-variable. Let $k in NN$.

Then $EE[X^k]$ is the $k$th uncentered moment and $EE[(X - EE[X])^k]$ is the $k$th centered moment.

For $X_1,...,X_n tilde^"iid" X$
$
  M^'_k & = 1/n sum_(i=1)^n X_i^k quad quad                 && "is the "k"th uncentered sample moment" \
    M_k & = 1/n sum_(i=1)^n (X_i - overline(X))^k quad quad && "is the "k"th centered sample moment"
$
where $overline(X) = M'_1$.

If $X tilde f(|theta)$, where $theta = (theta_1,...,theta_p)$ is $p$-dimensional we can express $EE[X^k]$ for $k = 1,...,p$ as functions of $theta_1,...,theta_p$.
$
    EE[X] & = f_1(theta_1,...,theta_n) \
  EE[X^2] & = f_2(theta_1,...,theta_n) \
        . & .. \
  EE[X^p] & = f_p(theta_1,...,theta_n)
$
Then by solving this system of equations
$
  M'_1 & = f_n(hat(theta)_1,...,hat(theta)_n) \
  M'_2 & = f_n(hat(theta)_1,...,hat(theta)_n) \
     . & .. \
  M'_n & = f_n(hat(theta)_1,...,hat(theta)_n)
$
we can obtain a function $g_i$ for each parameter $theta_i in theta$ such that
$ hat(theta)_i = g_i (M'_1,...,M'_n). $

== Maximum Liklihood Estimation

#def[
  The *liklihood* for $theta$ from observations $bold(x)$ is
  $ L(theta|bold(x)) = f(bold(x)|theta), quad theta in Theta $
  regarded as a function of $theta$ for fixed $bold(x)$.

]
When the data is $n$ i.i.d. samples from the univariant density $f(bold(x)|theta)$, the joint density function $f(bold(x)|theta)$ is equal to the product of the univariant densities, so the liklihood function reduces to
$ L(theta|x) = product_(i=1)^n f(bold(x_i)|theta) $

If $L(theta_1|bold(x)) > L(theta_2|bold(x))$, then the data $bold(x)$ are more likely to be drawn from $f(med|theta_1)$ than $f(med |theta_2)$.

The "most likely $theta$" gives the maximum liklihood estimator.

#def[

  A value $hat(theta) in Theta$, which maximises $L(theta|bold(x))$ is called the *maximum liklihood estimate*. If each possible sample $bold(x) = (x_1,...,x_n)$ leads to a unique $hat(theta)$, then the assignment $bold(x) mapsto hat(theta)$ defines a function $hat(theta) = T(bold(x))$.

  The corresponding random variable $T(bold(X))$ is the *maximum liklihood estimator*.
]

#theorem[
  (Invariance Principle)


  If $hat(theta)$ is the maximum liklihood estimator of $theta$ then $g(hat(theta))$ is the MLE of $g(theta)$.
]

== Evaluating Point Estimators

#def[
  The *bias* of an estimator is defined as
  $ "Bias"(hat(theta), theta) = EE(hat(theta)) - theta. $
]

We also want our estimator to have low variance, as this would mean it would be closer to $EE(hat(theta))$ in general.

#def[
  The *standard error* of an estimator $hat(theta)$ is defined as $sqrt("Var"(hat(theta)))$
]

#theorem[(Chebyshev's Inequality)

  For any random variable $Y$ with $EE[Y] = mu$ and $"Var"(Y) = sigma^2 < infinity.$ For any $epsilon > 0$ and $c in RR$
  $ PP(|Y - c| >= epsilon) <= (EE((Y-c)^2))/epsilon^2 $
]

#def[
  The *mean squared error* of an estimator $hat(theta)$ for $theta$ is defined as
  $ "MSE"(hat(theta), theta) = EE[(hat(theta) - theta)^2] $
]

#prop[
  The mean squared error of an estimator $hat(theta)$ can be expressed as
  $ "MSE"(hat(theta), theta) = "Var"(hat(theta)) + "Bias"(hat(theta), theta)^2 $
]
#proof[
  Write $"MSE"(hat(theta), theta)$ as $EE[((hat(theta)) - EE((hat(theta))) + (EE(hat(theta)) - theta))^2]$ and expand.
]

#def[
  The *relative efficiency* of estimator $T_1$ of $theta$ relative to estimator $T_2$ is
  $ "RelEff"(T_1, T_2, theta) = ("MSE"(T_2, theta))/("MSE"(T_1, theta)) $
]
Thus if $"RelEff"(T_1, T_2) < 1$, we prefer $T_2$ and if $>1$ we prefer $T_1$.

== Limit as $n -> infinity$

#def[
  A sequence of random variables $(A_n)_(n in NN)$ is said to *converge in probability* to a random variable $A$ if the following holds
  - for every $epsilon > 0$
  $ PP(|A_n - A| >= epsilon) -> 0 quad "as" n -> infinity $
  or equivilantly,
  $ PP(|A_n - A| < epsilon) -> 1 quad "as" n -> infinity. $
  In this case, we write
  $ A_n ->^PP A $
]

#def[
  Let $T_n = T_n (X_1,...,X_n)$ be an estimator. Then $T_n$ is a *consistent estimator* if $T_n ->^PP theta$ for every $theta in Theta$.
]

#theorem[(Weak Law of Large Numbers)
  Let $X_1,...,X_n tilde^"i.i.d." f(dot | theta)$. If $X_i$ has finite mean $mu$ and finite variance $sigma^2$, then
  $ overline(X) = 1/n sum_(i=1)^n X_i $
  is a consistent estimator of $mu$.
]

#prop[
  If $"MSE"(hat(theta)_n, theta) -> 0$ as $n -> infinity$ then $hat(theta)_n$ is consistent.
]
#proof[
  From Chebyshev's inequiality:
  $ 0 <= PP(|hat(theta)_n - theta| >= epsilon) <= ("MSE"(hat(theta)_n, theta))/(epsilon^2). $
  So, if $"MSE"(hat(theta)_n, theta) -> 0$ as $n -> infinity$ then
  $ PP(|hat(theta)_n - theta| >= epsilon) -> 0 quad "as" n -> infinity $
  thus $hat(theta)_n ->^PP theta$, so $hat(theta)_n$ is consistent for $theta$.
]

This is also equivalent to having both $"Var"(hat(theta)_n) -> 0$ and $"Bias"(hat(theta)_n, theta) -> 0$ as $n -> infinity$.

#theorem[
  (Continous mapping theorem)

  Let $A_n ->^PP A$ and $g$ be Continous, then
  $ g(A_n) ->^PP g(A) $
]

#theorem[
  If $A_n ->^PP a$ and $B_n ->^PP b$, then
  - $A_n + B_n -> a + b$
  - $A_n B_n -> a b$
  - $(A_n)/(B_n) -> a / b$ if $b eq.not 0$
]

#prop[
  Let $X_1,...,X_n tilde^("i.i.d.") X$ with $EE[X^4] < infinity$ and let
  $
    hat(sigma)_n = 1/ n sum_(i=1)^n (X_i - overline(X))^2 \
    S^2 = 1/(n-1) sum_(i=1)^n (X_i - overline(X))^2.
  $
  - Then $hat(sigma)^2_n$ and $S_n^2$ are consistent estimators for $sigma^2$
  - $sqrt(hat(sigma)_n^2)$ and $sqrt(S_n^2)$ are consistent estimatros for $sigma$.
]
#proof[
  - Consider
  $
    hat(sigma)_n^2 & = 1/n sum_(i=1)^n (X_i - overline(X))^2 \
                   & = 1/n sum_(i=1)^n X_i^2 - overline(X)^2
  $
  then as $overline(X) ->^PP mu$ (WLLN) then $overline(X)^2 ->^PP mu^2$
  so $ hat(sigma)_n^2 ->^PP EE[X^2] - mu^2 = "Var"[X]. $
  - Let
  $ S^2_n = n/(n-1) sigma_n^2 = 1 / (1 - 1/n) hat(sigma)_n^2. $
  Then it converges to $"Var"[X]$ also. The final statement can be proved using the continuous mapping theorem.
]


