% Differential test: the native Régin filtering of all_distinct/1
% (distinct_prune/2, library(xclpz)) versus the Prolog version kept in
% library(clpz) (aux__distinct_with_local_attributes/2).
%
%   ?- ['testing/clpz_distinct_diff'], distinct_diff(N).   % N random cases
%
% Each case: a few variables with random domains in 0..R (some bound),
% no constraints between them.  Both must fail, or remove the same values.

:- use_module(library(clpz)).
:- use_module(library(random)).
:- use_module(library(lists)).
:- use_module(library(between)).
:- use_module(library(compat)).

rnd(L, U, X) :- U1 is U + 1, random(L, U1, X).

rnd_var(R, V) :-
    (  rnd(1, 8, 1) -> rnd(0, R, V)
    ;  rnd(1, 3, K), length(Is, K), maplist(rnd(0, R), Is),
       rnd(0, 2, W), Is = [I0|_], I1 is min(R, I0 + W),
       list_to_drep([I0..I1|Is], D), V in D
    ).

list_to_drep([X], X) :- !.
list_to_drep([X|Xs], X \/ D) :- list_to_drep(Xs, D).

case(Old, New, Vs) :-
    rnd(1, 7, N), rnd(1, 8, R), length(Vs, N), maplist(rnd_var(R), Vs),
    ( clpz:aux__distinct_with_local_attributes(Vs, Gs) -> to_set(Gs, Vs, Old) ; Old = fail ),
    ( clpz:distinct_vds(Vs, VDs), clpz:distinct_prune(VDs, Hs) -> to_set(Hs, Vs, New) ; New = fail ).

to_set(Gs, Vs, S) :- findall(K-N, ( member(G, Gs), g(G, V, N), nth_eq(Vs, V, 1, K) ), S0), sort(S0, S).
g(neq_num(V,N), V, N).
g(V-N, V, N).
nth_eq([X|Xs], V, K0, K) :- ( X == V -> K = K0 ; K1 is K0 + 1, nth_eq(Xs, V, K1, K) ).

:- dynamic(fails/1).
distinct_diff(N) :-
    retractall(fails(_)), assertz(fails(0)),
    forall(between(1, N, _),
           (  case(O, Nw, Vs), O \== Nw
           -> retract(fails(F)), F1 is F + 1, assertz(fails(F1)),
              ( F1 =< 20 -> maplist(fd_dom, Vs, Ds), format("DIFF ~w~n  old ~w~n  new ~w~n", [Ds, O, Nw]) ; true )
           ;  true )),
    fails(F), format("distinct_diff: ~w cases, ~w differing~n", [N, F]), F =:= 0.

fd_dom_(V, D) :- fd_dom(V, D).
