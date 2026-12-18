% -*- prolog -*-
% library(engines), engine_run/2 (2026-12-17): a copy of the goal runs in a
% new engine in a new domain; the result comes back as a copy:
% the(GoalInstance), fail or exception(E).  The new engine has its own
% trail, variable ids and wakeup queue (pl_engine, reached as alt.eng).

:- use_module(library(engines)).
:- use_module(library(lists)).
:- use_module(library(between)).
:- use_module(library(terms)).

re_app([], L, L).
re_app([X|Xs], L, [X|Ys]) :- re_app(Xs, L, Ys).

re_nrev([], []).
re_nrev([X|Xs], R) :- re_nrev(Xs, R0), re_app(R0, [X], R).

:- engine_run(re_app(X, Y, [1,2]), R), R = the(re_app([], [1,2], [1,2])), var(X), var(Y).
:- engine_run(fail, R), R == fail.
:- engine_run(throw(oops), R), R == exception(oops).
:- engine_run(catch(atom_length(1, _), error(E, _), true), R),
   R = the(catch(_, error(E1, _), true)), E1 == type_error(atom, 1), var(E).
:- findall(I, between(1, 40, I), L), engine_run(re_nrev(L, Rev), R), R = the(re_nrev(_, Rev1)),
   reverse(L, Rev1), var(Rev).
:- engine_run(findall(X, re_app(X, _, [a,b]), Xs), R), R = the(findall(_, _, [[], [a], [a,b]])).
:- engine_run((freeze(V, W = woken), V = 1), R), R = the((freeze(1, woken = woken), 1 = 1)), var(W).
:- engine_run((between(1, 5, X), X > 3), R), R == the((between(1, 5, 4), 4 > 3)).
% bindings undone on backtracking inside the engine, a later solution kept
:- engine_run((member(X-Y, [1-a, 2-b, 3-c]), X >= 2, Y \== b), R), R == the((member(3-c, [1-a, 2-b, 3-c]), 3 >= 2, c \== b)).
% variables shared within the goal stay shared in the result
:- engine_run(copy_term(f(A, B, A), C), R), R = the(copy_term(f(P, Q, P1), f(S, T, S1))),
   P == P1, S == S1, P \== Q, S \== T.
% two engines one after the other, each with fresh variable ids
:- engine_run(length(_, 3), R1), engine_run(length(_, 2), R2),
   R1 = the(length(X1, 3)), R2 = the(length(X2, 2)), length(X1, 3), length(X2, 2).

% engines_run/2 (stage 3): all goals run in parallel, one domain each; the
% results come back in order.  While engines run, traversals do not mark
% term blocks in place (shared code constants), so they walk trees.
:- engines_run([re_app(X, Y, [1]), fail, throw(t), length(L, 2)], Rs),
   Rs = [the(re_app([], [1], [1])), fail, exception(t), the(length([_, _], 2))],
   var(X), var(Y), var(L).
re_terms(S) :-
    T = f(A, g(B, A), [x, y, B]), S0 = h(T, T),
    term_variables(S0, Vs), length(Vs, NV),
    ( ground(S0) -> G = yes ; G = no ),
    copy_term(S0, C), C = h(C1, C2), ( C1 == C2 -> Sh = shared ; Sh = equal ),
    ( cyclic_term(f(A, A)) -> Cy = cyclic ; Cy = acyclic ),
    ( cyclic_term(S0) -> Cy2 = cyclic ; Cy2 = acyclic ),
    term_hash(f(a, [1, 2], "s"), H),
    V is (1+2)*(1+2) + (1+2),
    ( unify_with_occurs_check(Z, g(Z)) -> Oc = unified ; Oc = refused ),
    S = r(NV, G, Sh, Cy, Cy2, H, V, Oc).
:- re_terms(S), engines_run([re_terms(S1), re_terms(S2)], [the(re_terms(S1)), the(re_terms(S2))]),
   S = r(NV, G, _, Cy, Cy2, H, V, Oc),
   S1 = r(NV, G, _, Cy, Cy2, H, V, Oc), S2 = r(NV, G, _, Cy, Cy2, H, V, Oc).
:- length(Gs, 4), maplist(=((findall(I, between(1, 300, I), L), re_nrev(L, R), length(R, N))), Gs),
   engines_run(Gs, Rs), maplist(=(the((_, _, length(_, 300)))), Rs).

