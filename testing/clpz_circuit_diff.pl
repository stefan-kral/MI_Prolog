% Differential test: the strong-connectivity check of circuit/1, native
% (propagate_circuit/1, circuit_scc1/1 in library(xclpz)) versus the former
% attribute-based check (propagate_circuit_pl/1), on random successor
% domains.  Both must succeed or both fail.
%
%   ?- ['testing/clpz_circuit_diff'], circuit_diff(N).

:- use_module(library(clpz)).
:- use_module(library(random)).
:- use_module(library(lists)).
:- use_module(library(between)).
:- use_module(library(compat)).

rnd(L, U, X) :- U1 is U + 1, random(L, U1, X).

% a variable with a random non-empty subset of 1..N, or an integer in 1..N
rnd_succ(N, V) :-
    (  rnd(1, 6, 1) -> rnd(1, N, V)
    ;  findall(K, ( between(1, N, K), rnd(0, 2, R), R > 0 ), Ks0),
       ( Ks0 == [] -> rnd(1, N, K0), Ks = [K0] ; Ks = Ks0 ),
       list_to_drep(Ks, D), V in D
    ).

list_to_drep([X], X) :- !.
list_to_drep([X|Xs], X \/ D) :- list_to_drep(Xs, D).

:- dynamic(cnt/2).
bump(K) :- ( retract(cnt(K, N)) -> N1 is N + 1 ; N1 = 1 ), assertz(cnt(K, N1)).

one :-
    rnd(1, 7, N), length(Vs, N), maplist(rnd_succ(N), Vs),
    ( clpz:propagate_circuit_pl(Vs) -> Old = yes ; Old = no ),
    ( clpz:propagate_circuit(Vs) -> New = yes ; New = no ),
    bump(Old),
    (  Old == New -> true
    ;  bump(diff), maplist(fd_dom, Vs, Ds), format("DIFF ~w: old ~w, new ~w~n", [Ds, Old, New])
    ).

circuit_diff(N) :-
    retractall(cnt(_,_)),
    forall(between(1, N, _), one),
    findall(K-C, cnt(K, C), KCs),
    format("circuit_diff: ~w cases ~w~n", [N, KCs]),
    \+ cnt(diff, _).
