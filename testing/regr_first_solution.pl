% -*- prolog -*-
% Predicates that keep the first solution only: selectchk/3, memberchk/2,
% somechk/2,3, get_next_assoc/4, get_prev_assoc/4.  They are steadfast (the
% outputs play no part in the choice), goals waiting on variables (dif/2,
% freeze/2) do, and Cleanups of the goals that are cut run.

:- use_module(library(lists)).
:- use_module(library(assoc)).

% --- selectchk/3: the first element that unifies, then the rest ---
:- \+ selectchk(a, [a,b,a], [a,b]).
:- \+ selectchk(X, [1,2,3], [1,3]), var(X).
:- \+ selectchk(f(X), [g(1),f(2),f(3)], [g(1),f(2)]), var(X).
:- findall(X-R, selectchk(X, [1,2], R), L), L == [1-[2]].
:- findall(R, selectchk(b, [a,b,c,b], R), L), L == [[a,c,b]].
:- selectchk(X, [1,2,Y], [Y,2]) -> X == 1, Y == 2.
:- L = [b|_], selectchk(a, L, R), L = [b,a|T], R == [b|T], var(T).
:- selectchk(a, L, [b,c]), L == [a,b,c].
:- L = [a|R], selectchk(a, L, R), var(R).
:- \+ selectchk(R, [a,b], R).
:- \+ selectchk(a, [R,b], R).
:- \+ selectchk(a, [b|c], _), \+ selectchk(a, c, _).
% waiting goals take part in the choice
:- findall(X-R, (dif(X, 1), selectchk(X, [1,2,3], R)), L), L == [2-[1,3]].
:- findall(X-R, (freeze(X, X > 1), selectchk(X, [1,2,3], R)), L), L == [2-[1,3]].
:- findall(X, (freeze(X, true), selectchk(X, [1,2,3], [1|_])), L), L == [].
:- findall(X, (freeze(X, var(R)), selectchk(X, [1,2], R)), L), L == [1].
:- findall(X-Y, (freeze(X, (Y=1 ; Y=2)), selectchk(X, [1,2], _)), L), L == [1-1].
:- \+ ( freeze(R, fail), selectchk(a, [a,b], R) ).

% --- somechk/2,3 ---
eq(X, Y) :- X = Y.
:- findall(X, (dif(X, 1), somechk(eq(X), [1,2,3])), L), L == [2].
:- findall(X, (dif(X, 1), somechk(=(X), [1,2,3])), L), L == [2].
:- findall(X, (dif(X, 1), somechk(=, [X,X], [1,2])), L), L == [2].

% --- some/4, somechk/4 ---
sum3(X, Y, Z) :- Z is X+Y.
:- findall(Z, (member(Z, [11,12,22]), some(sum3, [1,2], [10,20], [Z,Z])), L), L == [11,22].
:- length(Zs, 2), findall(Zs, some(sum3, [1,2,3], [1,1,1], Zs), L), L = [[2,A],[B,3]], var(A), var(B).
:- findall(A-B, somechk(sum3, [1,2], [10,20], [A,B]), L), L = [11-V], var(V).
:- findall(Z, (dif(Z, 11), somechk(sum3, [1,2], [10,20], [Z,Z])), L), L == [22].
:- \+ some(sum3, [], [], _), \+ somechk(sum3, [1], [1], [3]).

% --- Cleanups ---
:- dynamic(log/1).
cl(X) :- call_cleanup(member(X, [1,2]), assertz(log(cleanup))).
logged(L) :- findall(X, retract(log(X)), L).
:- somechk(cl, [_,2]), assertz(log(after)), logged(L), L == [cleanup,after].
:- freeze(X, cl(_)), memberchk(X, [1,2]), assertz(log(after)), logged(L), L == [cleanup,after].

% --- get_next_assoc/4, get_prev_assoc/4 ---
as(A) :- list_to_assoc([a-1,b-2,c-3,d-4], A).
:- as(A), get_next_assoc(a, A, K, V), K-V == b-2, get_prev_assoc(d, A, K1, V1), K1-V1 == c-3.
:- as(A), \+ get_next_assoc(a, A, _, 3), \+ get_next_assoc(a, A, c, _), \+ get_prev_assoc(d, A, _, 1).
:- as(A), get_next_assoc(a, A, b, 2), \+ get_next_assoc(d, A, _, _), \+ get_prev_assoc(a, A, _, _).
:- as(A), \+ ( dif(K, b), get_next_assoc(a, A, K, _) ).

% loops: nothing is left behind
lp(0) :- !.
lp(N) :- selectchk(b, [a,b,c], [a,c]), somechk(eq(b), [a,b,c]), memberchk(b, [a,b|_]), N1 is N-1, lp(N1).
:- lp(100000).
