% -*- prolog -*-
% A file loaded again (as SWI): predicates that are not in it any more are
% gone, for their callers, too; of a dynamic predicate the clauses of the
% file are replaced in place, those asserted at runtime stay.

:- use_module(library(lists)).
:- use_module(library(timeout)).
:- dynamic(rv_slow/0).

all(X, G, L) :- findall(X, G, L0), L0 == L.
undefined(G) :- catch((G, fail), error(existence_error(procedure, _), _), true).

file(1, '/tmp/mi_regr_reload_vanished_1.pl').
file(2, '/tmp/mi_regr_reload_vanished_2.pl').
file(m, '/tmp/mi_regr_reload_vanished_m.pl').
put(N, Cs) :- file(N, F), open(F, write, S), put_(Cs, S), close(S).
put_([], _).
put_([C|Cs], S) :- writeq(S, C), write(S, '.\n'), put_(Cs, S).
load(N, Cs) :- put(N, Cs), file(N, F), consult(F).

caller(X) :- rv_b(X).

% static predicates
:- load(1, [rv_a(1), rv_b(1), rv_b(2), (rv_c(X) :- rv_b(X)), (rv_i(X) :- rv_i0(X)), rv_i0(1)]).
:- all(X, caller(X), [1, 2]), all(X, rv_c(X), [1, 2]), all(X, rv_i(X), [1]).
:- load(1, [rv_a(2), (rv_c(X) :- rv_b(X)), (rv_i(X) :- X = 5)]).
:- all(X, rv_a(X), [2]), undefined(rv_b(_)), undefined(caller(_)), undefined(rv_c(_)), undefined(rv_i0(_)).
:- \+ current_predicate(rv_b/1), all(X, rv_i(X), [5]).
:- load(1, [rv_a(3), rv_b(7), (rv_c(X) :- rv_b(X))]).
:- all(X, caller(X), [7]), all(X, rv_c(X), [7]), undefined(rv_i(_)).
:- load(1, [rv_a(3)]), assertz(rv_b(rt)), all(X, caller(X), [rt]).
:- load(1, [rv_a(4)]), all(X, caller(X), [rt]), retract(rv_b(rt)), abolish(rv_b/1).

% dynamic predicates
:- load(1, [(:- dynamic(rv_d/1)), rv_d(1), rv_d(2), rv_d(3)]).
:- assertz(rv_d(z)), asserta(rv_d(a)), retract(rv_d(2)), all(X, rv_d(X), [a, 1, 3, z]).
:- load(1, [(:- dynamic(rv_d/1)), rv_d(3), rv_d(4)]), all(X, rv_d(X), [a, 3, 4, z]).
:- file(1, F), consult(F), consult(F), all(X, rv_d(X), [a, 3, 4, z]).
:- assertz(rv_d(y)), retract(rv_d(3)), load(1, [rv_d(5)]), all(X, rv_d(X), [a, 5, z, y]).
:- all(x, rv_d(z), [x]), all(X, clause(rv_d(X), true), [a, 5, z, y]).
:- load(1, []), all(X, rv_d(X), [a, z, y]).
:- load(1, [rv_d(6)]), all(X, rv_d(X), [a, z, y, 6]).
% many, with an index; a call that is running sees what it started with
n(I, N, []) :- I > N, !.
n(I, N, [rv_n(I, K)|Cs]) :- K is I mod 7, I1 is I+1, n(I1, N, Cs).
:- n(1, 500, Cs), load(2, [(:- dynamic(rv_n/2))|Cs]), assertz(rv_n(501, 3)), findall(X, rv_n(X, 3), L), length(L, 73), rv_n(77, 0).
:- n(100, 200, Cs), findall(X, (rv_n(X, _), (X =:= 1 -> load(2, [(:- dynamic(rv_n/2))|Cs]) ; true)), L), length(L, 501).
:- findall(X, rv_n(X, _), L), length(L, 102), append(_, [200, 501], L), \+ rv_n(77, _), rv_n(150, 3), rv_n(501, 3).

% static, then dynamic
:- load(1, [rv_k(1)]), load(1, [(:- dynamic(rv_k/1)), rv_k(2)]), assertz(rv_k(3)), all(X, rv_k(X), [2, 3]).

% a predicate that another file has defined since stays
:- load(1, [rv_o(1)]), load(2, [rv_x(1)]), load(2, [rv_x(1), rv_o(2)]), all(X, rv_o(X), [2]).
:- load(1, [rv_a(1)]), all(X, rv_o(X), [2]).

% a module; a predicate of its own in place of an imported one
:- load(m, [(:- module(rv_m, [rv_p/1, rv_q/1])), (:- use_module(library(lists))), rv_p(1), (rv_q(X) :- last([1, 2], X)), rv_h(1)]).
:- all(X, rv_p(X), [1]), all(X, rv_q(X), [2]).
:- load(m, [(:- module(rv_m, [rv_q/1])), (:- use_module(library(lists))), last(_, own), (rv_q(X) :- last([1, 2], X))]).
:- all(X, rv_q(X), [own]), all(X, last([1, 2], X), [2]), undefined(rv_p(_)), undefined(rv_m:rv_h(_)).

% interrupted: nothing vanishes
:- load(1, [rv_a(1), rv_b(1), (:- dynamic(rv_e/1)), rv_e(1)]), assertz(rv_e(z)), assertz(rv_slow).
:- put(1, [rv_a(2), rv_e(2), (:- rv_slow -> repeat, fail ; true)]), file(1, F), time_out(consult(F), 60, R), R == time_out.
:- all(X, rv_a(X), [2]), all(X, caller(X), [1]), all(X, rv_e(X), [2, z]).
:- retract(rv_slow), file(1, F), consult(F), all(X, rv_a(X), [2]), undefined(rv_b(_)), all(X, rv_e(X), [2, z]).
