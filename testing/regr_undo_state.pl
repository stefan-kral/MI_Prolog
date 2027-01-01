% -*- prolog -*-
% (2026-12-27) found by random programs (tools/oc_diff/mix.sh, lib.sh) and by
% loops that ought to run in constant space:
% - select/3, nth0/3, nth1/3, correspond/4: an element variable that
%   another argument has bound in the meantime was bound once more (garbage);
% - JIT: ( \+ p(X) -> A ; B ), p dynamic facts: X stayed bound in B;
% - update_mutable/2 in a condition that fails (no choicepoint, a trail mark
%   only) was not undone;
% - attributed variables that stay unbound, updates of attributes and
%   mutables were kept for good in deterministic loops.

:- use_module(library(lists)).
:- use_module(library(between)).
:- use_module(library(mutable)).
:- use_module(library(gc)).
:- use_module(library(clpz)).

% --- a variable there several times -------------------------------------------------
sols(T, G, L) :- findall(T, G, L0), nv(L0, L).
nv(L0, L) :- L = L0, term_variables(L, Vs), nvs(Vs, 0).
nvs([], _).
nvs(['$v'(N)|Vs], N) :- N1 is N+1, nvs(Vs, N1).
:- set_prolog_flag(occurs_check, true).
:- sols(X, select(X, [a,X,b], [X,b]), L), L == [a,a].
:- sols(X, select(X, [a,b,X], X), L), L == [[a,b]].
:- sols(X-Y, select(X, [a,b,X], Y), L), L == [a-[b,a], b-[a,b], '$v'(0)-[a,b]].
:- sols(X, select(X, [a,b], X), L), L == [].
:- sols(X, select(f(X), [f(a),f(b),X], X), L), L == [].
:- sols(X, nth0(X, [0,2,1,3], X), L), L == [0,3].
:- sols(X, nth0(X, [1.0,X,X,X], X), L), L == [1,2,3].
:- sols(X, nth1(X, [3,2,1], X), L), L == [2].
:- sols(X, nth0(X, [4611686018427387904,_], X), L), L == [1].
:- sols(X-Y, correspond(X, [a,b,Y], [b,b,X], X), L), L == [b-'$v'(0), '$v'(1)-'$v'(1)].
:- set_prolog_flag(occurs_check, error).

% --- undone: the bindings of \+, updates of a mutable --------------------------------
:- dynamic(one/1). :- dynamic(two/1). :- dynamic(pt/2).
one(7).
two(1). two(2).
pt(1, a). pt(1, b).
n1(R) :- ( \+ one(W) -> true ; R = g(W) ).
n2(R) :- ( \+ pt(1, W) -> true ; R = g(W) ).
n3(R) :- ( \+ (one(W), W > 3) -> true ; R = g(W) ).
n4(R) :- ( one(W), W > 9 -> true ; R = g(W) ).
n5(R) :- ( ( \+ one(W) -> fail ; true ) -> R = g(W) ; true ).
n6(R) :- \+ \+ one(W), R = g(W).
n7(R) :- ( \+ functor(f(a), W, _) -> true ; R = g(W) ).
unb(P) :- G =.. [P, R], G, R = g(W), var(W).
upd(M, V) :- update_mutable(V, M).
upf(M) :- update_mutable(c, M), fail.
upf(_).
m1(V) :- create_mutable(a, M), ( \+ update_mutable(b, M) -> true ; true ), get_mutable(V, M).
m2(V) :- create_mutable(a, M), ( update_mutable(b, M), fail -> true ; true ), get_mutable(V, M).
m3(V) :- create_mutable(a, M), \+ \+ upd(M, b), get_mutable(V, M).
m4(V) :- create_mutable(a, M), ( update_mutable(b, M), 1 > 2 -> true ; true ), get_mutable(V, M).
m5(V) :- create_mutable(a, M), ( ( update_mutable(b, M), 1 > 2 ; true ) -> true ; true ), get_mutable(V, M).
m6(V) :- create_mutable(b, M), update_mutable(a, M), ( \+ (two(X), update_mutable(X, M)) -> true ; true ), get_mutable(V, M).
m7(V) :- create_mutable(a, M), upf(M), get_mutable(V, M).
m8(V) :- create_mutable(a, M), catch((update_mutable(b, M), throw(x)), x, true), get_mutable(V, M).
m9(V) :- create_mutable(a, M), ( two(X), update_mutable(X, M), X > 5 -> true ; true ), get_mutable(V, M).
m10(V) :- create_mutable(b, M), ( update_mutable(a, M), 1 < 2 -> true ; true ), get_mutable(V, M).
m11(V) :- create_mutable(b, M), ( two(_), update_mutable(c, M), fail ; update_mutable(a, M) ), get_mutable(V, M).
m12(V) :- create_mutable(a, M), findall(X, (two(X), update_mutable(X, M)), [_,_]), get_mutable(V, M).
undone :-
    \+ ( member(P, [n1,n2,n3,n4,n5,n6,n7]), \+ unb(P) ),
    \+ ( member(P, [m1,m2,m3,m4,m5,m6,m7,m8,m9,m10,m11,m12]), G =.. [P, V], \+ (G, V == a) ).
