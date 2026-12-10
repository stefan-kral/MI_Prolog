% Permutation sort, once as generate-and-test and once with the test
% suspended by freeze/2 before the generator runs (test-while-generate).
% Same clauses for perm/2 and sorted/1, only the order of the goals and
% the suspension differ.  data/1 picks the variant.

data(frozen([12,11,10,9,8,7,6,5,4,3,2,1])).
% data(naive([9,8,7,6,5,4,3,2,1])).   % 9! = 362880 permutations

benchmark(naive(L), S) :-
	perm(L, S),
	sorted(S).
benchmark(frozen(L), S) :-
	same_length(L, S),
	fsorted(S),
	perm(L, S).

perm([], []).
perm(L, [X|Xs]) :-
	sel(X, L, R),
	perm(R, Xs).

sel(X, [X|T], T).
sel(X, [H|T], [H|R]) :-
	sel(X, T, R).

sorted([]).
sorted([_]).
sorted([X,Y|T]) :-
	X =< Y,
	sorted([Y|T]).

% suspended check: each X =< Y runs as soon as both are bound
fsorted([]).
fsorted([_]).
fsorted([X,Y|T]) :-
	freeze(X, freeze(Y, X =< Y)),
	fsorted([Y|T]).

