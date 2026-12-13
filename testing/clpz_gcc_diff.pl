% Differential test: global_cardinality/2,3 native -- the scan of gcc_check
% (gcc_vs_scan/4) and the flow-based filtering (gcc_prune/3), both in
% library(xclpz) -- versus the Prolog versions (flags
% clpz:gcc_check_prolog/0, clpz:gcc_global_prolog/0).  Random instances: variables (some repeated)
% with random domains, keys, counts as integers or variables with random
% domains, consistency(value) or not, sometimes a side constraint.
% Compared: the domains after posting (variables and counts) -- identical
% -- and the set of all solutions, which must also be a brute-force
% enumeration's.
%
%   ?- ['testing/clpz_gcc_diff'], gcc_diff(N).

:- use_module(library(clpz)).
:- use_module(library(random)).
:- use_module(library(lists)).
:- use_module(library(between)).
:- use_module(library(compat)).

rnd(L, U, X) :- U1 is U + 1, random(L, U1, X).

instance(i(VDs, Xs, Pairs, Opts, Side)) :-
    rnd(1, 4, NV), length(VDs, NV), maplist(rnd_dom, VDs),
    rnd(1, 5, NX), length(Xs, NX), maplist(rnd_pos(NV), Xs),
    findall(K, ( between(0, 4, K), rnd(0, 2, R), R > 0 ), Ks0),
    ( Ks0 == [] -> Ks = [1] ; Ks = Ks0 ),
    maplist(rnd_pair(NX), Ks, Pairs),
    ( rnd(0, 1, 0) -> Opts = [] ; Opts = [consistency(value)] ),
    ( rnd(0, 3, 0), NV >= 2 -> Side = lt ; Side = none ).

rnd_dom(L..U) :- rnd(0, 3, L), rnd(L, 4, U).
rnd_pos(NV, I) :- rnd(1, NV, I).
rnd_pair(NX, K, K-C) :- ( rnd(0, 1, 0) -> rnd(0, NX, N), C = c(N) ; rnd(0, NX, L), rnd(L, NX, U), C = v(L..U) ).

post(i(VDs, Xs, Pairs, Opts, Side), Vs, Cs) :-
    length(VDs, NV), length(Vs, NV), maplist(var_in, Vs, VDs),
    maplist(nth_var(Vs), Xs, XVs),
    maplist(post_pair, Pairs, Ps, Cs),
    global_cardinality(XVs, Ps, Opts),
    ( Side == lt, Vs = [A, B|_] -> A #< B ; true ).

var_in(V, D) :- V in D.
nth_var(Vs, I, V) :- nth1(I, Vs, V).
post_pair(K-c(N), K-N, N).
post_pair(K-v(D), K-C, C) :- C in D.

run(Mode, Inst, Doms, Sols) :-
    retractall(clpz:gcc_check_prolog), retractall(clpz:gcc_global_prolog),
    ( Mode == prolog -> assertz(clpz:gcc_check_prolog), assertz(clpz:gcc_global_prolog) ; true ),
    (  post(Inst, Vs, Cs)
    -> append(Vs, Cs, All), maplist(fd_dom, All, Doms),
       all_solutions(All, Sols)
    ;  Doms = failed, Sols = []
    ),
    retractall(clpz:gcc_check_prolog), retractall(clpz:gcc_global_prolog).

% (not findall/3: MI's findall/3 runs a copy of the goal, made like
% copy_term/3, and the residual goals of global_cardinality/3 with
% consistency(value) are empty -- the constraint would be lost)
:- dynamic(sol/1).
all_solutions(All, Sols) :-
    retractall(sol(_)),
    (  label(All), assertz(sol(All)), fail ; true ),
    findall(S, retract(sol(S)), Sols0), sort(Sols0, Sols).

brute(i(VDs, Xs, Pairs, _, Side), Sols) :-
    length(VDs, NV), length(Vs, NV),
    findall(All, ( maplist(dom_member, VDs, Vs),
                   ( Side == lt, Vs = [A, B|_] -> A < B ; true ),
                   maplist(nth_var(Vs), Xs, XVs),
                   msort_ok(XVs),
                   \+ ( member(X, XVs), \+ memberchk(X-_, Pairs) ),
                   maplist(count_ok(XVs), Pairs, Cs),
                   append(Vs, Cs, All) ),
            Sols0),
    sort(Sols0, Sols).

msort_ok(_).
dom_member(L..U, X) :- between(L, U, X).
count_ok(XVs, K-C0, N) :-
    findall(x, member(K, XVs), Ks), length(Ks, N),
    ( C0 = c(N0) -> N =:= N0 ; C0 = v(L..U), N >= L, N =< U ).

:- dynamic(cnt/2).
bump(K) :- ( retract(cnt(K, N)) -> N1 is N + 1 ; N1 = 1 ), assertz(cnt(K, N1)).

one :-
    instance(Inst),
    run(native, Inst, D1, S1),
    run(prolog, Inst, D2, S2),
    brute(Inst, S0),
    ( S0 == [] -> bump(nosol) ; bump(sols) ),
    (  D1 == D2, S1 == S2, S1 == S0 -> true
    ;  bump(diff),
       format("DIFF ~w~n  native ~w ~w~n  prolog ~w ~w~n  brute  ~w~n", [Inst, D1, S1, D2, S2, S0])
    ).

gcc_diff(N) :-
    retractall(cnt(_,_)),
    forall(between(1, N, _), one),
    findall(K-C, cnt(K, C), KCs),
    format("gcc_diff: ~w cases ~w~n", [N, KCs]),
    \+ cnt(diff, _).
