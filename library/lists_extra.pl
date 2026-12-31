% -*- prolog -*-
% Prolog part of library(lists) (the predicates themselves are in
% Lib__lists.mlp).  Consulted INTO module lists when the library is
% registered (Loader.ensure_loaded: <rts>/library/<name>_extra.pl).
%
% goal_expansion/5 here rewrites goals of the library's CALLERS: it is
% asked for every goal whose predicate is imported from lists (after the
% caller's own hook).  A rule must not bind variables of the goal -- it
% would match goals it does not stand for (append(A, B, C) with B free);
% such a result is ignored, with a warning.  Expansions are qualified
% (lists:...): the caller may have imported only the predicate it calls.

% append(Xs, [E], Ys)  ==>  append_item(Xs, E, Ys)
goal_expansion(append(Xs, L, Ys), _, _, lists:append_item(Xs, E, Ys), _) :-
    nonvar(L), L = [E|T], T == [].

% The predicates of SICStus' library(lists) that Lib__lists.mlp does not
% have.  In Prolog on purpose: most have several solutions or call a
% predicate, where native code saves next to nothing.  Native are those
% that hand out the rest of a list with each solution (append_length/3,4,
% nth0/4, nth1/4, select/4): only there one occurs check can do for all
% solutions.  For the same reason no helper here returns the rest of the
% list to go on with (clumps/2, group/3): quadratic.
% Helpers have names with a $: they are not exported.
%
% Lists are walked such that a call with a proper list leaves no
% choicepoint behind its last solution.  The order of the solutions is
% that of the classical definitions (as PrologEx).

:- meta_predicate
       scanlist(5,?,?,?,?,?),
       cumlist(4,?,?,?,?), cumlist(5,?,?,?,?,?),
       include(2,?,?,?), include(3,?,?,?,?),
       exclude(2,?,?,?), exclude(3,?,?,?,?),
       group(2,?,?), group(1,?,?,?), group(2,?,?,?,?),
       max_member(2,?,?), min_member(2,?,?),
       select_max(2,?,?,?), select_min(2,?,?,?),
       increasing_prefix(2,?,?,?), decreasing_prefix(2,?,?,?).

% '$count'(+N, +PI): N is a number of elements
'$count'(N, PI) :-
    (   integer(N) -> ( N >= 0 -> true ; throw(error(domain_error(not_less_than_zero,N),lists:PI)) )
    ;   var(N) -> throw(error(instantiation_error,lists:PI))
    ;   throw(error(type_error(integer,N),lists:PI))
    ).

% ---- parts of a list ----

prefix(L, P) :- append_length(P, _, L, _).

proper_prefix(L, P) :-
    L = [X|Xs],
    (   nonvar(P) -> '$proper_prefix'(P, X, Xs)
    ;   Xs == [] -> P = []
    ;   P = []
    ;   P = [X|Ps], proper_prefix(Xs, Ps)
    ).

'$proper_prefix'([], _, _).
'$proper_prefix'([X|Ps], X, Xs) :- proper_prefix(Xs, Ps).

prefix_length(L, P, N) :- append_length(P, _, L, N).

proper_prefix_length(L, P, N) :-
    (   nonvar(N) -> append_length(P, [_|_], L, N)
    ;   proper_prefix(L, P), length(P, N)
    ).

suffix(L, S) :- append_length(S, L, _).

proper_suffix([_|Xs], S) :- append_length(S, Xs, _).

suffix_length(L, S, N) :-
    length(L, M),
    (   nonvar(N) -> '$count'(N, suffix_length/3), D is M-N, D >= 0, append_length(S, L, D)
    ;   append_length(S, L, D), N is M-D
    ).

proper_suffix_length([_|Xs], S, N) :- suffix_length(Xs, S, N).

sublist(W, P, B) :- sublist(W, P, B, _, _).
sublist(W, P, B, N) :- sublist(W, P, B, N, _).
sublist(W, P, B, N, A) :-
    ( nonvar(B) -> '$count'(B, sublist/5) ; true ),
    ( nonvar(N) -> '$count'(N, sublist/5) ; true ),
    ( nonvar(A) -> '$count'(A, sublist/5) ; true ),
    ( is_list(P) -> length(P, N) ; true ),
    (   is_list(W) ->
        length(W, M),
        ( var(B), nonvar(N), nonvar(A) -> B is M-N-A, B >= 0 ; true ),
        append_length(R, W, B),
        ( var(N), nonvar(A) -> N is M-B-A, N >= 0 ; true ),
        append_length(P, _, R, N),
        A is M-B-N
    ;   append_length(R, W, B),
        append_length(P, S, R, N),
        length(S, A)
    ).

segment(L, S) :- suffix(L, Xs), prefix(Xs, S).

proper_segment(L, S) :- proper_prefix(L, S).
proper_segment([_|Xs], S) :- segment(Xs, S).

subseq([], [], []).
subseq([X|Xs], S, [X|Cs]) :- subseq(Xs, S, Cs).
subseq([X|Xs], [X|S], Cs) :- subseq(Xs, S, Cs).

subseq0(L, L).
subseq0(L, S) :- subseq1(L, S).

subseq1([_|Xs], S) :- ( Xs == [] -> S = [] ; subseq0(Xs, S) ).
subseq1([X|Xs], [X|S]) :- subseq1(Xs, S).

last(Fore, Last, L) :-
    (   is_list(Fore) -> append(Fore, [Last], L)
    ;   L = [X|Xs], '$last'(Xs, X, Fore, Last)
    ).

'$last'(Xs, X, Fore, Last) :-
    (   Xs == [] -> Fore = [], Last = X
    ;   nonvar(Xs) -> Xs = [Y|Ys], Fore = [X|F], '$last'(Ys, Y, F, Last)
    ;   Xs = [], Fore = [], Last = X
    ;   Xs = [Y|Ys], Fore = [X|F], '$last'(Ys, Y, F, Last)
    ).

nextto(X, Y, [A|Xs]) :- '$nextto'(Xs, A, X, Y).

'$nextto'([B|Xs], A, X, Y) :-
    (   Xs == [] -> X = A, Y = B
    ;   X = A, Y = B
    ;   '$nextto'(Xs, B, X, Y)
    ).

% ---- lengths ----

proper_length(L, N) :- is_list(L), length(L, N).

same_length(Xs, Ys, N) :-
    (   nonvar(N) -> '$count'(N, same_length/3), length(Xs, N), length(Ys, N)
    ;   same_length(Xs, Ys), length(Xs, N)
    ).

shorter_list([], [_|_]).
shorter_list([_|Xs], [_|Ys]) :- shorter_list(Xs, Ys).

one_longer([_|Xs], Ys) :- same_length(Xs, Ys).

% select/4: Xs and Ys are the same but for X and Y at one position
selectchk(X, Xs, Y, Ys) :- select(X, Xs, Y, Ys), !.

keys_and_values(Ps, Ks, Vs) :-
    (   nonvar(Ps) -> '$kvs_pairs'(Ps, Ks, Vs)
    ;   nonvar(Ks) -> '$kvs_keys'(Ks, Ps, Vs)
    ;   '$kvs_values'(Vs, Ps, Ks)
    ).

'$kvs_pairs'([], [], []).
'$kvs_pairs'([K-V|Ps], [K|Ks], [V|Vs]) :- keys_and_values(Ps, Ks, Vs).
'$kvs_keys'([], [], []).
'$kvs_keys'([K|Ks], [K-V|Ps], [V|Vs]) :- keys_and_values(Ps, Ks, Vs).
'$kvs_values'([], [], []).
'$kvs_values'([V|Vs], [K-V|Ps], [K|Ks]) :- keys_and_values(Ps, Ks, Vs).

% ---- deleting: the elements that unify with Kill (nothing is bound) ----

delete([], _, []).
delete([X|Xs], K, R) :-
    (   X \= K -> R = [X|R1] ; R = R1 ),
    delete(Xs, K, R1).

delete(L, K, N, R) :- '$count'(N, delete/4), '$delete'(L, K, N, R).

'$delete'([], _, _, []).
'$delete'([X|Xs], K, N, R) :-
    (   N =:= 0 -> R = [X|Xs]
    ;   X \= K -> R = [X|R1], '$delete'(Xs, K, N, R1)
    ;   N1 is N-1, '$delete'(Xs, K, N1, R)
    ).

remove_dups(L, S) :- sort(L, S).

% ---- order of the elements ----

rev(L, R) :- is_list(L), reverse(L, R).

perm([], []).
perm([X|Xs], [Y|Ys]) :- select(Y, [X|Xs], Zs), perm(Zs, Ys).

perm2(X, Y, X, Y).
perm2(X, Y, Y, X).

rotate_list(L, R) :- rotate_list(1, L, R).

% by Amount to the left; negative: to the right
rotate_list(Amount, L, R) :-
    (   integer(Amount) -> true
    ;   var(Amount) -> throw(error(instantiation_error,lists:rotate_list/3))
    ;   throw(error(type_error(integer,Amount),lists:rotate_list/3))
    ),
    same_length(L, R),
    ( Amount >= 0 -> K = Amount ; length(L, N), K is N+Amount, K >= 0 ),
    append_length(P, S, L, K),
    append(S, P, R).

% ---- greatest and least element: of equal ones the first ----

max_member(P, M, [X|Xs]) :- '$max'(Xs, P, X, M).
min_member(P, M, [X|Xs]) :- '$min'(Xs, P, X, M).

'$max'([], _, M, M).
'$max'([X|Xs], P, M0, M) :- ( call(P, X, M0) -> '$max'(Xs, P, M0, M) ; '$max'(Xs, P, X, M) ).
'$min'([], _, M, M).
'$min'([X|Xs], P, M0, M) :- ( call(P, M0, X) -> '$min'(Xs, P, M0, M) ; '$min'(Xs, P, X, M) ).

select_max(E, L, R) :- select_max(@=<, E, L, R).
select_min(E, L, R) :- select_min(@=<, E, L, R).

select_max(P, E, [X|Xs], R) :- '$select_max'(Xs, P, X, 0, 1, M, K), nth0(K, [X|Xs], _, R0), E = M, R = R0.
select_min(P, E, [X|Xs], R) :- '$select_min'(Xs, P, X, 0, 1, M, K), nth0(K, [X|Xs], _, R0), E = M, R = R0.

% (Rest, Pred, best so far, its position, position of Rest, best, position)
'$select_max'([], _, M, K, _, M, K).
'$select_max'([X|Xs], P, M0, K0, I, M, K) :-
    I1 is I+1,
    (   call(P, X, M0) -> '$select_max'(Xs, P, M0, K0, I1, M, K)
    ;   '$select_max'(Xs, P, X, I, I1, M, K)
    ).
'$select_min'([], _, M, K, _, M, K).
'$select_min'([X|Xs], P, M0, K0, I, M, K) :-
    I1 is I+1,
    (   call(P, M0, X) -> '$select_min'(Xs, P, M0, K0, I1, M, K)
    ;   '$select_min'(Xs, P, X, I, I1, M, K)
    ).

% ---- with a predicate for all elements ----

scanlist(P, Xs, Ys, Zs, V0, V) :- foldl(P, Xs, Ys, Zs, V0, V).

cumlist(P, Xs, Ys, V0, Vs) :- '$cumlist'(Xs, Ys, P, V0, Vs).
cumlist(P, Xs, Ys, Zs, V0, Vs) :- '$cumlist'(Xs, Ys, Zs, P, V0, Vs).

'$cumlist'([], [], _, _, []).
'$cumlist'([X|Xs], [Y|Ys], P, V0, [V|Vs]) :- call(P, X, Y, V0, V), '$cumlist'(Xs, Ys, P, V, Vs).
'$cumlist'([], [], [], _, _, []).
'$cumlist'([X|Xs], [Y|Ys], [Z|Zs], P, V0, [V|Vs]) :- call(P, X, Y, Z, V0, V), '$cumlist'(Xs, Ys, Zs, P, V, Vs).

include(P, Xs, Ys, S) :- '$include'(Xs, Ys, P, S).
include(P, Xs, Ys, Zs, S) :- '$include'(Xs, Ys, Zs, P, S).
exclude(P, Xs, Ys, S) :- '$exclude'(Xs, Ys, P, S).
exclude(P, Xs, Ys, Zs, S) :- '$exclude'(Xs, Ys, Zs, P, S).

'$include'([], [], _, []).
'$include'([X|Xs], [Y|Ys], P, S) :-
    ( call(P, X, Y) -> S = [X|S1] ; S = S1 ), '$include'(Xs, Ys, P, S1).
'$include'([], [], [], _, []).
'$include'([X|Xs], [Y|Ys], [Z|Zs], P, S) :-
    ( call(P, X, Y, Z) -> S = [X|S1] ; S = S1 ), '$include'(Xs, Ys, Zs, P, S1).
'$exclude'([], [], _, []).
'$exclude'([X|Xs], [Y|Ys], P, S) :-
    ( call(P, X, Y) -> S = S1 ; S = [X|S1] ), '$exclude'(Xs, Ys, P, S1).
'$exclude'([], [], [], _, []).
'$exclude'([X|Xs], [Y|Ys], [Z|Zs], P, S) :-
    ( call(P, X, Y, Z) -> S = S1 ; S = [X|S1] ), '$exclude'(Xs, Ys, Zs, P, S1).

% ---- groups of adjacent elements ----

% group/3: Pred is called with the first element of the group and the next
group(P, L, Gs) :- '$group3'(L, P, Gs).
group(P, L, Front, Back) :- '$group'(L, P, Front, Back).
group(P, K, L, Front, Back) :- '$group'(L, P, K, Front, Back).

'$group3'([], _, []).
'$group3'([X|Xs], P, [[X|G]|Gs]) :- '$groups'(Xs, P, X, G, Gs).

% (list, Pred, first of the group, end of the group, further groups)
'$groups'([], _, _, [], []).
'$groups'([X|Xs], P, K, G, Gs) :-
    (   call(P, K, X) -> G = [X|G1], '$groups'(Xs, P, K, G1, Gs)
    ;   G = [], Gs = [[X|G1]|Gs1], '$groups'(Xs, P, X, G1, Gs1)
    ).

'$group'([], _, [], []).
'$group'([X|Xs], P, F, B) :- ( call(P, X) -> F = [X|F1], '$group'(Xs, P, F1, B) ; F = [], B = [X|Xs] ).
'$group'([], _, _, [], []).
'$group'([X|Xs], P, K, F, B) :- ( call(P, K, X) -> F = [X|F1], '$group'(Xs, P, K, F1, B) ; F = [], B = [X|Xs] ).

% The last element of the ordered start of Seq is the first of Suffix (sic).
increasing_prefix(Seq, P, S) :- increasing_prefix(@=<, Seq, P, S).
decreasing_prefix(Seq, P, S) :- decreasing_prefix(@=<, Seq, P, S).

increasing_prefix(O, Seq, P, S) :-
    ( var(Seq) -> append(P, S, Seq) ; true ),
    ( Seq = [X|Xs] -> '$increasing'(Xs, X, O, P, S) ; Seq = [], P = [], S = [] ).
decreasing_prefix(O, Seq, P, S) :-
    ( var(Seq) -> append(P, S, Seq) ; true ),
    ( Seq = [X|Xs] -> '$decreasing'(Xs, X, O, P, S) ; Seq = [], P = [], S = [] ).

'$increasing'([], X, _, [], [X]).
'$increasing'([Y|Ys], X, O, P, S) :-
    ( call(O, X, Y) -> P = [X|P1], '$increasing'(Ys, Y, O, P1, S) ; P = [], S = [X,Y|Ys] ).
'$decreasing'([], X, _, [], [X]).
'$decreasing'([Y|Ys], X, O, P, S) :-
    ( call(O, Y, X) -> P = [X|P1], '$decreasing'(Ys, Y, O, P1, S) ; P = [], S = [X,Y|Ys] ).

% clumps: adjacent identical (==/2) elements or keys
clumps([], []).
clumps([X|Xs], [[X|C]|Cs]) :- '$clumps'(Xs, X, C, Cs).

% (list, element of the clump, end of the clump, further clumps)
'$clumps'([], _, [], []).
'$clumps'([Y|Ys], X, C, Cs) :-
    (   Y == X -> C = [Y|C1], '$clumps'(Ys, X, C1, Cs)
    ;   C = [], Cs = [[Y|C1]|Cs1], '$clumps'(Ys, Y, C1, Cs1)
    ).

clumped([], []).
clumped([X|Xs], [X-N|Ns]) :- '$clumped'(Xs, X, 1, N, Ns).

'$clumped'([], _, N, N, []).
'$clumped'([Y|Ys], X, N0, N, Ns) :-
    (   Y == X -> N1 is N0+1, '$clumped'(Ys, X, N1, N, Ns)
    ;   N = N0, Ns = [Y-N1|Ns1], '$clumped'(Ys, Y, 1, N1, Ns1)
    ).

keyclumps([], []).
keyclumps([K-V|Ps], [[K-V|C]|Cs]) :- '$keyclumps'(Ps, K, C, Cs).

'$keyclumps'([], _, [], []).
'$keyclumps'([K1-V|Ps], K, C, Cs) :-
    (   K1 == K -> C = [K1-V|C1], '$keyclumps'(Ps, K, C1, Cs)
    ;   C = [], Cs = [[K1-V|C1]|Cs1], '$keyclumps'(Ps, K1, C1, Cs1)
    ).

keyclumped([], []).
keyclumped([K-V|Ps], [K-[V|Vs]|Gs]) :- '$keyclumped'(Ps, K, Vs, Gs).

'$keyclumped'([], _, [], []).
'$keyclumped'([K1-V|Ps], K, Vs, Gs) :-
    (   K1 == K -> Vs = [V|Vs1], '$keyclumped'(Ps, K, Vs1, Gs)
    ;   Vs = [], Gs = [K1-[V|Vs1]|Gs1], '$keyclumped'(Ps, K1, Vs1, Gs1)
    ).
