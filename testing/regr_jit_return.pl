% -*- prolog -*-
% Return forms (jit flag jit_return): a call p(X, R) with R a first
% occurrence gets R's value from p's continuation, no variable is created.
% jit_diff runs these interpreted and jitted: the results must be the same.
% (Random programs: tools/oc_diff/ret.sh.)

:- use_module(library(lists)).
:- dynamic(rlog/1).

rt_app([], L, L).
rt_app([X|Xs], L, [X|Ys]) :- rt_app(Xs, L, Ys).
rt_rev([], []).
rt_rev([X|Xs], R) :- rt_rev(Xs, R0), rt_app(R0, [X], R).
rt_acc([], A, A).
rt_acc([X|Xs], A, R) :- rt_acc(Xs, [X|A], R).
rt_fib(N, F) :- N < 2, !, F = N.
rt_fib(N, F) :- N1 is N-1, N2 is N-2, rt_fib(N1, F1), rt_fib(N2, F2), F is F1+F2.
rt_len([], 0).
rt_len([_|T], N) :- rt_len(T, N0), N is N0+1.
rt_seq(0, []) :- !.
rt_seq(N, [N|T]) :- N1 is N-1, rt_seq(N1, T).

rt_r1(L, R) :- rt_rev(L, R), true.
rt_r2(L, R) :- rt_rev(L, X), R = X.
rt_r3(L, R) :- rt_acc(L, [], X), rt_rev(X, Y), R = X-Y.
rt_f(N, R) :- rt_fib(N, X), R = X.
rt_l(N, R) :- rt_seq(N, L), rt_len(L, X), R = X.

% several solutions, cuts, alternatives, a structure returned
rt_c(1). rt_c(2). rt_c(3).
rt_s(X, f(Y,Z)) :- rt_c(Y), Y > X, rt_c(Z).
rt_s(_, none).
rt_s2(X, R) :- rt_s(X, S), R = S.
rt_cut(X, Y) :- rt_c(Y), Y > X, !.
rt_cut(_, no).
rt_cut2(X, R) :- rt_cut(X, Y), R = r(Y).
rt_once(R) :- rt_s(1, S), !, R = S.
rt_alt(X, Y) :- ( X > 1 -> rt_cut(X, Y) ; rt_c(Y) ; Y = z ).
rt_alt2(X, R) :- rt_alt(X, Y), R = Y.
rt_not(X, R) :- \+ rt_cut(X, no), rt_cut(X, Y), R = Y.
rt_cut(R) :- rt_not(1, R).

% the output not mentioned in a clause, given twice, a head variable
rt_void(1, _).
rt_void(2, X) :- X = X.
rt_void(3, g(A,A,_)).
rt_void2(I, R) :- rt_void(I, X), R = X.
rt_same(X, X).
rt_same2(A, R) :- rt_same(f(A,_), X), X = f(_, b), R = X.
rt_same3(R) :- rt_same(L, X), L = 1, R = X.
rt_first(R, X) :- rt_c(R), R >= X.
rt_first2(X, S) :- rt_first(R, X), S = R.

% mutual recursion, ping returns what pong returns
rt_ping(0, A, A) :- !.
rt_ping(N, A, R) :- N1 is N-1, rt_pong(N1, [N|A], R).
rt_pong(0, A, pong(A)) :- !.
rt_pong(N, A, R) :- N1 is N-1, rt_ping(N1, A, R).
rt_pp(N, R) :- rt_ping(N, [], X), R = X.

% attributed variables, waiting goals, order of side effects
rt_log(X) :- assertz(rlog(X)).
rt_logged(L) :- findall(X, retract(rlog(X)), L).
rt_fz(X, Y) :- freeze(X, rt_log(woken(X))), Y = g(X).
rt_fz2(R) :- rt_fz(X, Y), rt_log(before), X = 1, rt_log(after), rt_logged(L), R = Y-L.
rt_wake(X, X, done) :- rt_log(body).
rt_wake2(R) :- freeze(A, rt_log(w(A))), rt_wake(A, 7, D), rt_log(next(D)), rt_logged(L), R = L.
rt_wk(L, R) :- freeze(T, rt_log(t)), rt_acc([a|T], [], X), rt_logged(L), R = X.
rt_dif(R) :- dif(X, 1), rt_same(X, Y), ( Y = 1 -> R = wrong ; Y = 2, R = X ).
rt_fail(X, R) :- freeze(X, fail), rt_same(X, Y), ( Y = 1 -> R = wrong ; R = ok ).

% exceptions
rt_thr(X, Y) :- ( X > 1 -> throw(big(X)) ; Y = X ).
rt_thr2(X, R) :- catch((rt_thr(X, Y), R = Y), big(B), R = caught(B)).
rt_un(X, Y) :- Y is X + a_b_c.
rt_un2(R) :- catch((rt_un(1, Y), R = Y), error(E, _), (functor(E, F, _), R = F)).

% occurs check: the result put into a term with the same variable
rt_oc(X, f(X)).
rt_oc2(R) :- catch((rt_oc(X, Y), ( X = Y -> R = cyclic ; R = failed )), error(E, _), (functor(E, F, _), R = F)).

all(X, G, L) :- findall(X, G, L).

:- all(R, rt_r1([a,b,c], R), [[c,b,a]]).
:- all(R, rt_r2([a,b,c], R), [[c,b,a]]).
:- rt_r3([1,2,3], R), R == [3,2,1]-[1,2,3].
:- rt_f(15, R), R == 610.
:- rt_l(500, R), R == 500.
:- all(R, rt_s2(2, R), [f(3,1),f(3,2),f(3,3),none]).
:- all(R, rt_cut2(1, R), [r(2)]).
:- all(R, rt_cut2(3, R), [r(no)]).
:- all(R, rt_once(R), [f(2,1)]).
:- all(R, rt_alt2(2, R), [3]).
:- all(R, rt_alt2(1, R), [1,2,3,z]).
:- all(R, rt_cut(R), []).
:- rt_void2(1, R), var(R).
:- rt_void2(2, R), var(R).
:- rt_void2(3, g(A,B,C)), A == B, var(C), A \== C.
:- rt_same2(q, R), R == f(q,b).
:- rt_same3(R), R == 1.
:- all(S, rt_first2(2, S), [2,3]).
:- rt_pp(4, R), R == [2,4].
:- rt_pp(5, R), R == pong([1,3,5]).
:- rt_fz2(R), R == g(1)-[before,woken(1),after].
:- rt_wake2(R), R == [w(7),body,next(done)].
:- rt_wk(L, R), !, L == [t], R == [a].
:- rt_dif(R), R == 2.
:- rt_fail(_, R), R == ok.
:- rt_thr2(1, R), R == 1.
:- rt_thr2(5, R), R == caught(5).
:- rt_un2(R), R == type_error.
:- rt_oc2(R), R == occurs_check.
% called with the output bound: the predicate itself
:- rt_rev([a,b], [b,a]), \+ rt_rev([a,b], [a|_]), \+ rt_fib(5, 6).
