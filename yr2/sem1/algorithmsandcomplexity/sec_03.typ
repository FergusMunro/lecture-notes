#import "preamble.typ": *

#pagebreak()
= Semidecidable Languages and Turing Machines


#def[
  A *Turing machine (TM)* consists of six objects $(Q, Sigma, Sigma_0, s, delta, H)$ where:
  - $Q$ is a finite set of *states*
  - $Sigma$ is the *tape alphabet* which:
    - must contain $triangle.stroked.r$ and $union.sq$ (symbols for end of tape and blank)
    - must not contain $L, R$ (reserved for left/right commands)
  - $Sigma_0 subset.eq Sigma \\ {triangle.stroked.r, union.sq}$ is the *input alphabet*
  - $s$ is the *initial state*
  - $H subset.eq Q$ are the *halting states*
  - $delta : (Q \\ H) times Sigma -> Q times (Sigma union {L,R})$ is the *transition function*
    - If $delta(q, triangle.stroked.r) = (p,b)$ then $b = R$ (head cannot fall off end of tape)
    - If $delta(q, a) = (p,b)$ then $b eq.not triangle.stroked.r$ ($triangle.stroked.r$ can only appear on end of tape)
]

#def[
  Let $M = (Q, Sigma, Sigma_0, s, delta, H)$ be a TM.

  A *configuration* in a TM is a tuple $(q,u,a,v)$ where $q in Q$, $u, v in Sigma^*$ and $a in Sigma$ such that $u a v$ is a word starting with $triangle.r$. It is usually easier to write $u q a v$.
  - *$u q a v$ yields $u p b v$ in one step* if $delta(q, a) = (p,b)$ for $b in Sigma$
  - *$u b q a v$ yields $u p b a v$* in one step if $delta(q, a) = (p,L)$ (move left)
  - *$u q a b v$ yields $u a p b v$* in one step if $delta(q, a) = (p,R)$ (move right)
]

#def[
  We say that $M$ halts on an input word $w in Sigma_0^*$ if there exists a sequence of configurations $C_1,...,C_n$ such that:
  - $C_1 = triangle.r s w_1...w_n$ (or $C_1 = triangle.r s union.sq s union.sq$ if $w =e$)
  - $C_i$ yields $C_(i+1)$ in one step for $i = 1,...,n-1$
  - $C_n = u q a v$ for $q in H$

  On input $w in Sigma_0^*$ there are two possibilities:
  - $M$ halts on $w$
  - $M$ runs forever
]

#def[
  A language $L subset.eq Sigma_0^*$ is called *semidecidable* if there exists a TM $M$ with input alphabet $Sigma_0$ such that:
  - if $w in L$ then $M$ halts on $w$
  - if $w in.not L$ then $M$ does not half on $w$
]

#def[
  A language $L subset.eq Sigma_0^*$ is called *decidable* if there is a TM M with input alphabet $Sigma_0$ and $H = {y,n}$ such that
  - if $w in L$ then $M$ halts on $w$ in state $y$
  - if $w eq.not L$ then $M$ halts on $w$ in state $n$
]

#theorem[
  $L$ is decidable if and only if both $L$ and $Sigma_0^* \\ L$ are semidecidable.
]

== Algorithms

We can view algorithms as giving rise to functions $f : X-> Y$. The functions we can compute using an algorithm (finite number of well-defined steps) are called effectively calculable, and there are many different algorithms to implement the same function. Effectively calculable is not a formal mathematical definition.

We generalize our notion of a function to that of a partial function.

#def[
  A *partial function* $f : D subset.eq X -> Y$ is given by
  $ x mapsto cases(f(x) &"if" x in D, "undefined" quad quad &"otherwise"). $
  The set $D$ is called the *domain* of $f$.
]

#def[
  Let $f : D subset.eq Sigma_0^* -> Sigma_0^*$ be a partial function. We say that $f$ is *computatable* if there exists a Turing machine $M$ with input alphabet $Sigma_0$ such that:
  - If $w in D$ the $M$ halts on $w$ with $f(w)$ written on the tape
  - If $w in.not D$ then $M$ doesn't halt on $w$

  More generally, we can say that a partial function $f : D subset.eq X ->Y$  is computable if it is computable in the above sense relative to some appropriate coding of $X$ and $Y$ into $Sigma_0^*$.
]

#thesis[
  (Church Turing Thesis)

  A function is effectively calculable if and only if it is computable.
]
#proof[
  - An computable function is clearly effectively calculable.
  - This cannot be proved as the notion of an algorithm is fundamentally informal.
]

