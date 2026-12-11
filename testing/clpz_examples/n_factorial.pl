%  N! as a relation between a natural number N and its factorial F, with
%  CLP(Z) constraints, so that it works in all directions: n_factorial(5, F),
%  n_factorial(N, 120), n_factorial(N, F).  The well-known formulation, as in
%  the README of https://github.com/triska/clpz; written for MI_Prolog's
%  test suite.

:- use_module(library(clpz)).

n_factorial(0, 1).
n_factorial(N, F) :-
        N #> 0,
        N1 #= N - 1,
        F #= N * F1,
        n_factorial(N1, F1).
