/*  Parallel demos and scaling tests for library(engines) and
    library(clpz_parallel).

    Run from the repository root:

        ./MI_Pl.opt bench/parallel/demo.pl           % then: ?- demo.
        ./MI_Pl.opt --goal "['bench/parallel/demo'], demo, halt"

    or a single part: ?- demo(scaling).   (see demo/1 below for the parts)
    Quick run (smaller sizes): ?- quick, demo.

    Each part prints wall-clock times, the speedup over one engine, and
    checks that the parallel results equal the sequential ones ("ok").
    The worker counts tried are 1, 2, 4, ..., up to C, the default number
    of engines (recommended_engines/1, the flag cpu_count: at first the
    number of performance cores, else of cores) and C itself; for labeling_split (part 3), which
    starts one engine per part, also 2*C (with a warning): more domains
    than cores slow OCaml 5 down (a minor collection waits for every
    domain, also one the OS has descheduled).  A pool (concurrent/3,
    findall_split) takes no more workers than there are cores.

    Things to try:
      - MI_MINOR_HEAP_WORDS=4194304 ./MI_Pl.opt ...   (engines get at least
        1M words of minor heap; more can scale better, see the doc
        Multicore_Bestandsaufnahme, "Minor-Heap")
      - ?- set_prolog_flag(cpu_count, 10), demo.   (more engines by
        default, e.g. also the efficiency cores of a Mac with 8 performance
        and 2 efficiency cores)
      - jitted: the demos call mi_jit:compile_all/0 first if JIT is available
        (engines cannot compile while they run, so it happens up front).
*/

:- use_module(library(engines)).
:- use_module(library(clpz)).
:- use_module(library(clpz_parallel)).
:- use_module(library(lists)).
:- use_module(library(between)).
:- use_module(library(compat)).      % forall/2

:- discontiguous(demo/1).

:- dynamic(scale/1).
scale(1.0).                     % quick/0 sets 0.25

quick :- retractall(scale(_)), assertz(scale(0.25)).

% (library(pairs) of MI has no pairs_keys_values/3)
pkv([], [], []).
pkv([K-V|KVs], [K|Ks], [V|Vs]) :- pkv(KVs, Ks, Vs).

sized(N0, N) :- scale(S), N is max(1, round(N0 * S)).

demo :-
    cores(C), format("engines by default (recommended_engines/1, flag cpu_count): ~w~n", [C]),
    maybe_jit,
    forall(member(P, [scaling, granularity, clpz_split, clpz_all, portfolio,
                      first_solution, engines, stop]),
           demo(P)).

maybe_jit :-
    (   catch(mi_jit:compile_all, E, (print_message(informational, format("no JIT: ~q", [E])), fail))
    ->  format("JIT: on~n", [])
    ;   format("JIT: off~n", [])
    ).

cores(C) :- recommended_engines(C).

% the worker counts to try: 1, 2, 4, 8, ... below C (recommended_engines),
% C, and, for engines that each get a domain (Kind = each), 2*C: more
% engines than cores, for comparison.  (A pool, Kind = pool, takes no more
% workers than cores: 2*C would run as many as cores.)
workers(Kind, Ws) :-
    cores(C),
    findall(W, (between(0, 10, K), W is 1 << K, W < C), Ws0),
    (   Kind == each
    ->  C2 is 2 * C, append(Ws0, [C, C2], Ws1)
    ;   append(Ws0, [C], Ws1)
    ),
    sort(Ws1, Ws).

wall(Goal, Ms) :-
    statistics(walltime, [T0|_]),
    call(Goal),
    statistics(walltime, [T1|_]),
    Ms is T1 - T0.

header(Title) :- format("~n=== ~w ===~n", [Title]).

row(W, Ms, Ms1, Ok) :-
    Sp is Ms1 / max(1, Ms),
    format("  ~t~w~6| engines ~t~w~16| ms   speedup ~2f   ~w~n", [W, Ms, Sp, Ok]).

% run Goal (which binds Result) with each worker count W (Goal called
% with W), compare the results with the one of W = 1
scale_table(Goal) :-
    scale_table(pool, Goal).