% call_without_side_effects/1 (2026-12-17): side effects raise
% permission_error(side_effect, Kind, PI); goals of library(engines) always
% run this way.  The lock is trailed: off after exit, on again on
% backtracking into the goal, restored after failure and exceptions.
:- use_module(library(gensym)).
:- dynamic(re_db/1).
re_se(G, K) :- catch(call_without_side_effects(G), error(permission_error(side_effect, K, _), _), true).
:- re_se(write(x), K), K == io.
:- re_se(nl, K), K == io.
:- re_se(format("~w", [x]), K), K == io.
:- re_se(with_output_to(atom(_), write(x)), K), K == io.
:- re_se(assertz(re_db(1)), K), K == database, \+ re_db(_).
:- re_se(retract(re_db(_)), K), K == database.
:- re_se(set_prolog_flag(double_quotes, codes), K), K == flag.
:- re_se(op(700, xfx, ===>), K), K == operator.
:- re_se(gensym(a, _), K), K == global_variable.
:- re_se(consult(nonexistent_file), K), K == loading.
:- re_se(halt, K), K == halt.
:- call_without_side_effects((format(atom(A), "~w-~q", [x, 'Y']), current_output(_),
                              findall(X, member(X, [1,2]), Xs), copy_term(f(_), _))),
   A == 'x-\'Y\'', Xs == [1,2].
:- call_without_side_effects(member(X, [a,b])), X == b, !.
:- findall(R, ( call_without_side_effects(member(_, [a,b])),
                catch((with_output_to(atom(_), write(x)), R = ok), error(_, _), R = err) ), Rs),
   Rs == [ok, ok].
:- findall(R, call_without_side_effects(( member(_, [a,b]),
                catch((with_output_to(atom(_), write(x)), R = ok), error(_, _), R = err) )), Rs),
   Rs == [err, err].
:- catch(call_without_side_effects(throw(x)), x, true), with_output_to(atom(A), write(y)), A == y.
:- \+ call_without_side_effects(fail), with_output_to(atom(A), write(y)), A == y.
:- engine_run(assertz(re_db(2)), R),
   R = exception(error(permission_error(side_effect, database, assertz/1), _)), \+ re_db(_).
:- engines_run([write(x), (atom_chars(A, [a,b]), term_to_atom(f(X, A), T))], Rs),
   Rs = [exception(error(permission_error(side_effect, io, _), _)), the((_, term_to_atom(_, T1)))],
   atom(T1).

% stopping engines (2026-12-18): time_limit(Seconds) for engine_run/3 and
% engines_run/3, first_solution/3 (as SWI).  A stopped engine raises
% Engine_stopped at its next call port; catch/3 does not intercept it.
re_loop :- re_loop.
re_cnt(N) :- N1 is N+1, re_cnt(N1).
:- engine_run(re_loop, R, [time_limit(0.05)]), R == time_limit_exceeded.
:- engines_run([re_loop, re_cnt(0), catch(re_loop, _, true), \+ re_loop, findall(_, re_loop, _),
                call_cleanup(re_loop, true)], Rs, [time_limit(0.1)]),
   maplist(==(time_limit_exceeded), Rs).
:- engines_run([X = 1, fail, throw(t)], Rs, [time_limit(10)]),
   Rs = [the(1 = 1), fail, exception(t)], var(X).
:- first_solution(X, [re_loop, X = a, re_cnt(0)], []), X == a.
:- \+ first_solution(_, [re_loop, fail], []).
:- first_solution(X, [re_loop, fail, X = b], [on_fail(continue)]), X == b.
:- \+ first_solution(_, [fail, fail], [on_fail(continue)]).
:- catch(first_solution(_, [re_loop, throw(oops)], []), E, true), E == oops.
:- first_solution(X, [throw(oops), (between(1, 20000, _), fail ; X = late)], [on_error(continue)]), X == late.
:- catch(first_solution(_, [re_loop, re_cnt(0)], [time_limit(0.05)]), E, true), E == time_limit_exceeded.
:- catch(engines_run([true], _, [bad_option]), error(domain_error(engine_option, bad_option), _), true).

