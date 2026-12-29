% -*- prolog -*-
% A directive amid a file runs clauses that call predicates which have come
% later than these clauses: they are compiled again before (linked).  Then
% directives are as fast as goals after loading; and what comes still later
% (more clauses, a definition instead of an import, changes) counts as before.

:- use_module(library(lists)).
:- use_module(library(types)).

dl_step_all(0, T, T) :- !.
dl_step_all(N, T0, T) :- dl_step(T0, T1), N1 is N-1, dl_step_all(N1, T1, T).
dl_step(T, f(T)).
% took quadratic time (occurs checks): 30 seconds
:- statistics(runtime, [A|_]), dl_step_all(60000, _, T), nonvar(T), statistics(runtime, [B|_]), B-A < 5000.

% two missing ones, that come one after the other
dl_two(X, Y) :- dl_a(X), dl_b(Y).
dl_two(z, z).
dl_a(1).
:- catch(dl_two(_, _), error(E,_), true), E = existence_error(procedure, _).
dl_b(2).
:- findall(X-Y, dl_two(X, Y), L), L == [1-2,z-z].
% more clauses for them later on
:- discontiguous(dl_a/1).
dl_a(3).
:- findall(X-Y, dl_two(X, Y), L), L == [1-2,3-2,z-z].

% mutual recursion
dl_even(0). dl_even(N) :- N > 0, N1 is N-1, dl_odd(N1).
dl_odd(N) :- N > 0, N1 is N-1, dl_even(N1).
:- dl_even(1000), \+ dl_even(1001), dl_odd(1001).

% cut, conditions, negation, call/N
dl_c(X, R) :- ( dl_p(X) -> R = yes ; R = no ).
dl_n(X) :- \+ dl_p(X), !.
dl_n(_) :- fail.
dl_m(L) :- findall(X, (member(X, [1,2,3]), dl_p(X)), L).
dl_p(2). dl_p(3).
:- dl_c(2, A), dl_c(1, B), A-B == yes-no, dl_n(1), \+ dl_n(2), dl_m(L), L == [2,3].

% dynamic, changed by directives
dl_d(L) :- findall(X, dl_dyn(X), L).
:- dynamic(dl_dyn/1).
dl_dyn(1).
:- dl_d(L), L == [1].
:- assertz(dl_dyn(2)), dl_d(L), L == [1,2].
:- retract(dl_dyn(1)), dl_d(L), L == [2].
dl_dyn(3).
:- dl_d(L), L == [2,3].

% imported when the directive runs, defined by the file afterwards
dl_r(X, Y) :- dl_r1(X, Y).
dl_r1(X, Y) :- reverse(X, Y).
:- dl_r([a,b], L), L == [b,a].
reverse(X, mine(X)).
:- dl_r([a,b], L), L == mine([a,b]).

% the clause has gone before the predicate it calls comes
:- dynamic(dl_gone/1).
dl_gone(X) :- dl_late(X).
dl_gone(9).
:- retract((dl_gone(X) :- dl_late(X))), X = _.
dl_late(1).
:- findall(X, dl_gone(X), L), L == [9].

% loaded again: the same
:- dynamic(dl_loads/1).
dl_file('/tmp/mi_regr_directive_link.pl').
dl_write(N) :- dl_file(F), open(F, write, S), format(S, "dlf_a(X) :- dlf_b(X).~ndlf_b(~w).~n:- dlf_a(X), assertz(user:dl_loads(X)).~ndlf_b(x).~n", [N]), close(S).
:- dl_file(F), dl_write(1), consult(F), dl_write(2), consult(F), findall(X, dl_loads(X), L), L == [1,2], findall(X, dlf_a(X), L1), L1 == [2,x].

% must_be(_, pair, ...): pairs were an error
:- must_be(a-b, pair, g, 1), catch(must_be(f(a,b), pair, g, 1), error(E,_), true), E = type_error(pair, f(a,b)),
   catch(must_be(_, pair, g, 1), error(E2,_), true), E2 == instantiation_error.
:- must_be([a-1,b-2], list(pair), g, 1), catch(must_be([a-1,b], list(pair), g, 1), error(E,_), true), E = type_error(pair, b).
