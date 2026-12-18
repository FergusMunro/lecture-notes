#import "preamble.typ": *

= Statistical Learning Theory

In *statistical learning theory*, we consider data as a random variable to formalize and quantify the selection and success of training of supervised machine learning models. It has the following assumptions:
1. Data belongs to a probability space $(Omega, cal(F), PP)$.
For example, a labelled dataset $D = {(x_1, y_1),...,(x_N, y_N)}$ consists of independent random samples from the same distribution $(X(omega), Y(omega)) ~ PP$.
2. There exists a *hypothesis class* $cal(H) = {h_theta(x)}$ of considered prediction rules.
This includes all possible values of $theta$ but also different families of functions (polynomials, trigonometric etc).

If a data-label point is a random variable, so is the pointwise loss of any prediction rule. We are interested in the *statistics of prediction success*, such as:
- the expectation of the loss of a given prediction rule at any possible sample from $PP$
- the probability that the loss is below some upper bound
- the expectation or lower bound of the size of the training dataset that is needed to train a prediction rule with a desired expectation or upper bound on the loss.

#def[
  Given a data probability space $(Omega,cal(F), PP)$ and a prediction rule $h_theta (x)$, the *expected risk* is defined as
  $ L(theta) = EE[l(Y(omega), h_theta (X(omega)))], quad (X(omega), Y(omega)) ~ PP $
]

If the variable of the loss $l(Y(omega), h_theta (X(omega))$ is bounded, both the training loss and the test loss converge to the expected risk.

In turn, empirical risk minimisation can be seen as fitting a prediction rule to a finite number of known empirical samples from the desired distribution.

== Bias-Variance Tradeoff

The size of the hypothesis class, $|cal(H)|$, can be understood as the complexity of the model of prediction rules.

Suppose for a given training dataset $D_"train"$ we compure the empirical risk minimizer $theta^*$.

The *bias loss* is defined $ L_"bias" = min_(h_(theta^* in cal(H))) L(theta^*). $ It is the smallest loss achievable by any prediction rule within the hypothesis class $cal(H)$, measuring the irreducible bias. Expanding the hypothesis class reduces the bias. A high bias represents undefitting.

The *variance loss* is defined
$ L_"var" = L(theta^*) - L_"bias". $
One can show that $EE[L_D_"train" (theta^*)] = L(theta^*)$. Then $L_"var" = EE[L_D_"train" (theta^*) - L_"bias"]$ looks like the variance of the loss over the random selection of the training data (and is the exact variance if the loss function is the mean squared error).

If the model is too large, using only $m$ data points cannot define all the model parameters, so $L_D_"train"$ will vary significantly from one $D_"train"$ to another. This means the model is overfitting.

As $L_"bias"$ decreases with $|cal(H)|$ and $L_"variance"$ increases, their sum $L(theta^*)$, exhibits a minimum at an intermediate model complexity.

#def[
  The *Vapnik-Chervonenkis (VC) dimension* of a hypothesis class $cal(H)$ is the largest $m in NN$ such that there exists $X = {x_1,...,x_m}$ of $m$ distinct domain points, such that for any labels $y_1,...,y_m in {-1,1}$ there exists a prediction rule, $h in cal(H)$, that reconstructs those labels exactly $(h(x_i) = y_i)$.
]

#theorem(name: "The fundamental theorem of Statistical Learning")[
  Let the pointwise loss be $l(y, hat(h) = |hat(y) - y|$. Fix $epsilon, delta > 0$, and suppose there exists a probability space $(Omega, cal(F), PP)$, defining the binary classification problem, such that the training set $D_"train" = {(x_1,y_1),...,(x_m, y_m)}$ consists of $m$ independent random samples from $PP$. Suppose the hypothesis class $cal(H)$ has the VC dimension $k in NN$. Then there exists a constant $C > 0$ independent of $epsilon, delta$ and $k$ such that if
  $ m >= C/(epsilon^2) (k log (epsilon^(-1)) + log(delta^(-1))), $
  then with probability of at least $1 - delta$ the expected and empirical risks are close,
  $ | L(theta) - L_D_"train"(theta)| <= epsilon. $
]
