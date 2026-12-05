% -*- prolog -*-
% =/2 is semidet now (pl_unify): the interpreter's and the JIT's semidet
% paths call it as a test.  Checks: goals woken by a unification run before
% the next goal, and as part of an if-then-else CONDITION; a failing
% unification's partial bindings are undone before Else (also of variables
% newer than the last choicepoint).  Each test is a clause body (that is
% where the fast paths are).  All pass in SWI-Prolog too.

:- use_module(library(lists)).

% --- woken goals run before the next goal ----------------------------------
su1 :- freeze(X, Y = 1), X = a, Y == 1.
su2 :- freeze(X, Y = 1), X = a, var(Z), Z = Y, Z == 1.
su3 :- freeze(X, Y = 1), X = a, nonvar(Y).                      % two semidet goals in a row
su4 :- freeze(X, fail), \+ X = a.
su5 :- freeze(X, fail), \+ ( X = a, true ).
:- su1.
:- su2.
:- su3.
:- su4.
:- su5.

% --- if-then-else: woken goals belong to the condition ----------------------
su6 :- freeze(X, fail), ( X = a -> R = then ; R = else ), R == else, var(X).
su7 :- freeze(X, true), ( X = a -> R = then ; R = else ), R == then, X == a.
su8 :- freeze(X, Y = 1), ( X = a -> R = then(Y) ; R = else ), R == then(1).
su9 :- freeze(X, member(Y, [1,2,3])), ( X = a -> true ; true ), Y == 1.  % condition: once
su10 :- freeze(X, fail), ( X = a -> R = then ; R = else ), R == else.
su11 :- dif(X, a), ( X = a -> R = then ; R = else ), R == else, var(X).
su12 :- dif(X, a), ( X = b -> R = then ; R = else ), R == then, X == b.
su13 :- freeze(X, fail), ( X = a -> R = then ), R == then.
su13.
su14 :- freeze(X, true), ( X = a -> R = then ), R == then.
:- su6.
:- su7.
:- su8.
:- su9.
:- su10.
:- su11.
:- su12.
:- su13.
:- su14.

% --- partial bindings of a failing condition are undone ----------------------
su15 :- ( f(X, b) = f(a, c) -> R = then ; R = else ), R == else, var(X).
su16 :- X = Y, ( f(Y, b) = f(a, c) -> true ; true ), var(X).
su17 :- ( [X, Y, 3] = [1, 2, 4] -> true ; true ), var(X), var(Y).
su18 :- A = g(X), ( A = g(1), X = 2 -> true ; true ), var(X).
su19 :- ( f(X, X) = f(1, 2) -> true ; true ), var(X).
:- su15.
:- su16.
:- su17.
:- su18.
:- su19.

% --- plain conjunctions / failure ---------------------------------------------
su20 :- X = f(Y), Y = 1, X == f(1).
su21 :- \+ ( X = f(1), X = f(2) ).
su22 :- findall(X, ( member(X, [1,2,3]), X = 2 ), L), L == [2].
su23 :- catch(( X = f(X), true ), E, true), ( nonvar(E) -> E = error(occurs_check(_,_),_) ; true ).
:- su20.
:- su21.
:- su22.
:- current_prolog_flag(occurs_check, F), set_prolog_flag(occurs_check, error),
   su23, set_prolog_flag(occurs_check, F).

% --- when/2 ---------------------------------------------------------------------
su24 :- when(nonvar(X), Y = done), ( X = 1 -> true ; true ), Y == done.
su25 :- when(ground(f(X,Z)), Y = done), X = 1, var(Y), Z = 2, Y == done.
:- su24.
:- su25.
