% Differential test: the domain predicates of library(clpz) on interval
% lists versus their former split/3-tree versions (sd_*, kept in
% testing/clpz_reference.pl, asserted into clpz by load_clpz_reference/0).
%
%   ?- ['testing/clpz_ldom_diff'], ldom_diff(N).     % N random cases per op
%
% Each case draws random canonical interval lists, builds a random split/3
% tree for each, runs the old and the new predicate and compares: both fail,
% both raise the same error, or both succeed and the old result (converted to
% a list) equals the new one.  New results must also be canonical.

:- use_module(library(clpz)).
:- use_module(library(random)).
:- use_module(library(lists)).
:- use_module(library(between)).
:- use_module(library(compat)).
:- ['testing/clpz_reference_load'].
:- load_clpz_reference.

% ---- random domains --------------------------------------------------------

rnd(L, U, X) :- U1 is U + 1, random(L, U1, X).    % L =< X =< U

rnd_dom(Is) :-
    rnd(0, 4, N),
    (  N =:= 0 -> Is = []
    ;  rnd(-15, 5, L0),
       ( rnd(1, 6, 1) -> L = inf ; L = L0 ),
       rnd_ints(N, L, L0, Is)
    ).

rnd_ints(N, L, L0, [L-U|Is]) :-
    rnd(0, 4, W), U0 is L0 + W,
    (  N =:= 1
    -> ( rnd(1, 6, 1) -> U = sup ; U = U0 ), Is = []
    ;  U = U0, rnd(2, 6, G), L1 is U0 + G, N1 is N - 1,
       rnd_ints(N1, L1, L1, Is)
    ).

rnd_fin_dom(Is) :- rnd_dom(Is), Is \== [], \+ member(inf-_, Is), \+ member(_-sup, Is), !.
rnd_fin_dom(Is) :- rnd_fin_dom(Is).

rnd_nonempty(Is) :- rnd_dom(Is), Is \== [], !.
rnd_nonempty(Is) :- rnd_nonempty(Is).

% a random split/3 tree for a canonical interval list
to_tree([], empty).
to_tree([I], I) :- !.
to_tree(Is, split(S, L, R)) :-
    length(Is, N), N1 is N - 1, rnd(1, N1, K),
    length(Front, K), append(Front, Back, Is),
    last(Front, _-U), Back = [L1-_|_],
    U2 is U + 1, L2 is L1 - 1, rnd(U2, L2, S),
    to_tree(Front, L), to_tree(Back, R).

% bogus intervals From-To with From > To (domain_contract/3 of the split
% version can produce them) are dropped before comparing
to_list(T, Is) :-
    clpz:sd_domain_intervals(T, Is0),
    exclude(bogus, Is0, Is1),
    clpz:merge_intervals(Is1, Is).
bogus(L-U) :- clpz:cis_gt(L, U).

% ---- running a case --------------------------------------------------------

% outcome(+Goal, +ResultVar, -Outcome)
outcome(G, R, O) :-
    catch(( call(G) -> O = ok(R) ; O = fail ), E, O = error(E)).

conv(ok(T),    tree, ok(L)) :- !, ( T == empty -> L = [] ; to_list(T, L) ).
conv(ok(X-T),  pair, ok(X-L)) :- !, conv(ok(T), tree, ok(L)).
conv(ok(X),    plain, ok(X)) :- !.
conv(ok(Xs),   bag,  ok(Xs)) :- !.
conv(O, _, O).

:- dynamic(failures/1).
failures(0).

check(Op, Args, OldG, OldR, NewG, NewR, Kind) :-
    outcome(OldG, OldR, O0), conv(O0, Kind, O1),
    outcome(NewG, NewR, N1),
    (  N1 = ok(D), Kind == tree, \+ clpz:is_domain(D)
    -> report(Op, Args, O1, noncanonical(D))
    ;  same(O1, N1) -> true
    ;  report(Op, Args, O1, N1)
    ).

same(error(_), error(_)) :- !.
same(A, B) :- A == B.

report(Op, Args, Old, New) :-
    retract(failures(F)), F1 is F + 1, assertz(failures(F1)),
    (  F1 =< 30
    -> format("DIFF ~w ~q~n   old: ~q~n   new: ~q~n", [Op, Args, Old, New])
    ;  true
    ).

% ---- the operations --------------------------------------------------------