scale_table(Kind, Goal) :-
    workers(Kind, Ws),
    Ws = [W1|_],
    call(Goal, W1, R1, Ms1),
    row(W1, Ms1, Ms1, ok),
    forall(( member(W, Ws), W > W1 ),
           ( call(Goal, W, R, Ms),
             ( R == R1 -> Ok = ok ; Ok = 'DIFFERENT RESULT' ),
             row(W, Ms, Ms1, Ok) )).

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% 1. scaling: equal CPU-bound tasks (naive reverse), a pool of W engines

nrev([], []).
nrev([X|Xs], R) :- nrev(Xs, R0), append(R0, [X], R).

nrev_task(N, I, R) :-
    numlist(1, 30, L),
    ( between(1, N, _), nrev(L, _), fail ; true ),
    R is I * 2.

demo(scaling) :-
    header('1. scaling: 64 equal tasks (nrev), concurrent/3 with W engines'),
    sized(4000, N),
    scale_table(scaling_run(N)).

scaling_run(N, W, R, Ms) :-
    numlist(1, 64, Is),
    findall(nrev_task(N, I, X)-X, member(I, Is), GXs),
    pkv(GXs, Gs, R),
    wall(concurrent(W, Gs, []), Ms).

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% 2. granularity: the same total work, cut into more and smaller tasks

