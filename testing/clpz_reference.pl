/*  The former domain representation of library(clpz): split/3 trees.

    Reference only, for the differential test testing/clpz_ldom_diff.pl.
    library(clpz) now represents a domain as an ascending list of
    intervals; the predicates below (prefix sd_) are its former versions.
    This file is not consulted: testing/clpz_reference_load.pl reads it
    and asserts the clauses into module clpz (so they see clpz's helpers
    and its goal expansions for cis/2 and friends).
*/


/* - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - -
   A domain is a finite set of disjoint intervals. Formerly, domains
   were represented as trees. Each node is one of:

   empty: empty domain.

   split(N, Left, Right)
      - split on integer N, with Left and Right domains whose elements are
        all less than and greater than N, respectively. The domain is the
        union of Left and Right, i.e., N is a hole.

   From-To
      - interval (From-1, To+1); From and To are bounds

   Desiderata: rebalance domains; singleton intervals.
- - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - */

sd_is_domain(empty).
sd_is_domain(From-To) :-
        is_bound(From), is_bound(To),
        From cis_leq To.
sd_is_domain(split(S, Left, Right)) :-
        integer_si(S),
        sd_is_domain(Left), sd_is_domain(Right),
        sd_all_less_than(Left, S),
        sd_all_greater_than(Right, S).

sd_all_less_than(empty, _).  % this is curious [SK]
sd_all_less_than(From-To, S) :-
        From cis_lt S, To cis_lt S.
sd_all_less_than(split(S0,Left,Right), S) :-
        S0 < S,
        sd_all_less_than(Left, S),
        sd_all_less_than(Right, S).

sd_all_greater_than(empty, _).  % see above [SK]
sd_all_greater_than(From-To, S) :-
        From cis_gt S, To cis_gt S.
sd_all_greater_than(split(S0,Left,Right), S) :-
        S0 > S,
        sd_all_greater_than(Left,  S),
        sd_all_greater_than(Right, S).

sd_default_domain(inf-sup).
%domain_infimum(split(_,L,_), X) :- domain_infimum(L, X).
%domain_supremum(split(_,_,R), X) :- domain_supremum(R, X).
% NB: the version that just failed for a singleton L-L (and took the
% else-branch "Dom = R" in the split/3 clause) relied on the binding X = L
% surviving the failed if-then-else condition -- an engine bug, now fixed.

sd_findom_fininf_removed(L-U, L, Dom) :-
    (  L < U -> z_succ(L,L1), Dom = L1-U
    ;           Dom = empty
    ).
sd_findom_fininf_removed(split(S,L0,R), X, Dom) :-
    sd_findom_fininf_removed(L0,X,L),
    (  L == empty
    -> Dom = R
    ;  Dom = split(S,L,R)
    ).

/*
sd_findom_fininf_removed(L-U, L, Dom) :-
    (  L < U -> z_succ(L,L1), Dom = L1-U
    ;           Dom = empty
    ).
%    (  L == U -> Dom = empty
%    ;            z_succ(L,L1),
%Dom = L1-U
%    ).

sd_findom_fininf_removed(split(S,L0,R), X, Dom) :-
    sd_findom_fininf_removed(L0,X,L),
    (  L == empty
    -> Dom = R
    ;  Dom = split(S,L,R)
    ).
*/
sd_findom_finsup_removed(L-U, U, Dom) :-
    (  L == U -> Dom = empty
    ;            z_pred(U,U0), /* U0 is U-1, */ Dom = L-U0
    ).
sd_findom_finsup_removed(split(S,L,R0), X, Dom) :-
    sd_findom_finsup_removed(R0,X,R),
    (  R == empty
    -> Dom = L
    ;  Dom = split(S,L,R)
    ).

/*
domain_num_elements(empty, 0).
domain_num_elements(From-To, Num) :- Num cis To - From + 1.
domain_num_elements(split(_, Left, Right), Num) :-
        domain_num_elements(Left, NL),
        domain_num_elements(Right, NR),
        Num cis NL + NR.
*/

