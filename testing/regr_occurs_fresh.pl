%  Occurs-check exemptions for fresh singleton variables (MI_Pl.mlp:
%  fresh_linear_args, plOccSkipVars, plFreshArgs/plFreshMask).
%
%  A unifying built-in (=/2, get_mutable/2, maybe_get_mutable/2) may bind
%  WITHOUT an occurs check the variables of an argument whose only variables
%  are fresh singletons (first occurrence in the clause, once in the goal);
%  a caller hands "argument j is a fresh singleton" over to the callee, whose
%  head variable that is exactly argument j then counts as fresh.
%  These tests check that every case that CAN create a cyclic term still
%  raises occurs_check (default flag value: error), and that the exempted
%  cases give the right bindings.

:- use_module(library(mutable)).

oc(G) :- catch((G, fail), error(occurs_check(_,_),_), true).

% --- still detected --------------------------------------------------------
c1 :- X = f(X).
c2 :- f(X, X) = f(k(_), k(X)).              % pattern not linear
c3 :- create_mutable(f(Z), M), get_mutable(f(g(Z)), M).    % Z not fresh
c4 :- create_mutable(f(_), M), get_mutable(f(A), M), A = g(A).
h1(H) :- H = f(H).                          % H twice in the goal
c5 :- h1(_).
h2(A, B) :- A = f(B).
c6 :- h2(V, V).                             % V twice in the call: no hand-over
c7 :- h2(V, g(V)).
h3(H) :- create_mutable(f(H), M), get_mutable(H, M).       % H used before
c8 :- h3(_).
h4(H, T) :- H = T.                          % T: the caller's term
c9 :- X = f(Y), h4(Y, X).                   % Y not fresh in the caller
h5(H) :- h1(H).                             % hand-over is transitive, but h1 checks
c10 :- h5(_).
c11 :- T = t(A, B), A = f(B), B = g(T).     % unify old var with a term containing it

:- oc(c1).
:- oc(c2).
:- oc(c3).
:- oc(c4).
:- oc(c5).
:- oc(c6).
:- oc(c7).
:- oc(c8).
:- oc(c9).
:- oc(c10).
:- oc(c11).

% --- exempted, results unchanged --------------------------------------------
e1(D, L) :- create_mutable(t(a, [1,2,3], X, X), M), get_mutable(t(_, L, D, _), M).
:- e1(D, L), var(D), L == [1,2,3].
g1(Ps) :- create_mutable(t(dom, fd_props([p], [], [q])), M), get_mutable(t(_, Ps), M).
g2(Gs) :- g1(Ps), Ps = fd_props(Gs, _, _).
:- g2(Gs), Gs == [p].
g3(X) :- X = f(Y, Y).
:- g3(X), X = f(A, B), A == B.
g4(X, Y) :- X = Y.
:- g4(A, f(b)), A == f(b).
:- g4(A, B), A == B.
% the caller's fresh variable stays independent of other arguments
g5(A, B, C) :- A = h(B, C).
:- g5(A, 1, Z), A = h(1, Z1), Z1 == Z.
% backtracking into a second clause: the hand-over still holds
k(H) :- H = a, fail.
k(H) :- H = f(_).
:- k(X), X = f(_).

% arg/3 is exempted like =/2 (one unification of argument 3 with a subterm)
:- oc((T = f(g(Z)), arg(1, T, Z))).
:- T = f(g(_)), arg(1, T, A), A = g(_).
a1(A) :- arg(1, f(t(b)), A).
:- a1(t(B)), B == b.

% alternatives: an Else / right branch starts with the bindings of the failed
% branch undone -- its first occurrences count as fresh there
b1(X) :- ( fail -> X = a ; X = f(_) ).
:- b1(X), X = f(_).
b2(X, W) :- ( X = f(Z), Z = 1, fail ; X = g(W) ).
:- b2(X, W), X == g(W).
b3(P) :- ( P == x -> Q = 1 ; Q = t(P) ), P \== Q.
:- b3(y).
b4(R) :- \+ R == a, R = f(_).
:- b4(R), R = f(_).
:- oc(( X = f(_), fail ; Y = f(Y) )).
:- oc(( fail -> true ; Z = g(Z) )).
:- oc(( \+ fail, A = h(A) )).
