% JIT: member(X, L) with X a first occurrence (2026-12-20): X names each
% element in turn (Jit.member_iter), no variable, nothing bound -- the
% same solutions in the same order as member/2, interpreted and jitted
:- use_module(library(lists)).

jm_all(L, Xs) :- findall(X, jm_one(L, X), Xs).
jm_one(L, Y) :- member(X, L), Y = X.
jm_gt(L, N, Xs) :- findall(X, (jm_gt1(L, N, X)), Xs).
jm_gt1(L, N, Y) :- member(X, L), X > N, Y = X.
jm_first(L, Y) :- member(X, L), X > 2, !, Y = X.
jm_pair(L, P) :- member(X, L), member(Y, L), X @< Y, P = X-Y.
jm_ite(L, R) :- ( L = [_|_] -> member(X, L), R = got(X) ; R = none ).
jm_nested(Ls, Y) :- member(L, Ls), member(X, L), Y = X.
jm_det(L, Y) :- member(X, L), Y = X.            % last element: no choicepoint
jm_open(Y) :- L = [a|_], member(X, L), Y = X.   % unbound tail: extended
jm_frz(L, Y) :- member(X, L), Y = X.            % elements may be attributed

jm_test :-
   jm_all([a,f(_),3,[]], A1), A1 = [a,f(_),3,[]],
   jm_all([], A2), A2 == [],
   jm_all([a|b], A3), A3 == [a],                 % improper tail: a, then fail
   jm_all(foo, A4), A4 == [],
   jm_gt([1,5,2,7], 2, G), G == [5,7],
   jm_first([1,5,2,7], F), F == 5,
   findall(P, jm_pair([c,a,b], P), Ps), Ps == [a-c,a-b,b-c],
   jm_ite([x,y], R1), R1 == got(x), jm_ite([], R2), R2 == none,
   findall(N, jm_nested([[1,2],[],[3]], N), Ns), Ns == [1,2,3],
   jm_det([q], D), D == q.
jm_test2 :-
   findnsols(3, Y, jm_open(Y), [Y1,Y2,Y3]), !, Y1 == a, var(Y2), var(Y3), Y2 \== Y3,
   freeze(V, true), jm_frz([V], W), W == V,
   E = e, jm_det([E], D), D == e.

:- jm_test, jm_test2.
:- jit_all, jm_test, jm_test2.
