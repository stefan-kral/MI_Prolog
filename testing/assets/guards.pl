% predicates for testing/regr_occurs_walk.pl: guard clauses
gd_var(X, _, v) :- var(X), !.
gd_var(X, Y, a) :- atomic(X), nonvar(Y), !.
gd_var(X, _, c) :- compound(X), !.
gd_var(_, _, other).

gd_int(X, Y) :- X < Y, !, true.
gd_int(X, Y) :- X =:= Y, Y >= 1, !.
gd_int(X, 1) :- X > 100.
gd_int(_, _).

gd_mix(X, Y, less) :- integer(X), integer(Y), X =< Y, !.
gd_mix(X, _, int) :- integer(X), !.
gd_mix(X, Y, Y) :- callable(X), Y = X.
gd_mix(X, _, number) :- number(X), X > 2, !.
gd_mix(_, _, none).

gd_nocut(X, a) :- atom(X).
gd_nocut(X, i) :- integer(X), X =\= 0.
gd_nocut(X, n) :- number(X).
gd_nocut(X, x) :- nonvar(X), \+ atomic(X).

gd_same(X, X) :- atomic(X), !.
gd_same(F, g(Y)) :- nonvar(F), F = f(X), !, gd_same(X, Y).
gd_same(X, X).

% var(X) fails for gd_al(A, A): the head has bound A
gd_al(X, v) :- var(X), !.
gd_al(_, w).

% the return form of gd_same/2
gd_ret(X, Y) :- gd_same(X, Z), gd_same(Z, U), gd_use(U, Y).
gd_use(X, X) :- atom(X), !.
gd_use(X, h(X)).

gd_many(X, 0) :- X < 1, !.
gd_many(X, 1) :- X < 2, !.
gd_many(X, 2) :- X < 3, !.
gd_many(X, 3) :- X < 4, !.
gd_many(X, 4) :- X < 5, !.
gd_many(X, 5) :- X < 6, !.
gd_many(X, 6) :- X < 7, !.
gd_many(X, 7) :- X < 8, !.
gd_many(X, 8) :- X < 9, !.
gd_many(X, 9) :- X < 10, !.
gd_many(X, 10) :- X < 11, !.
gd_many(X, 11) :- X < 12, !.
gd_many(X, 12) :- X < 13, !.
gd_many(X, 13) :- X < 14, !.
gd_many(_, big).

gd_case(gd_var(_, _, _), [gd_var(_, _, v)]).
gd_case(gd_var(a, _, _), [gd_var(a, _, other)]).
gd_case(gd_var(a, b, _), [gd_var(a, b, a)]).
gd_case(gd_var("s", b, _), [gd_var("s", b, c)]).
gd_case(gd_int(1, 2), [gd_int(1, 2)]).
gd_case(gd_int(2, 1), [gd_int(2, 1)]).
gd_case(gd_int(200, 1), [gd_int(200, 1), gd_int(200, 1)]).
gd_case(gd_int(100000000000000000000, 1), [gd_int(100000000000000000000, 1), gd_int(100000000000000000000, 1)]).
gd_case(gd_int(1, 1.0), [gd_int(1, 1.0)]).
gd_case(gd_int(1+1, 3), [gd_int(1+1, 3)]).
gd_case(gd_mix(1, 1, _), [gd_mix(1, 1, less)]).
gd_case(gd_mix(2, 1, _), [gd_mix(2, 1, int)]).
gd_case(gd_mix(100000000000000000000, 1, _), [gd_mix(100000000000000000000, 1, int)]).
gd_case(gd_mix(2.5, 1, _), [gd_mix(2.5, 1, number)]).
gd_case(gd_mix(1.5, 1, _), [gd_mix(1.5, 1, none)]).
gd_case(gd_nocut(0, _), [gd_nocut(0, n)]).
gd_case(gd_nocut(7, _), [gd_nocut(7, i), gd_nocut(7, n)]).
gd_case(gd_nocut(a, _), [gd_nocut(a, a)]).
gd_case(gd_nocut(f(x), _), [gd_nocut(f(x), x)]).
gd_case(gd_nocut(_, _), []).
gd_case(gd_al(A, A), [gd_al(w, w)]).
gd_case(gd_al(_, _), [gd_al(_, v)]).
gd_case(gd_al(_, w), [gd_al(_, w)]).
gd_case(gd_al(a, _), [gd_al(a, w)]).
gd_case(gd_ret(a, _), [gd_ret(a, a)]).
gd_case(gd_ret(1, _), [gd_ret(1, h(1))]).
gd_error(gd_int(_, 1), instantiation_error).
gd_error(gd_int(1, _), instantiation_error).
gd_error(gd_int(a, 1), type_error(evaluable, a/0)).
