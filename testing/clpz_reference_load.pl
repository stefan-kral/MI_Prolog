%  load_clpz_reference/0: the former split/3-tree domain predicates of
%  library(clpz) (testing/clpz_reference.pl, prefix sd_) into module clpz.
%  The clauses are read here, goals are expanded with clpz's goal
%  expansions (cis/2 etc.), and they are asserted into clpz.

:- use_module(library(clpz)).
:- use_module(library(lists)).

:- op(700, xfx, cis).
:- op(700, xfx, cis_geq).
:- op(700, xfx, cis_gt).
:- op(700, xfx, cis_leq).
:- op(700, xfx, cis_lt).

:- dynamic(clpz_reference_loaded/0).

load_clpz_reference :-
    (  clpz_reference_loaded -> true
    ;  assertz(clpz_reference_loaded),
       open('testing/clpz_reference.pl', read, S),
       read_term(S, T0, []),
       load_ref_terms(T0, S),
       close(S)
    ).

load_ref_terms(end_of_file, _) :- !.
load_ref_terms(T0, S) :-
    (  T0 = (:- _) -> true
    ;  expand_term(T0, T1),
       ( T1 = (H :- B0) -> ref_expand(B0, B), clpz:assertz((H :- B)) ; clpz:assertz(T1) )
    ),
    read_term(S, T, []),
    load_ref_terms(T, S).

ref_expand(V, V) :- var(V), !.
ref_expand((A,B), (EA,EB)) :- !, ref_expand(A, EA), ref_expand(B, EB).
ref_expand((A;B), (EA;EB)) :- !, ref_expand(A, EA), ref_expand(B, EB).
ref_expand((A->B), (EA->EB)) :- !, ref_expand(A, EA), ref_expand(B, EB).
ref_expand(\+ A, \+ EA) :- !, ref_expand(A, EA).
ref_expand(G, E) :-
    (  clpz:goal_expansion(G, _, clpz, G1, []), G1 \== G
    -> ref_expand(G1, E)
    ;  E = G
    ).
