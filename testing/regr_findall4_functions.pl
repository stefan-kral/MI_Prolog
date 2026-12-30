% -*- prolog -*-
% findall/4; the functions epsilon, log10, asinh, acosh, atanh.
% (is/2 interpreted, called, and from a clause: testing/jit_diff.sh compiles it)

:- use_module(library(lists)).

e(G, E) :- catch((G, fail), error(E0, _), true), E0 = E, !.
q(1). q(2).

:- findall(X, q(X), L, [3]), L == [1,2,3].
:- findall(X, q(X), L, []), L == [1,2].
:- findall(X, fail, L, [0]), L == [0].
:- findall(X, q(X), L, T), L = [A,B|T1], A-B == 1-2, T1 == T, var(T).
:- findall(x, q(_), L, T), L = [A,B|T1], A-B == x-x, T1 == T, var(T).     % a ground template
:- findall(X-_, q(X), [1-A|_], _), var(A).
:- findall(X, q(X), [A,B,3], T), A-B-T == 1-2-[3].
:- findall(X, q(X), [1,2,3], [3]), \+ findall(X, q(X), [1,2,3], [4]), \+ findall(X, q(X), [1], _).
:- findall(X, q(X), L, [Y]), Y = 3, L == [1,2,3].
:- findall(X, (q(X), q(Y), Y > X), L, L0), findall(Y, q(Y), L0, []), L == [1,1,2].
:- catch((findall(X, q(X), L, L), fail), E, true), nonvar(E).              % no cyclic list
:- findall(X, freeze(X, X > 1), [Y], []), \+ Y = 1, Y = 2.
:- X = 7, findall(X, q(X), L, T), L == T.
:- e(findall(_, _, _, _), instantiation_error).
:- e(findall(_, 4, _, _), type_error(callable, 4)).
:- e(findall(X, q(X), [_|1], _), type_error(list, [_|1])).
:- e(findall(X, q(X), _, [_|1]), type_error(list, [_|1])).
:- e(findall(X, q(X), 12, []), type_error(list, 12)), e(findall(X, q(X), _, 12), type_error(list, 12)).
:- catch(findall(X, (X = 1 ; throw(err)), _, _), err, true).

near(X, Y) :- abs(X - Y) < 1.0e-14 * max(1, abs(Y)).
f(log10, X, Y) :- Y is log10(X).
f(asinh, X, Y) :- Y is asinh(X).
f(acosh, X, Y) :- Y is acosh(X).
f(atanh, X, Y) :- Y is atanh(X).
f(eps, X, Y)   :- Y is X + epsilon.
u(F, X) :- e(f(F, X, _), evaluation_error(undefined)).

:- X is epsilon, X > 0, 1.0 + X > 1.0, 1.0 + X/2 =:= 1.0.
:- f(eps, 1.0, Y), Y > 1.0.
:- f(log10, 1000, X), near(X, 3.0), f(log10, 0.01, Y), near(Y, -2.0).
:- N is 10^400, f(log10, N, X), near(X, 400.0).
:- u(log10, 0), u(log10, -1), u(log10, -0.5).
:- f(asinh, 1.5, X), near(X, 1.1947632172871094), f(asinh, 0, Y), Y =:= 0.
:- f(acosh, 2, X), near(X, 1.3169578969248166), f(acosh, 1, Y), Y =:= 0, u(acosh, 0.5).
:- f(atanh, 0.5, X), near(X, 0.5493061443340548), u(atanh, 1), u(atanh, -1.0), u(atanh, 1.1).
:- e(f(log10, _, _), instantiation_error), e(f(atanh, a, _), type_error(evaluable, a/0)).
:- X = log10(100), Y is X+1, near(Y, 3.0).
