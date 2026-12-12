%  Functional forms, X is E and X = f(A,B) inside if-then-else branches
%  (jit flag jit_branch_outputs): an output computed directly if all its
%  occurrences lie in that branch.  testing/jit_diff.sh runs this file
%  jitted too; both runs must agree.

:- use_module(library(lists)).
:- use_module(library(mutable)).

% arg/3 output used only in its branch
b1(N, T, R) :- ( N > 1 -> arg(N, T, A), R = big(A) ; arg(1, T, B), R = small(B) ).
% output shared by both branches and used after the if-then-else: no
% direct computation (a variable)
b2(T, R) :- ( arg(1, T, A), A > 0 -> true ; arg(2, T, A) ), R = A.
% is/2 and destructuring in a branch
b3(X, R) :- ( integer(X) -> Y is X * 2, R = Y ; X = f(P, Q) -> R = Q-P ; R = other ).
% nested branches, the output used deeper in the same branch
b4(X, R) :- ( X = f(A) -> ( A > 0 -> B is A + 1, ( B > 5 -> R = big(B) ; R = small(B) ) ; R = neg ) ; R = none ).
% an output unified with a pattern (get_mutable/2): the pattern's variables
b5(M, R) :- ( mutable(M) -> get_mutable(t(A, B), M), R = A+B ; R = none ).
% if-then without else
b6(T, R) :- ( arg(1, T, A) -> R = A ), true.
% the output also in the condition: no direct computation there
b7(T, R) :- ( arg(1, T, A), A == x -> R = yes(A) ; R = no ).

:- b1(2, f(a,b), R), R == big(b).
:- b1(1, f(a,b), R), R == small(a).
:- \+ b1(3, f(a,b), _).
:- b2(f(1,2), R), R == 1.
:- b2(f(-1,2), R), R == 2.
:- b2(f(0,2), R), R == 2.
:- b3(4, R), R == 8.
:- b3(f(1,2), R), R == 2-1.
:- b3(g, R), R == other.
:- b4(f(9), R), R == big(10).
:- b4(f(1), R), R == small(2).
:- b4(f(-1), R), R == neg.
:- b4(g, R), R == none.
:- create_mutable(t(1,2), M), b5(M, R), R == 1+2.
:- create_mutable(t(X,Y), M), b5(M, R), R == X+Y, var(X), var(Y).
:- create_mutable(u, M), \+ b5(M, _).
:- b5(nomut, R), R == none.
:- b6(f(z), R), R == z.
:- b7(f(x), R), R == yes(x).
:- b7(f(y), R), R == no.
% attributed variables are bound and woken as before
:- freeze(V, Z = woken(V)), b3(f(V, 2), R), R == 2-V, V = 1, Z == woken(1).
