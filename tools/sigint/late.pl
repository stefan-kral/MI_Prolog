% late.pl: long steps of built-ins under time_out/3 (see late.sh).  Each case
% w(Name, Setup, Goal): Setup makes the big arguments, Goal is one native step
% that takes much longer than the time limit.  Prints for each the time from
% the limit until time_out/3 has returned (ms), or how long the goal took if
% it was done before.
:- use_module(library(lists)).
:- use_module(library(between)).
:- use_module(library(timeout)).
:- use_module(library(terms)).
:- use_module(library(atoms)).
:- use_module(library(assoc)).
:- use_module(library(pairs)).
:- use_module(library(ordsets)).
:- use_module(library(samsort)).
:- use_module(library(random)).
:- use_module(library(termio)).
:- use_module(library(blackboard)).
:- use_module(library(mutable)).
:- use_module(library(ints)).
:- use_module(library(si)).
:- use_module(library(compat)).

:- dynamic(big/2).
:- dynamic(few/1).
:- dynamic(tmp/1).
:- dynamic(size/1).
:- dynamic(w/3).                       % late_clpz.pl adds some
size(1).

ints(N, L) :- size(S), N1 is N*S, numlist(1, N1, L).
vars(N, L) :- size(S), N1 is N*S, length(L, N1).
% a list of N different structures
strs(N, L) :- ints(N, L0), wrap(L0, L).
wrap([], []).
wrap([X|L], [f(X, g(X), _)|M]) :- wrap(L, M).
prs([], []).
prs([X|L], [K-X|M]) :- K is X * 7919 mod 1000003, prs(L, M).
pairs(N, L) :- ints(N, L0), prs(L0, L).
% a term nested on the left, on the right, a tree
left(0, a) :- !.
left(N, f(T, N)) :- N1 is N-1, left(N1, T).
right(N, T) :- right(N, a, T).
right(0, T, T) :- !.
right(N, T0, T) :- N1 is N-1, right(N1, f(N, T0), T).
tree(0, _) :- !.
tree(N, t(L, N, R)) :- N1 is N-1, tree(N1, L), tree(N1, R).
chars(N, L) :- ints(N, L0), chs(L0, L).
chs([], []).
chs([X|L], [C|M]) :- K is X mod 26 + 97, char_code(C, K), chs(L, M).
text(N, A) :- chars(N, L), atom_chars(A, L).
xs(0, []) :- !.
xs(N, [x|L]) :- N1 is N-1, xs(N1, L).
fill(N) :- retractall(big(_, _)), size(S), N1 is N*S, ( between(1, N1, I), assertz(big(I, x)), fail ; true ).
xt(L, T) :- T =.. [f|L].

