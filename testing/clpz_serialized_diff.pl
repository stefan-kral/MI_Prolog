% Differential test: serialized/2 native (one propagator, serial_prune/3 in
% library(xclpz)) versus the pairwise decomposition (flag
% clpz:serialized_decomposition/0).  Random instances: 1..5 tasks, starts
% variables (random domains, holes, some shared) or integers, durations
% 0..4, sometimes a side constraint.  Compared: the domains after posting
% and all solutions -- identical -- and the solutions against brute force.
%
%   ?- ['testing/clpz_serialized_diff'], serialized_diff(N).

:- use_module(library(clpz)).
:- use_module(library(random)).
:- use_module(library(lists)).
:- use_module(library(between)).
:- use_module(library(compat)).

rnd(L, U, X) :- U1 is U + 1, random(L, U1, X).

instance(i(VDs, SPs, Ds, Side)) :-
    rnd(1, 4, NV), length(VDs, NV), maplist(rnd_dom, VDs),
    rnd(1, 5, NT), length(SPs, NT), maplist(rnd_pos(NV), SPs),
    length(Ds, NT), maplist(rnd_dur, Ds),
    ( rnd(0, 3, 0), NV >= 2 -> Side = lt ; rnd(0, 4, 0) -> rnd(0, 6, C), Side = ne(C) ; Side = none ).

rnd_dom(D) :- rnd(0, 4, L), rnd(L, 9, U),
              ( rnd(0, 2, 0), U - L >= 3 -> L1 is L + 1, H is L + 3, D = L..L1 \/ H..U ; D = L..U ).
rnd_pos(NV, P) :- ( rnd(0, 5, 0) -> rnd(0, 8, K), P = c(K) ; rnd(1, NV, I), P = v(I) ).
rnd_dur(D) :- rnd(0, 4, D).

pos(_, c(K), K).
pos(Vs, v(I), V) :- nth1(I, Vs, V).
var_in(V, D) :- V in D.

post(i(VDs, SPs, Ds, Side), Vs) :-
    length(VDs, NV), length(Vs, NV), maplist(var_in, Vs, VDs),
    maplist(pos(Vs), SPs, Ss),
    serialized(Ss, Ds),
    side(Side, Vs).

side(none, _).
side(lt, [A, B|_]) :- A #< B.
side(ne(C), [A|_]) :- A #\= C.

:- dynamic(sol/1).
run(Mode, Inst, Doms, Sols) :-
    retractall(clpz:serialized_decomposition),
    ( Mode == decomposition -> assertz(clpz:serialized_decomposition) ; true ),
    (  post(Inst, Vs)
    -> maplist(fd_dom, Vs, Doms),
       retractall(sol(_)),
       ( label(Vs), assertz(sol(Vs)), fail ; true ),
       findall(S, retract(sol(S)), Sols0), sort(Sols0, Sols)
    ;  Doms = failed, Sols = []
    ),
    retractall(clpz:serialized_decomposition).

brute(i(VDs, SPs, Ds, Side), Sols) :-
    length(VDs, NV), length(Vs, NV),
    findall(Vs, ( maplist(dom_member, VDs, Vs),
                  maplist(pos(Vs), SPs, Ss),
                  no_overlap(Ss, Ds),
                  side_ok(Side, Vs) ),
            Sols0),
    sort(Sols0, Sols).

no_overlap([], []).
no_overlap([S|Ss], [D|Ds]) :- no_overlap_(Ss, Ds, S, D), no_overlap(Ss, Ds).
no_overlap_([], [], _, _).
no_overlap_([S|Ss], [D|Ds], S0, D0) :- ( S0 + D0 =< S ; S + D =< S0 ), !, no_overlap_(Ss, Ds, S0, D0).

side_ok(none, _).
side_ok(lt, [A, B|_]) :- A < B.
side_ok(ne(C), [A|_]) :- A =\= C.

dom_member(D, X) :- Y in D, label([Y]), X = Y.

:- dynamic(cnt/2).
bump(K) :- ( retract(cnt(K, N)) -> N1 is N + 1 ; N1 = 1 ), assertz(cnt(K, N1)).

one :-
    instance(Inst),
    run(native, Inst, D1, S1),
    run(decomposition, Inst, D2, S2),
    brute(Inst, S0),
    ( S0 == [] -> bump(nosol) ; bump(sols) ),
    (  D1 == D2, S1 == S2, S1 == S0 -> true
    ;  bump(diff),
       format("DIFF ~w~n  native ~w ~w~n  decomp ~w ~w~n  brute  ~w~n", [Inst, D1, S1, D2, S2, S0])
    ).

serialized_diff(N) :-
    retractall(cnt(_,_)),
    forall(between(1, N, _), one),
    findall(K-C, cnt(K, C), KCs),
    format("serialized_diff: ~w cases ~w~n", [N, KCs]),
    \+ cnt(diff, _).
