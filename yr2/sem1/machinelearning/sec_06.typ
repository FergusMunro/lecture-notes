#import "preamble.typ": *


#pagebreak()

== Clustering

Clustering is the act of separating data into distinct categories without specifying what these specific categories mean.

=== K-Means Clustering

#def[
  Consider $K$ index sets $C_1,...,C_K$ that partition the set of datapoints. Then a *K-means clustering* is the $K$ index sets with the minimum squared distance between points, that is
  $ min_(C_1,...,C_k) { sum_(k=1)^K sum_(i,j in C_k) d(x_i, x_j)^2 } $
  where $d$ is the euclidean distance.
]

#def[
  The *centroid* of a cluster $C_k$ is defined
  $ overline(x)_k = 1/(|C_k|) sum_(i in C_k) x_i, $
  the mean of the points in $C_k$.
]

#lemma[
  Let $C_1,...,C_K$ partition the set of datapoints. Then
  $ sum_(k=1)^K 1/(|C_k|) sum_(i,j in C_k) d(x_i,x_j)^2 = 2 sum_(k=1)^K sum_(i in C_k) d(x_i, overline(x)_k) $
  where $overline(x)_k$ is the centroid of $C_k$.
]

#prop[
  The optimal set of clusters $C_1,...,C_K$ can be rewritten as
  $ min_(overline(x)_1,..., overline(x)_K) { sum_(k=1)^K sum_(i in C_k) d(x_i, overline(x)_k)^2 } $
  where $C_k$ is defined as the points "closest" to $overline(x)_k$, that is
  $ C_k = {x in bold(x) | min_(overline(x)_1,...,overline(x)_K) d(x - overline(x)_i) = overline(x)_k }. $
]

#def[
  *Lloyd's algorithm for $K$-means clustering* is an algorithm to discover the optimal $C_1,...,C_k$, done in two steps, starting with randomly chosen centroids:
  - identify the clusters based on the points "closest" to each cluster
  - update the centroids with the new mean of the datapoints and repeat.
]

#theorem[
  A $K$-means clustering problem using Llolds with $T$ iterations, $K$ clusters, $N$ datapoints and $D$ features has complexity
  $ cal(O)(T(K + 1) N D) $
]
#proof[
  Calculating the distance between each point and the $K$ centroids has complexity $K N D$ and calculating the mean of the new centroids has complexity $N D$. Then these must both be done every iteration so they are added and multiplied by $T$.
]

#theorem[
  $K$-means clustering's optimization function is not convex and has local minimums.
]

#def[
  *$K$-means ++* is an algorithm for selecting the initial centroids to try to improve the final clustering:
  - Select a datapoint randomly to be the first centroid
  - Calculate the distance between the first centroid and all other points
  - Pick a new point, where the probability of being picked is proportional to the minimum of the squared distance $d^2$ from any of the chosen centroids
  - Repeat until all initial centroids are chosen
]

One way to find the optimal $k$ is to use the *elbow method*, which is to plot the cost function at convergence for many values of $K$, and take the one where it appears to suddenly stop reducing as more values are added, as it is likely overfitting beyond this point.

#def[
  The *variance ratio criterion* is the ratio between cluster separation and cluster dispertion, defined as
  $ ( sum_(i=1)^K n_i d(c_i - overline(c))^2/(k-1))/(sum_(i=1)^K sum_(x in C_i) d(x, c_i)^2 /(n-k) ). $

]
The numerator represents how far apart the clusters are, which we want to maximise, and the denominator is similar to the cost function, that we want to minimize. The $K$ that maximises the variance ratio criterion is a good choice for the optimal $K$.

#def[
  From a datapoint $i in C_k$, let
  $ a(i) = 1/(|C_k| - 1) sum_(j in C_k, i eq.not j) ||x_j - x_i||_2, $
  and let
  $ b(i) = min_(l eq.not k) 1/(|C_k|) sum_(j in C_l) ||x_j - x_i ||_2. $
  Then the *silhouette score* of a point is
  $ s(i) = (b(i) - a(i))/(max {a(i), b(i)}) $
]

The silhouette score $in (-1,1)$ represents how well a point fits into its cluster. The average silhouette score can be used to can be used to evaluate a specific choice of $K$.

