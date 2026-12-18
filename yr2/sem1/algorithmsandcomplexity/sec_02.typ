#import "preamble.typ": *

#pagebreak()

= Context-free Grammars and Pushdown Automatons
== Context-free Grammars

#def[
  A *context free grammar*, of CFG, is given by a tuple $G = (Sigma, V, R,S)$ where
  - $Sigma$ is an alphabet called the *terminals*
  - $V$ is an alphabet called the *variables*
  - $R subset.eq V times (Sigma union V)^*$ is a finite set of *rules*.
  Rules have the form $(A, w)$ where $A$ is a variable and $w$ is a word made of both variables and terminals, and is often written $A -> w$.
  - $S in V$ is the *start variables*
]

#def[
  Suppose that $u$ and $v$ are words over $Sigma union V$.
  - We say that $v$ *is derivable from* $u$ *in one step*, written $u => v$, if
    - $u = x A y$ for $x, y in (Sigma union V)^*$ and $A in V$
    - $v = x z y$ for $z in (Sigma union V)^*$
    - $(A -> z) in R$
  - We say $v$ *is derivable from* $u$, written $u =>^* v$, if $u = v$ or if there exists a sequence of words $w_1,...,w_k in (Sigma union V)^*$ such that
  $ u => w_1 => ... => w_k => v $
]

#def[
  To any context-free grammar $G$ we associate a *language* $L(G) subset.eq sigma^*$ defined by
  $ L(G) := {w in Sigma^* | S =>^* w} $
]

#def[
  We call a language $L$ *context-free* if it is of the form $L =L(G)$ for some context-free grammar $G$.
]

#remark[
  - All regular languages are context free
  - Not all context free languages are regular
]

== Pushdown Automatons

#def[
  A *pushdown automaton*, of PDA, consists of six objects $(Q, Sigma, Gamma, s, Delta, F)$ where
  - $Q$ is a finite set of *states*
  - $Sigma$ is the *input alphabet*
  - $Gamma$ is the *stack alphabet*
  - $s in Q$ is the *initial state*
  - $F subset.eq Q$ is the set of *accepting states*
  - $Delta subset.eq (Q times (Sigma union {e}) times Gamma^*) times (Q times Gamma^*)$ where an element
  $ ((p, a, alpha), (q, beta)) $
  represents starting state $p$, reading $a$ and popping $alpha$ to end up in $q$ and popping $beta$
]

#def[
  Let $A = (Q, Sigma, Gamma, s, Delta, F)$ be a PDA.

  - A triple $(p, w, gamma) in Q times Sigma^* times Gamma^*$ is called a *configuration* of $A$, which represents the current state, input left to read and state of the stack.
  - A configuration *$(p, a v, gamma)$ yields $(q,v, delta)$ in one step* if there are $alpha, beta, theta in Gamma^*$ such that
    - $gamma = alpha theta$
    - $delta = beta theta$
    - $((p,a,alpha),(q,beta)) in Delta$
  - If $C_1,...,C_n$ are configurations such that $C_i$ yields $C_(i+1)$ in one step for all $i = 1,...,n-1$, we say that *$C_1$ yields $C_n$*
  - We denote the *language of $A$*, $L(A)$, by all the words $w in Sigma^*$ such that $(s,w,e)$ yields $(q,e,e)$ for some $q in F$.
]

#theorem[
  For every context-free grammar $G$ there exists a PDA $A$ such that
  $ L(G) = L(A) $
]
#proof[
  Let $G = (Sigma, V, R, S)$ and $A = (Q, Sigma, Gamma, s, Delta, F)$ as follows:
  - $Q = {1,2}$
  - $Gamma = Sigma union Gamma$
  - $s = 1, F = {2}, Sigma = Sigma$
  - $Delta$ given by
    - $((1,e,e),(2,S))$
    - $((2,e,X), (2,W))$ for each $X -> w$ in $R$
    - $((2,a,a), (2,e))$ for each $a in Sigma$
  Then the initial word is loaded into the stack and the automaton stays at $2$ after. Then for a word $w$ there is a way of expanding variables equivalent to the derivation of the word in $G$, and when a terminal is encountered it can be popped to "access" later variables.
]

#theorem[
  For every PDA $A$ there exists a context-free grammar $G$ such that
  $ L(A) = L(G) $
]
#proof[None examinable.]

== Non Context-free Languages

#lemma[
  Let $G$ be a context-free grammar. Then there exists a number $n$, called the *pumping length*, such that any word $w in G$ with $|w| >= n$ can be divided into five pieces $w = u v x y z$ such that
  - either $v eq.not e$ or $y eq.not e$
  - $|v x y| <= n$
  - $u v^i x y^i z in L$ for all $i in NN$
]
#proof[
  None examinable.
]

#theorem[
  There exists languages that are not context-free.
]
#proof[
  TODO.
]

#remark[
  The general strategy to prove a language $L$ is not context-free is to:
  - suppose $L$ is context free, so that there exists $n$, the pumping length
  - choose $w in L$ with $|w| >= n$ generalized over $n$
  - divide $w = u v x y z$ satisfying the contitions of the pumping lemma
  - Use the fact that either $v$ or $y eq.not 0$, $|v x y| <= n$ to find some $i in NN$ such that $u v^i x y^i z in.not G$
]

== Closure and Non-Closure Properties of Context-free Languages

#theorem[
  Let $L$ and $M$ be context free languages. Then
  - $L union M$
  - $L M$
  - $L^*$
  are all context-free languages.
]
#proof[
  Let $L = (Sigma_L, V_L, R_L, S_L)$ and $M = (Sigma_M, V_M, R_M, S_M)$. Then
  - $L union M = (Sigma_L union Sigma_M, V_L union V_M, R_L union R_M union {S -> S_L, S -> S_M}, S)$

  - $L M = (Sigma_L union Sigma_M, V_L union V_M, R_L union R_M union {S -> S_L S_M}, S)$

  - $L^* = (Sigma_L, V_L, R_L union {S -> S_L S, S -> e}, S)$
]


#theorem[
  The context-free languages are not closed under intersection.
]
#proof[
  Let $L= {a^n b^n c^k | n,k >= 0}$ and $G = {a^k b^n c^n | n,k >= 0}$. Then $L inter G = {a^n b^n c^n | n >= 0}$ is not regular.
]

#corollary[
  The context-free languages are not closed under complement.
]
#proof[
  Let $L= {a^n b^n c^k | n,k >= 0}$ and $G = {a^k b^n c^n | n,k >= 0}$. Suppose context-free languages are closed under complement.
]
