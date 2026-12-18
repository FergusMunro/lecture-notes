#import "preamble.typ": *

== Ensemble Learning

There a three main ways to perform ensemble learning:
- Stacking: Multiple ML algorithms that are combined with a meta-learner
- Bagging
- Boosting: Where a model is trained sequentially but both older and newer versions contribute to the final prediction

=== Random Forest

Another way to solve the problems with a decision tree is to use a random forest (of decision trees). Many decision trees 'vote' on their predicted classification/value, and the final prediction is the plurality or average. Each tree is a "weak" learner, capturing a different pattern.

As the training algorithm for decision trees is deterministic, to avoid every tree becoming identical it's necessary to add some randomness to the training process.

It is an ensemble model that uses bagging, feature selection with a decision tree as the individual classifier.

#def[
  *Boostrap sampling*, also known as *bagging*, involves training each tree on a random subset (with replacement) of the training data. If there are $N$ rows, usually $N$ entries of data are sampled.

]

#def[
  *Feature selection* involves only giving each decision tree in a random forest classifier a random selection of $m$ out of $D$ features during training.

  Typically, $m = sqrt(D)$ for classification and $m = D/3$ for regression.
]

Typically, a random forest classifier consists of around 100-500 decision trees.

#def[
  The *out-of-bag error* of a random forest classifier on a training sample $x^((i))$ is the average error of the classifiers that did not include $x^((i))$ in their training set.
]

Random Forest has all the advantages of decision trees, and it can also estimate the relative importance of different features. However, it:
- lacks interpretability
- is computationally expensive and has large memory usage
- has a longer prediction time

=== Adaptive Boosting

Boosting is a different way to build an ensemble learner, where you build a strong model from sequential models, where each model improves or corrects the mistake made by the previous ones.

#def[
  An *Adaboost model* is an ensemble learner that uses boosting built from $T$ decision stumps with hypothesis function $h_t$, and has hypothesis function
  $ h(x) = sum_(i=1)^T alpha_t h_t (x) $
  where $alpha_t$ is the significance value of a specific model.
]

#def[
  The *significance value* of a weak learner $t$ in an adaboost model, $alpha_t$ is defined
  $ alpha_t = 1/2 ln((1- epsilon_t)/epsilon_t) $
  where $epsilon_t$ is the weighted classification error.
]

#def[
  The *weighted classification error* of a weak learner $t$ in an adaboost model is defined
  $ epsilon_t = sum_(i=1)^n D_t (i) bb(1)(h_t (x_i) eq.not y_i) $
  and is used to train weak learner $t$.
]


#def[
  The *sample weight* of a specific sample $i$ for weak model $t+1$ determines how much importance the model places on that sample, is defined:
  $
    D_(t+1)(i) & = D_t (i) exp(alpha_t) quad  && "if" h_t (i) eq.not y(i) \
    D_(t+1)(i) & = D_t (i) exp(-alpha_t) quad && "if" h_t (i) = y(i).
  $
  and is then normalized so that $sum_(i=1)^n D_(t+1) (i) = 1$. The initial weight is defined
  $ D_0 (i) = 1/n quad forall 1<=i<=n. $
]

This means that the subsequent learner $t+1$ focuses on the mistakes of model $t$, and models that make a big improvement over their predecessor are given more weight in the final model.

The advantages of Adaboost are that it:
- is simple and easy to implement
- works better with weak learners and improves them significantly
- less prone to overfitting as made of many simple models

However, is has downsides including:
- sensitivity to noise
- cannot be trained in parallel (unlike bagging)
- originally designed for binary classification

