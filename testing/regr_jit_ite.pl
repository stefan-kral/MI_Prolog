% -*- prolog -*-
% JIT: if-then-else, if-then and \+ with a semidet condition (jit_sync_ite):
% an OCaml if, under a trail mark when the condition may bind; a value
% if-then-else (pure condition, both branches is/2 of the same first
% occurrences) let-binds the results.  Same answers as the interpreter.

:- use_module(library(lists)).

% --- pure conditions --------------------------------------------------------
collatz(N, R) :- ( N mod 2 =:= 0 -> N1 is N // 2 ; N1 is 3 * N + 1 ), R = N1.   % N1: a body variable
sign(X, S) :- ( X > 0 -> S = pos ; X < 0 -> S = neg ; S = zero ).
kind(X, K) :- ( var(X) -> K = var ; integer(X) -> K = int ; atom(X) -> K = atom ; K = other ).
notint(X) :- \+ integer(X).
pos_only(X, Y) :- ( X > 0 -> Y = yes ).
both(X, Y, R) :- ( X > 0, \+ Y == a -> R = t ; R = f ).

:- collatz(6, A), A == 3, collatz(7, B), B == 22.
:- collatz(4611686018427387903, C), C == 13835058055282163710.          % overflow: big
:- collatz(4611686018427387904, D), D == 2305843009213693952.           % big operand
:- findall(S, (member(X, [3, -2, 0]), sign(X, S)), L), L == [pos, neg, zero].
:- findall(K, (member(X, [_, 1, a, f(x), 1.5]), kind(X, K)), L), L == [var, int, atom, other, other].
:- notint(a), \+ notint(1).
:- pos_only(1, Y), Y == yes, \+ pos_only(-1, _).
:- both(1, b, R1), R1 == t, both(1, a, R2), R2 == f, both(0, b, R3), R3 == f.
% errors from the condition, as in the interpreter
err(G, E) :- catch((G, E = none), Ex, (Ex = error(E, _) -> true ; E = Ex)).
:- err(collatz(a, _), E), E == type_error(evaluable, a/0).
:- err(collatz(_, _), E), E == instantiation_error.
:- err(collatz(1.5, _), E), E == type_error(integer, 1.5).
:- err(sign(foo, _), E), E == type_error(evaluable, foo/0).

% --- conditions that bind: a trail mark ---------------------------------------
eqtest(X, R) :- ( X = f(Y), Y = 1 -> R = yes(X) ; R = no(X) ).
unify_undo(X, R) :- ( X = a, fail -> R = then ; R = else(X) ).
not_bind(X) :- \+ X = a.
isc(X, R) :- ( Y is X + 1, Y > 2 -> R = big(Y) ; R = small ).
sd(T, R) :- ( functor(T, F, 2) -> R = binary(F) ; R = other ).

:- eqtest(f(1), R), R == yes(f(1)).
:- eqtest(f(2), R), R == no(f(2)).
:- eqtest(X, R), R == yes(f(1)), X == f(1).
:- eqtest(g, R), R == no(g).
:- unify_undo(V, R), R = else(V1), var(V), var(V1).                    % bindings undone
:- not_bind(b), \+ not_bind(a), not_bind(f(_)).
:- \+ not_bind(_).
:- isc(5, R), R == big(6), isc(1, S), S == small.
:- sd(f(a, b), R), R == binary(f), sd(g(a), S), S == other.

% --- attributed variables: woken goals belong to the condition ---------------
:- dynamic(ite_log/1).
lg(X) :- assertz(ite_log(X)).
wk(X, R) :- ( X = 1 -> R = then ; R = else ).
:- freeze(X, true), wk(X, R), R == then, X == 1.
:- freeze(X, fail), wk(X, R), R == else, var(X).                      % the woken goal fails
:- dif(X, 1), wk(X, R), R == else, var(X).
:- retractall(ite_log(_)), freeze(X, lg(woke)),
   wk(X, R), R == then, findall(E, ite_log(E), Es), Es == [woke].
wk2(X, Y, R) :- ( X = 1, Y == ok -> R = then ; R = else ).            % the woken goal binds Y
:- freeze(X, Y = ok), wk2(X, Y, R), R == then.
:- freeze(X, true), \+ \+ not_bind(X) -> fail ; true.

% --- cuts in the branches, nesting, if-then-else as the last goal -------------
cutb(X, R) :- ( X > 0 -> !, R = pos ; R = nonpos ).
cutb(_, other).
:- findall(R, cutb(1, R), L), L == [pos].
:- findall(R, cutb(0, R), L), L == [nonpos, other].
nest(X, R) :- ( X > 0 -> ( X > 10 -> R = big ; R = small ) ; ( X =:= 0 -> R = zero ; R = neg ) ).
:- findall(R, (member(X, [20, 5, 0, -1]), nest(X, R)), L), L == [big, small, zero, neg].
alts(X, R) :- ( X > 0 -> member(R, [a, b]) ; member(R, [c, d]) ).
:- findall(R, alts(1, R), L), L == [a, b], findall(S, alts(0, S), M), M == [c, d].

% --- value if-then-else: several results, results used later -------------------
step2(N, A, B) :- ( N > 0 -> A0 is N - 1, B0 is A0 * 2 ; A0 is -N, B0 is 0 ), A = A0, B = B0.
:- step2(5, A, B), A == 4, B == 8, step2(-3, C, D), C == 3, D == 0.
abs2(X, Y) :- ( X >= 0 -> Z is X ; Z is -X ), Y is Z + 0.
:- abs2(-7, Y), Y == 7, abs2(4, W), W == 4.
:- abs2(4611686018427387904, Y), Y == 4611686018427387904.
:- err(abs2(a, _), E), E == type_error(evaluable, a/0).
% the result a head variable (not a first occurrence): unified
bound_out(X, Y) :- ( X > 0 -> Y is X ; Y is -X ).
:- bound_out(3, 3), \+ bound_out(3, 4), bound_out(-2, 2).

:- mi_jit:compile_preds([collatz/2, sign/2, kind/2, notint/1, pos_only/2, both/3, eqtest/2, unify_undo/2,
        not_bind/1, isc/2, sd/2, wk/2, wk2/3, cutb/2, nest/2, alts/2, step2/3, abs2/2,
        bound_out/2]).

% the decisions
has(PI, Kind) :- mi_jit:explain(PI, Ds), memberchk(decision(_, _, Kind, _), Ds).
:- has(collatz/2, value_ite(_)).
:- has(sign/2, sync_ite(test)).
:- has(eqtest/2, sync_ite(trail_mark)).
:- has(notint/1, sync_not).
:- has(step2/3, value_ite(_)), has(abs2/2, value_ite(_)).
:- \+ has(bound_out/2, value_ite(_)), has(bound_out/2, sync_ite(test)).

% again, now jitted (the directives above ran before jit/1)
:- collatz(6, A), A == 3, collatz(7, B), B == 22.
:- collatz(4611686018427387903, C), C == 13835058055282163710.
:- findall(S, (member(X, [3, -2, 0]), sign(X, S)), L), L == [pos, neg, zero].
:- findall(K, (member(X, [_, 1, a, f(x), 1.5]), kind(X, K)), L), L == [var, int, atom, other, other].
:- notint(a), \+ notint(1).
:- pos_only(1, Y), Y == yes, \+ pos_only(-1, _).
:- both(1, b, R1), R1 == t, both(1, a, R2), R2 == f, both(0, b, R3), R3 == f.
:- err(collatz(a, _), E), E == type_error(evaluable, a/0).
:- err(collatz(_, _), E), E == instantiation_error.
:- err(collatz(1.5, _), E), E == type_error(integer, 1.5).
:- err(sign(foo, _), E), E == type_error(evaluable, foo/0).
:- eqtest(f(1), R), R == yes(f(1)).
:- eqtest(f(2), R), R == no(f(2)).
:- eqtest(X, R), R == yes(f(1)), X == f(1).
:- unify_undo(V, R), R = else(V1), var(V), var(V1).
:- \+ not_bind(_), not_bind(b).
:- isc(5, R), R == big(6), isc(1, S), S == small.
:- sd(f(a, b), R), R == binary(f), sd(g(a), S), S == other.
:- freeze(X, true), wk(X, R), R == then, X == 1.
:- freeze(X, fail), wk(X, R), R == else, var(X).
:- dif(X, 1), wk(X, R), R == else, var(X).
:- retractall(ite_log(_)), freeze(X, lg(woke)),
   wk(X, R), R == then, findall(E, ite_log(E), Es), Es == [woke].
:- freeze(X, Y = ok), wk2(X, Y, R), R == then.
:- findall(R, cutb(1, R), L), L == [pos].
:- findall(R, cutb(0, R), L), L == [nonpos, other].
:- findall(R, (member(X, [20, 5, 0, -1]), nest(X, R)), L), L == [big, small, zero, neg].
:- findall(R, alts(1, R), L), L == [a, b], findall(S, alts(0, S), M), M == [c, d].
:- step2(5, A, B), A == 4, B == 8, step2(-3, C, D), C == 3, D == 0.
:- abs2(-7, Y), Y == 7, abs2(4, W), W == 4.
:- abs2(4611686018427387904, Y), Y == 4611686018427387904.
:- err(abs2(a, _), E), E == type_error(evaluable, a/0).
:- bound_out(3, 3), \+ bound_out(3, 4), bound_out(-2, 2).