% a pool of domains (2026-12-18): concurrent/3, concurrent_maplist/2..4 (as
% SWI): first solution of each call, bindings back; the first failure or
% error stops the pool.
re_sq(X, Y) :- Y is X*X.
re_add(X, Y, Z) :- Z is X+Y.
re_big_or_loop(X) :- ( X > 5 -> true ; X > 1 -> re_loop ; fail ).
:- numlist(1, 50, L), concurrent_maplist(re_sq, L, Ys), maplist(re_sq, L, Ys).
:- concurrent_maplist(atom, [a, b, c]), \+ concurrent_maplist(atom, [a, 1, c]).
:- catch(concurrent_maplist(re_sq, [1, a, 3], _), error(type_error(evaluable, a/0), _), true).
:- \+ concurrent_maplist(re_big_or_loop, [10, 3, 1, 20]).
:- concurrent_maplist(re_add, [1, 2, 3], [10, 20, 30], Zs), Zs == [11, 22, 33].
:- Zs = [_|_], concurrent_maplist(re_add, [1, 2], [3, 4], Zs), Zs == [4, 6].
:- \+ concurrent_maplist(re_add, [1, 2], [3], _).
:- concurrent_maplist(re_add, [], [], Zs), Zs == [].
:- concurrent(2, [X = 1, Y = f(Z), atom_length(abc, N)], []), X == 1, Y == f(Z), var(Z), N == 3.
:- catch(concurrent(0, [true], []), error(type_error(positive_integer, 0), _), true).

% M:G with an unknown module M under call_without_side_effects/1 or in an
% engine: same behaviour, but the module is not created (2026-12-18)
:- call_without_side_effects(re_nix1:atom_length(abc, N)), N == 3, \+ current_module(re_nix1).
:- catch(call_without_side_effects(re_nix2:foo), error(existence_error(procedure, re_nix2:foo/0), _), true),
   \+ current_module(re_nix2).
:- engine_run(re_nix3:atom_length(ab, N), R), R = the(_:atom_length(ab, 2)), \+ current_module(re_nix3).
:- re_nix4:atom_length(a, 1), current_module(re_nix4).

% engines alongside the caller (2026-12-18), as SWI's engine API:
% engine_create/3,4, engine_next/2, engine_next_reified/2, engine_post/2,3,
% engine_yield/1, engine_fetch/1 (waits), engine_self/1, engine_destroy/1,
% is_engine/1.
re_sum(S0, S) :- engine_fetch(T), ( T == stop -> S = S0 ; S1 is S0+T, engine_yield(S1), re_sum(S1, S) ).
:- engine_create(X, member(X, [a, b, c]), E), engine_next(E, A), engine_next(E, B), engine_next(E, C),
   \+ engine_next(E, _), \+ engine_next(E, _), engine_destroy(E), [A, B, C] == [a, b, c], \+ is_engine(E).
:- engine_create(X-Y, (member(X, [1, 2]), Y = f(_)), E),
   engine_next_reified(E, R1), engine_next_reified(E, R2), engine_next_reified(E, R3), engine_destroy(E),
   R1 = the(1-f(V1)), var(V1), R2 = the(2-f(_)), R3 == no.
:- engine_create(_, throw(oops), E), catch(engine_next(E, _), B, true), B == oops,
   engine_next_reified(E, R), R == exception(oops), engine_destroy(E).
:- engine_create(_, re_loop, E), engine_destroy(E), \+ is_engine(E).
:- engine_create(S, re_sum(0, S), E), engine_post(E, 5, R1), engine_post(E, 7, R2), engine_destroy(E),
   [R1, R2] == [5, 12].
:- engine_create(S, (engine_fetch(X), S = got(X)), E), engine_post(E, hello), engine_next(E, A), engine_destroy(E),
   A == got(hello).
:- engine_create(S, (engine_self(Me), S = Me), E), engine_next(E, A), engine_destroy(E), A == E.
:- engine_create(X, write(X), E),
   catch(engine_next(E, _), error(permission_error(side_effect, io, _), _), true), engine_destroy(E).
:- catch(engine_next(foo, _), error(type_error(engine, foo), _), true).
:- catch(engine_yield(x), error(permission_error(call, engine_only, _), _), true).
:- engine_create(X, member(X, [1, 2, 3]), E, [prefetch(0)]), engine_next(E, A), engine_destroy(E), A == 1.
:- engine_create(X, member(X, [1, 2, 3]), E, [prefetch(3)]), findall(Y, (between(1, 3, _), engine_next(E, Y)), L),
   engine_destroy(E), L == [1, 2, 3].
