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
% A=1,B=2 at post time; so BOTH assignments must stay reachable. (findall over
% all_distinct is covered by regr_clpz_all_distinct.pl since f446925.)
:- [A1,B1] ins 1..2, all_distinct([A1,B1]), A1 #= 1, label([A1,B1]), B1 == 2.
:- [A2,B2] ins 1..2, all_distinct([A2,B2]), A2 #= 2, label([A2,B2]), B2 == 1.
% all_distinct + labeling yields a valid distinct assignment
:- [U,V,W] ins 1..3, all_distinct([U,V,W]), label([U,V,W]), U == 1, V == 2, W == 3.

% circuit/1 (exercises list-spec put_atts) has a Hamiltonian solution
:- length(Cs,3), Cs ins 1..3, circuit(Cs), label(Cs).
% clpz:full_answer (2026-12-20): on by default; without it only domains
% the goals of X1 first: the copy's variables are created in the order of
% the originals (pl_copy_term, 2026-12-21)
:- X #> Y, X in 0..5, copy_term([X,Y], [X1,Y1], Gs), Gs == (clpz:(X1#>Y1), clpz:(X1 in 0..5), clpz:(Y1 in inf..4)).
rfa_list((A,B), L) :- !, rfa_list(A, LA), rfa_list(B, LB), append(LA, LB, L).
rfa_list(G, [G]).
:- retract(clpz:full_answer),
   X #> Y, X in 0..5, Z #\= X, copy_term([X,Y,Z], [X1,Y1,_], Gs),
   assertz(clpz:full_answer),
   rfa_list(Gs, L), sort(L, S),
   sort([clpz:(X1 in 0..5), clpz:(Y1 in inf..4)], S0), S == S0.
:- clpz:full_answer.
% project_attributes/2 without full_answer: only the query variables
% keep their domain; with full_answer nothing is removed
:- retract(clpz:full_answer),
   X #= Y*Z + 1, [Y,Z] ins 0..3, A #> X, B #< Y,
   clpz:project_attributes([X,Y], [X,Y,Z,A,B]),
   assertz(clpz:full_answer),
   copy_term(Z-A-B, _, G0), G0 == true,
   fd_dom(X, DX), DX == (1..10), fd_dom(Y, DY), DY == (0..3).
:- X #= Y*Z + 1, [Y,Z] ins 0..3, A #> X,
   clpz:project_attributes([X], [X,Y,Z,A]),
   fd_dom(A, DA), DA == (2..sup), fd_dom(Z, DZ), DZ == (0..3).

% labeling([enum,down]): values in descending order, also across the
% intervals of a domain with holes.  between1dX recursed into between1uX
% until c9fa091, so the order was 5,1,2,3,4.
:- findall(X, clpz:between1dX(1, 5, X), L), L == [5,4,3,2,1].
:- findall(X, clpz:between1dX(-2, 1, X), L), L == [1,0,-1,-2].
:- X in 1..3 \/ 6..8, findall(X, labeling([enum,down], [X]), L), L == [8,7,6,3,2,1].
:- X in 1..3 \/ 6..8, findall(X, labeling([enum,up], [X]), L), L == [1,2,3,6,7,8].
:- X in 1..5, findall(X, labeling([down], [X]), L), L == [5,4,3,2,1].
