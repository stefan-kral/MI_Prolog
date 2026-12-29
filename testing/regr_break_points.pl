% -*- prolog -*-
% An interruption (time_out/3, Ctrl-C) in the middle of one long step of a
% built-in: it comes soon (break_point () in MI_Pl.mlp), and nothing is left
% half done -- marks in terms, bindings, clauses, tables.

:- use_module(library(lists)).
:- use_module(library(between)).
:- use_module(library(timeout)).
:- use_module(library(terms)).
:- use_module(library(atoms)).
:- use_module(library(assoc)).
:- use_module(library(pairs)).
:- use_module(library(ordsets)).
:- use_module(library(random)).
:- use_module(library(termio)).
:- use_module(library(blackboard)).
:- use_module(library(system)).
:- use_module(library(engines)).
:- use_module(library(clpz)).

pairs([], []).
pairs([X|Xs], [X-f(X, _)|Ps]) :- pairs(Xs, Ps).
z(_, X, X).

% soon: the time limit of 10 ms ends a long step within 0.3 s (usually 0.02 s)
soon(G) :-
    statistics(runtime, [T0|_]), time_out(G, 10, R), statistics(runtime, [T1|_]),
    ( T1-T0 < 300 -> true ; T is T1-T0, functor(G, F, _), write(late(F, R, T)), nl, fail ).
:- soon(numlist(1, 30000000, _)), soon(length(_, 30000000)).
:- numlist(1, 5000000, L),
   soon(append(L, [x], _)), soon(reverse(L, _)), soon(msort(L, _)), soon(copy_term([_|L], _)), soon(maplist(=, L, _)).
:- numlist(1, 3000000, L), pairs(L, P), soon(list_to_assoc(P, _)), soon(pairs_to_values(P, _)), soon(ord_union(P, [x], _)),
   soon(term_to_atom(P, _)), soon(foldl(z, P, 0, _)), soon((append(P, _, P1), P1 == P)), soon(bb_put(regr_bp, P)).

% a term with shared parts, shared variables, attributed variables
big(N, t(L, [A|L], S, F, A)) :- numlist(1, N, L0), strs(L0, A, L), S = g(L, L), length(F, 200), frz(F, A).
strs([], _, []).
strs([X|Xs], A, [f(X, A, h(B, "ab"), B)|Ys]) :- strs(Xs, A, Ys).
frz([], _).
frz([X|Xs], A) :- freeze(X, A == X), frz(Xs, A).
print_of(T, p(H, N, M, D, S)) :-
    term_variables(T, Vs), length(Vs, N), term_functors(T, Fs), term_hash(Fs, H), findall(x, (member(V, Vs), attributed(V)), As), length(As, M),
    term_depth(T, D), term_size(T, S), acyclic_term(T).

attributed(V) :- copy_term(V, _, Gs), Gs \== [].

:- dynamic(fact/2).
:- dynamic(many/2).
fill(N) :- retractall(many(_, _)), ( between(1, N, I), assertz(many(I, I)), fail ; true ).

