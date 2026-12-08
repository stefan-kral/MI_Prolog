% -*- prolog -*-
% KNOWN FAILURE (XFAIL_FILES in run_tests.sh): X #= Y * 2 and then binding X
% throws error(type_error(evaluable, inf/0), (<)/2) -- an arithmetic
% comparison on clpz's `inf'.  Present since at least 8caa13e (27.11.), the
% oldest commit here that loads clpz.  X #= Y + 1 works.  Was hidden: the
% directive stood in regr_member.pl after one that never ended (an unbounded
% findall), and run_tests.sh counted the killed run as ok.

:- use_module(library(clpz)).
:- use_module(library(lists)).

:- X #= Y * 2, Y in 0..10, memberchk(X, [1, 3, 4, 6]), X == 4, Y == 2.
:- X #= Y * 2, Y in 0..10, X = 4, Y == 2.
:- X #= Y * 2, \+ X = 3.
:- X #= 2 * Y, X = 6, Y == 3.