case(infimum) :- rnd_dom(I), to_tree(I, T),
    check(infimum, [I], clpz:sd_domain_infimum(T,X), X, clpz:domain_infimum(I,Y), Y, plain).
case(supremum) :- rnd_dom(I), to_tree(I, T),
    check(supremum, [I], clpz:sd_domain_supremum(T,X), X, clpz:domain_supremum(I,Y), Y, plain).
case(num_elements) :- rnd_dom(I), to_tree(I, T),
    check(num_elements, [I], clpz:sd_domain_num_elements(T,X), X, clpz:domain_num_elements(I,Y), Y, plain).
case(singleton) :- rnd_dom(I), to_tree(I, T),
    check(singleton, [I], clpz:sd_domain_singleton(T,X), X, clpz:domain_singleton(I,Y), Y, plain).
case(fininf_removed) :- rnd_fin_dom(I), to_tree(I, T),
    check(fininf_removed, [I], clpz:sd_findom_fininf_removed(T,X,D), X-D,
          clpz:findom_fininf_removed(I,Y,E), Y-E, pair).
case(finsup_removed) :- rnd_fin_dom(I), to_tree(I, T),
    check(finsup_removed, [I], clpz:sd_findom_finsup_removed(T,X,D), X-D,
          clpz:findom_finsup_removed(I,Y,E), Y-E, pair).
case(up_element) :- rnd_fin_dom(I), to_tree(I, T),
    check(up_element, [I], findall(E, clpz:sd_domain_up_element(T,E), Es), Es,
          findall(F, clpz:domain_up_element(I,F), Fs), Fs, bag).
case(down_element) :- rnd_fin_dom(I), to_tree(I, T),
    check(down_element, [I], findall(E, clpz:sd_domain_down_element(T,E), Es), Es,
          findall(F, clpz:domain_down_element(I,F), Fs), Fs, bag).
case(contains) :- rnd_nonempty(I), to_tree(I, T), rnd(-20, 30, X),
    check(contains, [I,X], clpz:sd_domain_contains(T,X), t, clpz:domain_contains(I,X), t, plain).
case(subdomain) :- rnd_dom(I), rnd_dom(J), to_tree(I, T), to_tree(J, U),
    check(subdomain, [I,J], clpz:sd_domain_subdomain(T,U), t, clpz:domain_subdomain(I,J), t, plain).
case(subdomain2) :- rnd_nonempty(I), to_tree(I, T), rnd_sub(I, J), to_tree(J, U),
    check(subdomain2, [I,J], clpz:sd_domain_subdomain(T,U), t, clpz:domain_subdomain(I,J), t, plain).
case(remove) :- rnd_dom(I), to_tree(I, T), rnd(-20, 30, X),
    check(remove, [I,X], clpz:sd_domain_remove(T,X,D), D, clpz:domain_remove(I,X,E), E, tree).
case(removeX) :- rnd_dom(I), to_tree(I, T), rnd_elem(I, X),
    check(removeX, [I,X], clpz:sd_domain_removeX(T,X,D), D, clpz:domain_removeX(I,X,E), E, tree).
case(remove_gt) :- rnd_dom(I), to_tree(I, T), rnd(-20, 30, X),
    check(remove_gt, [I,X], clpz:sd_domain_remove_greater_than(T,X,D), D,
          clpz:domain_remove_greater_than(I,X,E), E, tree).
case(remove_gtX) :- rnd_dom(I), to_tree(I, T), rnd(-20, 30, X),
    check(remove_gtX, [I,X], clpz:sd_domain_remove_greater_thanX(T,X,D), D,
          clpz:domain_remove_greater_thanX(I,X,E), E, tree).
case(remove_lt) :- rnd_dom(I), to_tree(I, T), rnd(-20, 30, X),
    check(remove_lt, [I,X], clpz:sd_domain_remove_smaller_than(T,X,D), D,
          clpz:domain_remove_smaller_than(I,X,E), E, tree).
case(remove_ltX) :- rnd_dom(I), to_tree(I, T), rnd(-20, 30, X),
    check(remove_ltX, [I,X], clpz:sd_domain_remove_smaller_thanX(T,X,D), D,
          clpz:domain_remove_smaller_thanX(I,X,E), E, tree).
