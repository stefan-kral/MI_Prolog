% term_expansion/2 while loading (2026-12-20): asked for each term read,
% in the module loaded into, then in user
:- use_module(library(between)).
:- use_module(library(lists)).
term_expansion(rte_gen(N), Cs) :- findall(rte_num(I), between(1, N, I), Cs).
term_expansion(rte_drop, []).
term_expansion(rte_rule(H), (H --> [x])).
term_expansion(rte_dir, (:- assertz(rte_seen))).
term_expansion(rte_keep(X), rte_keep(X)) :- X > 100, !.
:- dynamic(rte_seen/0).
rte_gen(3).
rte_drop.
rte_rule(rte_r).
rte_dir.
rte_keep(5).
rte_keep(500).
:- findall(I, rte_num(I), L), L == [1,2,3].
:- \+ catch(rte_drop, _, fail).
:- phrase(rte_r, [x]).
:- rte_seen.
:- findall(K, rte_keep(K), Ks), Ks == [5,500].
% library(clpz) makes its generated predicates by term_expansion/2: static,
% as if read (so mi_jit:compile_all compiles them)
:- use_module(library(clpz)).
:- predicate_property(clpz:parse_clpz(_,_), static), X #= 1 + 2, X == 3.
