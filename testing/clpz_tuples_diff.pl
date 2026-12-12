% Differential test: tuples_in/2, native filtering (tuples_prune/4 in
% library(xclpz)) versus the former Prolog filtering (flag
% clpz:tuples_in_prolog/0).  Random relations (arity 1..3, values 0..4),
% one to three tuples of variables (with random domains, sometimes shared)
% and integers, sometimes a side constraint.  The native solutions must be
% those of a brute-force enumeration; differences of the Prolog version
% are counted (it mishandles a variable at several positions of a tuple:
% bound to two values in a row, only the first binding counts).
%
%   ?- ['testing/clpz_tuples_diff'], tuples_diff(N).

:- use_module(library(clpz)).
:- use_module(library(random)).
:- use_module(library(lists)).
:- use_module(library(between)).
:- use_module(library(compat)).

rnd(L, U, X) :- U1 is U + 1, random(L, U1, X).

rnd_row(A, Row) :- length(Row, A), maplist(rnd_val, Row).
rnd_val(X) :- rnd(0, 4, X).

% an instance as a ground description: arity, relation, variables (their
% domains), tuples (positions: v(I) the I-th variable, c(K) an integer)
instance(i(Rel, VDs, Tuples, Side)) :-
    rnd(1, 3, A), rnd(0, 12, NR), length(Rel0, NR),
    maplist(rnd_row(A), Rel0), sort(Rel0, Rel),
    rnd(1, 4, NV), length(VDs, NV), maplist(rnd_dom, VDs),
    rnd(1, 3, NT), length(Tuples, NT), maplist(rnd_tuple(A, NV), Tuples),
    rnd(0, 3, S), ( S =:= 0, NV >= 2 -> Side = lt ; Side = none ).

rnd_dom(L..U) :- rnd(-1, 3, L), rnd(L, 5, U).
rnd_tuple(A, NV, T) :- length(T, A), maplist(rnd_pos(NV), T).
rnd_pos(NV, P) :- ( rnd(0, 4, 0) -> rnd(0, 4, K), P = c(K) ; rnd(1, NV, I), P = v(I) ).

post(i(Rel, VDs, Tuples, Side), Vs) :-
    length(VDs, NV), length(Vs, NV),
    maplist(var_in, Vs, VDs),
    maplist(post_tuple(Vs), Tuples, Ts),
    tuples_in(Ts, Rel),
    ( Side == lt, Vs = [X, Y|_] -> X #< Y ; true ).

var_in(V, D) :- V in D.

post_tuple(Vs, T, Tuple) :- maplist(post_pos(Vs), T, Tuple).
post_pos(_, c(K), K).
post_pos(Vs, v(I), V) :- nth1(I, Vs, V).

run(Mode, Inst, Doms, Sols) :-
    retractall(clpz:tuples_in_prolog),
    ( Mode == prolog -> assertz(clpz:tuples_in_prolog) ; true ),
    (  post(Inst, Vs)
    -> maplist(fd_dom, Vs, Doms),
       findall(Vs, label(Vs), Sols0), sort(Sols0, Sols)
    ;  Doms = failed, Sols = []
    ),
    retractall(clpz:tuples_in_prolog).

:- dynamic(cnt/2).
bump(K) :- ( retract(cnt(K, N)) -> N1 is N + 1 ; N1 = 1 ), assertz(cnt(K, N1)).

% brute force: all assignments of the variables' domains satisfying all
brute(i(Rel, VDs, Tuples, Side), Sols) :-
    length(VDs, NV), length(Vs, NV),
    findall(Vs, ( maplist(dom_member, VDs, Vs),
                  forall(member(T, Tuples), ( post_tuple(Vs, T, Tu), memberchk(Tu, Rel) )),
                  ( Side == lt, Vs = [X, Y|_] -> X < Y ; true ) ),
            Sols0),
    sort(Sols0, Sols).

dom_member(L..U, X) :- between(L, U, X).

one :-
    instance(Inst),
    run(native, Inst, D1, S1),
    run(prolog, Inst, D2, S2),
    brute(Inst, S0),
    ( S0 == [] -> bump(nosol) ; bump(sols) ),
    (  S1 == S0 -> true
    ;  bump(diff), format("DIFF ~w~n  native ~w ~w~n  brute  ~w~n", [Inst, D1, S1, S0])
    ),
    (  S2 == S0 -> ( D1 == D2 -> true ; bump(prolog_other_domains) )
    ;  bump(prolog_wrong)
    ).

tuples_diff(N) :-
    retractall(cnt(_,_)),
    forall(between(1, N, _), one),
    findall(K-C, cnt(K, C), KCs),
    format("tuples_diff: ~w cases ~w~n", [N, KCs]),
    \+ cnt(diff, _).
