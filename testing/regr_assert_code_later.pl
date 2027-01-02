% -*- prolog -*-
% A clause that is asserted gets its code when it is needed first (2027-01-02):
% called, as a test in a condition, when a predicate it calls is defined anew,
% and by clauses in between.

:- use_module(library(lists)).
:- use_module(library(mutable)).
:- dynamic(ac_r/2).
:- dynamic(ac_f/1).
:- dynamic(ac_s/0).

ac_err(G, E) :- catch((G, fail), error(E1, _), true), E1 == E.

:- assertz((ac_r(0, X) :- !, X = done)),
   assertz((ac_r(N, X) :- N > 0, M is N-1, ac_r(M, X))),
   asserta((ac_r(a, X) :- ( ac_f(X) -> true ; X = none ))).
:- clause(ac_r(N, X), (A, _)), A == (N > 0), var(X).
:- ac_r(5, X), X == done.
:- ac_r(a, X), X == none.
:- assertz((ac_f(Y) :- member(Y, [1,2]), Y > 1)), ac_r(a, X), X == 2.
:- findall(X, ac_f(X), [2]), retract((ac_f(_) :- _)), \+ ac_f(_).

% variables: of the head first, shared with the body; more than 40; a body `true'
:- assertz((ac_f(g(A, B, A)) :- B = [A|C], C = [])), ac_f(g(1, X, Y)), X == [1], Y == 1, retract((ac_f(_) :- _)).
:- length(L, 60), assertz((ac_f(L) :- last(L, x))), ac_f(M), length(M, 60), last(M, x), retract((ac_f(_) :- _)).
:- assertz((ac_f(1) :- true)), assertz((ac_f(2) :- true, true)), findall(X-B, clause(ac_f(X), B), L), L == [1-true, 2-(true,true)],
   findall(X, ac_f(X), [1,2]), retractall(ac_f(_)).

% mutables in the head and in the body: one for each call
:- create_mutable(1, M), assertz(ac_f(M)), ac_f(N), update_mutable(2, N), ac_f(K), get_mutable(V, K), V == 1, retractall(ac_f(_)).
:- create_mutable(1, M), assertz((ac_f(V) :- get_mutable(V, M), update_mutable(5, M))), ac_f(1), ac_f(1), retract((ac_f(_) :- _)).

% errors are those of assertz/1, at once; nothing is added
:- ac_err(assertz((ac_s :- 3)), type_error(callable, 3)).
:- ac_err(assertz((ac_s :- fail, 3)), type_error(callable, 3)).
:- retractall(ac_s), \+ clause(ac_s, _).
:- assertz((ac_s :- \+ 3)), ac_err(ac_s, type_error(callable, 3)), retract((ac_s :- _)).
:- assertz((ac_s :- call((fail, 3)))), ac_err(ac_s, type_error(callable, (fail,3))), retract((ac_s :- _)).
:- assertz((ac_s :- X = true, X)), ac_s, retract((ac_s :- _)).

% goal expansion: of this module, and of a library for its callers
:- assertz((ac_f(Xs) :- append([1], [2], Xs))), ac_f([1,2]), clause(ac_f(_), lists:append_item(_,_,_)), retract((ac_f(_) :- _)).
:- dynamic(goal_expansion/5).
goal_expansion(ac_hidden(X), _, _, X = seen, []).
:- assertz((ac_f(X) :- ac_hidden(X))), ac_f(Y), Y == seen, retract((ac_f(_) :- _)).
:- retractall(goal_expansion(_,_,_,_,_)).

% a predicate that is called comes later, or is defined anew
:- assertz((ac_s :- ac_later(1))), ac_err(ac_s, existence_error(procedure, ac_later/1)).
ac_later(1).
:- ac_s, retract((ac_s :- _)).

% listing/1 and the JIT see clauses that have not run
ac_call(X) :- ac_r(X, Y), Y == done.
:- mi_jit:compile_all.
:- retractall(ac_r(_,_)), assertz((ac_r(X, Y) :- X > 1, Y = done)), ac_call(2), \+ ac_call(1).
