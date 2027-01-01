%  X = f(A,B) with A, B first occurrences (jit flag jit_destructure: X is
%  taken apart without creating A and B), and variables created at the
%  start of the branch they occur in.  testing/jit_diff.sh runs this file
%  jitted too; both runs must agree.

:- use_module(library(lists)).

d1(X, A, B) :- X = f(A, B).
d2(X, A, B) :- f(A, B) = X.
d3(X, H, T) :- X = [H|T].
d4(X, K, V) :- X = K-V.
d5(X, A) :- X = g(A).
d6(X, R) :- X = h(A, B, C), R = [C, B, A].
d7(X, R) :- ( X = f(A, B) -> R = A+B ; X = g(C) -> R = c(C) ; R = none ).
d8(X, R) :- ( X = [_|T] ; X = T ), R = T.
d9(X, Y) :- X = f(A, B), Y = f(B, A).

:- d1(f(1,2), A, B), A == 1, B == 2.
:- d1(X, A, B), X == f(A, B), var(A), var(B), A \== B.
:- \+ d1(g(1,2), _, _).
:- \+ d1(f(1,2,3), _, _).
:- \+ d1(foo, _, _).
:- \+ d1(7, _, _).
:- d2(f(a,b), A, B), A == a, B == b.
:- d3([1,2,3], H, T), H == 1, T == [2,3].
:- d3("ab", H, T), H == a, T == [b].
:- \+ d3([], _, _).
:- d3(X, H, T), X == [H|T].
:- d4(k-v, K, V), K == k, V == v.
:- \+ d4(f(k,v), _, _).
:- d5(g(z), A), A == z.
:- d6(h(1,2,3), R), R == [3,2,1].
:- d7(f(1,2), R), R == 1+2.
:- d7(g(3), R), R == c(3).
:- d7(q, R), R == none.
:- findall(R, d8([1,2], R), Rs), Rs == [[2],[1,2]].
:- d9(f(1,2), Y), Y == f(2,1).
:- d9(X, Y), X = f(1,2), Y == f(2,1).
% an attributed variable: bound to the new term, its goal woken
:- freeze(X, Z = woken(X)), d1(X, A, B), A = 1, B = 2, Z == woken(f(1,2)).
:- freeze(X, fail), \+ d1(X, _, _).
:- dif(X, f(1,1)), d1(X, A, B), A = 1, \+ B = 1.
% the source term is not changed
:- T = f(P, Q), d1(T, A, B), A == P, B == Q, var(P), var(Q).
% an attributed X: binding it wakes goals, then the rest of the clause runs
% (2026-12-20: go is a static continuation; the woken path has its own)
jd_w(X, R) :- X = [A|B], A1 is A + 1, length(B, N), R = r(A1, N).
jd_v(X, R) :- X = [A|B], R = A-B.
:- mi_jit:compile_all, freeze(X, Z = woken(X)), jd_v(X, R), R = A-B, A = 1, B = [], Z == woken([1]).
:- mi_jit:compile_all, freeze(X, fail), \+ jd_w(X, _).
:- mi_jit:compile_all, jd_w([7,8,9], R), R == r(8, 2).
