% -*- prolog -*-
% The example programs of https://github.com/triska/clpz (in
% testing/clpz_examples/, see its README): their documented queries, with
% the answers of SWI-Prolog's clpfd (checked once; they agree with the
% comments in the files).  jit_diff runs this file interpreted and jitted.
% Larger instances: bench/clpz/.
%
% The programs are loaded with ensure_loaded/1 (a declaration for
% jit_rerun: re-consulting would replace the jitted code).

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
:- ensure_loaded('testing/clpz_examples/workshops.pl').
:- ensure_loaded('testing/clpz_examples/loadbalance.pl').
:- ensure_loaded('testing/clpz_examples/jobshop.pl').

% n_factorial/2: all directions
:- n_factorial(47, F), F == 258623241511168180642964355153611979969197632389120000000000.
:- findall(N, n_factorial(N, 1), Ns), Ns == [0, 1].
:- findnsols(4, N-F, n_factorial(N, F), L), !, L == [0-1, 1-1, 2-2, 3-6].
:- n_factorial(N, 120), N == 5.
:- \+ n_factorial(_, 7).

% sendmory: propagation alone fixes S, M, O; labeling gives the one solution
:- puzzle([S|_]+[M,O|_]=_), S == 9, M == 1, O == 0.
:- findall(As+Bs=Cs, (puzzle(As+Bs=Cs), label(As), label(Bs), label(Cs)), L),
   L == [[9,5,6,7]+[1,0,8,5]=[1,0,6,5,2]].

% n_queens
:- findnsols(3, Qs, (n_queens(8, Qs), labeling([ff], Qs)), L), !,
   L == [[1,5,8,6,3,7,2,4], [1,6,8,3,7,4,2,5], [1,7,4,6,8,2,5,3]].
:- findall(Qs, (n_queens(8, Qs), label(Qs)), L), length(L, 92).
:- once((n_queens(40, Qs), labeling([ff], Qs))),
   Qs == [1,3,5,26,33,4,28,7,34,29,17,24,6,30,39,25,8,35,23,27,31,12,9,38,40,37,21,36,32,10,15,13,18,22,2,14,20,11,16,19].

% sudoku
:- problem(1, Rows), sudoku(Rows), maplist(labeling([ff]), Rows),
   Rows == [[1,5,6,8,9,4,3,2,7],[9,2,8,7,3,1,4,5,6],[4,7,3,2,6,5,9,1,8],
            [3,6,2,4,1,7,8,9,5],[7,8,9,3,5,2,6,4,1],[5,1,4,9,8,6,2,7,3],
            [8,3,1,5,4,9,7,6,2],[6,9,7,1,2,3,5,8,4],[2,4,5,6,7,8,1,3,9]].

% magic_square
:- findall(S, (magic_square(3, S), append(S, Vs), label(Vs)), L), length(L, 8),
   L = [[[2,7,6],[9,5,1],[4,3,8]], [[2,9,4],[7,5,3],[6,1,8]], [[4,3,8],[9,5,1],[2,7,6]]|_].
:- once((magic_square(4, S), append(S, Vs), label(Vs))),
   S == [[1,2,15,16],[12,14,3,5],[13,7,10,4],[8,11,6,9]].
:- findnsols(2, N-S, (magic_square(N, S), append(S, Vs), label(Vs)), L), !,
   L == [0-[], 1-[[1]]].

% magic_hexagon (all 12 solutions: bench/clpz/)
:- findnsols(3, Vs, (magic_hexagon(Vs), labeling([ff], Vs)), L), !,
   L == [[3,17,18,19,7,1,11,16,2,5,6,9,12,4,8,14,10,13,15],
         [3,19,16,17,7,2,12,18,1,5,4,10,11,6,8,13,9,14,15],
         [9,11,18,14,6,1,17,15,8,5,7,3,13,4,2,19,10,12,16]].

% knight_tour (closed tours: circuit/1)
:- findnsols(2, N, n_tour(N, _), Ns), !, Ns == [0, 6].
:- once((n_tour(6, Ts), maplist(label, Ts))),
   Ts == [[9,10,7,8,16,17],[15,19,5,6,3,4],[2,1,26,12,21,29],
          [32,31,25,18,34,11],[14,13,35,36,33,22],[27,28,20,30,24,23]].
:- once((n_tour(6, Ts), append(Ts, Vs), labeling([ff], Vs))),
   Ts == [[9,13,11,8,16,10],[3,19,17,2,24,4],[26,1,7,12,6,5],
          [32,33,25,35,34,28],[14,15,31,36,18,22],[20,21,29,30,27,23]].
