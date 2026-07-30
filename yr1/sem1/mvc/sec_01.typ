#import "preamble.typ": *

= Single Variable Calculus
== Gradients and Derivaties

#def[
  The *gradient* of a curve $y = f(x)$ is defined as
  $ (d y) /(d x) = f(x) $
  and measures how quickly it is changing.
]

#def[
  The *indefinite integral* of $f$ is a function $g$ such that
  $ (d g)/ (d x) = f(x) $
  and is written as
  $ g(x) = integral f(x) d x. $
  $g$ is also known as the *antiderivative* of $f$.
]

#def[
  The *definite* integral of $f$ is the net signed area between $f$, the horizontal axis and the lines $x = a, x = b$, and is written
  $ integral_a^b f(x) d x . $
]

#theorem[
  *(Fundamental Theorem of Calculus)*

  Let $f : [a,b] -> RR$ be a continuous function. Then

  - The function has antiderivative $g$ given by
  $ g(x) = integral_a^x f(u) d u . $
  - Given any antiderivative $h$ of $f$,
  $ integral_alpha^beta f(y) d u = h(beta) - h(alpha) = g(beta) - g(alpha). $
]
#proof[
  TBD.
]

#corollary[
  If $alpha, beta$ are differentiable functions on $[a,b]$ with $a <= alpha(x), beta(x) <= b$ for all $x in [a,b]$, then
  $ d / (d x) integral_(alpha(x))^(beta(x)) f(u) d u = f(beta) (d beta) / (d x) - f(alpha) (d alpha) / (d x) $
]
#proof[TBD.]

Integration can also be used to find other properties of curves, beyond area.

#prop[*(Arc Length)*

  The arc length of a curve between $a$ and $b$ is given by
  $ S(a,b) = integral_a^b sqrt(1 + ( (d y) / (d x) )^2) d x. $
]

#prop[ *(Surface Area of Revolution)*

  The area of a surface of revolution of a curve between $a$ and $b$ is given by
  $ A(a,b) = 2 pi integral_a^b y sqrt(1 + ( (d y) / (d x))^2) d x . $

]
