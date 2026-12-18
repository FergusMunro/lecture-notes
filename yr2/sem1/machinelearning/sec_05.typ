#import "preamble.typ": *


#pagebreak()

= Unsupervised Learning

Unsupervised learning describes machine learning algorithms that work on unlabelled data. It has several uses:
- clustering data
- dimesionality reduction
- probability distribution estimation
- anomaly detection

== Distances and Representations

As we have no labels, algorithms rely on the distances between datapoints.

The distances depend entirely on the representation we choose for our data.

Simple ways to change representations include feature scaling. Simple distance formulas include

#def[

  - The *euclidean distance* is defined as
  $ d(x,y) = sqrt(sum_i (x_i - y_i)^2). $

  - The *manhatten distance* is defined as
  $ d(x,y) = sum_i |x_i - y_i |. $
  - The *hamming distance* is defined as the number of mismatching bits in two bit strings.
  - The *Mahalobis distance* is defined as
  $ d_Sigma (x,y) = sqrt((x- y)^T Sigma^(-1) (x - y)) $
  where $Sigma$ is the covariance matrix. It is used in high-dimensional Gaussian distributions. It accounts for correlations across different dimesions.
  - The *Jaccard Index* is defined as
  $ J(x, y) = (|x inter y|)/( |x union y|) $


]

#def[
  The *cosine similarity* of two points, defined
  $ "similarity"(bold(x), bold(y)) = ( bold(x) dot bold(y) )/( norm(bold(x)) norm(bold(y)) ) $
  measures the angle between two vectors.
]
