#import "preamble.typ": *

== Non-Parametric Models

A non-parametric model makes minimal assumptions about the functional form of the model. It needs no training and instead uses training data directly in predictions.

=== K-Nearest Neighbours

Given a test sample, it finds the $K$ training samples 'closest' to the test sample, and the class with the plurality of samples decides the final prediction.

The lower the value of $K$, the more complex the model and so more likely to overfit. Conversely, the higher the value of $K$, the simpler the model and the more likely to underfit.

KNN can also be used for regression. It averages the $y^((i))$ of the $K$ closest $x^((i))$ and uses this as its prediction.

KNN is good for small to medium datasets, with low to moderate dimensionality ($<20-50$), and where the problem in non-linear.

==== Feature Scaling
Often, parameters will be on different scales and so if one is much larger it will dominate the others. To remove this bias, you can use features scaling.

One method of feature scaling is min-max normalisation:
$ x_j^"norm" = (x_j - min(x_j))/(max(x_j) - min(x_j)). $

=== Decision Tree

#def[
  A *decision tree* is a supervised learning model that predicts a target variable by recursively splitting data into a tree-like structure of decisions.

  It consists of:
  - a *root node*
  - *decision nodes*: representing choices to be made
  - *leaf nodes*: final outcomes (class or value)
  Thus a decision tree can be used for both classification or regression.

]

#def[
  *Entropy* represents the uncertainty of the sample values in information, defined
  $ E(S) = - sum_(c=1)^C p_c log_2 p_c $
  where $p_c$ represents the probability a random sample from $S$ is in class $c$.
]

#def[
  The *information gain* of splitting a set $S$ over a feature $a$ represents how much the uncertainty decreases by partitioning the dataset, defined:
  $ I G(S,a) = E(S) - sum_(v in cal(A)) (|S_V|)/(|S|) E(S_v) $
  where $cal(A)$ represents all possible values for features $a$ and $(|S_V|)/(|S|)$ represents the proportion of rows with feature $v$.
  Thus information gain is the weighted average decrease of entropy by splitting over a specific feature.
]

Our goal is to reduce entropy, so we want to find
$ max_a I G(S,a) $
and create a decision node that splits new data based on it's value of feature $a$.

Over continuous data, the idea is almost identical, but you also find the partition value $theta$ that maximises information gain. Possible value of $theta$ come from the midpoints between adjacent sorted feature values. Thus we find
$ max_(j,theta) "IG"(x_j, theta). $

Decision trees are useful because they are:
- simple to understand
- require minimal data preparation (e.g. scaling)
- are extremely versatile
However, they are:
- prone to overfitting
- unstable (small changes in data change final tree significantly)
- computationally expensive for large datasets.

One way to solve these problems is to prune the tree, either pre-pruning (setting maximum depth) or post-pruning (removing branches that don't improve accuracy).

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
  An *Adaboost* model is a binary or multiclass classifier built from decision trees (stumps) and boosting.

  It combines weak models (decision stumps) that are only slightly better than guessing

  Each weak model has hypothesis function $h_t : cal(H) ->{-1,1}$ and significance value $alpha_t$, and the overall hypothesis function is
  $ H(x) = "sign"( sum_(t=1)^T alpha_t h_t (x) ). $
  The significance value, $alpha_t$ is defined
  $ alpha_t = 1/2 ln((1-epsilon_t)/epsilon_t) $
  The weighted classification error $epsilon_t$, is defined
  $ epsilon_t = sum_i D_t (i)bb(1)(h_t (x_i) eq.not y_i) $
  depending on the sample weight $D_t (i)$. If the sample is mis-classified by the current model, then the new sample weight $D_(t+1)$ is given by
  $ D_(t+1)(i) = D_t (i) exp(alpha_t) $
  and if it is correctly classified
  $ D_(t+1)(i) = D_t (i) exp(- alpha_t) $
  and then all weights are normalized so that they sum to $1$. This means that the next learner focuses more on the samples that the previous got wrong.
]

The advantages of Adaboost are that it:
- is simple and easy to implement
- works better with weak learners and improves them significantly
- less prone to overfitting as made of many simple models

However, is has downsides including:
- sensitivity to noise
- cannot be trained in paralell (unlike bagging)
- originally designed for binary classification

=== Naive Bayes

#def[
  A *naive bayes classifier* has a hypothesis function that predicts $PP(Y_k | X)$ for $Y$, $X_i$ taking discrete values and assuming $X_i, X_j$ are conditionally independent for $1 <= i < j <= n$ given $Y_k$. It has hypothesis function
  $
    h(X) & = max_(Y_i) PP(Y_i | X) \
         & = max_(Y_i) (PP(X | Y_i) PP(Y_i))/ (PP(X)) \
         & = max_(Y_i) PP(X | Y_i) PP(Y_i) \
         & = max_(Y_i) product_(j = 1)^n PP(X_j | Y_i) PP(Y_i) \
  $

  If $Y$ can only take two possible values, it is called *Bernoilli Naive Bayes*. Otherwise the model is called *Multinomial Naive Bayes*.
]

#def[
  The *gaussian normal distribution* has conditional pdf
  $ f_(X_j) (x_j | y = c) = cal(N)(mu_(c,j), sigma^2_(c,j)) $
]

#def[
  A *guassian naive bayes classifier* has a hypothesis funciton that predicts $PP(Y_k | X)$ for $Y$, $X_i$ taking continuous values and assuming that $X, Y$ follow a gaussian distribution, thus
  $ PP(X_j | Y_(i)) = 1/(sqrt(2 pi sigma^2_(i,j))) exp(- (x_j - mu_(i,j))^2 / (2 sigma_(i,j)^2)) $
]

The advantages of Naive Bayes are:
- Fast training and prediction
- Handles high-dimensional data well
- Performs well with limited data
However, it:
- Assumes feature independence
- Assumes gaussian distribution
- Outputs a probability which may be unreliable
- Cannot learn feature interaction