$K$-means clustering has several disadvantages:
- $K$ must be decieded as a hyperparameter
- hard-cluster assignment
- sensitive to initialization and outliers
- cannot fit certain shapes (clusters must be convex)

=== Hierarchical Clustering

#def[
  A *hierarchical cluster* is a clustering method where each point is a leaf node on a tree, where different nodes represent different levels of clustering.
  - *agglomerative* (bottom-up) clustering builds the tree by merging individual points
  - *divisive* (top-down) clustering builds the tree by repeatedly splitting an initial cluster that contains all points

  In agglomerative clustering, start with $N$ individual clusters and merge the "closest" pairs together at each stage, then repeating treating the combined pair as a single cluster. The closest pair depends on the *linkage* chosen:
  - *single*: closest member
  - *complete*: farthest member
  - *average*: distance between both means

  Divisive clustering runs another clustering method such as $K$-means to split the clusters at each stage, then repeats on the new clusters.
]

Another linkage algorithm is *ward linkage*, which merges the pair that reduces the within-cluster sum-of-squared error the least.

#theorem[
  Agglomerative clustering has complexity
  $ cal(O)(N^2) $
  and divisive clustering with $K$-means clustering has complexity
  $ cal(O)(T N log N) $
]

Agglomerative clustering is precise, and gives very detailed information, but divisive clustering scales much better.

=== DBSCAN

#def[
  *Density Based Spatial Clustering of Applications with Noise (DBSCAN)* is a clustering algorithm with two parameters:
  - $epsilon$: the radius
  - $N$: the minium number of neighbours

  A *core point* is any point with $>= N$ neighbours within $epsilon$.

  A *border point* has $< N$ neightbours within $epsilon$ where at least one neighbour is a border point.

  All other points are *noise points*.

  Then the core points determine a cluster and the border points are arbitrarily allocated to a nearby cluster.
]

#def[
  The $k-$th *core distance* of a point $a, "core"(a)$, is the distance from a point to it's $k$-th closest neighbour.
]

To choose $epsilon$, plot the sorted $k$-th core distance for each point, usually $k = 5$, and choose $epsilon$ at the 'knee' of the plot - the point where the curve sharply increases in gradient.


The advantages of DBSCAM are:
- it is good for noisy datasets
- its clusters can be non-convex

Some downsides are:
- cannot form clusters of different densities

A solution to this is HDBSCAN.



#def[
  *Hierarchical DBSCAN (HDBSCAN)* is a clustering algorithm.

  It runs DBSCAN several times, increasing $epsilon$ to merge clusters and create new ones. It uses a new measure of distance: mutual reachability, which is the max of $"core"(a), "core"(b)$ and the standard distance between them. This ensures that $a, b$ are only close if they also exist in a dense neighbourhood.

  There is 1 hyperparameter, *min-cluster size*: the size below which a cluster will not be considered.

  HDBSCAN then keeps the most *stable* clusters, that is, those that appear the most in each individual single linkage (a run of regular DBSCAN).
]

#def[
  The *rand index (RI)* of two clusterings (or one cluster and a set of labels) is the set of pairs of points that are clustered the same way in both clusterings. That is, if proportions of pairs that are either clustered together in both clusterings or clustered separately in both.

  The *adjusted rand index (ARI)* corrects for chance, as with higher values of $k$ the rand index will always increase. It is defined
  $ "ARI" = ("RI" - EE["RI"])/(max("RI") - EE["RI"]). $
]

There are several ways to evaluate a clustering:
- *internal scores* such as silhouette score or variance ratio
- *external scores* such as ARI
- *stability*: does the ARI remain constant when the clustering algorithm is ran several times

Internal scores such as silhouette can be misleading: they reward compact convex clusters so $k-$means performs well with it.

==== Soft Clustering

#def[
  A soft assignment of a point $a$ to a cluster $i$ is a probability $p_i (a)$, the probability of being in that cluster. A soft clustering model assigns points to a tuple
  $ (p_1(a), ..., p_k (a)). $
  This is used to convey uncertaintly in clustering, which hard assignment cannot do as easily.
]
