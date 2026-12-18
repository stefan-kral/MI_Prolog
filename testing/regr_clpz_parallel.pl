% library(clpz_parallel) (2026-12-18): clpz search in several engines.
:- use_module(library(clpz_parallel)).
:- use_module(library(clpz)).
:- use_module(library(lists)).
rcp_queens(N, Qs) :- length(Qs, N), Qs ins 1..N, rcp_safe(Qs).
rcp_safe([]).
rcp_safe([Q|Qs]) :- rcp_noatt(Q, Qs, 1), rcp_safe(Qs).
rcp_noatt(_, [], _).
rcp_noatt(Q, [Q1|Qs], D) :- Q #\= Q1, abs(Q-Q1) #\= D, D1 is D+1, rcp_noatt(Q, Qs, D1).
rcp_valid(N, Qs) :- \+ \+ (rcp_queens(N, Qs), label(Qs)).
% all solutions, same order as sequentially
:- findall(Q, (rcp_queens(7, Q), label(Q)), A), findall_split(Q, rcp_queens(7, Q), Q, [], B), A == B.
:- findall_split(Q, rcp_queens(8, Q), Q, [], 3, B), length(B, 92).
:- findall_split(Q, rcp_queens(3, Q), Q, [], B), B == [].
% first solution, split or portfolio
:- labeling_split(rcp_queens(10, Q), Q, []), rcp_valid(10, Q).
:- labeling_split(rcp_queens(10, Q), Q, [ff], 5), rcp_valid(10, Q).
:- \+ labeling_split(rcp_queens(3, Q), Q, []).
:- labeling_portfolio(rcp_queens(12, Q), Q, [[leftmost], [ff], [ffc, down]]), rcp_valid(12, Q).
% split finer than the first variable (2026-12-18): fewer values than parts
:- findall(Q, (rcp_queens(6, Q), label(Q)), A), findall_split(Q, rcp_queens(6, Q), Q, [], 40, B), A == B.
:- findall(Q, (rcp_queens(9, Q), label(Q)), A), findall_split(Q, rcp_queens(9, Q), Q, [], 30, B), A == B.
:- clpz_parallel:split_parts(user:rcp_queens(12, Q), Q, 40, P), length(P, 40), P = [prefixes(_)|_].
:- findall_split(X, X in 1..3, [X], [], 10, B), B == [1,2,3].
:- labeling_split(rcp_queens(5, Q), Q, [], 8), rcp_valid(5, Q).
:- clpz_parallel:groups([1,2,3,4,5,6,7], 3, G), G == [[1,2,3],[4,5],[6,7]].
:- clpz_parallel:groups([1,2], 5, G), G == [[1],[2]].
% countall_split (2026-12-18): the number of solutions, only counts copied back
:- countall_split(rcp_queens(8, Q), Q, [], N), N == 92.
:- countall_split(rcp_queens(9, Q), Q, [], 40, N), N == 352.
:- countall_split(rcp_queens(6, Q), Q, [enum], 40, N), N == 4.
:- countall_split(rcp_queens(3, Q), Q, [], N), N == 0.
:- countall_split(X in 1..5, [X], [], 3, N), N == 5.
:- countall_split(rcp_queens(10, Q), Q, [ff], 500, N), N == 724.
:- countall_split(rcp_queens(10, Q), Q, [], 1, N), N == 724.
:- countall_split(rcp_queens(8, Q), Q, [], 16, N, [progress(10)]), N == 92.
