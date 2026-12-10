% Longest Collatz chain for a start value up to N (integers only) -- as
% collatz.pl, but steps/3 with an if-then-else instead of guard clauses.
% benchmark/2 returns best(Start, Steps).
%
% The JIT makes the if-then-else an OCaml if (a pure condition: no
% choicepoint) and N1 a let-bound value of it (both branches is/2 of N1, its
% first occurrence): no fresh variable, no pl_unify (jit_sync_ite).

data(100000).

benchmark(N, best(Start, Steps)) :-
	longest(1, N, 1, 0, Start, Steps).

longest(I, N, B, S, B, S) :- I > N, !.
longest(I, N, B0, S0, B, S) :-
	steps(I, 0, K),
	I1 is I + 1,
	better(K, S0, I, B0, K1, B1),
	longest(I1, N, B1, K1, B, S).

better(K, S0, I, _, K, I) :- K > S0, !.
better(_, S0, _, B0, S0, B0).

steps(1, K, K) :- !.
steps(N, K0, K) :-
	K1 is K0 + 1,
	( N mod 2 =:= 0 -> N1 is N // 2 ; N1 is 3 * N + 1 ),
	steps(N1, K1, K).
