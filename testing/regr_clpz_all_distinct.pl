% -*- prolog -*-
% findall/3 over all_distinct, and backtracking re-propagation through it, used
% to raise instantiation_error((>)/2) on the 2nd solution: clpz's
% with_local_attributes throws a RESULT term, and catch/3 lost the binding when
% it unwound the trail before unifying the catcher (ISO 7.8.10 copy). Fixed by
% copying the ball before unwinding -- commit f446925. (Was xfail until then.)

:- use_module(library(lists)).
:- use_module(library(clpz)).

% findall over all_distinct: 3 distinct vars in 1..3 -> 3! = 6 solutions
t_findall3   :- findall(t, ([A,B,C] ins 1..3, all_distinct([A,B,C]), label([A,B,C])), L), length(L, 6).
% exact enumeration order for 2 vars
t_findall2   :- findall(A-B, ([A,B] ins 1..2, all_distinct([A,B]), label([A,B])), L), L == [1-2, 2-1].
% fail-driven backtracking through all_distinct completes without error
t_backtrack  :- ( [A,B] ins 1..2, all_distinct([A,B]), label([A,B]), fail ; true ).

:- t_findall3.
:- t_findall2.
:- t_backtrack.
