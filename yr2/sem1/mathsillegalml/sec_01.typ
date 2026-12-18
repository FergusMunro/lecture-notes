#import "preamble.typ": *

= Basic Definitions

#def[
  An *unlabelled dataset* is a set $D = X = {x_i}_(i=1)^m$ of some data objects $x_i in X$, where $X$ is a potentially larger set of admissible data.
]

#def[
  A *labelled dataset* is a set $D = (X, y)$ which contains both data objects $X = {x_i}_(i=1)^m$, and a vector $y = {y_i}_(i=1)^m$, $y_i in Y$, which depend on $x_i$. This is, for each $x_i in X$ there corresponds a *unique* label $y_i$.
]

#def[
  A *prediction rule* is a function $h_theta(x) : X -> Y$ that for each $x in X$ predicts a label $y in Y$, for an admissible vector of tuneable parameters $theta$.
]

#def[
  Let $f, g : RR^n -> RR^n$. We say that $theta^* in RR^n$ is a *root* of $f$ if $f(theta^*) = 0$. We say that $theta^* in RR^n$ is a *fixed point* of $g$ if $g(theta^*) = theta^*$.
]

For some $f$, define $g(theta) = theta + t f(theta)$. Then $theta^*$ is a fixed point of $g$ iff it is a root of $f$.

#def[
  Given $g: RR^n -> RR^n$, the *fixed point iteration* is a sequence $theta^0, theta^1, ...$ started from an initial guess $theta^0 in RR^n$, where $theta^(k+1) = g(theta^k)$.
]

#def[
  A prediction rule is said to *undefit* if both the fitting error and the prediction error are large.
]

= Training Prediction Rules

#def[
  A prediction rule is said to *overfit* if the fitting error is small, but the prediction error is large.
]

#def[
  *Data splitting* is a random a priori partitioning of the given dataset $D$ into a training dataset $D_"train"$ and a test dataset $D_"test"$, which together partition $D$.
]

#def[
  A *pointwise loss function* is a function $l : Y times Y -> RR_+$ that takes the true label $y$ and a prediction $hat(y)$ and produces a real nonnegative number representing how much erro is made on this particular prediction.
]
#def[
  Given a pointwise loss function $l$, training domain points $X_"train" = {x_1, ..., x_m}$ and corresponding labels $y_"train" = {y_1,...,y_m}$, and a prediction rule $h_theta (x)$, the *empirical risk* is the average pointwise loss of $D_"train"$:
  $ L_(D_"train") (theta) = 1/m sum_( i = 1)^(m) l(y_i, h_theta (x_i)) $
]

#def[
  Given a pointwise loss function $l$, training domain points $X_"train"$, corresponding labels $y_"train"$ and a prediction rule $h_theta (x)$ with $theta in RR^n$, the *empirical risk minimiser* is defined as
  $ theta^* = arg min_(theta in RR^n) L_(D_"train") (theta). $
]

#def[
  Given a pointwise loss function $l$, test domain points $X_"test"$, corresponding labels $y_"test"$ and a prediction rule $h_theta (x)$, the *test loss* is the average pointwise loss of $D_"test"$:
  $ L_(D_"test") (theta) = 1/(N- m) sum_( i = m + 1)^(N) l(y_i, h_theta (x_i)). $
]
