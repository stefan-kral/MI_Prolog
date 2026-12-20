:- use_module(library(lists)).
:- use_module(library(between)).
% U1 fail-driven loop over integers
u1(L) :- member(X, L), X < 0.
u1(_).
% U2 pairs: nested member, test, count via failure
u2(L) :- member(X, L), member(Y, L), X > Y, X - Y =:= -1.
u2(_).
% U3 search with cut: first element > N
u3(L, N, Y) :- member(X, L), X > N, !, Y = X.
% U4 compound elements, taken apart afterwards
u4(L) :- member(P, L), P = K-V, K > V.
u4(_).
% U5 X is a head argument (output): NOT applied
u5(L, X) :- member(X, L).
u5c(L) :- u5(L, X), X < 0.
u5c(_).
mk(N, L) :- findall(X, between(1, N, X), L).
mkp(N, L) :- findall(X-X, between(1, N, X), L).
t(G, R, T) :- statistics(cputime, T0), rep(R, G), statistics(cputime, T1), T is (T1-T0)/R.
rep(0, _) :- !.
rep(K, G) :- \+ \+ call(G), K1 is K-1, rep(K1, G).
run :- mk(1000000, L), mk(1500, S), mkp(1000000, P),
   t(u1(L), 10, T1), t(u2(S), 3, T2), t(u3(L, 999990, _), 10, T3), t(u4(P), 10, T4), t(u5c(L), 10, T5),
   format("u1 ~4f~nu2 ~4f~nu3 ~4f~nu4 ~4f~nu5 ~4f~n", [T1,T2,T3,T4,T5]).
% U6 select: element and rest, both first occurrences
u6(L) :- select(X, L, R), X < 0, R = [].
u6(_).
% U7 permutations via select (8! = 40320)
perm([], []).
perm(L, [X|P]) :- select(X, L, R), perm(R, P).
u7(L) :- perm(L, _), fail.
u7(_).
% U8 the same, X and R first occurrences: P built after the call
perm2([], P) :- P = [].
perm2(L, P) :- select(X, L, R), perm2(R, P1), P = [X|P1].
u8(L) :- perm2(L, _), fail.
u8(_).
run2 :- mk(4000, S), t(u6(S), 5, T6), t(u7([1,2,3,4,5,6,7,8]), 3, T7), t(u8([1,2,3,4,5,6,7,8]), 3, T8),
   format("u6 ~4f~nu7 ~4f~nu8 ~4f~n", [T6,T7,T8]).
