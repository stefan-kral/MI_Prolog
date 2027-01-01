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
:- mi_jit:compile_all, jm_test, jm_test2.
% select(X, L, R) with X and R first occurrences (2026-12-20): X and R are
% values (Jit.select_iter); an unbound end of L: the built-in itself
js_all(L, S) :- findall(X-R, js_one(L, X, R), S).
js_one(L, Y, Q) :- select(X, L, R), Y = X, Q = R.
js_det(L, Y, Q) :- select(X, L, R), Y = X, Q = R.
js_perm([], P) :- P = [].
js_perm(L, P) :- select(X, L, R), js_perm(R, P1), P = [X|P1].
js_open(Y, Q) :- L = [a,b|_], select(X, L, R), Y = X, Q = R.
js_test :-
   js_all([a,b,c], S1), S1 == [a-[b,c],b-[a,c],c-[a,b]],
   js_all([a], S2), S2 == [a-[]],
   js_all([], S3), S3 == [],
   js_all([a,b|c], S4), S4 == [a-[b|c],b-[a|c]],
   js_all(foo, S5), S5 == [],
   js_all([f(V),g(V)], S6), S6 = [f(V1)-[g(V2)], g(V3)-[f(V4)]], V1 == V2, V3 == V4,
   findall(P, js_perm([1,2,3], P), Ps), Ps == [[1,2,3],[1,3,2],[2,1,3],[2,3,1],[3,1,2],[3,2,1]],
   js_det([q], D, DR), D == q, DR == [],
   findnsols(4, Y-Q, js_open(Y, Q), Os), !,
   Os = [a-[b|T1], b-[a|T2], E3-[a,b|T3], E4-[a,b,E5|T4]],
   var(T1), var(T2), var(E3), var(T3), var(E4), var(E5), var(T4).
:- js_test.
:- mi_jit:compile_all, js_test.
