% -*- prolog -*-
% library(ordsets), native (Lib__ordsets, 2026-12-16), against the Prolog
% reference bench/ordsets/ordsets_pl.pl (Scryer's/SWI's library): the same
% answers for random ordered sets (integers, atoms, compounds, variables).

:- use_module(library(ordsets), []).
:- use_module('bench/ordsets/ordsets_pl.pl', []).
:- use_module(library(lists)).
:- use_module(library(between)).
:- use_module(library(random)).

ros_elem(E) :- random(0, 7, K), ros_elem(K, E).
ros_elem(0, E) :- random(0, 30, E).
ros_elem(1, E) :- random(0, 30, I), E is I * 1.5.
ros_elem(2, E) :- random(0, 8, I), nth0(I, [a,b,c,d,e,f,g,h], E).
ros_elem(3, f(E)) :- random(0, 5, E).
ros_elem(4, g(A,B)) :- random(0, 3, A), random(0, 3, B).
ros_elem(5, E) :- random(0, 4, I), nth0(I, ['A','B',[],[x]], E).
ros_elem(6, E) :- nb_getval_vars(Vs), random(0, 3, I), nth0(I, Vs, E).
nb_getval_vars(Vs) :- ros_vars(Vs).
:- dynamic(ros_vars/1).
ros_set(S) :- random(0, 12, N), findall(E, (between(1, N, _), ros_elem(E)), L), sort(L, S).

% the predicates with their modes: inputs are sets (s), elements (e) or
% lists of sets (ss); outputs (o)
ros_pred(is_ordset, [s]).
ros_pred(ord_empty, [s]).
ros_pred(ord_seteq, [s,s]).
ros_pred(list_to_ord_set, [l,o]).
ros_pred(ord_union, [ss,o]).
ros_pred(ord_union, [s,s,o]).
ros_pred(ord_union, [s,s,o,o]).
ros_pred(ord_subtract, [s,s,o]).
ros_pred(ord_intersection, [ss,o]).
ros_pred(ord_intersection, [s,s,o]).
ros_pred(ord_intersection, [s,s,o,o]).
ros_pred(ord_intersect, [s,s]).
ros_pred(ord_intersect, [s,s,o]).
ros_pred(ord_disjoint, [s,s]).
ros_pred(ord_subset, [s,s]).
ros_pred(ord_memberchk, [e,s]).
ros_pred(ord_add_element, [s,e,o]).
ros_pred(ord_del_element, [s,e,o]).
% ord_selectchk/3 with a ground Item: the Prolog version's last clause
% (ord_selectchk(Item, [Item|Set1], Set1)) unifies a non-ground Item with a
% later element; the native one compares (==), as the other predicates do
ros_pred(ord_selectchk, [eg,s,o]).
ros_pred(ord_symdiff, [s,s,o]).

ros_arg(s, S) :- ros_set(S).
ros_arg(e, E) :- ros_elem(E).
ros_arg(eg, E) :- repeat, ros_elem(E), ground(E), !.
ros_arg(o, _).
ros_arg(l, L) :- random(0, 10, N), findall(E, (between(1, N, _), ros_elem(E)), L).
ros_arg(ss, Ss) :- random(1, 5, N), findall(S, (between(1, N, _), ros_set(S)), Ss).

ros_run(M, G0, R) :- G0 =.. [F|As], G =.. [F|As], (call(M:G) -> R = yes(G) ; R = no).

% fails (after printing it) at the first mismatch
ros_check(N) :-
    \+ ( between(1, N, _),
         length(Vs, 3), retractall(ros_vars(_)), assertz(ros_vars(Vs)),
         ros_pred(F, Ms), maplist(ros_arg, Ms, As), G =.. [F|As],
         ros_run(ordsets, G, R1), ros_run(ordsets_pl, G, R2),
         R1 \=@= R2,
         write(mismatch(G, native(R1), prolog(R2))), nl ).

:- setrand(12345), ros_check(150).
:- ordsets:ord_union([a,c], [b,d], U), U == [a,b,c,d].
:- \+ ordsets:ord_selectchk(x, [a,b], _).
:- catch(ordsets:ord_union(_, [a], _), error(instantiation_error, _), true).
:- \+ ordsets:is_ordset([b,a]), \+ ordsets:is_ordset([a|_]), \+ ordsets:is_ordset(foo).
