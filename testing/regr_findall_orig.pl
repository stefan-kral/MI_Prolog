%  findall/3, findnsols/4 run the goal on the caller's own variables (ISO
%  8.10.1), not on a copy made like copy_term/3 (until 2026-12-13): with a
%  copy, constraints whose residual goals are incomplete were lost.

:- use_module(library(clpz)).
:- use_module(library(lists)).

% global_cardinality/3 with consistency(value) has no residual goals of
% its own: inside findall/3 it must still hold (no solution here)
:- B in 1..2, C in 0..2,
   global_cardinality([B,B], [1-C, 2-1], [consistency(value)]),
   findall(B-C, label([B,C]), L), L == [].
:- B in 1..2, C in 0..2,
   global_cardinality([B,B], [1-C, 2-1], [consistency(value)]),
   \+ ( findnsols(2, B-C, label([B,C]), L), L \== [] ).
:- B in 1..2, C in 0..2,
   global_cardinality([B,B], [1-C, 2-1], [consistency(value)]),
   \+ bagof(B-C, label([B,C]), _).

% the bindings are undone; the template is copied per solution
:- X = f(A, B), findall(X, (A = 1 ; B = 2), L), L = [f(1,V1), f(V2,2)],
   var(A), var(B), var(V1), var(V2), V1 \== V2.
% coroutines run on the caller's variables, and are undone too
:- freeze(V, (W = woken)), findall(W, V = 1, L), L == [woken], var(W), var(V).
% constraints on the template: copies with their residual goals
:- X in 1..3, findall(X, X #> 1, [Y]), fd_dom(Y, D), D == 2..3, fd_dom(X, DX), DX == 1..3.
% ISO errors as before
:- catch(findall(_, 4, _), error(E, _), true), E == type_error(callable, 4).
:- catch(findall(_, _, _), error(E, _), true), E == instantiation_error.
