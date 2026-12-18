#import "preamble.typ": *

= Finite Automata and Regular Languages
== Languages

#def[
  An *alphabet* $Sigma$ is a finite, nonempty set of symbols.
]

#def[
  A *word* over an alphabet $Sigma$ is a finite and possibly empty sequence of symbols from $Sigma$. The set of all words over $Sigma$ is denoted $Sigma^*$.
]

#def[
  Any subset $L subset.eq Sigma^*$ is called a *language* over $Sigma$.
]

#remark[
  - $e$ denotes the *empty word*, independent of the alphabet.
  - $|w|$ denotes the *length* (length) of a word $w$
  - $w^R$ denotes the reversal of the word $w$.
  - A word $w$ is a *palindrome* if $w = w^R$.
  - If $u$ and $v$ are words over the same alphabet, then $u v$ dnotes their *concatenation*.
  - For a symbol $a$ and natural number $n$, $a^n$ represents the symbol $a$ repeated $n$ times.
  - Fixing an alphabet, a word $u$ is a *subword* of $v$ if there exists (potentially empty) words $w_1, w_2$ such that
  $ v = w_1 u w_2. $
]

== Finite Automata
=== Deterministic Finite Automata
#def[
  A *deterministic finite automaton*, or DFA, consists of five objects $(Q, Sigma, delta, s,f)$ where
  - $Q$ is a finite set of *states*
  - $Sigma$ is an *alphabet*
  - $delta : Q times Sigma -> Q$ is the *transition function*
  - $s in Q$ is the *initial state*
  - $F subset.eq Q$ is the set of *accepting states*
]

A DFA starts at the initial state, and reads a word from its alphabet from left-to-right, changing to a new state according to the transition function. At the end of the word, if in an accepting state, accept, and otherwise reject.

#def[
  Let $A = (Q, Sigma, delta, s, F)$ be a DFA, and $w = a_1 ... a_n$ be a word in $Sigma^*$. We say that $A$ *accepts* $w$ if there exists a sequence of states $r_0,...,r_n in Q$ such that
  - $r_0 = s$
  - $delta(r_i, a_(i+1)) = r_(i+1)$ for $i = 0,...,n-1$
  - $r_n in F$
]

#def[
  Let $A = (Q, Sigma, delta, s, F)$ be a DFA. Then the language $L(A) subset.eq Sigma^*$ is defined by
  $ L(A) = {w in Sigma^* | A "accepts" w} $
]

#def[
  A language $L subset.eq Sigma^*$ is called *regular* if there exists a DFA $A$ such that $L = L(A)$.
]

=== Nondeterministic Finite Automata

#def[
  A *nondeterministic finite automaton* or NFA consists of five objects $(Q, Sigma, Delta, s, F)$ where
  - $Q$ is a finite set of *states*
  - $Sigma$ is an *alphabet*
  - $Delta subset.eq Q times (Sigma union {e}) union Q$ is the *transition relation*
  - $s in Q$ is the *initial state*
  - $F subset.eq Q$ is the set of *accepting states*

  An NFA can also be defined in terms of a *transition function*:
  $ delta: Q times (Sigma union {e}) -> cal(P)(Q) $
]

#def[
  Let $A = (Q,Sigma,Delta,s,f)$ be a nondesterministic finite automaton and $w$ a word in $Sigma^*$. Then $A$ accepts $w$ if there exists:
  - $y_1,...,y_n in Sigma union {e}$ such that $w=y_1...y_n$
  - a sequence of states $r_0,...,r_n in Q$
  such that:
  - $r_0 = s$
  - $(r_i,y_(i+1), r_(i+1)) in Delta$ for $i=0,...,n-1$
  - $r_n in F$.
]

NFA's are more flexible than DFA's, and there are powerful constructions that allow us to combine NFAs together. However, DFAs are just as expressive as NFAs.

#theorem[
  A language $L$ is accepted by some NFA if and only if it is accepted by some DFA. Therefore the class of languages accepted by NFAs is precisely the regular languages.
]
#proof[
  Idea: Any NFA can be converted into an equivalent DFA using the powerset construction algorithm, described below:
  1. For any $q in Q$, initially defined $E(q) := {q}$.
  $quad quad$WHILE there exists $(q,e,r) in Delta$ with $p in E(q)$ and $r in.not E(q)$

  $quad quad quad$DO $E(q) := E(q) union {r}$


  2. Define $A'$ by
  - $Q' = cal(P)(Q)$
  - $Sigma$ is unchanged
  - $delta(R, a) := union.big {E(q') | (q,a,q') in Delta}$ for some $q in R}$ i.e. $delta(R, a)$ is the set of all states reachable by $R$ from jumping
  - $s' = E(s)$ i.e. the set of all states reachable from $s$ by jumping
  - $F' = {R subset.eq Q | R inter F eq.not phi.alt}$ i.e. the set of all subset of $Q$ containing an accepting state of $A$
]

== Regular Operations

#def[
  Let $L$ and $M$ be languages over the same alphabet $Sigma$. The *regular operations* are defined as follows:
  - *Union*: $L union M := {w | w in L "or" w in M}$
  - *Concatenation*: $L M := {u v | u in L, v in M}$
  - *Kleene Star*: $L^* := {w_1,...,w_n | n >= 0, w_i in L}$
]

