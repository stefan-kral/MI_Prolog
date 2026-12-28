% -*- prolog -*-
% X \= Y is \+ X = Y: goals waiting on the variables (dif/2, freeze/2, when/2,
% constraints) have a say.  They run once, also in conditions.

:- use_module(library(lists)).
:- use_module(library(clpz)).

:- dynamic(log/1).
logged(L) :- findall(X, retract(log(X)), L).
l(X) :- assertz(log(X)).

:- dif(X, a), X \= a, var(X), X = b.
:- dif(X, a), f(X, b) \= f(a, b).
:- dif(X, Y), X \= Y, \+ X = Y.
:- dif(X-Y, 1-2), X = 1, Y \= 2, \+ Y \= 3.
:- freeze(X, X == x1), 2 \= X, \+ x1 \= X.
:- freeze(X, true), \+ X \= a.
:- freeze(X, (fail ; true)), \+ X \= a.
:- freeze(X, Y = 1), \+ X \= a, var(Y).
:- freeze(X, Y = 2), dif(Y, 2), X \= 7, var(Y).
:- when(ground(X-Y), X < Y), X = 3, Y \= 2, \+ Y \= 4.
:- X in 1..3, X \= 4, \+ X \= 2.
:- freeze(X, throw(ball)), catch((X \= a, fail), B, true), B == ball.
:- freeze(X, call_cleanup((true ; true), l(cleanup))), \+ X \= a, logged(L), L == [cleanup].
% plain terms: as ever
:- a \= b, \+ a \= a, \+ _ \= a, \+ X \= X, f(_, a) \= f(_, b), \+ f(_, a) \= f(b, _).

c(1, X) :- ( X \= a -> true ; fail ).
c(2, X) :- ( ( X \= a ; X = c ) -> true ; fail ).
c(3, X) :- ( ( X \= a, X \= b ) -> true ; true ).
c(4, X) :- ( nonvar(X) ; X \= a ), !.
c(5, X) :- g(X), !.
c(6, X) :- \+ ( X \= a, fail ).
c(7, X) :- once(X \= a).
c(8, X) :- G = (X \= a), call(G).
g(X) :- X \= a.
% each with a goal that lets nothing through, and logs
runs(K, L) :- \+ \+ ( freeze(X, (l(X), fail)), c(K, X) ), logged(L).
conds :- findall(L, (member(K, [1,2,3,4,5,6,7,8]), runs(K, L)), Ls),
    Ls == [[a], [a], [a,b], [a], [a], [a], [a], [a]].
:- conds.
:- findall(K, (member(K, [1,2,3,4,5,6,7,8]), dif(X, a), c(K, X)), L), L == [1,2,3,4,5,6,7,8].
:- jit_all.
:- conds.
:- findall(K, (member(K, [1,2,3,4,5,6,7,8]), dif(X, a), c(K, X)), L), L == [1,2,3,4,5,6,7,8].
