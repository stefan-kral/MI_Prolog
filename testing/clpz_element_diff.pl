% Differential test: element/3, native (element_prune/4 in library(xclpz))
% versus the former decomposition (flag clpz:element_decomposition/0).
% Random instances: N, a list of integers and variables with small random
% domains, V with a random domain, sometimes a side constraint; compared:
% the set of all solutions (both must agree), and the domains after
% posting (the native ones must be subsets of the decomposition's).
%
%   ?- ['testing/clpz_element_diff'], element_diff(N).

:- use_module(library(clpz)).
:- use_module(library(random)).
:- use_module(library(lists)).
:- use_module(library(between)).
:- use_module(library(compat)).

rnd(L, U, X) :- U1 is U + 1, random(L, U1, X).

rnd_dom(D) :- rnd(-1, 6, A), rnd(0, 3, W), B is A + W,
              (  rnd(0, 3, 0) -> rnd(A, B, H), H3 is H+3, H4 is H+4, D = (A..B) \/ (H3..H4) ; D = A..B ).

rnd_item_desc(It) :- ( rnd(0, 2, 0) -> rnd_dom(D), It = v(D) ; rnd(-1, 7, K), It = c(K) ).

post_item(v(D), I) :- I in D.
post_item(c(K), K).

% an instance as a ground description, posted afresh for each mode
instance(i(L, Items, VD, Side)) :-
    rnd(1, 5, L),
    length(Items, L),
    maplist(rnd_item_desc, Items),
    rnd_dom(VD),
    rnd(0, 3, S), ( S =:= 0 -> Side = none ; rnd(1, 5, C), Side = ne(C) ).

post(i(_, Items, VD, Side), N, Is, V, Vs) :-
    maplist(post_item, Items, Is),
    V in VD,
    element(N, Is, V),
    ( Side = ne(C) -> V #\= C ; true ),
    term_variables([N, V | Is], Vs).

% the domains of N, V and the items (an integer: N..N)
all_doms(N, Is, V, Ds) :- maplist(fd_dom, [N, V | Is], Ds).

run(Mode, Inst, Sols, Doms) :-
    retractall(clpz:element_decomposition),
    ( Mode == decomposition -> assertz(clpz:element_decomposition) ; true ),
    (  post(Inst, N, Is, V, Vs)
    -> all_doms(N, Is, V, Doms),
       findall(N-Is-V, label(Vs), Sols0), sort(Sols0, Sols)
    ;  Doms = failed, Sols = []
    ),
    retractall(clpz:element_decomposition).

subset_doms(failed, _) :- !.
subset_doms(_, failed) :- !, fail.
subset_doms(Ds1, Ds2) :- maplist(dsub, Ds1, Ds2).
dsub(D1, D2) :- \+ \+ ( X in D1, fd_dom(X, A), X in D2, fd_dom(X, B), A == B ).

:- dynamic(cnt/2).
bump(K) :- ( retract(cnt(K, N)) -> N1 is N + 1 ; N1 = 1 ), assertz(cnt(K, N1)).

one :-
    instance(Inst),
    run(native, Inst, S1, D1),
    run(decomposition, Inst, S2, D2),
    ( S1 == [] -> bump(nosol) ; bump(sols) ),
    (  S1 == S2 -> true
    ;  bump(diff), format("DIFF solutions ~w~n  native ~w~n  decomp ~w~n", [Inst, S1, S2])
    ),
    (  subset_doms(D1, D2) -> ( D1 == D2 -> true ; bump(stronger) )
    ;  bump(diff), format("DIFF domains ~w~n  native ~w~n  decomp ~w~n", [Inst, D1, D2])
    ).

element_diff(N) :-
    retractall(cnt(_,_)),
    forall(between(1, N, _), one),
    findall(K-C, cnt(K, C), KCs),
    format("element_diff: ~w cases ~w~n", [N, KCs]),
    \+ cnt(diff, _).