/*

domain_num_elements(empty,        0).
domain_num_elements(From-To,      N) :- N cis To - From + 1.
domain_num_elements(split(_,L,R), N) :- domain_num_elements(L, N0), domain_num_elements_(R, N0, N).

domain_num_elements_(empty,   N,  N).
domain_num_elements_(From-To, N0, N) :- N cis N0 + To - From + 1.
domain_num_elements_(split(_,L,R), N0, N) :-
    domain_num_elements_(L, N0, N1),
    domain_num_elements_(R, N1, N).
*/
sd_domain_up_element(From-To,        E) :- between(From, To, E).
%sd_domain_up_element(From-To,        E) :- between1uX(From, To, E).
sd_domain_up_element(split(_,D1,D2), E) :- (  sd_domain_up_element(D1, E)
                                        ;  sd_domain_up_element(D2, E)
                                        ).
%sd_domain_up_element(split(_,D1,_), E) :- sd_domain_up_element(D1, E).
%sd_domain_up_element(split(_,_,D2), E) :- sd_domain_up_element(D2, E).

sd_domain_down_element(From-To,       E) :- between1dX(From, To, E).
sd_domain_down_element(split(_,_,D2), E) :- sd_domain_down_element(D2, E).
sd_domain_down_element(split(_,D1,_), E) :- sd_domain_down_element(D1, E).

sd_domain_contains(From-To, I) :- cis_leq3(From,I,To).  % WAS: cis_leq n(I), n(I) cis_leq To.
sd_domain_contains(split(S, Left, Right), I) :-
    I \== S,
    (   I < S -> sd_domain_contains(Left,  I)
    ;   /* I > S -> */ sd_domain_contains(Right, I)
    ).

sd_domain_subdomain(Dom, Sub) :- sd_domain_subdomain(Dom, Dom, Sub).
sd_domain_subdomain(_-_, Dom, Sub) :-
        sd_domain_subdomain_fromto(Sub, Dom).
sd_domain_subdomain(split(_, _, _), Dom, Sub) :-
        sd_domain_subdomain_split(Sub, Dom, Sub).

sd_domain_subdomain_split(empty, _, _).
sd_domain_subdomain_split(From-To, split(S,Left0,Right0), Sub) :-
        (  To   cis_lt S -> sd_domain_subdomain(Left0,  Left0,  Sub)
        ;  From cis_gt S -> sd_domain_subdomain(Right0, Right0, Sub)
        ).
sd_domain_subdomain_split(split(_,Left,Right), Dom, _) :-
        sd_domain_subdomain(Dom, Dom, Left),
        sd_domain_subdomain(Dom, Dom, Right).

sd_domain_subdomain_fromto(empty, _).
sd_domain_subdomain_fromto(From-To, From0-To0) :-
        From0 cis_leq From, To0 cis_geq To.
sd_domain_subdomain_fromto(split(_,Left,Right), Dom) :-
        sd_domain_subdomain_fromto(Left, Dom),
        sd_domain_subdomain_fromto(Right, Dom).

sd_domain_remove(Dom0, X, Dom) :-
    (  sd_domain_removeX(Dom0, X, Dom1)
    -> Dom = Dom1
    ;  Dom = Dom0
    ).

sd_domain_removeX(L0-U0, X, D) :- %5domain_remove_(L0,U0, X, D).
    (  integer(L0)
    -> (  integer(U0)
       -> (  X == L0 -> (  X = U0
                        -> D = empty
                        ;  z_succ(X,L1), D = L1-U0
                        )
          ;  X == U0 -> z_pred(X,U1), D = L0-U1
          ;  X > L0, X < U0,
             z_pred(X,U1), z_succ(X,L1), D = split(X, L0-U1, L1-U0)
          )
       ;  U0 == sup,
          z_succ(X,L1),
          (  X == L0 -> D = L1-sup
          ;  X >  L0,   z_pred(X,U1), D = split(X, L0-U1, L1-sup)
          )
       )
    ;  L0 == inf,
       (  U0 == X -> z_pred(U0,U1), D = inf-U1
       ;  ( U0 == sup ; U0 > X ) ->     % inf..sup: no `>` on sup
          z_succ(X,L1), z_pred(X,U1), D = split(X, inf-U1, L1-U0)
       )
    ).
