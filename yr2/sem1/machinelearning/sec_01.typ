#import "preamble.typ": *

= Supervised Learning

In supervised learning, the dataset is a collection of labeled examples ${(x^((i)),y^((i)))}_(i=1)^m$. Each $x^((i))$ is a $D$-dimensional feature vector $x^((i)) = (x_1^((i)), ..., x_d^((i)))$, and $f$ is a prediction function such that

$ hat(y)^((i)) = f(x^((i));theta) $

== Parametric Models

A parametric supervised learning models consist of three things:
- The hypothesis function $h(x^((i)))$, used to make predictions
- The cost function $J(y^((i)), hat(y)^((i)))$
- the optimiser

There are two main types of supervised learning:
- regression predicts continuous values
- classification predicts a category or class

=== Linear Regression
Linear regression assumes the target can be approximated by a linear combination of input features. Precisely, it's hypothesis function $h$ is defined as
$ h(x^((i))) = b + sum_(j=1)^d theta_j x^((i))_j $
for some vector of parameters $bold(theta)$. By appending $1$ to the top of the $x^((i))$ vector, $h$ can be rewritten as
$ h(x^((i))) = bold(theta)^T x^((i)) $
where $b = bold(theta)_0$.

#def[
  The *mean-squared error* cost function $J$ for a set of labelled data $(bold(x), bold(y))$ with classifier $h$ using parameters $bold(theta)$ is
  $ J(theta) = 1/(2 m) sum_(i=1)^m (h_theta (x^((i))) - y^((i)))^2. $
]

#def[
  *Gradient descent* is a commonly used optimiser. It updates each parameter $theta_J$ in $bold(theta)$ given a loss function $J(bold(theta))$ as follows:
  $ theta_J arrow.l theta_J - alpha delta/(delta theta_J) J(theta) $
  for a given training rate $alpha$.
]

Linear regression uses mean-squared error as its cost function and gradient descent as its optimiser.

#theorem[
  The update rule for a linear regression model with gradient descent over $m$ rows of labelled data $(x^((i)), y^((i)))$ with a mean-squared error cost function is, for each parameter $theta_J in bold(theta)$
  $ theta_J arrow.l theta_J - alpha/m sum_(i=1)^m (h_theta (x^((i))) - y^((i)))x_j^((i)) $
]
#proof[
  We need to show that for a single training row $delta/(delta theta_J) J(theta) = 1/m (h_theta (x^((i))) - y^((i)))x_J^((i))$ and the result follows trivially.
  $
    delta/(delta theta_J)J(theta) & = delta/(delta theta_J) 1/2 (h_theta (x^((i)))-y^((i))))^2 \
    &= 2 1/2 (h_theta (x^((i)))-y^((i))) delta / (delta theta_J) (h_theta (x^((i))) - y^((i))) quad "(Chain rule)" \
    &= (h_theta (x^((i)))-y^((i))) delta / (delta theta_J) (sum_(p=1)^D ( theta_p x_p^((i)) - y_p^((i)))) \
    &= (h_theta (x^((i)))-y^((i))) x_J^((i))
  $
]




=== Logistic Regression
A common classification model similar to linear regression is logistic regression. A straight line is impractical for linear regression, so it instead uses the sigmoid function as it's hypothesis function:
#def[
  The *logistic regression* model uses a sigmoid classifier defined as
  $
    h_theta (x) & = g(theta^T x) \
           g(z) & = 1/(1 + e^(-z)).
  $

]
The hypothesis function can also be thought about as a probability:
$ h_theta(x) & = PP(y=1|x \; theta). $
Thus if $h_theta (x) > 0.5$ we predict $1$ and otherwise $0$. This is equivalent to predicting $1$ if $theta^T x > 0$ and $0$ otherwise.
This effectively partitions the data linearly into two groups.

Not all data is linearly separable. To fix this, we can expand the order of magnitude in the hypothesis function to account for more complex decision boundaries, for example:
$ h_theta (x) = g(theta_0 + theta_1 (x_1 + x_1^2 + x_1^3)_+ ... + theta_n(x_n + x_n^2 + x_n^3)) $

It's not possible to use the mean-squared error cost function, as with the sigmoid function this crease a non-convex (multiple minimums) function that cannot be optimised by gradient descent.

#def[
  The *log loss* cost function, used in logistic regression, is defined as
  $ J(theta) = -[y^((i)) log(h_theta (x^((i)))) + (1- y^((i)))log(1 - h_theta (x^((i))))] $
  for a single example and is averaged across all samples. This is also known as *cross-entropy loss*.
]

Like linear regression, gradient descent is used.

