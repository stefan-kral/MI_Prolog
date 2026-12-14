%  Job shop with serialized/2: J jobs, each a sequence of M operations, one
%  on every machine (order and durations from a linear congruential
%  generator, seed 1); operations on one machine do not overlap
%  (serialized/2), the operations of a job run in order; minimize the
%  makespan.
%
%  ?- jobshop(4, 4, E).

:- use_module(library(clpz)).
:- use_module(library(lists)).

js_lcg(S0, S) :- S is (S0 * 1103515245 + 12345) mod 2147483648.

% a job: M operations Machine-Duration, the machines a permutation
js_job(M, S0, S, Ops) :-
    js_upto(1, M, Ms0),
    js_shuffle(Ms0, S0, S1, Ms),
    js_durs(Ms, S1, S, Ops).

js_shuffle([], S, S, []) :- !.
js_shuffle(Xs, S0, S, [X|Ys]) :-
    length(Xs, N), js_lcg(S0, S1), I is (S1 >> 16) mod N,
    js_take(I, Xs, X, Rest),
    js_shuffle(Rest, S1, S, Ys).

js_take(0, [X|Xs], X, Xs) :- !.
js_take(I, [Y|Xs], X, [Y|Rest]) :- I1 is I - 1, js_take(I1, Xs, X, Rest).

js_durs([], S, S, []).
js_durs([Mc|Ms], S0, S, [Mc-D|Ops]) :-
    js_lcg(S0, S1), D is 1 + (S1 >> 16) mod 9,
    js_durs(Ms, S1, S, Ops).

js_jobs(0, _, _, []) :- !.
js_jobs(J, M, S0, [Ops|Jobs]) :-
    js_job(M, S0, S1, Ops), J1 is J - 1, js_jobs(J1, M, S1, Jobs).

js_upto(L, H, []) :- L > H, !.
js_upto(L, H, [L|Ls]) :- L1 is L + 1, js_upto(L1, H, Ls).

jobshop(J, M, E) :-
    js_jobs(J, M, 1, Jobs),
    findall(D, (member(Ops, Jobs), member(_-D, Ops)), AllDs), sum_list_(AllDs, H),   % horizon
    E in 0..H,
    maplist(js_post_job(H, E), Jobs, Tasks),          % Tasks: per job Machine-Start-Duration
    append(Tasks, All),
    js_upto(1, M, Mcs),
    maplist(js_machine(All), Mcs),
    js_starts(All, Ss),
    once(labeling([ff, min(E)], [E|Ss])).

js_starts([], []).
js_starts([_-S-_|Ts], [S|Ss]) :- js_starts(Ts, Ss).

sum_list_(Xs, S) :- foldl_sum(Xs, 0, S).
foldl_sum([], S, S).
foldl_sum([X|Xs], S0, S) :- S1 is S0 + X, foldl_sum(Xs, S1, S).

js_post_job(H, E, Ops, Tasks) :- js_ops(Ops, H, E, _, Tasks).

js_ops([], _, E, Prev, []) :- ( Prev = S-D -> S + D #=< E ; true ).
js_ops([Mc-D|Ops], H, E, Prev, [Mc-S-D|Ts]) :-
    S in 0..H,
    ( Prev = S0-D0 -> S0 + D0 #=< S ; true ),
    js_ops(Ops, H, E, S-D, Ts).

js_machine(All, Mc) :-
    js_sel(All, Mc, Ss, Ds),
    serialized(Ss, Ds).

js_sel([], _, [], []).
js_sel([Mc0-S-D|Ts], Mc, Ss, Ds) :-
    (  Mc0 == Mc -> Ss = [S|Ss1], Ds = [D|Ds1] ; Ss = Ss1, Ds = Ds1 ),
    js_sel(Ts, Mc, Ss1, Ds1).