sd_domain_removeX(split(S, Left0, Right0), X, D) :-
    X \== S,                            % 
    (  X < S
    -> sd_domain_removeX(Left0, X, Left1),
       (  Left1 == empty
       -> D = Right0
       ;  D = split(S, Left1, Right0)
       )
    ;  % X > S,         (implied if `X \== S, \+ X > S`)
       sd_domain_removeX(Right0, X, Right1),
       (  Right1 == empty
       -> D = Left0
       ;  D = split(S, Left0, Right1)
       )
    ).
%?- sd_domain_remove(n(0)-n(5), 3, D).

sd_domain_remove_greater_than(Dom0, X, Dom) :-
    (  sd_domain_remove_greater_thanX(Dom0, X, Dom1)
    -> Dom1 = Dom
    ;  Dom0 = Dom
    ).

sd_domain_remove_greater_thanX(From0-To0, G, D) :-
    (  From0 cis_gt G
    -> D = empty
    ;  To cis min(To0,G),
       To \== To0, % demand change
       D = From0-To
    ).
sd_domain_remove_greater_thanX(split(S,Left0,Right0), G, D) :-
    (  S =< G
    -> sd_domain_remove_greater_thanX(Right0, G, Right1), % demand change
       (  Right1 == empty
       -> D = Left0
       ;  D = split(S,Left0,Right1)
       )
    ;  sd_domain_remove_greater_than(Left0, G, D)
%$    ;  sd_domain_remove_greater_thanX(Left0, G, Left1)
%    -> D = Left1
%    ;  D = Left0
    ).

sd_domain_remove_smaller_than(Dom0, X, Dom) :-
    (  sd_domain_remove_smaller_thanX(Dom0, X, Dom1)
    -> Dom1 = Dom
    ;  Dom0 = Dom
    ).

sd_domain_remove_smaller_thanX(From0-To0, V, D) :-
    (  To0 cis_lt V
    -> D = empty
    ;  From cis max(From0,V),
       From \== From0, % demand change
       D = From-To0
    ).
sd_domain_remove_smaller_thanX(split(S,Left0,Right0), V, D) :-
    (  S >= V
    -> sd_domain_remove_smaller_thanX(Left0, V, Left),  % demand change
       (  Left == empty
       -> D = Right0
       ;  D = split(S,Left,Right0)
       )
    ;  sd_domain_remove_smaller_than(Right0, V, D)
%    ;  sd_domain_remove_smaller_thanX(Right0, V, Right)
%    -> D = Right
%    ;  D = Right0
    ).

sd_domain_subtract(Dom0, Sub, Dom) :- sd_domain_subtract(Dom0, Dom0, Sub, Dom).
sd_domain_subtract(empty, _, _, empty).
sd_domain_subtract(From0-To0, Dom, Sub, D) :-
        (   Sub == empty -> D = Dom
        ;   Sub = From-To ->
            (   From == To -> From = X, sd_domain_remove(Dom, X, D)
            ;   From cis_gt To0 -> D = Dom
            ;   To cis_lt From0 -> D = Dom
            ;   From cis_leq From0 ->
                (   To cis_geq To0 -> D = empty
                ;   From1 cis To + 1,
                    D = From1-To0
                )
            ;   To1 cis From - 1,
                (   To cis_lt To0 ->
                    From = S,
                    From2 cis To + 1,
                    D = split(S,From0-To1,From2-To0)
                ;   D = From0-To1
                )
            )
        ;   Sub = split(S, Left, Right) ->
            (   S cis_gt To0   -> sd_domain_subtract(Dom, Dom, Left,  D)
            ;   S cis_lt From0 -> sd_domain_subtract(Dom, Dom, Right, D)
            ;   sd_domain_subtract(Dom, Dom, Left, D1),
                sd_domain_subtract(D1, D1, Right, D)
            )
        ).
sd_domain_subtract(split(S, Left0, Right0), _, Sub, D) :-
        sd_domain_subtract(Left0, Left0, Sub, Left),
        sd_domain_subtract(Right0, Right0, Sub, Right),
        (   Left  == empty -> D = Right
        ;   Right == empty -> D = Left
        ;   D = split(S, Left, Right)
        ).

