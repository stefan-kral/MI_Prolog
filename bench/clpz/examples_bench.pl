/*  clpz benchmark over the example programs in testing/clpz_examples/.

    Run from the repository root (MI finds library/ relative to the cwd):

        ./MI_Pl.opt --goal "['bench/clpz/examples_bench'], run(plain), halt"

    Mode: plain  -- interpreted
          user   -- mi_jit:compile_all (user code only)
          clpz   -- mi_jit:compile_all, then mi_jit:compile_all(clpz) (library clpz jitted too)

    Output lines: "Mode Workload Milliseconds" (CPU time, statistics(runtime)),
    then "Mode compile Milliseconds" (time spent in the jit calls).
    Use bench/clpz/run.sh to run all modes.
*/

:- ensure_loaded('testing/clpz_examples/n_factorial.pl').
:- ensure_loaded('testing/clpz_examples/sendmory.pl').
:- ensure_loaded('testing/clpz_examples/n_queens.pl').
:- ensure_loaded('testing/clpz_examples/sudoku.pl').
:- ensure_loaded('testing/clpz_examples/magic_square.pl').
:- ensure_loaded('testing/clpz_examples/magic_hexagon.pl').
:- ensure_loaded('testing/clpz_examples/knight_tour.pl').
:- ensure_loaded('testing/clpz_examples/tasks.pl').
:- ensure_loaded('testing/clpz_examples/assign.pl').
:- ensure_loaded('testing/clpz_examples/tab_queens.pl').
:- ensure_loaded('bench/gcc/gcc_bench.pl').
:- ensure_loaded('testing/clpz_examples/workshops.pl').
:- ensure_loaded('testing/clpz_examples/loadbalance.pl').
:- ensure_loaded('testing/clpz_examples/jobshop.pl').
:- use_module(library(lists)).
:- use_module(library(between)).
:- use_module(library(compat)).

%  w(Name): one workload; each checks its answer, so a wrong result fails.

w(factorial)     :- forall(between(1, 20, _), (n_factorial(N, 3628800), N == 10)).
w(sendmory)      :- forall(between(1, 100, _),
                           findall(A+B=C, (puzzle(A+B=C), label(A), label(B), label(C)), [_])).
w(queens_ff)     :- forall(member(N, [40,60,80]), once((n_queens(N, Qs), labeling([ff], Qs)))).
w(queens8_all)   :- findall(x, (n_queens(8, Qs), label(Qs)), L), length(L, 92).
w(sudoku)        :- forall(between(1, 5, _),
                           (problem(1, Rows), sudoku(Rows), maplist(labeling([ff]), Rows))).
w(magic_square3) :- forall(between(1, 5, _),
                           (findall(S, (magic_square(3, S), append(S, Vs), label(Vs)), L), length(L, 8))).
w(magic_square4) :- once((magic_square(4, S), append(S, Vs), label(Vs))).
w(magic_hexagon) :- findnsols(3, Vs, (magic_hexagon(Vs), labeling([ff], Vs)), L), !, length(L, 3).
w(knight6_ff)    :- once((n_tour(6, Ts), append(Ts, Vs), labeling([ff], Vs))).
w(knight8)       :- once((n_tour(8, Ts), append(Ts, Vs), label(Vs))).
% ff on the knight's tour: until 950da1d (list_vars/2 reversed the list)
% 8x8 took 37 s instead of 0.04 s
w(knight_ff)     :- forall(member(N, [8,10,12]), once((n_tour(N, Ts), append(Ts, Vs), labeling([ff], Vs)))).
w(tasks)         :- forall(between(1, 5, _),
                           once((tasks(_, Starts, End), labeling([min(End)], Starts), End == 6))).
w(assign10)      :- cost_matrix(10, Rows), once(assign(Rows, _, Total)), Total == 105.
w(assign12)      :- cost_matrix(12, Rows), once(assign(Rows, _, Total)), Total == 133.
w(tab_queens8)   :- all(queens_tab, 8, C), C == 92.
w(tab_queens9)   :- all(queens_tab, 9, C), C == 352.
w(gcc_perm14)    :- gcc_w(perm(14,2), gcc).
w(gcc_magic40)   :- gcc_w(magic(40), gcc).
w(gcc_matrix20)  :- gcc_w(matrix(20,4), gcc).
w(gccv_magic40)  :- gcc_w(magic(40), gcc_value).
w(gccd_perm14)   :- gcc_w(perm(14,2), decomp).

% (ws_dec30 first: SWI has no nvalue/2, Scryer's takes minutes on ws_nv*)
w(ws_nv40)       :- workshops(nvalue, 40, 24, 1, K), K == 24.
w(ws_nv60)       :- workshops(nvalue, 60, 36, 2, K), K == 32.
w(ws_dec30)      :- workshops(decomp, 30, 18, 1, K), K == 18.

w(lb_dec14)      :- balance(decomp, 14, 4, M), M == 41.
w(lb_max14)      :- balance(maximum, 14, 4, M), M == 41.   % SWI, Scryer: no maximum/2

w(jobshop6)      :- jobshop(6, 6, E), E == 49.
w(jobshop8)      :- jobshop(8, 6, E), E == 53.

% bench/gcc/gcc_bench.pl: solve and check (its own harness: bench/gcc/run_*.pl)
gcc_w(P, V) :- solve(P, V, R), check(P, R).

workloads([factorial, sendmory, queens_ff, queens8_all, sudoku, magic_square3,
           magic_square4, magic_hexagon, knight6_ff, knight8, knight_ff, tasks, assign10, assign12,
           tab_queens8, tab_queens9,
           gcc_perm14, gcc_magic40, gcc_matrix20, gccv_magic40, gccd_perm14,
           ws_dec30, ws_nv40, ws_nv60, lb_dec14, lb_max14, jobshop6, jobshop8]).

time(G, T) :- statistics(runtime, [T0,_]), call(G), statistics(runtime, [T1,_]), T is T1 - T0.

run(Mode) :- workloads(Ws), run(Mode, Ws).

run(Mode, Ws) :-
    (  Mode == plain -> Tc = 0
    ;  statistics(runtime, [C0,_]),
       (  Mode == user -> mi_jit:compile_all ; mi_jit:compile_all, M = clpz, mi_jit:compile_all(M) ),
       statistics(runtime, [C1,_]), Tc is C1 - C0
    ),
    forall(member(W, Ws),
           (  catch(time(w(W), T), _, fail)   % e.g. SWI: no nvalue/2
           -> format("~w ~w ~w~n", [Mode, W, T])
           ;  format("~w ~w FAILED~n", [Mode, W])
           )),
    format("~w compile ~w~n", [Mode, Tc]).
