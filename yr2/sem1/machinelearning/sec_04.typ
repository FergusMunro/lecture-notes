#import "preamble.typ": *

#pagebreak()

== Testing Models

To choose the best hyperparameters, it is necessary to evaluate a certain model.

K-fold cross validation consists of splitting the data into $K$ equally sized parts, then for each fold, training the model on all data except that fold and testing it on that fold. This is repeated for every fold and the error is averaged.

=== Bias and Variance

*Bias* represents how far of, on average, the model's predictions are from the real truth value.

*Variance* measures how much a learned modle would change on a different sample of training data.

Ideally, a model has low bias and variance.

A model that has not been trained much has higher bias but lower variance, called *underfitting*. A model that has been highly trained has lower bias but higher variance, called *overfitting*.

