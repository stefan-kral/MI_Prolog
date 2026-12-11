%  Copying mutable terms (SICStus semantics): copy_term/2, findall/3,
%  assert, clause/2, retract/1 give an INDEPENDENT copy -- a new mutable with
%  a copy of the current value.  A mutable occurring several times stays
%  shared in the copy.  Before: OCaml exception Invalid_argument (fatal).

:- use_module(library(mutable)).
:- use_module(library(lists)).

% copy_term/2
:- create_mutable(t(1), M), copy_term(f(M), f(C)), mutable(C), C \== M,
   get_mutable(V, C), V == t(1).
:- create_mutable(t(1), M), copy_term(M, C), update_mutable(t(2), C),
   get_mutable(t(1), M), get_mutable(t(2), C).
:- create_mutable(1, M), copy_term(f(M, M), f(A, B)), A == B, A \== M.
% variables in the value are renamed consistently with the rest of the term
:- create_mutable(g(X), M), copy_term(X-M, Y-C), get_mutable(g(Z), C), Z == Y, Y \== X.
% cyclic through the value
:- create_mutable(a, M), update_mutable(f(M), M), copy_term(M, C),
   get_mutable(f(C1), C), C1 == C, C \== M.
% updates of a copy are undone on backtracking
:- create_mutable(t(1), M), copy_term(M, C),
   ( update_mutable(t(9), C), fail ; true ), get_mutable(V, C), V == t(1).
:- create_mutable(t(1), M), copy_term(M, C),
   ( update_mutable(t(9), C), get_mutable(t(9), C), fail ; true ), get_mutable(t(1), C).

% findall/3: the goal may refer to a mutable; results may contain mutables
:- create_mutable(t(1), M), findall(V, get_mutable(V, M), L), L == [t(1)].
:- create_mutable(t(1), M), findall(x, get_mutable(_, M), L), L == [x].
:- create_mutable(0, M),
   findall(V, ( member(I, [1, 2, 3]), update_mutable(I, M), get_mutable(V, M) ), L),
   L == [1, 2, 3], get_mutable(0, M).
:- findall(N, create_mutable(1, N), [X]), mutable(X), get_mutable(1, X).
:- create_mutable(t(1), M), findall(M, true, [C]), mutable(C), C \== M, get_mutable(t(1), C).
:- create_mutable(a, M), findall(V-W, ( get_mutable(V, M), get_mutable(W, M) ), L), L == [a-a].

% assert: the stored clause has its own mutable; every call gets an
% independent copy of it
:- dynamic(p/1).
:- create_mutable(t(1), M), assertz(p(M)), update_mutable(t(2), M),
   p(A), mutable(A), A \== M, get_mutable(t(1), A).
:- p(A), update_mutable(t(5), A), p(B), get_mutable(t(1), B), A \== B.
:- dynamic(q/1).
:- create_mutable(s(0), M), assertz((q(X) :- X = M)),
   q(A), q(B), A \== B, get_mutable(s(0), A), get_mutable(s(0), B).
:- dynamic(r/2).
:- create_mutable(v(Y), M), assertz(r(Y, M)), r(7, C), get_mutable(v(Z), C), Z == 7.
:- dynamic(s/2).
:- create_mutable(k, M), assertz(s(M, M)), s(A, B), A == B, get_mutable(k, A).
% clause/2 and retract/1 give copies too
:- clause(p(Z), true), mutable(Z), get_mutable(t(1), Z).
:- retract(p(Z)), mutable(Z), get_mutable(t(1), Z), \+ p(_).

% bagof/setof
:- create_mutable(1, M), bagof(V, get_mutable(V, M), L), L == [1].
