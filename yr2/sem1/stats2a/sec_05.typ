#import "preamble.typ": *

#pagebreak()

= Simple Linear Model

#def[
  A *simple linear model* or *linear regression* is defined on $n$ observations of $(x_i, y_i)$ as
  $ Y_i = alpha + beta x_i + epsilon_i $
  where
  - $alpha, beta in RR$
  - $epsilon_i$ is a random variable with $EE[epsilon_i] = 0$ and $"Var"[epsilon_i] = sigma^2$ with $(epsilon_1,...,epsilon_n)$ mutually independent

]

We call $alpha$ the intercept, $beta$ the slope of the regression line. $Y$ is the response variable and $x$ the predictor variable.

We want to choose $alpha, beta$ that "fit" the data the best. Thus we need to define a measure of how well or badly a model fits.

#def[
  The *residual sum of squares* of a simple linear model is given by
  $ "RSS"(alpha, beta) = sum_(i=1)^n (y_i - alpha - beta x_i)^2 $
]

#theorem[(Least squares estimates)

  For the simple linear model, the least squares estimates of $alpha$ and $beta$, $hat(alpha)$ and $hat(beta)$ respectively, are given by
  $
    hat(alpha) & = overline(y) - hat(beta) overline(x) = sum_(i=1)^n (1/n - ((x_i - overline(x))overline(x))/(S_(x x))) \
     hat(beta) & = (S_(x y))/(S_(x x)) = sum_(i=1)^n ( (x_i - overline(x))/(S_(x x)) )y_i
  $
  where $S_(x x) = sum_(i=1)^n (x_i - overline(x))^2 eq.not 0$ and $S_(x y) = sum_(i=1)^n (x_i - overline(x))(y_i - overline(y))$
]

We consider the properties of a least squares estimate if we replace observations $y$ with random variable $Y$.

#def[
  For the random variables $Y_1,...,Y_n$ an estimator $hat(theta)$ is *linear* if it is of the form
  $ hat(theta) = sum_(i=1)^n t_i Y_i $
  for known constants $t_1,...,t_n$.
]

#prop[
  For the simple linear model, the least squares estimators $hat(alpha)$ and $hat(beta)$ are unbiased estimators of $alpha$ and $beta$ respectively.
]

#theorem[
  For the simple linear model, the least squares estimators $hat(alpha)$ and $hat(beta)$ satisfy
  $
               "Var"(hat(alpha)) & = ( ( sum_(i=1)^n x_i^2)/(n S_(x x)) ) sigma^2 \
                "Var"(hat(beta)) & = 1 / (S_(x x)) sigma^2 \
    "Cov"(hat(alpha), hat(beta)) & = (- overline(x))/(S_(x x)) sigma^2.
  $
]

If $epsilon_i tilde cal(N)(0,sigma^2)$, then $Y_i$ follows a normal distribution and as $hat(alpha)$, $hat(beta)$ are linear sums of $Y_i$s they too are normal distributed. We can then perform hypothesis tests or construct confidence intervals given we know the distribution of $sigma^2$.

#theorem[
  An unbiased estimator of $sigma^2$ is
  $
    hat(sigma)^2 = 1/(n-2) sigma_(i=1)^n hat(epsilon)_i^2 = 1/(n-2) sigma_(i=1)^n (Y_i - hat(alpha) - hat(beta) x_i)^2.
  $
]

#theorem[
  For the simple linear model with each $epsilon_i tilde cal(N)(0,sigma^2)$,
  $ ( (n-2)hat(sigma)^2 )/sigma^2 tilde chi^2_(n-2). $
]

#corollary[
  For the simple linear model with each $epsilon_i tilde cal(N)(0,sigma^2)$,
  $
    (hat(alpha) - alpha) / (hat(sigma) sqrt(sum_(i=1)^n x_i^2 \/ n S_(x x))) = (hat(alpha) - alpha)/(hat(sigma)_(hat(alpha))) &tilde t_(n-2) \
    (hat(beta) - beta)/(hat(sigma) \/ sqrt(S_(x x))) = (hat(beta) - beta)/(hat(sigma)_(hat(beta))) &tilde t_(n-2).
  $
]

=== R-Squared

#prop[
  For the simple linear model
  $ sum_(i=1)^n (y_i - overline(y))^2 = sum_(i=1)^n (hat(y)_i - overline(y))^2 + sum_(i=1)^n (y_i - hat(y)_i)^2 $
]

This can be intpreteted as:

Total sum of squares = Regression sum of squares + Residual sum of squares

or as

Total error = Regression Error + Random Error

#def[
  The *coefficient of determination* $R^2$ is defined
  $
    R^2 = (sum_(i=1)^n (hat(y)_i - overline(y))^2)/( sum_(i=1)^n (y_i - overline(y))^2) = 1 - (sum_(i=1)^n (y_i - hat(y)_i)^2)/(sum_(i=1)^n (y_i - overline(y))^2)
  $
  and can be used to quantify how well the fitted model describes the data, where the numerator is the variance from the corelation and the bottom is the total variance.
]
