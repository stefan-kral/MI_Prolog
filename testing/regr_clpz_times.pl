% -*- prolog -*-
% clpz: multiplication with infinite bounds.  cis_times/3 (a bound times a
% bound: an integer, inf or sup) compared inf and sup arithmetically --
% A < 0 with A = inf or sup -- and had no case for inf*inf, so X #= Y * 2
% and then binding X threw error(type_error(evaluable, inf/0), (<)/2).
% Present since at least 8caa13e (27.11.); an XFAIL file until 10 Dec 2026
% (xfail_clpz_times.pl).  The expected answers agree with SWI-Prolog's
% clpfd.

:- use_module(library(clpz)).
:- use_module(library(lists)).
:- use_module(library(between)).

% the original failures
:- X #= Y * 2, Y in 0..10, memberchk(X, [1, 3, 4, 6]), X == 4, Y == 2.
:- X #= Y * 2, Y in 0..10, X = 4, Y == 2.
:- X #= Y * 2, \+ X = 3.
:- X #= 2 * Y, X = 6, Y == 3.

% cis_times/3 itself: every combination of signs and infinities
ct(A, B, T) :- clpz:cis_times(A, B, T).
:- ct(inf, inf, T), T == sup.
:- ct(sup, sup, T), T == sup.
:- ct(inf, sup, T), T == inf.
:- ct(sup, inf, T), T == inf.
:- ct(inf, 5, T), T == inf.
:- ct(inf, -5, T), T == sup.
:- ct(sup, 5, T), T == sup.
:- ct(sup, -5, T), T == inf.
:- ct(inf, 0, T), T == 0.
:- ct(0, sup, T), T == 0.
:- ct(3, inf, T), T == inf.
:- ct(-3, sup, T), T == inf.
:- ct(-3, -4, T), T == 12.

% propagation through multiplication with unbounded domains
:- X #= Y*Z, Y in 1..3, Z in 2..4, X #> 11, Y == 3, Z == 4, X == 12.
:- X #= Y*3, X #> 10, fd_inf(Y, I), I == 4.
:- X #= Y*(-2), Y #> 0, fd_sup(X, S), S == -2.
:- findall(Y, (X #= Y*Y, Y in -3..3, X #> 4, label([Y])), L), L == [-3, 3].
:- X #= Y*2, Y #< -5, fd_sup(X, S), S == -12.
:- X #= Y*Z, Y #> 0, Z #< 0, fd_sup(X, S), S == -1.
:- X #= Y*Z, Y #< 0, Z #< 0, fd_inf(X, I), I == 1.
:- \+ (X #= _*2, X = 5).
:- X #= Y*Z, X = 12, Y = 3, Z == 4.
