#import "preamble.typ": *

= Integration
== Upper and Lower Riemann Sums

#def[
  A *subdivision* $P$ of $[a,b]$ is a finite set $P subset A$ such that $a in P$ and $b in P$.

  Subdivisions are defined $P = {x_0, x_1,..., x_n}$ with
  $ a = x_0 < ... < x_n = b. $
  $P$ divides $[a,b]$ into $n$ subdivisions. For each $i = 1,...,n$ we write $I_i = [x_{i-1},x_i]$, the $i^"th"$ subdivision of $P$, with length $|I_i| = x_i - x_(i-1)$.

  $P$ is a *uniform subdivision* of $[a,b]$ if it divides $[a,b]$ into intervals with the same lengths.
]

#def[
  Let $f:[a,b] -> bb(R)$ be bounded and $P = {x_0,...,x_n}$ be a subdivision of $[a,b]$. The *lower Riemann sum* of $f$ for $P$, denoted $L(f,P)$, is defined
  $ L(f,P) := sum_( i = 1)^(n) (inf_(I_i) f)|I_i|. $
  The *upper Riemann sum* of $f$ for $P$, denoted $U(f,P)$, is defined as
  $ U(f,P) := sum_( i = 1)^(n) (sup_(I_i) f)|I_i|. $
]

#lemma[
  Let $f:[a,b] -> bb(R)$ be bounded, and let $P$ be a subdivision of $[a,b]$. Then
  $ L(f,P) <= U(f,P). $
]
#proof[
  For each $I_i, inf_(I_i) <= sup_(I_i)$. Hence the sum is less and so $L(f,P) <= U(f,P)$.
]

== Refinement of Subdivision
Our goal now is to prove that for any two subdivisions $P, Q$, $ L(f, P) <= U(f, Q). $

#lemma[
  Let $f : [a,b] -> bb(R)$ be bounded and $P, Q$ be subdivisions of $[a,b]$ with $P subset Q$. Then
  $ L(f,P) <= L(f,Q) <= U(f,Q) <= U(f,P). $
]
#proof[
  We only prove the first inequality, as the second is analagous. We prove that this is true for a set $Q$ with one additional point $q$ such that $Q = P union {q}$, and can then use induction to prove the full result.

  There is a unique index $k$ such that $x_(k-1) < q < x_k$, and the interval $[x_(k-1),x_k]$ has been split into intervals $[x_(k-1), q]$ and $[q,x_k]$. Thus the term corresponding to that interval in $L(f, P)$ has been replaced by two terms for the new intervals in $L(f, Q)$. Thus we want to show
  $ (inf_(|x_(k-1),x_k|) f)(x_k - x_(k-1)) <= (inf_(|x_(k-1),q|) f)(q - x_(k-1)) + (inf_(|q,x_k|) f)(x_k - q). $
  Because
  $ inf_(|x_k,x_(k-1)|) f <= inf_(|x_(k-1),q|) f, inf_(|q, x_k|) f $
  this inequality is true.
]

#def[
  Let $P, Q$ be subdivisions of $[a,b]$. We say that $Q$ is a *refinement* of $P$ if $P subset Q$.
]

#theorem[
  Let $f: [a,b] -> bb(R)$ be bounded and $P, Q$ be subdivisions of $[a,b]$. Then
  $ L(f,P) <= U(f,Q) $
]
#proof[
  Let $R = P union Q$. Then $R$ is a subdivision of $[a,b]$ and a refinement of both $P$ and $Q$. Thus
  $ L(f,P) <= L(f,R) <= U(f,R) <= U(f,Q) $
]

== Definition of the Integral

#def[
  Let $f:[a,b] -> bb(R)$ be a bounded function. Define the *upper integral* of $f$ to be
  $ overline(integral_a^b) f := inf {U(f,P) | P "is a subdivision of" [a,b]} $
  and the *lower integral* to be
  $ underline(integral_a^b) f := sup {L(f,P) | P "is a subdivision of" [a,b]}. $
]

From the previous theorem, we know that the lower integral is always less than or equal to the upper integral.

#def[
  A bounded function $f:[a,b] -> bb(R)$ is *Riemann integrable* if
  $ overline(integral_a^b) f = underline(integral_a^b) f. $
  In this case, the *Riemann integral* of $f$ is defined to be the common value
  $ integral_a^b f = overline(integral_a^b) f = underline(integral_a^b) f. $
]