:- once((n_tour(8, Ts), append(Ts, Vs), label(Vs))),
   Ts == [[11,12,9,10,15,16,13,14],[19,20,5,6,3,4,21,22],[2,1,25,26,27,7,8,30],
          [35,36,17,18,23,40,37,38],[43,28,29,42,54,44,24,46],[58,57,49,34,60,61,32,31],
          [59,33,41,62,63,64,45,39],[51,52,53,50,55,56,48,47]].
:- once((n_tour(6, Ts), maplist(label, Ts))), with_output_to(atom(A), print_tour(Ts)),
   A == '  1 30 25  6  3 32\n 26  7  2 31 24  5\n 29 36 27  4 33 16\n  8 19 34 15 12 23\n 35 28 21 10 17 14\n 20  9 18 13 22 11\n'.

% tasks (cumulative/2, labeling with min/1)
:- findnsols(3, Starts-End, (tasks(_, Starts, End), labeling([min(End)], Starts)), L), !,
   L == [[0,0,4,3]-6, [0,2,0,3]-6, [3,0,4,0]-6].
:- once((tasks(Ts, Starts, End), labeling([min(End)], Starts))),
   Ts = [task(0,3,3,1,_), task(0,4,4,1,_), task(4,2,6,1,_), task(3,3,6,1,_)].

% assign (element/3, all_different/1, sum/3, labeling with min/1); costs
% as with SWI clpfd
:- cost_matrix(6, Rows), once(assign(Rows, Ts, Total)), Total == 111, Ts == [4,6,2,5,3,1].
:- cost_matrix(8, Rows), once(assign(Rows, _, Total)), Total == 154.

% tab_queens (tuples_in/2 for every pair of queens)
:- all(queens_tab, 6, C), C == 4.
:- all(queens_tab, 8, C), C == 92.
:- all(queens_arith, 8, C), C == 92.

% workshops (nvalue/2 with labeling([max(K)], ...); the reified
% decomposition agrees)
:- workshops(nvalue, 20, 12, 1, K), K == 12.
:- workshops(decomp, 20, 12, 1, K), K == 12.
:- workshops(nvalue, 60, 36, 2, K), K == 32.
% nvalue/2's upper bound does not count the fixed values twice
:- A in 1..2, B in 1..2, nvalue(N, [A,B,1,2]), N == 2.

% maximum/2, minimum/2 (SICStus-style)
conj_member(G, (A, B)) :- !, ( conj_member(G, A) ; conj_member(G, B) ).
conj_member(G, G0) :- G == G0.
:- maximum(M, [3,7,2]), M == 7.
:- minimum(M, [3,7,2]), M == 2.
:- \+ maximum(_, []).
:- X in 1..5, Y in 3..8, Z in 0..2, maximum(M, [X,Y,Z]), fd_dom(M, D), D == 3..8,
   M #=< 4, fd_dom(X, DX), DX == 1..4, fd_dom(Y, DY), DY == 3..4.
:- X in 1..3, Y in 5..6, maximum(M, [X,Y]), fd_dom(M, D), D == 5..6,
   copy_term([M,X,Y], [M1,X1,Y1], Gs), conj_member(clpz:maximum(M1,[X1,Y1]), Gs).
:- X in 0..9, Y in 0..9, maximum(5, [X,Y]), X #\= 5, Y == 5.
:- X in 1..5, Y in 3..8, minimum(M, [X,Y]), M #>= 4, fd_dom(X, DX), DX == 4..5.
:- X in 0..9, maximum(X, [X, 4]), fd_dom(X, D), D == 4..9.
% loadbalance: maximum/2 and the decomposition agree
:- balance(maximum, 10, 3, M), M == 47.
:- balance(decomp, 10, 3, M), M == 47.

% serialized/2 (one native propagator; the clpz docs' example)
:- length(Vs, 3), Vs ins 0..3, serialized(Vs, [1,2,3]),
   findall(Vs, label(Vs), L), L == [[0,1,3],[2,0,3]].
:- X in 3..9, serialized([X,X], [1,4]), X #\= 6, \+ label([X]).
:- A in 0..10, B in 0..10, serialized([A,B], [5,5]), A #< 3, fd_dom(B, D), D == 5..10.
% jobshop
:- jobshop(4, 4, E), E == 24.
:- jobshop(6, 6, E), E == 49.
