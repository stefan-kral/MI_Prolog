%  library(lambda), native (Lib__lambda, 2026-12-15): Ulrich Neumerkel's
%  lambdas.  bench/lambda/lambda_pl.pl is the Prolog reference.

:- use_module(library(lambda)).
:- use_module(library(lists)).

rl_dbl(X, Y) :- Y is 2*X.

:- maplist(\X^Y^(Y is X*2), [1,2,3], L), L == [2,4,6].
:- maplist(\X^Y^rl_dbl(X,Y), [1,2], L), L == [2,4].
:- maplist(\X^rl_dbl(X), [1,2], L), L == [2,4].                 % left-over argument
:- maplist(\X^Y^Z^(Z is X+Y), [1,2], [3,4], L), L == [4,6].
:- foldl(\X^A0^A^(A is A0+X), [1,2,3], 0, S), S == 6.
% local variables are renamed on every call; global ones (Free+\) are shared
:- call(\X^(X = Y), 1), var(Y).
:- call(Y+\X^(X = Y), 1), Y == 1.
:- N = 10, maplist(N+\X^Y^(Y is X+N), [1,2], L), L == [11,12].
% ^ without \ : no copy
:- call(X^Y^rl_dbl(X,Y), 3, Z), X == 3, Z == 6.
% too few arguments
:- catch(call(\X^Y^true, 1), error(existence_error(lambda_parameter, _), _), true).
:- catch(\X^true, error(existence_error(lambda_parameter, _), _), true).
% body: control constructs, cut is local, nondeterminism
:- maplist(\X^(X > 1 -> true ; fail), [2,3]).
:- \+ maplist(\X^(X > 1, !), [2,0]).
:- findall(Z, call(\X^Y^member(Y,X), [a,b], Z), Zs), Zs == [a,b].
:- call(\X^X, true).
% copying drops attributes (copy_term_nat/2)
:- dif(A, 1), call(\X^(X = A), Q), var(Q).
% the body runs in the caller's module
:- catch(call(\_^rl_no_such_pred, 1), error(existence_error(procedure, user:rl_no_such_pred/0), _), true).
:- current_op(201, xfx, +\).
