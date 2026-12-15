%  a closure naming an imported meta predicate, called from a native
%  library predicate (maplist/N, foldl/N, ...: prepare_N), gets its meta
%  arguments qualified with the caller's module, like a compiled call
%  (until 2026-12-15 they ran in the defining module: library(lambda)'s
%  \X^Y^p(X,Y) failed with existence_error(procedure, lambda:p/2)).

:- use_module(library(lists)).
:- use_module('testing/regr_meta_closure_mod.pl').

rmc_dbl(X, Y) :- Y is 2*X.
rmc_add(X, A0, A) :- A is A0+X.
rmc_pos(X) :- X > 0.

:- maplist(app(rmc_dbl), [_,_], [1,2], L), L == [2,4].
:- maplist(app(rmc_pos(1)), [a,b]).
:- foldl(app(rmc_add(1)), [a,b,c], 0, S), S == 3.
:- \+ maplist(app(rmc_pos(-1)), [a]).
% direct calls and call/N (compiled path) as before
:- app(rmc_dbl, _, 3, Y), Y == 6.
:- call(app(rmc_dbl), _, 4, Y), Y == 8.
