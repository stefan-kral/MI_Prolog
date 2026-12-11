% Scryer Prolog shim for MI's library(compat) and what the clpz benchmarks
% use beyond it: forall/2 (iso_ext), statistics/2 (time), findnsols/4
% (deterministic: the first N solutions only -- enough for the benchmarks).
:- module(compat, [forall/2, statistics/2, findnsols/4]).
:- use_module(library(iso_ext)).
:- use_module(library(time)).
:- use_module(library(lists)).
:- meta_predicate(findnsols(?, ?, 0, ?)).
findnsols(N, T, G, L) :-
        bb_put(compat_fns, []), bb_put(compat_fnc, 0),
        (   call(G),
            bb_get(compat_fns, L0), bb_put(compat_fns, [T|L0]),
            bb_get(compat_fnc, C0), C is C0 + 1, bb_put(compat_fnc, C),
            C >= N
        ->  true
        ;   true
        ),
        bb_get(compat_fns, R), reverse(R, L).