demo(granularity) :-
    header('2. granularity: same total work, all cores, tasks of different size'),
    cores(C),
    sized(256000, Total),
    format("  (maplist = one engine, no copying)~n", []),
    forall(member(K, [8, 64, 512, 4096]),
           ( N is max(1, Total // K),
             numlist(1, K, Is),
             findall(nrev_task(N, I, X)-X, member(I, Is), GXs),
             pkv(GXs, Gs, Xs),
             wall(maplist(call, Gs), Ms1),
             copy_term(Gs-Xs, Gs2-Xs2),
             wall(concurrent(C, Gs2, []), Msc),
             ( Xs == Xs2 -> Ok = ok ; Ok = 'DIFFERENT RESULT' ),
             Sp is Ms1 / max(1, Msc),
             format("  ~t~w~6| tasks of ~t~w~20| nrev: maplist ~t~w~38| ms, concurrent ~t~w~56| ms   speedup ~2f   ~w~n",
                    [K, N, Ms1, Msc, Sp, Ok]) )).

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% clpz models

queens(N, Qs) :- length(Qs, N), Qs ins 1..N, safe(Qs).
safe([]).
safe([Q|Qs]) :- noattack(Q, Qs, 1), safe(Qs).
noattack(_, [], _).
noattack(Q, [Q1|Qs], D) :- Q #\= Q1, abs(Q - Q1) #\= D, D1 is D + 1, noattack(Q, Qs, D1).

% 3. first solution, the domain of the first queen split into W parts
demo(clpz_split) :-
    header('3. clpz: first N-queens solution, labeling_split/4 with W parts'),
    sized(28, N0), N is max(8, N0),
    format("  N = ~w, leftmost (sequential time below is W = 1)~n", [N]),
    scale_table(each, split_run(N)).

split_run(N, W, valid, Ms) :-
    wall(labeling_split(queens(N, Qs), Qs, [], W), Ms),
    \+ \+ (queens(N, Q2), Q2 = Qs, label(Q2)).

% 4. all solutions: findall_split/6, 4*W parts searched by a pool of W engines
demo(clpz_all) :-
    header('4. clpz: all N-queens solutions, findall_split, 4*W parts, W engines'),
    sized(12, N0), N is max(8, N0),
    format("  N = ~w; results compared in order~n", [N]),
    scale_table(all_run(N)).

% findall_split/6 with 4*W parts (fewer values of the first queen than
% parts: split by the first queens), its pool of W engines (flag cpu_count)
all_run(N, W, L, Ms) :-
    P is 4 * W,
    current_prolog_flag(cpu_count, C),
    setup_call_cleanup(set_prolog_flag(cpu_count, W),
                       wall(findall_split(Qs, queens(N, Qs), Qs, [], P, L), Ms),
                       set_prolog_flag(cpu_count, C)).

% 5. portfolio: strategies race, the first solution wins
demo(portfolio) :-
    header('5. clpz: labeling_portfolio/3, strategies racing'),
    sized(70, N0), N is max(20, N0),
    Strats = [[ff], [ffc], [min], [max, down], [leftmost], [bisect]],
    format("  N = ~w queens; each strategy alone (time limit 5 s):~n", [N]),
    forall(member(S, Strats),
           ( wall(engine_run((queens(N, Qs), labeling(S, Qs)), R, [time_limit(5)]), Ms),
             ( R = the(_) -> Res = solved ; Res = R ),
             format("    ~w~t~22| ~w ms  ~w~n", [S, Ms, Res]) )),
    wall(labeling_portfolio(queens(N, Q2), Q2, Strats), Msp),
    format("  portfolio of all ~w: ~w ms~n", [Strats, Msp]).

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% 6. first_solution/3 with goals of very different speed

slow_search(N, X) :- numlist(1, 30, L), ( between(1, N, _), nrev(L, _), fail ; true ), X = found(N).
loop :- loop.

demo(first_solution) :-
    header('6. first_solution/3: the fastest of several goals wins'),
    sized(40000, N),
    N1 is N // 8,
    wall(slow_search(N1, _), Ms1),
    format("  the fast goal alone: ~w ms~n", [Ms1]),
    wall(first_solution(X, [loop, slow_search(N, X), slow_search(N1, X), loop], []), Ms),
    format("  first_solution with it among 2 endless loops and a slow goal: ~w ms -> ~w~n", [Ms, X]).

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% 7. engines beside the caller: producers and a mailbox

% an engine that answers requests: square of each posted number
squarer(S) :- engine_fetch(X), ( X == stop -> S = done ; S0 is X * X, engine_yield(S0), squarer(S) ).

start_search(N, E) :- engine_create(R, slow_search(N, R), E).

% a lazy generator of primes
nat(N, N).
nat(N0, N) :- N1 is N0 + 1, nat(N1, N).
prime(P) :- nat(2, P), P1 is P - 1, \+ (between(2, P1, D), D * D =< P, P mod D =:= 0).

demo(engines) :-
    header('7. engines beside the caller: background work, generators, mailbox'),
    cores(C), K is max(1, C - 1),       % with the caller: one per core (more domains than cores slow OCaml 5 down a lot)
    sized(20000, N),
    % background: K engines compute while the caller computes too
    wall(( length(Es, K),
           maplist(start_search(N), Es),
           slow_search(N, _),
           maplist(engine_next, Es, _),
           maplist(engine_destroy, Es) ), Msp),
    K1 is K + 1,
    wall(( between(1, K1, _), slow_search(N, _), fail ; true ), Mss),
    Sp is Mss / max(1, Msp),
    format("  ~w equal tasks: caller + ~w engines ~w ms, one after the other ~w ms   speedup ~2f~n",
           [K1, K, Msp, Mss, Sp]),
    % a generator
    engine_create(P, prime(P), G),
    findall(P, (between(1, 10, _), engine_next(G, P)), Ps),
    engine_destroy(G),
    format("  generator engine, first 10 primes: ~w~n", [Ps]),
    % mailbox
    engine_create(S, squarer(S), Sq),
    findall(Y, (member(X, [3, 4, 12]), engine_post(Sq, X, Y)), Ys),
    engine_destroy(Sq),
    format("  mailbox engine, squares of [3,4,12]: ~w~n", [Ys]).

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% 8. stopping: time limits, side effects

demo(stop) :-
    header('8. stopping and the side-effect lock'),
    cores(C),
    length(Gs, C), maplist(=(loop), Gs),
    wall(engines_run(Gs, Rs, [time_limit(0.5)]), Ms),
    sort(Rs, U),
    format("  ~w endless loops, time_limit(0.5): ~w ms -> ~w~n", [C, Ms, U]),
    engine_run(write(hello), R1),
    format("  write/1 in an engine: ~q~n", [R1]),
    engine_run(assertz(foo(1)), R2),
    format("  assertz/1 in an engine: ~q~n", [R2]).
