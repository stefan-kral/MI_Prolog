% -*- prolog -*-
% Regression tests for clpz / attributed variables:
%  - atts goal-expansion incl. list specs (cf63122): constraints compute
%  - copy_term/3 + findall/3 preserve constraints (41b5b77: cut containment)
%  - all_distinct/1 (9fa3562: via the get_assoc fix): no over-pruning
%  - circuit/1 (needs list-spec put_atts)

:- use_module(library(lists)).
:- use_module(library(clpz)).

% basic arithmetic / domains / labeling
:- X #= 2 + 3, X == 5.
:- Y in 1..5, Y #> 3, Y #< 5, label([Y]), Y == 4.

% pairwise disequality leaves both domains intact (no premature pruning)
:- [A,B] ins 1..2, A #\= B, findall(A-B, label([A,B]), L), L == [1-2,2-1].

% findall over OUTER-constrained attributed vars (copy_term cut-containment fix)
:- X in 1..3, Y in 1..3, X+Y #= 4, findall(X-Y, label([X,Y]), L), L == [1-3,2-2,3-1].

% copy_term/3 over variables linked by a constraint must SUCCEED (used to fail)
:- A in 1..3, B in 1..3, A+B #= 4, copy_term(A-B, _C, _R).

% all_distinct: no over-pruning. The get_assoc bug collapsed [A,B] ins 1..2 to
% A=1,B=2 at post time; so BOTH assignments must stay reachable. (findall OVER
% all_distinct is a separate, still-open bug -- regr tests avoid it, forcing
% values instead.)
:- [A1,B1] ins 1..2, all_distinct([A1,B1]), A1 #= 1, label([A1,B1]), B1 == 2.
:- [A2,B2] ins 1..2, all_distinct([A2,B2]), A2 #= 2, label([A2,B2]), B2 == 1.
% all_distinct + labeling yields a valid distinct assignment
:- [U,V,W] ins 1..3, all_distinct([U,V,W]), label([U,V,W]), U == 1, V == 2, W == 3.

% circuit/1 (exercises list-spec put_atts) has a Hamiltonian solution
:- length(Cs,3), Cs ins 1..3, circuit(Cs), label(Cs).
