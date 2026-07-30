#import "preamble.typ": *
#import "@preview/cetz:0.3.1"
#import "@preview/diverential:0.3.0": *

= Multivariable Differentiation

== Coordinate Systems

#def[
  *Polar Coordinates* are a two dimensional coordinate system specificying the point by two numbers, $r$, the distance from the origin, and $theta$, the anticlockwise angle between the polar axis and the horizontal axis (in the right direction).
]

#prop[
  If the cartesian coordinates $(x,y)$ and polar coordinates $(r, theta)$ refer to the same point, then
  $ x = r cos theta wide wide y = r sin theta. $
]

#def[
  *Cylindrical Polar Coordinates* are a three-dimensional coordinate system, using three numbers: $r,theta,z$. $r$ and $theta$ are two-dimensional polar coordinates in the $x y$ plane, and $z$ is the directed perpendicular distance from the $x y$ plane and the point.
]

#def[
  *Spherical Coordinates* are the 3-dimensional analogue of polar coordinates. There are three values: $rho >= 0$, the distance from the origin; $theta$, the angle from the positive $x$-axis (also called the azimuth) and $phi$, the angle from the positive $z$-axis (also called inclination).
]

#prop[
  If the three-dimensional cartesian coordinates $(x,y,z)$ and spherical $(rho, theta, phi)$ refer to the same point, then
  $ x = rho sin phi cos theta \ y = rho sin phi sin theta \ z = rho cos phi $
]

== Partial Derivatives

#def[
  Given a function $f$ of two variables, if $(x_0, y_0)$ is a point in the domain of $f$, the *partial derivative* of $f$ with respect to $x$ is
  $ dvp(f, x)(x_0, y_0) := lr(dif / (dif x) f(x, y_0)|)_(x = x_0) = lim_(h -> 0) ( f(x_0 + h, y_0) - f(x_0, y_0)) / h. $

  Similarly, the *partial derivative* of $f$ with respect to $y$ is
  $
    dvp(f, y)(x_0, y_0) := lr(dif / (dif x) f(x_0, y) |)_(y = y_0) = lim_(h -> 0) ( f(x_0, y_0 + h) - f(x_0, y_0)) / h.
  $
]

#remark[
  The partial derivatives are themselves functions of two variables. We write them either as
  $ dvp(f, x), wide wide dvp(f, y) $
  or
  $ f_x(x,y), wide wide f_y(x,y) $
]

#def[
  Partial derivatives themselves have partial derivatives, called *second order* partial derivatives. There are four possibilities compared to a single variable derivative.

  $
    dvp(f, x, deg: 2) = dvps(( dvp(f, x) ), x) = f_( x x) wide wide dvp(f, y, deg: 2) = dvps(( dvp(f, y) ), y) = f_( y y)
  $
  $
    dvp(f, x, y, deg: 2) = dvps(( dvp(f, y) ), x) = f_( x y) wide wide dvp(f, y, x, deg: 2) = dvps(( dvp(f, x) ), y) = f_( y x)
  $


]

#theorem[
  Let $f$ be a function of two variables. If $dvp(f, y, x, deg: 2)$ and $dvp(f, x, y, deg: 2)$ are continous at a point $(a,b)$, then
  $ dvp(f, y, x, deg: 2)(a,b) = dvp(f, x, y, deg: 2)(a,b) $
]

== Critical Points

#def[

  A function $f$ of two variables is said to have a *global maximum* at $(x_0, y_0)$ if $f(x_0, y_0) >= f(x,y)$ for all $(x,y) in Omega$.
  A function $f$ of two variables is said to have a *global minimum* at $(x_0, y_0)$ if $f(x_0, y_0) <= f(x,y)$ for all $(x,y) in Omega$.
  If $f$ has a global maximum or global minimum at $(x_0, y_0)$, we say $f$ has a *global extremum* at $(x_0, y_0)$.

]

#def[

  A function $f$ of two variables is said to have a *local maximum* at $(x_0, y_0)$ if there is a disc $B$ centered at $(x_0,y_0)$ such that $f(x_0, y_0) >= f(x,y)$ for all $(x,y) in B$.
  A function $f$ of two variables is said to have a *local minimum* at $(x_0, y_0)$ if there is a disc $B$ centered at $(x_0,y_0)$ such that $f(x_0, y_0) <= f(x,y)$ for all $(x,y) in B$.
  If $f$ has a local maximum or minimum at $(x_0, y_0)$, we say $f$ has a *local extremum* at $(x_0, y_0)$.
]

#theorem[
  If $f$ has a local extremum at $(x_0, y_0)$, and if the partial derivative of $f$ exists at this point, then
  $ dvp(f, x)(x_0, y_0) = 0, wide wide dvp(f, y)(x_0, y_0) = 0. $
]

#def[
  A point $(x_0, y_0)$ in the domain of a function $f(x,y)$ is called a *critcal point* if
  $ dvp(f, x)(x_0, y_0) = 0, wide wide dvp(f, y)(x_0, y_0) = 0. $
]

Not all critical points are extrema. Those that are not are called _saddle points_.

#theorem[
  Let $f$ be a function of two variables with continous second-order partial derivatives in some disc centered at a critical point $(x_0, y_0)$ and let
  $ D = f_(x x) (x_0, y_0) f_( y y)(x_0, y_0) - f_(x y)(x_0, y_0)^2. $
  Then
  - If $D > 0$ and $f_(x x) > 0$ then $(x_0, y_0)$ is a local minimum.
  - If $D > 0$ and $f_(x x) < 0$ then $(x_0, y_0)$ is a local maximum.
  - If $D< 0$ then $(x_0, y_0)$ is a saddle point.
  - If $D = 0$ no conclusion can be drawn.
]

== Chain Rules

#prop[
  Let $f$ be a differentiable function of two variables $x$ and $y$, where $x = x(t)$ and $y = y(t)$ are differentiable functions of $t$. Then $f(x(t), y(t))$ is a differentiable function of $t$ with
  $ dv(f, t) = dvp(f, x) dv(x, t) + dvp(f, y)dv(y, t) $
]

#corollary[
  Let $f$ be a differentiable function of two variables $x$ and $y$ and let $y = y(t)$ be a differentiable function of $t$. Then the derivative of the function $f(x, y(x))$ is
  $ dv(f, x) = dvp(f, x) + dvp(f, y) dv(y, x) $
]

#corollary[
  Let $f$ be a differentiable function of three variables $x, y, z$,where $x = x(t), y=y(t), z=z(t)$ are differentiable functions of $t$. Then $f(x(t), y(t), z(t))$ is a differentiable function of $t$, and
  $ dv(f, t) = dvp(f, x)dv(x, t) + dvp(f, y)dv(y, t) + dvp(f, z)dv(z, t) $
]

#prop[
  Let $f$ be a differentiable function of two variables $x$ and $y$, where
  $ x = x(t,u) wide wide y = y(t,u) $
  are differentiable functions of $t$ and $u$. Then $f(x(t, u), y(t,u))$ is a differentiable function of $t$ and $u$, and its partial derivatives are given by
  $ dvp(f, t) = dvp(f, x)dvp(x, t) + dvp(f, y)dvp(f, t) \ dvp(f, u)=dvp(f, x)dvp(x, u) + dvp(f, y)dvp(y, u). $
]
