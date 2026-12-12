% Differential test: cumulative/2 as one propagator (time-table filtering,
% the default) versus the former decomposition (flag
% clpz:cumulative_decomposition/0).
%
%   ?- ['testing/clpz_cumulative_diff'], cumulative_diff(N).
%
% N random small instances (1-4 tasks, start 0..H, duration and
% consumption fixed or variable, limit 1-3).  For each, all solutions are
% enumerated in both modes:
%   - label/1 (static order): the solution lists must be identical,
%     in the same order;
%   - labeling([ff]): the same set of solutions;
% and every solution is checked directly (resource profile <= limit).
% A variable limit (only the native propagator allows one): labeling
% [L|Vars] with L in 1..3 must give, in order, the decomposition's
% solutions for L = 1, 2, 3.  And posting cumulative/2 first, on unbounded
% starts (also only native), then restricting the starts must give the
% same solutions as with the starts restricted first.

:- use_module(library(clpz)).
:- use_module(library(random)).
:- use_module(library(lists)).
:- use_module(library(between)).
:- use_module(library(compat)).

rnd(L, U, X) :- U1 is U + 1, random(L, U1, X).

rnd_task(H, t(SR, DR, CR)) :-
    rnd(0, H, S0), rnd(0, 2, W), S1 is S0 + W, SR = S0-S1,
    ( rnd(0, 1, 0) -> rnd(1, 3, D), DR = D ; DR = 1-3 ),
    ( rnd(0, 2, 0) -> CR = 0-2 ; rnd(0, 2, C), CR = C ).

instance(i(Ts, L)) :-
    rnd(1, 4, N), rnd(0, 4, H), length(Ts, N), maplist(rnd_task(H), Ts), rnd(1, 3, L).

% post an instance; Vars: the variables to label
post(i(Ts, L), Tasks, Vars) :-
    maplist(mk_task, Ts, Tasks, Varss),
    append(Varss, Vars),
    cumulative(Tasks, [limit(L)]).

mk_task(t(SL-SU, DR, CR), task(S, D, E, C, _), Vs) :-
    S in SL..SU,
    ( DR = DL-DU -> D in DL..DU, Vs1 = [D] ; D = DR, Vs1 = [] ),
    ( CR = CL-CU -> C in CL..CU, Vs2 = [C] ; C = CR, Vs2 = [] ),
    E #= S + D,
    append([[S], Vs1, Vs2], Vs).

% the native propagator with the limit a variable in 1..3, labeled first
var_limit_solutions(i(Ts, _), Sols) :-
    retractall(clpz:cumulative_decomposition),
    findall(L-Sol, ( L in 1..3, post(i(Ts, L), Tasks, Vars),
                     labeling([], [L|Vars]), maplist(strip, Tasks, Sol) ), Sols).

% cumulative/2 posted on unbounded starts, the start domains afterwards
late_domain_solutions(i(Ts, L), Sols) :-
    retractall(clpz:cumulative_decomposition),
    findall(Sol, ( mk_tasks_late(Ts, Tasks, Doms, Varss), append(Varss, Vars),
                   cumulative(Tasks, [limit(L)]),
                   maplist(apply_dom, Doms),
                   labeling([], Vars), maplist(strip, Tasks, Sol) ), Sols).

mk_task_late(t(SL-SU, DR, CR), task(S, D, E, C, _), S-(SL..SU), Vs) :-
    ( DR = DL-DU -> D in DL..DU, Vs1 = [D] ; D = DR, Vs1 = [] ),
    ( CR = CL-CU -> C in CL..CU, Vs2 = [C] ; C = CR, Vs2 = [] ),
    E #= S + D,
    append([[S], Vs1, Vs2], Vs).

apply_dom(S-Dom) :- S in Dom.

mk_tasks_late([], [], [], []).
mk_tasks_late([T|Ts], [Task|Tasks], [D|Ds], [V|Vs]) :-
    mk_task_late(T, Task, D, V), mk_tasks_late(Ts, Tasks, Ds, Vs).

solutions(Mode, Inst, Opts, Sols) :-
    retractall(clpz:cumulative_decomposition),
    ( Mode == decomposition -> assertz(clpz:cumulative_decomposition) ; true ),
    findall(Sol, ( post(Inst, Tasks, Vars), labeling(Opts, Vars), maplist(strip, Tasks, Sol) ), Sols),
    retractall(clpz:cumulative_decomposition).

strip(task(S,D,E,C,_), task(S,D,E,C,x)).

valid(L, Tasks) :-
    forall(( member(task(S,_,_,_,_), Tasks), T = S ; member(task(_,_,E,_,_), Tasks), T is E - 1 ),
           ( findall(C, ( member(task(S1,_,E1,C,_), Tasks), S1 =< T, T < E1 ), Cs),
             sum_(Cs, 0, Sum), Sum =< L )),
    forall(member(task(S,D,E,_,_), Tasks), E =:= S + D).

:- dynamic(diffs/1).
note(Kind, Inst, A, B) :-
    retract(diffs(F)), F1 is F + 1, assertz(diffs(F1)),
    ( F1 =< 10 -> format("DIFF ~w ~q~n  native: ~q~n  decomp: ~q~n", [Kind, Inst, A, B]) ; true ).

one :-
    instance(Inst), Inst = i(_, L),
    solutions(native, Inst, [], N1), solutions(decomposition, Inst, [], D1),
    ( N1 == D1 -> true ; note(order, Inst, N1, D1) ),
    solutions(native, Inst, [ff], N2), solutions(decomposition, Inst, [ff], D2),
    sort(N2, SN2), sort(D2, SD2),
    ( SN2 == SD2 -> true ; note(ffset, Inst, SN2, SD2) ),
    ( forall(member(Ts, N1), valid(L, Ts)) -> true ; note(invalid, Inst, N1, []) ),
    Inst = i(Ts0, _),
    var_limit_solutions(Inst, VL),
    findall(L1-S1, ( member(L1, [1,2,3]), solutions(decomposition, i(Ts0, L1), [], S1s), member(S1, S1s) ), DL),
    ( VL == DL -> true ; note(varlimit, Inst, VL, DL) ),
    late_domain_solutions(Inst, LD),
    ( LD == N1 -> true ; note(late_domains, Inst, LD, N1) ),
    length(N1, K), retract(sols(K0)), K1 is K0 + K, assertz(sols(K1)).

:- dynamic(sols/1).
cumulative_diff(N) :-
    retractall(diffs(_)), assertz(diffs(0)), retractall(sols(_)), assertz(sols(0)),
    forall(between(1, N, _), one),
    diffs(F), sols(S),
    format("cumulative_diff: ~w instances, ~w solutions, ~w differing~n", [N, S, F]),
    F =:= 0.

sum_([], S, S).
sum_([X|Xs], S0, S) :- S1 is S0 + X, sum_(Xs, S1, S).
