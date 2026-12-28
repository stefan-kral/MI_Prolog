% -*- prolog -*-
% The bindings of a directive are undone when it is done (they used to stay on
% the trail, so all terms of all directives lived until the file was loaded).  What it
% has done otherwise stays.

:- use_module(library(lists)).
:- use_module(library(between)).
:- dynamic(n/1).

n(0).
:- retract(n(N)), M is N+1, assertz(n(M)).
:- n(X), X == 1.
:- X = 1, ( Y = X ; Y = 2 ), Y == 1.
:- freeze(X, assertz(n(X))), X = 7.
:- findall(X, n(X), L), L == [1, 7].
:- catch(throw(t(X, X)), t(A, B), true), A == B, X = 1.

:- if((X = a, X == a)).
c(1).
:- elif(X = X).
c(2).
:- endif.
:- findall(X, c(X), L), L == [1].
:- initialization((n(X), !, X == 1)).
