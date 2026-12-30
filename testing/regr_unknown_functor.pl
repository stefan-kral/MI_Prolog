% -*- prolog -*-
% An unknown function is the error, before its arguments are evaluated:
% X is foo(bar): type_error(evaluable, foo/1), not bar/0 (as Trealla,
% PrologEx, Logtalk's tests).  Arguments from left to right.

:- use_module(library(lists)).

e(G, PI) :- catch((G, fail), error(E, _), true),
            ( E == type_error(evaluable, PI) -> true ; writeq(user_error, E), nl(user_error), fail ).

% called, and from clauses (interpreted; compiled by testing/jit_diff.sh)
:- e(_ is foo(bar), foo/1), e(_ is foo(_), foo/1), e(_ is foo(1), foo/1), e(_ is foo(1/0), foo/1).
:- e(_ is foo(bar,1), foo/2), e(_ is foo(1,_), foo/2), e(_ is foo(1,2), foo/2), e(_ is foo(a,b,c), foo/3).
:- e(_ is 1+foo(bar), foo/1), e(_ is foo(bar)+baz, foo/1), e(_ is a+b, a/0), e(_ is 1-foo(bar), foo/1).
:- e(_ is sin(foo(bar)), foo/1), e(_ is -(-(foo(bar))), foo/1), e(_ is sin(1,bar), sin/2), e(_ is max(bar), max/1).
:- e(foo(bar) =:= 1, foo/1), e(1 < foo(bar), foo/1), e(foo(bar) >= 1, foo/1).
:- e(format("~d", [foo(bar)]), foo/1).

c1(X) :- X is foo(bar).
c2(Y, X) :- X is Y+foo(bar).
c3(Y, X) :- X is foo(Y, bar)*2.
c4(Y) :- foo(Y) > 3.
c5(Y, X) :- ( Y =:= foo(bar) -> X = 1 ; X = 2 ).
c6(E, X) :- X is E+1.
c7(Y, X) :- X is sin(Y).
:- e(c1(_), foo/1), e(c2(1, _), foo/1), e(c3(1, _), foo/2), e(c3(_, _), foo/2), e(c4(_), foo/1), e(c5(1, _), foo/1).
:- e(c6(foo(bar), _), foo/1), e(c6(2*foo(bar,_), _), foo/2), e(c7(foo(bar), _), foo/1), e(c7(bar, _), bar/0).

% an unbound variable below a known function is still that
i(G) :- catch((G, fail), error(E, _), true), E == instantiation_error.
:- i(_ is sin(_)), i(_ is 1+_), i(_ is _+foo(bar)), i(c7(_, _)), i(c2(_, _)).

% large expressions, with shared parts: another evaluator (more than 50 nodes)
big(0, E, E) :- !.
big(N, E0, E) :- N1 is N-1, big(N1, E0+1, E).
dbl(0, E, E) :- !.
dbl(N, E0, E) :- N1 is N-1, dbl(N1, abs(E0)-E0/2, E).
:- big(100, foo(bar), E), e(_ is E, foo/1), big(100, foo(bar,_), E2), e(_ is E2, foo/2).
:- big(100, sin(bar), E), e(_ is E, bar/0), big(100, 1, E1), X is E1, X == 101.
:- dbl(60, 1, E), X is E, X > 0, dbl(60, foo(bar), F), e(_ is F, foo/1), X1 is E, X1 =:= X.