op(1, T) :- copy_term(T, _).
op(2, T) :- term_variables(T, _).
op(3, T) :- T = t(L, _, _, _, _), sort(L, _).
op(4, T) :- ground(T).
op(5, T) :- copy_term(T, C), C = T, fail.
op(6, T) :- T = t(L, _, _, _, _), copy_term(L, L1), L1 == L.
op(7, T) :- T = t(L, _, _, _, _), copy_term(L, L1), L1 = L, fail.
op(8, T) :- term_size(T, _), term_dagsize(T, _), term_depth(T, _), term_functors(T, _).
op(9, T) :- T = t(L, _, _, _, _), assertz(fact(L, x)), retract(fact(_, _)).
op(10, T) :- acyclic_term(T), \+ cyclic_term(T).
op(11, T) :- T = t(L, _, _, _, _), term_to_atom(L, A), term_to_atom(_, A).
op(12, T) :- T = t(L, _, _, _, _), copy_term(L, L1), subsumes_term(L, L1), subsumes_term(L1, L).
op(13, T) :- T = t(L, _, _, _, _), copy_term(L, L1), dif(L, L1).
op(14, T) :- copy_term(T, _, _).
op(15, T) :- T = t(L, _, _, _, _), unify_with_occurs_check(X, L), X = [_|_], T = t(X, _, _, _, _), fail.
op(16, T) :- T = t(L, _, _, _, _), bb_put(regr_bp, L), bb_get(regr_bp, _).
op(17, T) :- T = t(L, _, _, _, _), append(L, _, P), append(_, [_], P), fail.
op(18, T) :- T = t(L, _, _, _, _), random_permutation(L, P), msort(P, _), list_uniq(P, _).
op(19, T) :- T = t(L, _, _, _, _), maplist(eq, L, _), foldl(z, L, 0, _), include(nonvar, L, _).
op(20, T) :- T =.. L, T1 =.. L, T1 \== T.
op(21, _) :- many(_, x).
op(22, _) :- assertz(many(0, y)), many(I, y), retract(many(I, y)), fail.
op(23, _) :- retractall(many(_, z)).
op(24, _) :- numlist(1, 5000, L), pairs(L, P), list_to_assoc(P, A), assoc_to_list(A, P1), P1 \== P.
op(25, _) :- length(L, 60), L ins 1..60, all_distinct(L), L = [1,2,3|_], fail.
op(26, T) :- findall(T, member(_, [a,b]), _).
op(27, T) :- numbervars(T, 0, _), fail.
eq(X, X).

intact(T, P) :-
    print_of(T, P1), ( P1 == P -> true ; write(P1 \== P), nl, fail ),
    copy_term(T, C), print_of(C, P2), P2 == P, T = t(L, [A|L1], g(L2, L3), F, A1), A == A1, L == L1, L1 == L2, L2 == L3,
    var(A), \+ \+ ( F = [X|_], \+ X = 1, A = 1, X = 1 ),
    retractall(fact(_, _)), assertz(fact(p(X1, Y1, X1), Y1)), fact(p(X2, Y2, X3), Y3), X2 == X3, Y2 == Y3, X2 \== Y2,
    retractall(many(0, _)), findall(I, many(I, _), Is), length(Is, 5000), many(777, V), V == 777, \+ many(777, x),
    length(Q, 4), Q ins 1..4, all_distinct(Q), Q = [1,2|_], findall(Q, labeling([], Q), Qs), length(Qs, 2).

rounds(0, _, _) :- !.
rounds(N, T, P) :-
    K is N mod 27 + 1, Ms is 1 + (N * 7) mod 13,
    time_out((repeat, op(K, T), fail), Ms, R), R == time_out,
    ( intact(T, P) -> true ; write(not_intact(K)), nl, fail ),
    N1 is N-1, rounds(N1, T, P).
:- fill(5000), big(2500, T), print_of(T, P), rounds(108, T, P).

% retractall/1: all or nothing
:- between(1, 12, Ms), fill(5000), time_out(retractall(many(_, _)), Ms, _),
   findall(I, many(I, _), Is), length(Is, N), \+ member(N, [0, 5000]) -> fail ; true.

% every Cleanup runs, however many
:- dynamic(done/1).
cl(0) :- !.
cl(N) :- setup_call_cleanup(true, ( true ; fail ), assertz(done(N))), N1 is N-1, cl(N1).
:- time_out(( cl(3000), repeat, fail ), 100, _), findall(N, done(N), Ns), sort(Ns, S), length(S, N1), length(Ns, N2), N1 == N2,
   ( N1 =:= 3000 -> true ; done(M), M =:= 3000 ).

% an answer of an engine that is being copied when the time is up is not lost
:- engine_create(L, ( numlist(1, 1000000, L0), pairs(L0, L) ), E, [prefetch(1)]), sleep(1.5),
   time_out(engine_next(E, _), 5, R), engine_next(E, P), P = [1-f(1, _)|_], length(P, N), N == 1000000, engine_destroy(E),
   ( R == time_out -> true ; write(too_fast), nl ).
