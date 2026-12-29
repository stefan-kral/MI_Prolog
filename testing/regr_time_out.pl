% -*- prolog -*-
% time_out/3: the alarm is taken at a call port or a redo, not in the middle
% of an update of the engine (it used to leave e.g. a half-filled table of
% copy_term/2 behind: later copies got wrong variables); goals that run in
% engines are stopped too.

:- use_module(library(lists)).
:- use_module(library(between)).
:- use_module(library(timeout)).
:- use_module(library(engines)).

loop :- loop.
:- dynamic(fact/2).

to(G) :- time_out(G, 20, R), R == time_out.

:- to(loop), to((repeat, fail)), to(\+ \+ loop), to(catch(loop, _, true)).
:- to((member(a, L), L == 0)), to(findall(X, member(X, _), _)), to((length(L, _), fail)).
:- X = f(Y), \+ \+ ( to((Y = 1, loop)), var(Y) ), X = f(2).
:- time_out(true, 1000, R), R == success.
:- \+ time_out(fail, 1000, _).
:- findall(X-R, time_out(member(X, [a, b]), 1000, R), L), L == [a-success, b-success].
:- findall(x, time_out(call_cleanup(loop, assertz(fact(cleanup, 1))), 20, _), [x]), retract(fact(cleanup, 1)).

% one long step of a built-in: no port, no redo
:- to(numlist(1, 30000000, _)).

% many alarms while terms are copied, facts asserted, solutions sorted
term(f(A, B, g(C, A), [B, C, D], D)).
busy(1) :- repeat, term(T), copy_term(T, _), fail.
busy(2) :- findall(T, (repeat, term(T)), _).
busy(3) :- repeat, term(T), assertz(fact(T, x)), retract(fact(_, _)), fail.
busy(4) :- length(L, 2000), repeat, copy_term(L, _), fail.
busy(5) :- repeat, setof(X-Y, member(X-Y, [_-2, _-1, a-_]), _), fail.

intact :-
    length(L, 2000), copy_term(L, L1), sort(L1, L2), length(L2, 2000), L = L1,
    term(T), copy_term(T, C), T = f(1, 2, _, _, 4), C = f(A, B, g(C1, A1), [B1, C2, D1], D),
    var(A), var(B), var(C1), var(D), A == A1, B == B1, C1 == C2, D == D1,
    term_variables(C, Vs), length(Vs, 4),
    retractall(fact(_, _)), assertz(fact(p(X, Y, X), Y)),
    fact(p(X1, Y1, X2), Y2), X1 == X2, Y1 == Y2, X1 \== Y1.

rounds(0) :- !.
rounds(N) :-
    K is N mod 5 + 1, Ms is 1 + N mod 7,
    time_out(busy(K), Ms, R), R == time_out,
    intact, N1 is N-1, rounds(N1).
:- rounds(150).

% goals in engines
:- to(engine_run(loop, _)), to(engines_run([loop, loop], _)), to(concurrent(2, [loop, loop], [])).
:- to(first_solution(_, [loop, loop], [])), to(engine_run(loop, _, [time_limit(10)])).
:- to(concurrent(2, [loop, loop], [monitor(true, 0.005)])).
:- time_out(engine_run(member(X, [a, b]), R), 5000, S), S == success, R = the(_).
:- to(loop), intact.
% waiting for an engine: only the waiting ends, the answer can be asked for again
:- engine_create(X, (between(1, 15000000, Y), Y >= 15000000, X = Y), E), to(engine_next(E, _)), engine_next(E, A),
   engine_destroy(E), A == 15000000.
:- engine_create(x, loop, E), to(engine_next(E, _)), engine_destroy(E), \+ is_engine(E).
:- findall(x, (between(1, 50, _), engine_create(x, loop, E), engine_destroy(E)), L), length(L, 50).
