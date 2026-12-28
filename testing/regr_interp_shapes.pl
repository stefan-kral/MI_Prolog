% -*- prolog -*-
% Interpreted clauses of many shapes: heads with 0 to 6 arguments that are
% variables and 0 to 6 that are terms, bodies with up to 12 arguments and
% structures, 4 to 20 new variables -- each number has its own function
% somewhere, or shares the general one.  And clauses that hand new variables
% on to clauses further down (see uses_not_yet in MI_Pl.mlp).

:- use_module(library(lists)).
:- use_module(library(between)).

:- dynamic(sh/1).
nums(I, N, []) :- I > N, !.
nums(I, N, [I|L]) :- I1 is I+1, nums(I1, N, L).
vars(0, []) :- !.
vars(N, [_|L]) :- N1 is N-1, vars(N1, L).
wrap([], []).
wrap([X|L], [f(X,X)|M]) :- wrap(L, M).
put(F, Cs) :- open(F, write, S), put_(Cs, S), close(S).
put_([], _).
put_([C|Cs], S) :- writeq(S, C), write(S, '.\n'), put_(Cs, S).

% hs_V_T(X1..XV, f(Y1,Y1)..f(YT,YT), Out) :- Out = all of them, via a call with V+T arguments
name(P, V, T, N) :- number_codes(V, C1), atom_codes(A1, C1), number_codes(T, C2), atom_codes(A2, C2),
    atom_concat(P, A1, A), atom_concat(A, '_', B), atom_concat(B, A2, N).
shape(V, T, [(H :- G, Out = L), (G2 :- S = M)]) :-
    vars(V, Xs), vars(T, Ys), wrap(Ys, Ts), append(Xs, Ys, L),
    append(Xs, Ts, As0), append(As0, [Out], As), name(hs, V, T, N), H =.. [N|As],
    name(bs, V, T, N2), append(L, [_], Bs), G =.. [N2|Bs],
    K is V+T, vars(K, M0), M =.. [t|M0], append(M0, [S], Cs), G2 =.. [N2|Cs].
shapes(Cs) :- findall(C, (between(0, 6, V), between(0, 6, T), V+T > 0, shape(V, T, L), member(C, L)), Cs).
:- F = '/tmp/mi_regr_interp_shapes.pl', shapes(Cs), put(F, Cs), consult(F).

try(V, T) :-
    K is V+T, nums(1, K, L), append(Xs, Ys, L), length(Xs, V), !, wrap(Ys, Ts), append(Xs, Ts, As0),
    append(As0, [Out], As), name(hs, V, T, N), G =.. [N|As], call(G), Out == L,
    % and with nothing bound
    vars(V, Us), vars(T, Vs), append(Us, Vs, W0), append(W0, [Out2], Ws), G2 =.. [N|Ws], call(G2),
    length(Out2, K), append(Us, Zs, Out2), wrap(Zs, Vs2), Vs2 == Vs,
    % one that does not fit
    ( T =:= 0 -> true ; append(As1, [f(_,_),_], As), append(As1, [f(1,2),_], As2), G3 =.. [N|As2], \+ call(G3) ).
:- \+ ( between(0, 6, V), between(0, 6, T), V+T > 0, \+ try(V, T) ).

% structures and calls in a body, new variables
s3(A,B,C, f(A,B,C)).       s4(A,B,C,D, f(D,C,B,A)).     s5(A,B,C,D,E, f(E,D,C,B,A)).
b(A,B,C,D,E, R) :- R = [g(A,B,C),g(A,B,C,D),g(A,B,C,D,E),g(A,B,C,D,E,A)], A = 1.
n4(R) :- q4(A,B,C,D), R = [A,B,C,D].                                   q4(1,_,X,X).
n12(R) :- q12(A,B,C,D,E,F,G,H,I,J,K,L), R = [A,B,C,D,E,F,G,H,I,J,K,L]. q12(1,_,_,_,_,X,X,_,_,_,_,2).
n20(R) :- q12(A,B,C,D,E,F,G,H,I,J,K,L), q12(M,N,O,P,Q,A1,A2,A3,A4,A5,A6,A7),
    R = [A,B,C,D,E,F,G,H,I,J,K,L,M,N,O,P,Q,A1,A2,A3,A4,A5,A6,A7].
distinct(L) :- sort(L, S), length(L, N), length(S, N).
:- s3(1,2,3,X), X == f(1,2,3), s3(A,B,C,f(1,2,3)), [A,B,C] == [1,2,3], \+ s3(_,_,1,f(1,2,3)).
:- s4(1,2,3,4,X), X == f(4,3,2,1), s5(1,2,3,4,5,Y), Y == f(5,4,3,2,1), \+ s4(_,_,_,_,f(1,2,3)).
:- b(A,2,3,4,5,R), A == 1, R == [g(1,2,3),g(1,2,3,4),g(1,2,3,4,5),g(1,2,3,4,5,1)].
:- n4([A,B,C,D]), A == 1, C == D, distinct([B,C]).
:- n12(L), L = [A,_,_,_,_,F,G,_,_,_,_,Z], A == 1, F == G, Z == 2, sort(L, S), length(S, 11).
:- n20(L), length(L, 24), sort(L, S), length(S, 20).

% new variables handed on to clauses that come later in the file; the errors
% must be the same as if every check were done
par([], _, [], []).
par([X|L], Y, [X|L1], L2) :- X =< Y, !, par(L, Y, L1, L2).
par([X|L], Y, L1, [X|L2]) :- par(L, Y, L1, L2).
u1(X, Y, Z) :- u2(X, Y, Z).
u2(X, Y, Z) :- u3(X, Y, Z).
u3(X, [X|Y], Y).
u4(X, Z) :- u1(X, Y, Z), X = Y.
u5(X) :- u1(X, X, _).
u6(L) :- u1(f(A), L, A).
occ(G) :- catch((G, fail), error(E, _), true), nonvar(E), E = occurs_check(_, _).
:- par([1,5,2,6], 3, A, B), A == [1,2], B == [5,6], par([1], 3, [Z|T], _), Z == 1, T == [], \+ par([1], 3, [2|_], _).
:- u1(1, L, T), L = [H|T1], H == 1, T1 == T, var(T), u6(M), M = [f(A)|A1], A == A1.
:- occ(u4(_, _)), occ(u5(_)).
% a repeated atomic, unbound, compound variable, written and read
ra(X, [X|L], L).
:- ra(1, A, B), A == [1|B], ra(a, [a,b], C), C == [b], \+ ra(a, [b], _), ra(X, D, E), D == [X|E], ra(f(Y), G, H), G == [f(Y)|H].
:- ra([], I, []), I == [[]], ra(1.5, J, _), J = [K|_], K == 1.5, occ((ra(f(V), W, _), W = [V|_])), occ(ra(M, M, _)).