w(numlist, true, numlist(1, 30000000, _)).
w(length_gen, true, length(_, 30000000)).
w(length, ints(9000000, L), length(L, _)).
w(length_partial, (vars(9000000, L), append(L, _, P)), (length(P, N), N < 0)).
w(is_list, ints(9000000, L), is_list(L)).
w(append3, ints(6000000, L), append(L, [x], _)).
w(append3_test, (ints(6000000, L), append(L, [x], M)), append(L, [x], M)).
w(append2, (ints(6000000, L)), append([L, [a], L], _)).
w(reverse, ints(9000000, L), reverse(L, _)).
w(rev_append, ints(9000000, L), rev_append(L, [a], _)).
w(memberchk_no, ints(9000000, L), memberchk(x, L)).
w(memberchk_str, strs(2000000, L), memberchk(f(_, g(x), _), L)).
w(member_no, ints(9000000, L), member(x, L)).
w(member_str, strs(2000000, L), member(f(_, g(x), _), L)).
w(select_no, ints(6000000, L), select(x, L, _)).
w(selectchk_no, ints(6000000, L), selectchk(x, L, _)).
w(nth0, ints(9000000, L), nth0(8999999, L, _)).
w(nth1_enum, ints(9000000, L), nth1(_, L, x)).
w(last, ints(9000000, L), last(L, _)).
w(sumlist, ints(9000000, L), sumlist(L, _)).
w(max_member, ints(9000000, L), max_member(_, L)).
w(min_member, ints(9000000, L), min_member(_, L)).
w(is_integers, ints(9000000, L), is_integers(L)).
w(ordered, ints(9000000, L), ordered(L)).
w(same_length, ints(9000000, L), same_length(L, _)).
w(list_uniq, ints(3000000, L), list_uniq(L, _)).
w(list_vars, vars(3000000, L), list_vars(L, _)).
w(transpose, (ints(1500000, L)), transpose([L, L, L], _)).
w(permutation, ints(6000000, L), permutation(L, _)).
w(random_permutation, ints(3000000, L), random_permutation(L, _)).
w(sort, pairs(1500000, L), sort(L, _)).
w(sort_vars, vars(1500000, L), sort(L, _)).
w(msort, pairs(1500000, L), msort(L, _)).
w(keysort, pairs(1500000, L), keysort(L, _)).
w(samsort, pairs(1500000, L), samsort(L, _)).
w(copy_ints, ints(9000000, L), copy_term(L, _)).
w(copy_strs, strs(2000000, L), copy_term(L, _)).
w(copy_vars, vars(3000000, L), copy_term(L, _)).
w(copy_left, left(3000000, T), copy_term(T-_, _)).
w(copy_right, right(3000000, T), copy_term(T-_, _)).
w(copy_nat, strs(2000000, L), copy_term_nat(L, _)).
w(copy3, strs(2000000, L), copy_term(L, _, _)).
w(findall_big, strs(2000000, L), findall(L, true, _)).
w(assertz_big, strs(1000000, L), assertz(tmp(L))).
w(term_variables, strs(2000000, L), term_variables(L, _)).
w(term_variables_vars, vars(3000000, L), term_variables(L, _)).
w(ground, ints(9000000, L), ground(f(L, L, L))).
w(ground_strs, (ints(3000000, L0), prs(L0, L)), ground(L)).
w(acyclic, (ints(3000000, L0), prs(L0, L)), acyclic_term(L)).
w(cyclic, (ints(3000000, L0), prs(L0, L)), cyclic_term(L)).
w(unify, (ints(9000000, L), ints(9000000, M)), L = M).
w(unify_strs, (strs(2000000, L), strs(2000000, M)), L = M).
w(unify_vars, (vars(6000000, L), ints(6000000, M)), L = M).
w(unify_left, (left(3000000, L), left(3000000, M)), L = M).
w(unify_oc, (strs(3000000, L)), unify_with_occurs_check(_, L)).
w(occurs, (strs(3000000, L)), (X = Y, unify_with_occurs_check(X, f(L, Y)))).
w(eq, (ints(9000000, L), ints(9000000, M)), L == M).
w(eq_strs, (strs(2000000, L)), (copy_term(L, M), L == M)).
w(compare, (ints(9000000, L), ints(9000000, M)), compare(_, L, M)).
w(compare_left, (left(3000000, L), left(3000000, M)), compare(_, L, M)).
w(not_unif, (ints(9000000, L), ints(9000000, M)), L \= M).
w(subsumes, (strs(1500000, L)), subsumes_term(L, L)).
w(variant, (strs(1500000, L), copy_term(L, M)), '$variant'(L, M)).
w(dif, (strs(1500000, L), strs(1500000, M)), dif(L, M)).
w(univ, ints(6000000, L), _ =.. [f|L]).
w(numbervars, vars(6000000, L), numbervars(L, 0, _)).
w(term_size, strs(2000000, L), term_size(L, _)).
w(term_hash, (ints(3000000, L0), prs(L0, L)), term_hash(L, _)).
w(term_depth, right(3000000, L), term_depth(L, _)).
w(term_dagsize, strs(1000000, L), term_dagsize(L, _)).
w(term_functors, strs(1000000, L), term_functors(L, _)).
w(free_of_var, strs(3000000, L), free_of_var(_, L)).
w(length_bound, ints(9000000, L), length_bound(L, 100000000)).
w(atom_chars, text(6000000, A), atom_chars(A, _)).
w(atom_codes, text(6000000, A), atom_codes(A, _)).
w(chars_atom, chars(6000000, L), atom_chars(_, L)).
w(atom_length, text(6000000, A), (between(1, 40, _), atom_length(A, 0))).
w(atom_concat, text(6000000, A), (atom_concat(X, x, A), X == a)).
w(atom_concat_enum, text(100000, A), (atom_concat(X, _, A), X == b)).
w(sub_atom, text(3000000, A), sub_atom(A, _, _, _, xyzxyz)).
w(sub_atom_enum, text(3000000, A), (sub_atom(A, _, 1, _, X), X == 'X')).
w(sub_atom_ap, (xs(300000, L), atom_chars(A, L), xs(100000, L1), append(L1, [y], L2), atom_chars(B, L2)), sub_atom(A, _, _, _, B)).
w(number_codes, (ints(300000, L0), findall(0'7, member(_, L0), L)), number_codes(_, L)).
w(number_big, (X is 7 ^ 2800000), number_codes(X, _)).
w(codes_big, (X is 7 ^ 2800000, number_codes(X, L)), number_codes(_, L)).
w(power, true, (between(1, 100, _), _ is 7 ^ 2800000, fail)).
w(factorial, true, n0_factorial(400000, _)).
w(term_to_atom, (ints(3000000, L0), prs(L0, L)), term_to_atom(L, _)).
w(atom_to_term, (ints(500000, L0), prs(L0, L), term_to_atom(L, A)), term_to_atom(_, A)).
w(read_chars, (ints(500000, L0), prs(L0, L), term_to_atom(L, A0), atom_chars(A0, A)), read_from_chars(A, _)).
w(write_atom, strs(1000000, L), write_to_atom(L, _)).
w(write_canonical_atom, strs(1000000, L), write_canonical_to_atom(L, _)).
w(write_term_file, (strs(1000000, L), open('/dev/null', write, S)), write(S, L)).
w(format_atom, (chars(3000000, L), open('/dev/null', write, S)), format(S, "~s", [L])).
w(list_to_assoc, pairs(500000, L), list_to_assoc(L, _)).
w(ord_list_to_assoc, (ints(1500000, L0), wp(L0, L)), ord_list_to_assoc(L, _)).
w(assoc_to_list, (ints(1500000, L0), wp(L0, L), ord_list_to_assoc(L, A)), assoc_to_list(A, _)).
w(assoc_to_keys, (ints(1500000, L0), wp(L0, L), ord_list_to_assoc(L, A)), assoc_to_keys(A, _)).
w(is_assoc, (ints(1500000, L0), wp(L0, L), ord_list_to_assoc(L, A)), is_assoc(A)).
w(gen_assoc, (ints(1500000, L0), wp(L0, L), ord_list_to_assoc(L, A)), gen_assoc(_, A, x)).
w(pairs_kv, pairs(3000000, L), pairs_to_keys_and_values(L, _, _)).
w(pairs_v, pairs(3000000, L), pairs_to_values(L, _)).
w(group_pairs, ints(1000000, L), group_values_to_pairs(=, L, _)).
w(ord_union3, (ints(6000000, L)), ord_union(L, L, _)).
w(ord_union2, (ints(100000, L), findall(L, between(1, 30, _), Ls)), ord_union(Ls, _)).
w(ord_subtract, (ints(6000000, L)), ord_subtract(L, L, _)).
w(ord_intersection3, (ints(6000000, L)), ord_intersection(L, L, _)).
w(ord_symdiff, (ints(6000000, L)), ord_symdiff(L, L, _)).
w(ord_subset, (ints(6000000, L)), ord_subset(L, L)).
w(ord_disjoint, (ints(6000000, L)), ord_disjoint([0|L], [x|L])).
w(ord_memberchk, (ints(9000000, L)), ord_memberchk(x, L)).
w(ord_del, (ints(6000000, L)), ord_del_element(L, x, _)).
w(ord_add, (ints(6000000, L)), ord_add_element(L, x, _)).
w(is_ordset, (ints(9000000, L)), is_ordset(L)).
w(list_to_ord_set, pairs(1500000, L), list_to_ord_set(L, _)).
w(ground_si, (ints(3000000, L0), prs(L0, L)), ground_si(L)).
w(bb_put, strs(2000000, L), bb_put(k, L)).
w(bb_get, (strs(2000000, L), bb_put(k, L)), bb_get(k, _)).
w(retractall, fill(1000000), retractall(big(_, _))).
w(retractall_no, fill(1000000), (between(1, 30, _), retractall(big(_, y)), fail)).
w(retract_no, fill(1000000), (between(1, 30, _), retract(big(_, y)))).
w(db_scan, fill(1000000), (between(1, 30, _), big(_, y))).
w(clause_scan, fill(1000000), (between(1, 30, _), clause(big(_, y), true))).
w(findall_db, fill(1000000), findall(X-Y, big(X, Y), _)).
w(bagof_db, fill(300000), bagof(X, big(X, _), _)).
w(setof_db, fill(300000), setof(Y-X, big(X, Y), _)).
w(maplist2, ints(6000000, L), maplist(integer, L)).
w(maplist3, ints(6000000, L), maplist(=, L, _)).
w(foldl, ints(6000000, L), foldl(z3, L, 0, _)).
w(include, ints(6000000, L), include(integer, L, _)).
w(exclude, ints(6000000, L), exclude(integer, L, _)).
w(freeze_many, (vars(1000000, L), frz(L)), copy_term(L, _, _)).
w(attr_vars, (vars(1000000, L), frz(L)), term_variables(L, _)).
w(sleep, use_module(library(system)), sleep(1)).
wp([], []).
wp([X|L], [X-X|M]) :- wp(L, M).
z3(_, X, X).
frz([]).
frz([X|L]) :- freeze(X, true), frz(L).

now_(T) :- statistics(runtime, [T|_]).
one(Name) :-
    w(Name, Setup, Goal),
    ( catch(Setup, E0, (write(setup(E0)), nl, fail)) -> true ; write(setup_failed(Name)), nl, fail ),
    now_(T0), catch(time_out(Goal, 10, R), E, true), now_(T1), T is T1 - T0,
    ( nonvar(E) -> functor(E, F, _), R = F ; true ),
    write(Name), write(' '), write(R), write(' '), write(T), nl, !.
one(Name) :- write(Name), write(' fertig 0'), nl.
names :- w(N, _, _), write(N), nl, fail.
names.
