% -*- prolog -*-
% - The occurs check's walk (mi__occurs in caml_lowlevel_aux_funs.c): finds the
%   variable in every kind of term, at any depth, and gives up in time on
%   shared, big and cyclic terms (the marking walk decides then).
% - JIT: a clause  p(V,V) :- atomic(V), !, ..  is decided before its head is
%   unified (Jit.same_atomic): the same answers, bindings, wakeups and
%   occurs-check errors as interpreted.
% - arg/3 and functor/3: the fast paths and the cases beside them.

:- use_module(library(lists)).

all(G, C) :- \+ (G, \+ C).

oc_err(X, T) :-
    current_prolog_flag(occurs_check, Old),
    set_prolog_flag(occurs_check, error),
    catch(( X = T -> R = yes ; R = no ), _, R = err),
    set_prolog_flag(occurs_check, Old),
    R == err.

% --- where the variable is ------------------------------------------------------
holder(X, f(X)).
holder(X, f(a, X)).
holder(X, f(X, a)).
holder(X, f(a, b, X)).
holder(X, f(X, b, c)).
holder(X, f(a, b, c, d, e, f, g, h, i, j, k, X)).
holder(X, [X]).
holder(X, [a, b, X]).
holder(X, [a, b|X]).
holder(X, a-X).
holder(X, X-a).
holder(X, f(g(h(1, "ab", 2.5), [c, k(X)]), z)).
holder(X, L) :- length(L, 5), L = [_, _, _, _, X].
holder(X, T) :- T =.. [f, a, _, X, _].
holder(X, T) :- atom_codes(abc, Cs), T = f(Cs, X).
holder(X, f(Y, Z)) :- Y = Z, Z = g(X).

:- all(holder(X, T), oc_err(X, T)).
:- all(holder(X, T), \+ unify_with_occurs_check(X, T)).
:- all(holder(X, T), \+ unify_with_occurs_check(T, X)).
:- all(holder(_, T), ( unify_with_occurs_check(Y, T), Y == T )).
put(X) :- freeze(X, true).
:- all(holder(X, T), ( put(X), \+ unify_with_occurs_check(X, T) )).

% --- deep, shared, big, cyclic ----------------------------------------------------
left(0, X, X) :- !.
left(N, X, f(T, b)) :- N1 is N - 1, left(N1, X, T).
right(0, X, X) :- !.
right(N, X, f(b, T)) :- N1 is N - 1, right(N1, X, T).
both(0, X, X) :- !.
both(N, X, f(T, g(N), T)) :- N1 is N - 1, both(N1, X, T).
nested(0, X, X) :- !.
nested(N, X, [[T, b], c]) :- N1 is N - 1, nested(N1, X, T).

:- all(( member(P, [left, right, nested]), member(N, [10, 300, 511, 512, 513, 700, 1500, 3000, 20000]) ),
       ( G =.. [P, N, X, T], call(G), \+ unify_with_occurs_check(X, T),
         unify_with_occurs_check(Y, T), Y == T )).
:- all(member(N, [5, 20, 60]),                      % 2^60 paths
       ( both(N, X, T), \+ unify_with_occurs_check(X, T), unify_with_occurs_check(Y, T), nonvar(Y) )).
:- length(L, 50000), last(L, X), \+ unify_with_occurs_check(X, L), unify_with_occurs_check(Y, L), Y == L.
same([], _).
same([T|L], T) :- same(L, T).
:- functor(T, f, 200), arg(200, T, X), length(L, 5000), all(member(E, L), var(E)),
   same(L, T), \+ unify_with_occurs_check(X, L), unify_with_occurs_check(_, L).
:- set_prolog_flag(occurs_check, false), C = f(C, a), set_prolog_flag(occurs_check, true),
   unify_with_occurs_check(X, g(C)), nonvar(X), set_prolog_flag(occurs_check, false).

% --- the guard: jitted as interpreted -----------------------------------------------
:- dynamic(seen/1).
rw(X, X) :- atomic(X), !.
rw(F, g(Y)) :- nonvar(F), F = f(X), !, rw(X, Y).
rw(X, X).
r2(X, _, X) :- atom(X), !, assertz(seen(X)).
r2(X, Z, X) :- integer(X), Z = int.
r2(X, other, X).
r3(X, X) :- number(X).
r3(X, Y) :- Y = no(X).
r4(X, X) :- atomic(X), !, fail.
r4(_, y).
r5(k, 1).
r5(X, X) :- integer(X), !, true.
r5(X, Y) :- X \== k, r5(k, Y), nonvar(X).
r6(_, Y, X, X) :- float(X), !, Y is X + 1, Y > 2.
r6(A, A, _, _).
preds([rw/2, r2/3, r3/2, r4/2, r5/2, r6/4]).

pair(A, B) :-
    member(A, [a, k, 1, 2.5, [], "s", 100000000000000000000, f(a), f(Z), f(f(1)), _, [1], [Z], Z]),
    member(B, [_, a, k, 1, 100000000000000000000, f(a), f(_), g(1), Z, f(Z), [1], 2.5]).
goal(A, B, rw(A, B)).
goal(A, B, r2(A, _, B)).
goal(A, B, r3(A, B)).
goal(A, B, r4(A, B)).
goal(A, B, r5(A, B)).
goal(A, B, r6(A, _, A, B)).
wake(rw(1, X), X).
wake(rw(f(1), X), X).
wake(r2(b, _, X), X).
wake(r2([1], _, X), X).
wake(r3(2, X), X).
wake(r3(f(1), X), X).
wake(r4(2, X), X).

number_vars(T) :- term_variables(T, Vs), nv(Vs, 0).
nv([], _).
nv(['$v'(N)|Vs], N) :- N1 is N + 1, nv(Vs, N1).

