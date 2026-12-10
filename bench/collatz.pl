% Longest Collatz chain for a start value up to N (integers only).
% benchmark/2 returns best(Start, Steps).
%
% Written with guard clauses (Test, !, ...) on purpose: the JIT turns them
% into a plain match.  The same test in an if-then-else currently pushes a
% choicepoint and binds the result through pl_unify (about 1.3x instead of
% 10x over the interpreter, 10 Dec 2026).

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
	N mod 2 =:= 0, !,
	K1 is K0 + 1,
	N1 is N // 2,
	steps(N1, K1, K).
steps(N, K0, K) :-
	K1 is K0 + 1,
	N1 is 3 * N + 1,
	steps(N1, K1, K).