The arguments in favour of this thesis are as follows:
- No effectively calculable function known cannot be implemented on a turing machine
- All methods for obtaining new effectively calculable functions from others can be done equivalently on turing machines
- Other attempts to formalize effectively calculable functions lead to the same class of functions as turing machines e.g. $lambda-$calculus.


There are three ways of describing a turing machines:
- formally, necessary for proofs and implementing on a computer
- implementation level: describe how the head moves in natural language
- high-level description: describe the algorithm (by the church turing thesis)


#theorem[
  Let $L_("Automaton") = {(A,w) | A "is an Automaton and" A "accepts" w}$

  Then
  - $L_(D F A)$ is decidable
  - $L_(N F A)$ is decidable
  - $L_("REGEX")$ is decidable
  - $L_(T M)$ is semidecidable
]
#proof[
  - Run the DFA on $w$ and if in the language return yes or no otherwise
  - Convert the NFA into a DFA and then decide it
  - Convert the Regex into an NFA then decide it
  - Run the turing machine on the input, and if it halts then return its output
]

Is $L_(T M)$ decidable?

#theorem[
  $L_(T M)$ is not decidable.
]
#proof[
  Suppose by contradiction that there exists a turing machine that can determine if any other TM will halt for a given input, called $M_0$.

  Then create a new turing machine $M_1$ on input $M$ as follows:
  - run $M_0$ on input $(M, chevron M chevron.r)$
  - if $M_0$ halts in yes, run forever
  - if $M_0$ halts in no, run forever
  The idea is that $M_1$ halts exactly on elements of
  $ H = {chevron M chevron.r | M "doesn't halt on" chevron.l M chevron.r}. $
  Does $M_1$ halt on $chevron M_1 chevron.r$
  - If it does, then
  - If it doens't, then

]

== Complexity

Some information ideas for complexity of an algorithm are:
- how many steps it takes to obtain an output
- how many steps a corresponding turing machine takes to halt

#def[*Complexity (First Attempt at Definition)*
  The complexity of a turing machine $M$ is a function $C_M : NN -> NN$ such that if $|w| = n$ then $M$ on input $w$ halts in $C_M (n)$ steps.
]

There are three problems with this definition:
- $M$ might not halt on every definition
- different inputs of the same length might take a different number of steps to halt
- Definition is dependent on minor details of turing machine

These can be solved by:
- assuming $M$ halts on every input
- Define $C_M (n) : max_(|w| = n) {"length of computation of" M "on" w}$
- Focus on order of growth rather than exact steps

#def[
  For two functions $f,g : NN -> NN$, we write $f(n) = cal(O)(g(n))$ if there exists $n_0 > 0$ and $c > 0$ such that $f(n) <= c g(n)$ for all $n >= n_0$.
]

Measuring complexity by $cal(O)(g)$ gives us a definition that is independent of the precise implementation of an algorithm on a turing machine, but is visible at implementation level.


#def[
  We say that a decision problem has time comlexity $cal(O)(g(n))$ if it can be solved ona a turing machine $M$ whose itme complexity function
  $ C_M (n) := max_(|w| = n){"length of computation of" M "on" w} $
  has order $C_M(n) = cal(O)(g(n))$.
]

=== Complexity Classes

#def[
  A decision problem belongs to *complexity class $P$* if there exists a turing machine that decides it of complexity $cal(O)(n^d)$ for some $d >= 0$.
]

#theorem[
  Primality can be decided by a Turing machine of complexity $cal(O)(n^2)$.
]

#def[
  A *nondeterministic turing machine (NTM)* is deifned by the same components as a normal turing machine $(Q, Sigma, Sigma_0, s, delta, H)$ where computations are interpreted differently.

  Running a NTM $M$ on tape $w$ comprises of:
  - Write $w$ on the tape
  - Write a guessword $v$ on the tape immediately after $w$
  - Run a deterministic turing machine on $triangle.r s w v$
]

It effectively models running all possible guesses or paths in parallel.

#def[
  The *running time* of a NTM $M$ on input $w$ is defined to be
  - the length of the shortest verification computation among all guesses, if $w in L$
  - $1$ if $w in.not L$
]

The definition for complexity of a NTM and TM are identical.

#def[
  A decision problem belongs to *complexity class NP* if there exists a nondeterministic turing machine that decides it of complexity $cal(O)(n^2)$ for some $d >= 0$.
]

#theorem[
  $ P subset.eq N P $
]
#proof[
  Simply ignore the guessing part and use the regular TM as a NTM.
]

#theorem[
  For any $L in N P$ there is a deterministic TM that decides L in complexity $cal(O)(2^(p(n)))$ for some polynomial $p(n)$.
]
#proof[
  Non-examinable.
]