#theorem[
  The update rule for a logistic regression model with gradient descent over $m$ rows of labelled data $(x^((i)), y^((i)))$ with a log-loss cost function is, for each parameter $theta_J in bold(theta)$
  $ theta_J arrow.l theta_J - alpha/m sum_(i=1)^m (h_theta (x^((i))) - y^((i)))x_j^((i)) $
]
#proof[
  Again, we derive $delta/ (delta theta_J)$ and the result follows.
  $
    delta / (delta theta_J) &= delta/(delta theta_J)[-(y^((i)) log(h_theta (x^((i))))) + (1- y^((i)))log(1 - h_theta (x^((i))))] \
    &= -[y^((i))/(h_theta (x^((i)))) delta/ (delta theta_J) h_theta (x^((i))) + (1 - y^((i)))/(1 - h_theta (x^((i))))(delta/(delta theta_J)(1 - h_theta (x^((i)))))] \
    &= -[y^((i))/(h_theta (x^((i)))) h_theta (x^((i)))(1- h_theta (x^((i)))) delta/ (delta theta_J)theta^T x - (1 - y^((i)))/(1 - h_theta (x^((i)))) h_theta (x^((i))) (1 - h_theta (x^((i)))) delta/(delta theta_J)theta^T x] \
    &= - x_J^((i))[y^((i))(1 - h_theta (x^((i)))) - (1 - y^((i))) h_theta (x^((i)))] \
    &= - x_J^((i)) [y^((i)) - h_theta (x^((i)))] \
    &= x_J [h_theta (x^((i))) - y^((i))]
  $
]

==== Classification Methods

There are three main types of classification: Binary, multiclass and multilabel.

To do multiclass classification, a simple method is called *One-vs-All*, where a binary trained for for each class against all other classes. For $l$ labels, this requires training $l$ classifiers. Then, run all of them and choose the class with the highest predicted probability.

Another moethod is *multinomial logistic regression*, also known as *softmax regression*

=== Support Vector Machine

#def[
  A *maximal margin classifier* has hypothesis function
  $ h(x) = "sign"(w^T x + b) $
]

This divides the dataset into two parts by the hyperplane $cal(H) = {x | w^T x + b = 0}$. We must ensure for all $(x_i,y_i)$, that
$
  w^T x + b >= 1 quad "if" y_i = 1 \
  w^T x + b <= -1 quad "if" y_i = -1
$
which is equivalent to ensuring
$ y_i (w^T x + b) >= 1 quad "for all" (x_i,y_i). $

A *Support Vector* $x_0$ is one of the two closest points to the hyperplane. We normalize $(w, b)$ such that $w^T x_0 + b = 1$ or $-1$. Then we want to maximise the distance between $x_0$ and our hyperplane whilst still meeting the above conditions, defined as
$ (|w^T x_0 + b|) / (norm(w)) = 1/norm(w). $
Thus we want to minimize $norm(w)$. For computational reasons we minimize half the square instead.
#def[
  The *hard margin* of a maximal margin classifier is defined as
  $ min_(w,b) 1/2 norm(w)^2 $
  such that
  $ y_i (w^T x + b) >= 1 quad "for all" (x_i, y_i). $
]
$ min_(w,b) norm(w)^2. $

This only works if the dataset is perfectly seperable, which is often not the case. Instead, we can use the soft margin.

#def[
  The *soft margin* of a maximal margin classifier is defined as
  $ min_(w,b,xi_i) 1/2 norm(w)^2 + C sum_(i=1)^n xi_i $
  such that
  $ y_i (w^T x + b) >= 1 - xi_i quad "for all" (x_i, y_i) $
  where
  $ xi_i := max(1- y_i (w^T x + b), 0) $
  and where $C$ is a hyperparameter.
]
A smaller $C$ tolerates more violations and has higher bias, wheras a larger $C$ prioritises a narrow margin and generally has a higher variance.

To actually find the soft margin, you can reformulate the problem using lagrangian methods, defined
$ min_(alpha) 1/2 sum_(i,j) alpha_i alpha_j y_i y_j K(x_i, x_j) - sum_(i=1)^n alpha_i $
such that
$ sum_(i=1)^n alpha_i y_i = 0 quad "and" 0 <= alpha_i <= C. $
The only points $x_i$ where $alpha_i$ does not equal $0$ are the support vectors. $K(x_i,x_j)$ is defined as the inner product of $x_i, x_j$.

Some data is not linearly seperable. This can be solved through increasing the feature dimensionality by a feature map $phi.alt(x)$ where data becomes seperable, however increasing the dimensionality becomes very computationally expensive very quickly.

However, in the lagrangian optimisation problem, we only need to know the inner product between two points. The *kernel trick* thus involves leaving the data in the original dimension, and calculating their inner product in the higher (potentially infinite) one. Example kernels include
- linear: $K(x,z) = x^T z$ (dimension not raised)
- polynomial: $K(x,z) = (x^T z + b)^D$
- radial: $K(x,z) = e^(- gamma norm(x-z)^2)$ (up to infinite dimensional, and can approximate any other kernel. Higher gamma reduces bias and lower gamma reduces variance.)

It's important to perform feature scaling beforehand or a single feature will dominate the model.
