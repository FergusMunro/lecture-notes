#import "preamble.typ": *

= Inference for Relationships
== Comparing Means
=== Equal Variance

If $X_1,...,X_n tilde^("i.i.d.") cal(N)(mu_X, sigma_X^2)$ and $Y_1,...,Y_m tilde^("i.i.d.") cal(N)(mu_Y, sigma_Y^2)$ and if each $X_i$ is independent of $Y_i$ then
$ overline(X) - overline(Y) tilde cal(N) (mu_X - mu_Y, sigma_X^2 / n + sigma_Y^2 / m) $

If the variance of both estimators is unknown then we can either asume they have equal of different variances. If we assume equality we need an estimate of this value.

#def[
  The *pooled estimator* of common variance $sigma^2$ is defined as:
  $ S_p^2 = ( (n-1)S^2_X + (m-1)S_Y^2 )/(n + m - 2) ->^PP sum_(j=1)^m (Y_i - overline(Y))^2. $

  This is of the form
  $ a S_X^2 + (1-a)S_Y^2. $
]

#prop[
  Let $X_1,..,X_n$ be i.i.d. $cal(N)(mu_X, sigma^2)$ and $Y_1,...,Y_m$ be i.i.d. with the two samples independent. Then
  $ (n + m - 2)/sigma^2 S_p^2 tilde Chi^2_(n + m - 2) $
  and
  $ (overline(X) - overline(Y) (mu_X - mu_Y))/(S_p sqrt(1/n + 1/m)) tilde t_(n+m - 2). $
]
#proof[
  - It can be rewritten as the sum of two $chi^2$ distributions.
  - $overline(X) - overline(Y)$ follows a normal so transforming to $t$ distribution yields this.
]

We can use these distributions to test if $bold(x)$ and $bold(y)$ have the same mean assuming they have the same unknown variance, constructing a confidence interval for $mu_x - mu_y$ as
$ overline(x) - overline(y) plus.minus t_(n + m - 2, 1 - alpha \/ 2,) sqrt(S_p^2(1/n + 1/m)) $

=== Unequal Variance

If $sigma_x^2$ and $sigma_Y^2$ are finite then $S_x^2$ is a consistent estimator of $sigma_x^2$ and $S_Y^2$ is a consistent estimator of $sigma_y^2$. Then we have an asymptotic convergence of
$ (overline(x) - overline(y) - (mu_x - mu_y))/(sqrt(S_p^2 (1/n + 1/m))) $

#prop[
  Let $X_1,...,X_n tilde^"i.i.d." cal(N)(mu_x, sigma_x^2)$ and $Y_1,...,Y_m tilde^"i.i.d." cal(N)(mu_y, sigma_y^2)$ with the two samples independent then if as $n,m -> infinity, m/(n+m) -> rho in (0,1)$ then
  $ ((overline(X) - overline(Y))- (mu_X - mu_Y))/(sqrt(S^2/n + S^2/m)) ->^L cal(N)(0,1) $
]

These methods for comparing means with equal and nonequal variances are robust even if the normality assumption is untrue as $n-> infinity$, replacing $S_X^2, S_Y^2$ with $hat(sigma)^2_X, hat(sigma)^2_Y$.

== Comparing Variances


#def[
  Let $U tilde chi^2_(nu_1)$ and $V tilde chi^2_(nu_2)$ be independent random variables, then the distribution of the ratio
  $ W = (U \/ nu_1)/(V \/ nu_2) tilde F_(nu_1,nu_2) $
  is the $F-$distribution with $nu_1$ and $nu_2$ degrees of freedom.
]

Let $X_1,...,X_n tilde^("i.i.d.") cal(N)(mu_X, sigma_X^2)$ and $Y_1,...,Y_m tilde^("i.i.d.") cal(N)(mu_Y, sigma_Y^2)$ where they are all independent.

If we are interested in testing $H_0: sigma_X^2 = sigma_Y^2$, then as
$
  ((n-1)S_X^2)/(sigma_X^2) = U_x tilde chi^2_(n-1) \
  ((m-1)S_Y^2)/sigma_Y^2 = U_Y tilde chi^2_(m-1)
$
then
$ S_X^2/S_Y^2 = sigma_X^2/sigma_Y^2 (U_x \/ (n-1))/(U_y \/ (m-1)) = sigma_X^2/sigma_Y^2 W. $
Thus under $H_0$ the ratio $S_X^2 / S_Y^2 tilde F_(n-1,m-1)$ and so our critical region for a test is
$ cal(C) = {(x,y) | S_X^2 / S_Y^2 <= k_1} $

== Testing Independence in Contingency Tables

We consider the case where we have two factors (discrete rvs) on a set of units. The data can be displayed as a contingency table where each column represents a random variable. For example, in the table
#table(
  columns: 4,
  [Group], [Heart attack], [No heart attack], [Total],
  [Aspirin], [139], [10898], [11037],
  [Placebo], [239], [10795], [11034],
)

we let the rv $D$  represent if the patient recieved aspirin and $H$ if they had a heart attack. We then test if $H$ and $D$ are independent.

#def[
  Suppose a random variable takes values in ${1,...,k}$ taking value $i$ with probability $p_i$ with $(sum_(i=1)^k p_i = 1)$, we take $n$ i.i.d. observations and let $Y_i$ denote the number of observations that take the value $i$.

  Then $Y = (Y_1,...,Y_n)$ follows the *multinomial distribution* with
  $ PP(Y_1 = y_1, ..., Y_k = y_k) = n!/(y_1!...y_k!) p_1^y_1 ... p_k^y_k. $
]


#def[(Pearson's Chi Squared Statistic)

  Suppose we have a vector of counts $(Y_1,...,Y_k)$, which follows a multinomial distribution. Suppose further that we have a model with parameter $theta$, and an estimate of this from the data, denoted $hat(theta)$. Under this model, we can calculate the expected number of values in each class if the true parameter value were equal to $hat(theta)$:
  $ E_i = E(Y_i | theta = hat(theta)) = n p_i (hat(theta)) $
  where $p_i (theta)$ denotes the probability of being in the $i$-th class given $hat(theta)$. Then $E_i$ is the expected value of class $i$ under the model.

  *Pearson's chi squared statistic* compares these expected value $(E_i)$ with the observed value $(O_i = Y_i)$:
  $ X^2 = sum_(i=1)^k (O_i - E_i)^2/E_i. $
]

The larger the value of $X^2$, the worse the model fits. If the model is correct, approximately
$ X^2 tilde chi^2_nu quad "where" nu = k - p - 1 $
where $k$ is the number of classes and $p$ is the number of parameters fixed.

If any class has $E_i < 5$, then it should be combined with another as the approximation of $chi^2$ does not work for these small values.

