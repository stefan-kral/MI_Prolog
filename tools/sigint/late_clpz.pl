% late_clpz.pl: long steps of the propagators written in OCaml (see late.pl, late.sh)
:- consult('tools/sigint/late.pl').
:- use_module(library(clpz)).

:- assertz(w(z_fix, ([X,Y,Z] ins 0..1000000000), (X #> Y, Y #> Z, Z #> X))).
:- assertz(w(z_nvalue, (length(L, 400), L ins 1..400), nvalue(_, L))).
:- assertz(w(z_serial, (length(L, 400), L ins 0..100000, findall(3, member(_, L), D)), serialized(L, D))).
:- assertz(w(z_autom, (length(L, 100000)), automaton(L, [source(a),sink(b)], [arc(a,0,a),arc(a,1,b),arc(b,0,b)]))).
:- assertz(w(z_element, (numlist(1, 400000, L)), (element(I, L, X), X #> 7, I #\= 100))).
:- assertz(w(z_lex, (length(L, 30000), length(M, 30000), L ins 0..1, M ins 0..1), lex_chain([L, M]))).
:- assertz(w(z_maxi, (length(L, 100000), L ins 0..9), maximum(_, L))).
:- assertz(w(z_sum, (length(L, 60000)), (L ins 0..1, sum(L, #=, _)))).
:- assertz(w(z_ins, (length(L, 1000000)), L ins 0..1)).
:- assertz(w(z_distinct, (length(L, 1200), L ins 1..1200), all_distinct(L))).
:- assertz(w(z_distinct_fail, (length(L, 1201), L ins 1..1200), all_distinct(L))).
:- assertz(w(z_scalar, (length(L, 60000), L ins 0..1000), (sum(L, #=, S), S #= 7))).
:- assertz(w(z_tuples, (findall([A,B,C], (between(1, 90, A), between(1, 90, B), between(1, 90, C)), Ts)), (tuples_in([[X,Y,Z]], Ts), X #> 5, Y #< Z))).
:- assertz(w(z_dom, (numlist(1, 300000, L), z_dom(L, D)), (X in D, X #\= 7, fd_dom(X, _)))).
:- assertz(w(z_label, (length(L, 30), L ins 0..1), (sum(L, #=, 100000) ; labeling([], L), fail))).
:- assertz(w(z_circuit, (length(L, 700)), circuit(L))).
:- assertz(w(z_gcc, (length(L, 900), findall(K-_, between(1, 900, K), Ps)), global_cardinality(L, Ps))).
:- assertz(w(z_big, true, (X in 0..100000000, X * X #= 3 * Y * Y + 2, labeling([], [X])))).

z_dom([X], X) :- !.
z_dom([X|L], (D \/ Y)) :- Y is X * 3, z_dom(L, D).
