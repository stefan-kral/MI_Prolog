% Differential test: nvalue/2 with the native maximum matching
% (nvalue_matching/2 in library(xclpz)) versus the former one on
% attributed variables (flag clpz:nvalue_prolog/0).  Random instances:
% variables (some repeated, some integers) with random domains, N an
% integer or a variable with a random domain, sometimes a side
% constraint.  Compared: all solutions (identical, and equal to brute
% force) and the domains after posting: the native ones are subsets (the
% native matching does not count the fixed values twice, see
% nvalue_matching/2, so its bound on N can be smaller).
%
%   ?- ['testing/clpz_nvalue_diff'], nvalue_diff(N).

:- use_module(library(clpz)).
:- use_module(library(random)).
:- use_module(library(lists)).
:- use_module(library(between)).
:- use_module(library(compat)).

rnd(L, U, X) :- U1 is U + 1, random(L, U1, X).

instance(i(VDs, Xs, ND, Side)) :-
    rnd(1, 5, NV), length(VDs, NV), maplist(rnd_dom, VDs),
    rnd(1, 6, NX), length(Xs, NX), maplist(rnd_pos(NV), Xs),
    ( rnd(0, 2, 0) -> rnd(0, NX, K), ND = c(K) ; rnd(0, NX, L), rnd(L, NX, U), ND = v(L..U) ),
    ( rnd(0, 3, 0), NV >= 2 -> Side = lt ; Side = none ).

rnd_dom(D) :- ( rnd(0, 5, 0) -> rnd(0, 4, K), D = K..K
              ; rnd(0, 3, L), rnd(L, 5, U),
                ( rnd(0, 2, 0), U - L >= 2 -> H is L + 2, D = L..L \/ H..U ; D = L..U ) ).
rnd_pos(NV, P) :- ( rnd(0, 5, 0) -> rnd(0, 4, K), P = c(K) ; rnd(1, NV, I), P = v(I) ).

post(i(VDs, Xs, ND, Side), Vs, N) :-
    length(VDs, NV), length(Vs, NV), maplist(var_in, Vs, VDs),
    maplist(pos(Vs), Xs, XVs),
    ( ND = c(K) -> N = K ; ND = v(D), N in D ),
    nvalue(N, XVs),
    ( Side == lt, Vs = [A, B|_] -> A #< B ; true ).

var_in(V, D) :- V in D.
pos(_, c(K), K).
pos(Vs, v(I), V) :- nth1(I, Vs, V).

:- dynamic(sol/1).
run(Mode, Inst, Doms, Sols) :-
    retractall(clpz:nvalue_prolog),
    ( Mode == prolog -> assertz(clpz:nvalue_prolog) ; true ),
    (  post(Inst, Vs, N)
    -> All = [N|Vs], maplist(fd_dom, All, Doms),
       retractall(sol(_)),
       ( label(All), assertz(sol(All)), fail ; true ),
       findall(S, retract(sol(S)), Sols0), sort(Sols0, Sols)
    ;  Doms = failed, Sols = []
    ),
    retractall(clpz:nvalue_prolog).

brute(i(VDs, Xs, ND, Side), Sols) :-
    length(VDs, NV), length(Vs, NV),
    findall([N|Vs], ( maplist(dom_member, VDs, Vs),
                      ( Side == lt, Vs = [A, B|_] -> A < B ; true ),
                      maplist(pos(Vs), Xs, XVs), sort(XVs, Ds), length(Ds, N),
                      ( ND = c(K) -> N =:= K ; ND = v(L..U), N >= L, N =< U ) ),
            Sols0),
    sort(Sols0, Sols).

dom_member(D, X) :- Y in D, label([Y]), X = Y.

subset_doms(failed, _) :- !.
subset_doms(_, failed) :- !, fail.
subset_doms(Ds1, Ds2) :- maplist(dsub, Ds1, Ds2).
dsub(D1, D2) :- \+ \+ ( X in D1, fd_dom(X, A), X in D2, fd_dom(X, B), A == B ).

:- dynamic(cnt/2).
bump(K) :- ( retract(cnt(K, N)) -> N1 is N + 1 ; N1 = 1 ), assertz(cnt(K, N1)).

one :-
    instance(Inst),
    run(native, Inst, D1, S1),
    run(prolog, Inst, D2, S2),
    brute(Inst, S0),
    ( S0 == [] -> bump(nosol) ; bump(sols) ),
    (  S1 == S2, S1 == S0, subset_doms(D1, D2) -> ( D1 == D2 -> true ; bump(stronger) )
    ;  bump(diff),
       format("DIFF ~w~n  native ~w ~w~n  prolog ~w ~w~n  brute  ~w~n", [Inst, D1, S1, D2, S2, S0])
    ).

nvalue_diff(N) :-
    retractall(cnt(_,_)),
    forall(between(1, N, _), one),
    findall(K-C, cnt(K, C), KCs),
    format("nvalue_diff: ~w cases ~w~n", [N, KCs]),
    \+ cnt(diff, _).
