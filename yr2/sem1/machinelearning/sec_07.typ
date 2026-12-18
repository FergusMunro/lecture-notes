#import "preamble.typ": *


#pagebreak()

== Dimensionality Reduction

#def[
  *Dimensionality reduction* is any algorithm that approxmiately represents a matrix $X in RR^(n times d)$ as $Y in RR^(n times k)$ with $k << d$.
]

=== Principal Component Analysis

The idea of principal component analysis is to project the matrix $X$ onto some orthogonal directions that have the highest variance, representing the best lower-dimensional "slices" through which to view the data to capture the most high-dimensional information.

#def[
  *Principal component analysis* is a dimensionality reduction algorithm on data $X in M_(n,d)$ to dimension $k in M_(n,k)$ with the following steps:
  - Ensure the data has zero-mean across every axis by translating to the center giving $B$
  - Find unit vector $u_1$ with maximum variance when every $x_i$ is projected onto $u$ given by
  $ "Var"(u^T B) = 1/(n-1) sum_(l=1)^n (sum_(j=1)^k u_i b_(l j))^2. $
  - Find orthonormal vector $u_2$ with highest variance from remaining possible lines and repeat for $u_3,...,u_k$
  - Create change of basis matrix $V in M_(d,k)$ with columns $u_1,...,u_k$
  - The lower dimensional representation of $X$ is $P = B V$
]

#theorem[
  The orthonormal lines giving maximal variances when $B$ is projected onto is are the largest eigenvectors of the covariance matrix of $X$, $Sigma$.
]
#proof[
  The covariance matrix on matrix $X$ with mean $0$ is defined
  $ Sigma_(i j)= 1/(n-1) sum_(l=1)^d (x_(l i) x_(l j)). $
  Then the variance projected onto a line is
  $
    "Var"(u^T X) & = 1/(n-1) sum_(l=1)^n (sum_j u_j x_(l j))^2 \
                 & = 1/(n-1) sum_(l=1)^n sum_j sum_k mu_j mu_k x_(l j) x_(l k) \
                 & = sum_(j) sum_k u_j u_k 1/(n-1) sum_(l=1)^n x_(l j) x_(l k) \
                 & = sum_j sum_k u_j u_k Sigma_(j k) \
                 & = u^T Sigma u.
  $
  Then as $||u|| = 1$ this is largest when $u$ is the largest eigenvector of $Sigma$.
]

#def[
  *Whitening* is an optional final step of PCA that also normalises the transformed data so that its covariance matrix is the identity map.

  As the data already has $0$ covariance when $i eq.not j$ from the transformation onto the eigenvectors it simply divides scales each coordinate by $sqrt(lambda_i)$, which means that the final covariance matrix ends up as $Sigma = I_k$.
]

=== Singular Value Decomposition

Singular value decomposition allows us to write any matrix $X in M_(n,d)$ as
$ X = U Sigma V^T $
where $U, V$ have orthonormal columns and $Sigma$ is diagonal with the singular values, sorted with the largest first. We can approximate the matrix at rank $k$ with $U in M_(n,k), Sigma in M_(n,k)$ and $V in M_(k,d)$. A full rank approximation is given by $k = min(n, d)$.

SVD can do PCA.

The limitations of SVD and PCA are that it assumes data is made of linear subspaces, but lots of real data is curved.

=== Manifold Learning

Manifold learning aims to recover the low-dimensional structure of curved data.

Curved surfaces are almost flat on the small scale, so these can be constructed and combined into a global layout.

#def[
  *Isomap* keeps the geodesic distance:
  - connects eachs point to its $k-$nearest neighbours
  - distance is the shortest path through the graph
  - places the points in a $2$-D so that their distances match the path length
]

#def[
  *Locally Linear Embedding (LLE)* uses the fact that small neighbourhoods are almost flat.

  - Write each point as a weighted mix of its $k-$nearest neighbours with weights summing to $1$
  - Keep these weights fixed
  - Find $2-$D poitns rebulit by the same weights, thus maintaining the linear relationship between close points
]

#def[
  *$t-"SNE"$* is a dimensionality reduction algorithm that matches neighbour probabilities in $2-$D

  - input: $p_(j | i)$ is how likely $i$ picks $j$ as neighbour
  - $2-D$ embedding $q_(i,j$
  - minimize $K L(P || Q)$
  - *perplexity*
]

== Generative Models
=== Guassian Mixture Models

TODO

=== Graphical Models

A
