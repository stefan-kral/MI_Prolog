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
