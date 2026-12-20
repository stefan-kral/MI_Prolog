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