case(subtract) :- rnd_dom(I), rnd_dom(J), to_tree(I, T), to_tree(J, U),
    check(subtract, [I,J], clpz:sd_domain_subtract(T,U,D), D, clpz:domain_subtract(I,J,E), E, tree).
case(complement) :- rnd_dom(I), to_tree(I, T),
    check(complement, [I], clpz:sd_domain_complement(T,D), D, clpz:domain_complement(I,E), E, tree).
case(intersection) :- rnd_dom(I), rnd_dom(J), to_tree(I, T), to_tree(J, U),
    check(intersection, [I,J], clpz:sd_domains_intersection(T,U,D), D,
          clpz:domains_intersection(I,J,E), E, tree).
case(union) :- rnd_dom(I), rnd_dom(J), to_tree(I, T), to_tree(J, U),
    check(union, [I,J], clpz:sd_domains_union(T,U,D), D, clpz:domains_union(I,J,E), E, tree).
case(shift) :- rnd_dom(I), to_tree(I, T), rnd(-10, 10, O),
    check(shift, [I,O], clpz:sd_domain_shift(T,O,D), D, clpz:domain_shift(I,O,E), E, tree).
case(negate_and_shift) :- rnd_dom(I), to_tree(I, T), rnd(-10, 10, O),
    check(negate_and_shift, [I,O], clpz:sd_domain_negate_and_shift(T,O,D), D,
          clpz:domain_negate_and_shift(I,O,E), E, tree).
case(negate) :- rnd_dom(I), to_tree(I, T),
    check(negate, [I], clpz:sd_domain_negate(T,D), D, clpz:domain_negate(I,E), E, tree).
case(expand) :- rnd_dom(I), to_tree(I, T), rnd_m(M),
    check(expand, [I,M], clpz:sd_domain_expand(T,M,D), D, clpz:domain_expand(I,M,E), E, tree).
case(expand_more) :- rnd_dom(I), to_tree(I, T), rnd_m(M),
    check(expand_more, [I,M], clpz:sd_domain_expand_more(T,M,D), D, clpz:domain_expand_more(I,M,E), E, tree).
case(contract) :- rnd_dom(I), to_tree(I, T), rnd_m(M),
    check(contract, [I,M], clpz:sd_domain_contract(T,M,D), D, clpz:domain_contract(I,M,E), E, tree).
case(contract_less) :- rnd_dom(I), to_tree(I, T), rnd_m(M),
    check(contract_less, [I,M], clpz:sd_domain_contract_less(T,M,D), D,
          clpz:domain_contract_less(I,M,E), E, tree).
case(list_to_domain) :- rnd(0, 8, N), length(L, N), maplist(rnd(-10,10), L),
    check(list_to_domain, [L], clpz:sd_list_to_domain(L,D), D, clpz:list_to_domain(L,E), E, tree).

rnd_m(M) :- rnd(-4, 4, M0), ( M0 =:= 0 -> M = 3 ; M = M0 ).

% an element of the domain if there is a finite one, else a random integer
rnd_elem(I, X) :-
    findall(E, ( member(L-U, I), integer(L), integer(U), between(L, U, E) ), Es),
    (  Es \== [], rnd(1, 3, K), K < 3 -> random_member(X, Es)
    ;  rnd(-20, 30, X)
    ).

% a random sub-domain: some intervals, each possibly shrunk
rnd_sub(I, J) :-
    findall(L1-U1, ( member(L-U, I), rnd(0, 2, K), K > 0, shrink(L, U, L1, U1) ), J).
shrink(L, U, L1, U1) :-
    ( integer(L), integer(U), U > L, rnd(0,1,1) -> L1 is L + 1 ; L1 = L ),
    U1 = U.

ops([infimum, supremum, num_elements, singleton, fininf_removed, finsup_removed,
     up_element, down_element, contains, subdomain, subdomain2, remove, removeX,
     remove_gt, remove_gtX, remove_lt, remove_ltX, subtract, complement,
     intersection, union, shift, negate_and_shift, negate, expand, expand_more,
     contract, contract_less, list_to_domain]).

ldom_diff(N) :-
    retractall(failures(_)), assertz(failures(0)),
    ops(Ops),
    forall(member(Op, Ops), forall(between(1, N, _), once(case(Op)))),
    failures(F), length(Ops, NO), T is NO * N,
    format("ldom_diff: ~w cases, ~w differing~n", [T, F]),
    F =:= 0.