:- catch(engine_create(_, true, _, [bad]), error(domain_error(engine_option, bad), _), true).
% the caller goes on and may change the database meanwhile
:- dynamic(re_dyn/1).
:- engine_create(X, (between(1, 2000, _), fail ; X = done), E), assertz(re_dyn(1)), retract(re_dyn(1)),
   copy_term(f(A, A), C), C = f(P, Q), P == Q, engine_next(E, R), engine_destroy(E), R == done.

% limits (2026-12-18): engines_run/2 uses a pool, so any number of goals
% works; concurrent(N, ...) with more than OCaml's 128 domains runs with
% fewer; new predicates of the caller while an engine looks predicates up
re_mkg(X, (Y is X*2, Y > 0)).
:- numlist(1, 300, L), maplist(re_mkg, L, Gs), engines_run(Gs, Rs), length(Rs, 300),
   last(Rs, R), R = the((600 is 300*2, 600 > 0)).
:- numlist(1, 200, L), maplist(re_mkg, L, Gs), concurrent(200, Gs, []).
re_p0. re_p1. re_p2.
re_look(N) :- between(1, N, I), K is I mod 3, number_codes(K, Ks), atom_codes(KA, Ks),
              atom_concat(re_p, KA, F), G =.. [F], call(G), fail.
re_look(_).
:- engine_create(x, re_look(100000), E),
   \+ ( between(1, 3000, I), number_codes(I, Cs), atom_codes(A0, Cs), atom_concat(re_newp_, A0, F),
        H =.. [F], assertz(H), fail ),
   engine_next_reified(E, R), engine_destroy(E), R == the(x).
% flag cpu_count (2026-12-18): the default number of engines
re_inc(X, Y) :- Y is X + 1.
:- current_prolog_flag(cpu_count, C), integer(C), C >= 1, recommended_engines(C).
:- current_prolog_flag(cpu_count, C),
   set_prolog_flag(cpu_count, 1), recommended_engines(R),
   concurrent_maplist(re_inc, [1,2,3], Ys),
   set_prolog_flag(cpu_count, C), R == 1, Ys == [2,3,4].
:- catch(set_prolog_flag(cpu_count, 0), error(domain_error(flag_value, _), _), true).
:- catch(set_prolog_flag(cpu_count, x), error(domain_error(flag_value, _), _), true).
% a pool of more workers than cores: same results
:- numlist(1, 50, L), findall(re_inc(X, _), member(X, L), Gs), concurrent(100, Gs, []),
   findall(Y, member(re_inc(_, Y), Gs), Ys), numlist(2, 51, Ys).
% shared counters (2026-12-18): engines take pieces of work in turn
re_take(C, N, Is) :- findall(I, (repeat, shared_counter_next(C, I), (I >= N -> !, fail ; true)), Is).
:- shared_counter_create(C), shared_counter_next(C, A), shared_counter_next(C, B),
   shared_counter_destroy(C), A == 0, B == 1,
   catch(shared_counter_next(C, _), error(existence_error(shared_counter, _), _), true).
:- shared_counter_create(C),
   concurrent(3, [re_take(C, 300, I1), re_take(C, 300, I2), re_take(C, 300, I3)], []),
   shared_counter_destroy(C),
   append([I1, I2, I3], All), sort(All, S), length(All, 300), numlist(0, 299, S).
:- catch(shared_counter_next(foo, _), error(type_error(shared_counter, foo), _), true).
% shared_counter_add/2, shared_counter_value/2; concurrent/3 option monitor(Goal, Seconds)
:- shared_counter_create(C), shared_counter_add(C, 5), shared_counter_add(C, -2),
   shared_counter_value(C, V), shared_counter_next(C, I), shared_counter_value(C, V2),
   shared_counter_destroy(C), V == 3, I == 3, V2 == 4.
re_spin(C, 0) :- !, shared_counter_add(C, 1).
re_spin(C, N) :- N1 is N - 1, re_spin(C, N1).
re_seen(C, S) :- shared_counter_value(C, V), shared_counter_add(S, V).
:- shared_counter_create(C), shared_counter_create(S),
   concurrent(2, [re_spin(C, 2000000), re_spin(C, 2000000)], [monitor(re_seen(C, S), 0.001)]),
   shared_counter_value(C, V), shared_counter_value(S, Seen),
   shared_counter_destroy(C), shared_counter_destroy(S), V == 2, integer(Seen).