:- undone.

% --- call_residue_vars/2: the only one to see all attributed variables --------------
residue :-
    freeze(_, true),
    call_residue_vars(true, []),
    call_residue_vars(freeze(A, true), Vs1), Vs1 == [A],
    call_residue_vars(( freeze(_, true), freeze(_, fail) ), [_,_]),
    call_residue_vars(( freeze(B, true), B = 1 ), []),
    findall(N, ( call_residue_vars(( two(X), freeze(_, true), ( X =:= 2 -> dif(_, a) ; true ) ), Vs), length(Vs, N) ), Ns), Ns == [1,2],
    call_residue_vars(( freeze(_, true), call_residue_vars(freeze(_, true), [_]) ), [_,_]),
    catch(call_residue_vars(( freeze(_, true), throw(x) ), _), x, true),
    call_residue_vars(true, []),
    \+ call_residue_vars(( freeze(_, true), fail ), _),
    call_residue_vars(freeze(_, true), [_]),
    % the shortcuts of findall/3 and copy_term/2: is there any
    freeze(C, true), findall(C, true, [D]), copy_term(C, _, G1), copy_term(D, _, G2), G1 \== true, G2 \== true.
:- residue.
:- ( freeze(_, true), fail ; true ), findall(X-Y, ( freeze(X, true), Y = X ), [A-B]), A == B, \+ \+ ( copy_term(A, _, G), G \== true ).

% --- constant space -----------------------------------------------------------------
loop(0, _) :- !.
loop(N, K) :- step(K), N1 is N-1, loop(N1, K).
step(1) :- freeze(_, true).
step(2) :- dif(_, a).
step(3) :- when(nonvar(_), true).
step(4) :- X #> 3, use(X).
step(5) :- X #= Y+Z, use(X-Y-Z).
step(6) :- X #< Y, use(X-Y).
step(7) :- create_mutable(a, M), ( two(X), update_mutable(X, M) -> true ; true ).
step(8) :- X in 1..5, X = 3.
% ... also with a choicepoint inside that is cut: the entries it asked for go
step(9) :- X in 1..3, Y in 1..3, X #< Y, once((X = 2 ; X = 1)).
step(10) :- L = [A,B,C], L ins 1..3, all_distinct(L), A #< B, once(label(L)), use(C).
step(11) :- freeze(X, true), dif(X, b), when(nonvar(X), true), once(member(X, [b,a])).
step(12) :- freeze(X, true), ( X = 1 -> true ; true ), freeze(Y, true), \+ \+ Y = 2, catch(Y = 3, _, true).
use(_).
% live words after a full collection
live(W) :- do_full_major_collection, get_stats(S), member(live_words-W, S).
constant(K, N) :-
    loop(200, K),                   % what is made once
    live(W0), loop(N, K), live(W1),
    ( W1-W0 < 10*N -> true ; write(grows(K, words_per_turn is (W1-W0)//N)), nl, fail ).
:- \+ ( between(1, 12, K), \+ constant(K, 3000) ).

:- mi_jit:compile_preds([n1/1, n2/1, n3/1, n4/1, n5/1, n6/1, n7/1, unb/1, upd/2, upf/1, m1/1, m2/1, m3/1, m4/1, m5/1, m6/1, m7/1, m8/1, m9/1,
        m10/1, m11/1, m12/1, undone/0, residue/0, loop/2, step/1, use/1]).
:- undone.
:- residue.
:- \+ ( between(1, 12, K), \+ constant(K, 3000) ).