#theorem[
  Let $L$ and $M$ be regular languages over $Sigma$. Then
  - $L union M$
  - $L M$
  - $L^*$
  are also all regular languages.
]
#proof[
  Let $A$ be a finite automata that accepts $L$ and $B$ one that accepts $M$.
  - To accept $L union M$, create a new NFA with an initial state with two jump arrows to the initial states of $A$ and $B$. Hence this accepts $L union M$ so it must be regular.
  - Construct an NFA that contains both $A$ and $B$, and contains a jump arrow from every accepting state in $A$ to the initial state in $B$. Thus the first part of the word must be accepted in $A$ and the other part in $B$. Hence this accepts a word if and only if it is in $L M$.
  - To accept the Kleene star, you add a new initial state that accepts with a jump arrow to the original initial state. Then, you add a jump arrow from every accepting state back to this state. Thus this accepts the Kleene star of $L$.
]

== Regular Expressions
Regular expressions (Regex) allow you to search patterns on text and and recognise patterns. Their uses include:
- finding and replacing text in an editor
- validating user input
- extracting information from webpages
- searching for file types in an OS
- syntax highlighting
- lexical analysis in compilers

#def[
  The set $"REG"(sigma)$ of *regular expressions* over an alphabet $Sigma$ is defined by the following inductive rules:
  - $a in "REG"(sigma)$ for any $a in Sigma$
  - $e in "REG"(sigma)$
  - $phi.alt in "REG"(sigma)$
  - $(alpha union beta) in "REG"(Sigma)$ for any $alpha, beta in Sigma$
  - $(alpha beta) in "REG"(Sigma)$ for any $alpha, beta in Sigma$
  - $(alpha^*) in "REG"(Sigma)$ for any $alpha in Sigma$

]

#def[
  Any *regular expression* $alpha in "REG"(Sigma)$ *represents a language* $L(alpha) subset.eq Sigma^*$ using the regular operations as follows:
  - $L(a) = {a}$
  - $L(e) = {e}$
  - $L(phi.alt) = phi$
  - $L(alpha union beta) = L(alpha) union L(beta)$
  - $L(alpha beta) = L(alpha) L(beta)$
  - $L(alpha^*) = L(alpha)^*$
]

=== Regular Languages and Regular Expressions

#theorem[
  The regular languages are exactly those languages that can be represented by a regular expression.
]
#proof[
  We must prove all regular expressions have an accompanying finite automata $(=>)$, and that for any regular language we can construct a regular expression $(arrow.l.double)$.

  $(=>)$ We use induction over the structure of regular expressions. It is trivial to provide a finite automata for the three base cases. Then, for the inductive steps we use the closure properties of the regular languages.

  $(arrow.l.double)$ We first preprocess the automaton so that there is a new initial state with a jump to the old, and all accepting states instead have a jump to a new accepting state. The goal is to replace the automata with one that has only an initial and accepting state, with an arrow corresponding to a regular expression, only by changing the automata in ways that keep the accepted language invariant.

  The algorithm works by, for each state, creating 'detour' arrows that avoid the state for every path that travels through it. These arrows can use regular expressions, and by removing states one by one we can reach the final desired state.

  To remove the path starting in node $j$, through $i$ ending in $k$ with arrows $alpha, beta$ respectively, the new arrow is $alpha beta$. If there is a loop in $i$ called gamma, then it is $alpha gamma^* beta$. If there are multiple arrows $u_1, u_2$ then a single arrow $u_1 union u_2$ is returned.
]

== Non-regular Languages
Not all languages are regular.

Consider $L = { w in {a,b} | w "has an equal number of "a"s and "b"s"}$. Then $L$ is not regular, but it's difficult to show how.

We cannot simply go through every possible finite automata and show that none accept $L$. Instead, it might be easier to find a property of every regular language, and show that $L$ doesn't have this property.



=== Pumping
Suppose $L$ is a regular language. Then there is some DFA $A$ that accepts it.

Now take a word $w in L$ whose length is greater than the number of states in $A$.

Then the path taken by $w$ to the accepting states must contain at least one loop. This loop can be repeated an arbitrary number of times, and the word will still be in $L$.

This phenonenom is called *pumping*, and can be done in any regular language for any word long enough.

#lemma[
  Let $L$ be a regular language. Then there exists a number, $n$, the pumping length, such that any word $w in L$ with $|w| >= n$ can be *pumped*, that is, it can be divided into three pieces $w = x y z$ such that
  - $y eq.not e$
  - $|x y| <= n$
  - $forall i in NN, x y^i z in L$
]
#proof[
  Take $n$ as the number of states in the DFA $A$ s.t. $L = L(A)$. Let $w in L$ with $|w| > n$, then to reach the accepting state it must visit at least one state multiple times. Then, let $y$ be this loop, and so it can either be omitted $y^0$ or repeated $y^i$ and the new word will still be accepted.
]

#theorem[
  Let $L = { w in {a,b} | w "has an equal number of "a"s and "b"s"}$. Then $L$ is not a regular langauge.
]
#proof[
  Suppose $L$ is regular. Then there is some $n > 0$ such that all words $w, |w| > n$ can be pumped. Define $w = 0^n 1^n in L$, thus $|w| > n$. Then we can write $w$ as $w = x y z$ where $y eq.not e, |x y| <= n$ and $x y^i z in L$ for all $i$.

  Then as $|x y| < n$, then $y = 0^m$ for some $m >0$. $x z in L$ but as this has less $0$s than $1$s then it cannot be, a contradiction.
]