sd_domain_complement(D, C) :-
        sd_default_domain(Default),
        sd_domain_subtract(Default, D, C).

sd_domain_intervals(D, Is) :- phrase(sd_domain_intervals(D), Is).
sd_domain_intervals(split(_,L,R)) --> sd_domain_intervals(L), sd_domain_intervals(R).
sd_domain_intervals(empty)        --> [].
sd_domain_intervals(From-To)      --> [From-To].

sd_domains_intersection(D1, D2, Intersection) :-
    sd_domains_intersection_(D1, D2, Intersection),
    Intersection \== empty.

sd_domains_intersection_(L0-U0, D2, Dom) :-
    sd_narrow(D2, L0,U0, Dom).
sd_domains_intersection_(split(S,Left0,Right0), D2, Dom) :-
    sd_domains_intersection_(Left0, D2, Left),
    (  Left == empty
    -> sd_domains_intersection_(Right0, D2, Dom)
    ;  sd_domains_intersection_(Right0, D2, Right),
       Right \== empty
    -> Dom = split(S,Left,Right)
    ;  Dom = Left
    ).

sd_narrow(L0-U0, From0,To0, Dom) :-
    From cis max(From0,L0), To cis min(To0,U0),
    (  From cis_gt To
    -> Dom = empty
    ;  Dom = From-To
    ).
sd_narrow(split(S,Left0,Right0), From0,To0, Dom) :-
    (  To0   cis_lt S -> sd_narrow(Left0,  From0,To0, Dom)
    ;  From0 cis_gt S -> sd_narrow(Right0, From0,To0, Dom)
    ;   sd_narrow(Left0,  From0,To0, Left),
        sd_narrow(Right0, From0,To0, Right),
        (   Left  == empty -> Dom = Right
        ;   Right == empty -> Dom = Left
        ;   Dom = split(S,Left,Right)
        )
    ).

sd_domains_union(D1, D2, Union) :-     % [SK] $$$
        sd_domain_intervals(D1, Is1),
        sd_domain_intervals(D2, Is2),
        append(Is1, Is2, IsU0),
        merge_intervals(IsU0, IsU1),
        sd_intervals_to_domain(IsU1, Union).

sd_domain_shift(empty, _, empty).
sd_domain_shift(From0-To0, O, From-To) :-
        From cis From0 + O, To cis To0 + O.
sd_domain_shift(split(S0, Left0, Right0), O, split(S, Left, Right)) :-
        S is S0 + O,
        sd_domain_shift(Left0, O, Left),
        sd_domain_shift(Right0, O, Right).

sd_domain_negate_and_shift(From0-To0, O, From-To) :-
        From cis O-To0, To cis O-From0.
sd_domain_negate_and_shift(split(S0,Left0,Right0), O, split(S,Left,Right)) :-
        S is O - S0,
        sd_domain_negate_and_shift(Left0,  O, Right),
        sd_domain_negate_and_shift(Right0, O, Left).

sd_domain_expand(D0, M, D) :-
        (   M < 0 ->
            sd_domain_negate(D0, D1),
            M1 is abs(M),
            sd_domain_expand_(D1, M1, D)
        ;   M =:= 1 -> D = D0
        ;   sd_domain_expand_(D0, M, D)
        ).

sd_domain_expand_(empty, _, empty).
sd_domain_expand_(From0-To0, M, From-To) :-
        From cis From0*M,
        To cis To0*M.
sd_domain_expand_(split(S0, Left0, Right0), M, split(S, Left, Right)) :-
        S is M*S0,
        sd_domain_expand_(Left0, M, Left),
        sd_domain_expand_(Right0, M, Right).

sd_domain_expand_more(D0, M, D) :-
        %format("expanding ~w by ~w\n", [D0,M]),
        (   M < 0 -> sd_domain_negate(D0, D1), M1 is abs(M)
        ;   D1 = D0, M1 = M
        ),
        sd_domain_expand_more_(D1, M1, D).
        %format("yield: ~w\n", [D]).