result(G, R) :-
    retractall(seen(_)),
    catch(findall(G, ( G, acyclic_term(G) ), L), E, L = err(E)),
    findall(S, seen(S), Ss),
    copy_term(L-Ss, R), number_vars(R).
woken(G, X, R) :-
    retractall(seen(_)),
    freeze(X, assertz(seen(X))),
    ( findall(x, G, L) -> true ; L = no ),
    findall(S, seen(S), Ss), R = L-Ss, number_vars(R).
results(F, Rs) :-
    set_prolog_flag(occurs_check, F),
    findall(R, ( pair(A, B), goal(A, B, G), result(G, R) ), Rs1),
    findall(R, ( wake(G, X), woken(G, X, R) ), Rs2),
    set_prolog_flag(occurs_check, false),
    append(Rs1, Rs2, Rs).
:- dynamic(expected/2).
:- all(member(F, [false, true, error]), ( results(F, Rs), assertz(expected(F, Rs)) )).
:- expected(error, Rs), findall(E, member(err(E)-_, Rs), Es), length(Es, N), N > 5.
:- preds(Ps), mi_jit:compile_preds(Ps).
:- all(member(F, [false, true, error]), ( results(F, Rs), expected(F, Rs) )).
:- mi_jit:explain(rw/2, Ds), memberchk(decision(_, _, guard, _), Ds).
:- preds(Ps), all(member(P, Ps), ( P = r3/2 -> true ; mi_jit:explain(P, Ds), memberchk(decision(_, _, guard, _), Ds) )).

% type tests and comparisons of variables that are there once, too: the
% predicates in another file, as the guards are made when it has been loaded
:- ['testing/assets/guards.pl'].
gd_goal(A, B, gd_var(A, B, _)).
gd_goal(A, B, gd_int(A, B)).
gd_goal(A, B, gd_mix(A, B, _)).
gd_goal(A, _, gd_nocut(A, _)).
gd_goal(A, B, gd_same(A, B)).
gd_goal(A, B, gd_al(A, B)).
gd_goal(A, _, gd_ret(A, _)).
:- dynamic(gd_expected/2).
gd_results(F, Rs) :-
    set_prolog_flag(occurs_check, F),
    findall(R, ( pair(A, B), gd_goal(A, B, G), result(G, R) ), Rs),
    set_prolog_flag(occurs_check, false).
:- all(gd_case(G, L), ( findall(G, G, L1), number_vars(L1), number_vars(L), L1 == L )).
:- all(gd_error(G, E), catch(( G -> fail ; fail ), error(E1, _), E1 = E)).
:- all(member(F, [false, true, error]), ( gd_results(F, Rs), assertz(gd_expected(F, Rs)) )).
:- mi_jit:compile_preds([gd_var/3, gd_int/2, gd_mix/3, gd_nocut/2, gd_same/2, gd_al/2, gd_ret/2, gd_use/2]).
:- all(gd_case(G, L), ( findall(G, G, L1), number_vars(L1), number_vars(L), L1 == L )).
:- all(gd_error(G, E), catch(( G -> fail ; fail ), error(E1, _), E1 = E)).
:- all(member(F, [false, true, error]), ( gd_results(F, Rs), gd_expected(F, Rs) )).
:- all(member(P, [gd_var/3, gd_int/2, gd_mix/3, gd_same/2, gd_al/2]),
       ( mi_jit:explain(P, Ds), memberchk(decision(_, _, guard, _), Ds) )).
% many guard clauses (their code grows by the clause, not by doubling)
:- mi_jit:compile_preds([gd_many/2]).
:- findall(Y, ( member(X, [0, 5, 13, 14, 99]), gd_many(X, Y) ), L), L == [0, 5, 13, big, big].

% no choicepoint left, and none pushed that a cut has to remove
:- rw(a, X), X == a.
:- findall(Y, rw(f(f(a)), Y), L), L == [g(g(a))].

% --- arg/3, functor/3 ----------------------------------------------------------------
a3(I, T, A) :- arg(I, T, A).
f3(N, A, T) :- functor(T, N, A).
args_ok :-
    all(( member(T-As, [f(a)-[a], f(a, b)-[a, b], [a, b]-[a, [b]], (a-b)-[a, b], f(a, b, c)-[a, b, c],
                        "xy"-Xy, f(1, 2, 3, 4)-[1, 2, 3, 4]]),
          "xy" = [H|Tl], Xy = [H, Tl], length(As, N), N2 is N + 2, member(I, [1, 2, 3, 4, 5, 6]), I =< N2 ),
        ( nth1(I, As, A) -> a3(I, T, B), B == A ; \+ a3(I, T, _) )),
    \+ a3(0, f(a), _),
    \+ a3(100000000000000000000, f(a, b), _),
    a3(2, f(X, Y, X), Z), Z == Y,
    raises(a3(_, f(a), _)), raises(a3(-1, f(a), _)), raises(a3(-1, f(a, b, c), _)),
    raises(a3(x, f(a), _)), raises(a3(1, _, _)), raises(a3(1, a, _)), raises(a3(1.0, f(a), _)),
    all(member(M, [1, 2, 3, 4, 5, 9]),
        ( f3(g, M, T), functor(T, F, M1), F-M1 == g-M, T =.. [_|Vs], all(member(V, Vs), var(V)),
          sort(Vs, Us), Us == Vs, length(Us, M) )),
    f3(7, 0, T0), T0 == 7,
    raises(f3(7, 3, _)), raises(f3(_, 3, _)), raises(f3(g, -1, _)), raises(f3(h(1), 3, _)).
raises(G) :- catch(( G -> fail ; fail ), error(_, _), true).
:- args_ok.
:- mi_jit:compile_preds([a3/3, f3/3]), args_ok.
