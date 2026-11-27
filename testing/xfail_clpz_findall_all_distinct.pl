% -*- prolog -*-
% KNOWN FAILURE (xfail) -- see TODO.md.
%
% findall/3 over an all_distinct goal, and any backtracking re-propagation
% through all_distinct, raise instantiation_error((>)/2): a `sup > _Var`
% comparison in clpz's bounds/3 -> max_gt (find_max/find_min path) reached
% during backtracking. A direct all_distinct + its FIRST solution works; the
% second solution (reached by backtracking) throws.
%
% These directives are EXPECTED to fail (raise EXN) until the clpz bug is fixed.
% The test runner treats this whole file as xfail: it must keep failing; if it
% ever passes, the runner prints an XPASS note (time to fix the bug & un-xfail).

:- use_module(library(clpz)).
:- use_module(library(lists)).

% findall over all_distinct -> instantiation_error((>)/2)
t_findall_all_distinct   :- findall(_, ([A,B,C] ins 1..3, all_distinct([A,B,C]), label([A,B,C])), _).
% fail-driven backtracking through all_distinct -> same (first solution ok, 2nd throws)
t_backtrack_all_distinct :- ( [A,B] ins 1..2, all_distinct([A,B]), label([A,B]), fail ; true ).

:- t_findall_all_distinct.
:- t_backtrack_all_distinct.