sd_domain_expand_more_(empty, _, empty).
sd_domain_expand_more_(From0-To0, M, From-To) :-
        (   From0 cis_leq 0 ->
            From cis (From0-1)*M + 1
        ;   From cis From0*M
        ),
        (   To0 cis_lt 0 ->
            To cis To0*M
        ;   To cis (To0+1)*M - 1
        ).
sd_domain_expand_more_(split(S0, Left0, Right0), M, split(S, Left, Right)) :-
        S is M*S0,
        sd_domain_expand_more_(Left0, M, Left),
        sd_domain_expand_more_(Right0, M, Right).

sd_domain_contract(D0, M, D) :-
        %format("contracting ~w by ~w\n", [D0,M]),
        (   M < 0 -> sd_domain_negate(D0, D1), M1 is abs(M)
        ;   D1 = D0, M1 = M
        ),
        sd_domain_contract_(D1, M1, D).

sd_domain_contract_(empty, _, empty).
sd_domain_contract_(From0-To0, M, From-To) :-
        (   From0 cis_geq 0 ->
            From cis (From0 + M - 1) // M
        ;   From cis From0 // M
        ),
        (   To0 cis_geq 0 ->
            To cis To0 // M
        ;   To cis (To0 - M + 1) // M
        ).
sd_domain_contract_(split(_,Left0,Right0), M, D) :-
        %  Scaled down domains do not necessarily retain any holes of
        %  the original domain.
        sd_domain_contract_(Left0, M, Left),
        sd_domain_contract_(Right0, M, Right),
        sd_domains_union(Left, Right, D).

sd_domain_contract_less(D0, M, D) :-
        (   M < 0 -> sd_domain_negate(D0, D1), M1 is abs(M)
        ;   D1 = D0, M1 = M
        ),
        sd_domain_contract_less_(D1, M1, D).

sd_domain_contract_less_(empty, _, empty).
sd_domain_contract_less_(From0-To0, M, From-To) :-
        From cis From0 // M, To cis To0 // M.
sd_domain_contract_less_(split(_,Left0,Right0), M, D) :-
        %  Scaled down domains do not necessarily retain any holes of
        %  the original domain.
        sd_domain_contract_less_(Left0, M, Left),
        sd_domain_contract_less_(Right0, M, Right),
        sd_domains_union(Left, Right, D).

sd_domain_negate(empty, empty).
sd_domain_negate(From0-To0, From-To) :-
        From cis -To0, To cis -From0.
sd_domain_negate(split(S0, Left0, Right0), split(S, Left, Right)) :-
        S is -S0,
        sd_domain_negate(Left0, Right),
        sd_domain_negate(Right0, Left).

sd_list_to_domain(List0, D) :-
        (   List0 == [] -> D = empty
        ;   sort(List0, List),
            list_to_disjoint_intervals(List, Is),
            sd_intervals_to_domain(Is, D)
        ).

sd_intervals_to_domain([],  empty) :- !.
sd_intervals_to_domain([M-N], M-N) :- !.
sd_intervals_to_domain(Is, D) :-
        length(Is, L),
        FL is L // 2,
        length(Front, FL),
        append(Front, Tail, Is),
        Tail = [Start-_|_],
        Hole is Start - 1,
        sd_intervals_to_domain(Front, Left),
        sd_intervals_to_domain(Tail, Right),
        D = split(Hole, Left, Right).
% split/3 versions of what library(xclpz) implements, for the differential test

sd_domain_infimum(L-_, L).
sd_domain_infimum(split(_,L,_), X) :- sd_domain_infimum(L, X).

sd_domain_supremum(_-U, U).
sd_domain_supremum(split(_,_,R), X) :- sd_domain_supremum(R, X).

sd_domain_num_elements(empty, 0).
sd_domain_num_elements(From-To, N) :- N cis To - From + 1.
sd_domain_num_elements(split(_, L, R), N) :-
        sd_domain_num_elements(L, NL), sd_domain_num_elements(R, NR), N cis NL + NR.

sd_domain_singleton(F-F, F).
