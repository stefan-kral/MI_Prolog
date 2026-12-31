% (2026-12-31) library(clpb) on library(xclpb): BDD nodes, operations and
% propagation in OCaml.  (Random formulas: regr_clpb.pl.)
:- use_module(library(clpb)).
:- use_module(library(lists)).
:- use_module(library(between)).

% N queens: many variables that get equal to each other while others get
% values (a variable unified with itself must not be woken)
queens(N, Vs) :-
    length(Rows, N), maplist(row(N), Rows), maplist(one, Rows), columns(Rows, Cols), maplist(at_most_one, Cols),
    findall(I-J, (between(1, N, I), between(1, N, J)), Is), append(Rows, Vs), cells(Is, Vs, Cs), diagonals(Cs).
row(N, R) :- length(R, N).
one(L) :- sat(card([1], L)).
at_most_one(L) :- sat(card([0,1], L)).
columns([[]|_], []) :- !.
columns(M, [C|Cs]) :- heads(M, C, R), columns(R, Cs).
heads([], [], []).
heads([[X|Xs]|M], [X|C], [Xs|R]) :- heads(M, C, R).
cells([], [], []).
cells([I-J|Is], [V|Vs], [c(I,J,V)|Cs]) :- cells(Is, Vs, Cs).
diagonals([]).
diagonals([C|Cs]) :- maplist(no_attack(C), Cs), diagonals(Cs).
no_attack(c(I,J,V), c(K,L,W)) :- ( abs(I-K) =:= abs(J-L) -> sat(~(V*W)) ; true ).

:- \+ queens(3, _).
:- queens(4, Vs), findall(Vs, labeling(Vs), L), length(L, 2).
:- queens(4, [A,B,C,D|_]), A == 0, D == 0, sat(B#C).
:- queens(5, Vs), sat_count(+[1|Vs], 10).
:- queens(6, Vs), sat_count(+[1|Vs], 4).

% a copy is a BDD of its own, and can be joined with the original
:- length(L, 6), sat(card([2,4], L)), copy_term(L, M), sat_count(+[1|L], 30),
   L = [X,Y|_], M = [A,B|_], sat(X#Y =:= A#B), append(L, M, LM), sat_count(+[1|LM], 452),
   findall(LM, labeling(LM), Ls), length(Ls, 452).
:- sat(X*Y=<Z), findall([X,Y,Z], member(_, [1,2]), [[A,B,C],[D,E,F]]), A = 1, D = 1, B = 1, C == 1, var(E), var(F), var(X),
   sat(A*E#E*D#F), F == 1, var(E).
% (an exception has no constraints)
:- sat(X+Y), catch(throw(X-Y), A-B, true), A = 0, var(B), var(X), X = 0, Y == 1.

% values and equalities at once; order of the variables; backtracking
:- sat(X=:=Y), X == Y.
:- sat(X#Y#Z), ( sat(X=:=Y), Z == 1, fail ; var(Z), X \== Y ), Z = 0, sat(X), Y == 0.
% (150 equalities found in one BDD, with 20 values among them)
pairs(0, [], [], []) :- !.
pairs(N, [X=:=Y|Es], [X|Xs], [Y|Ys]) :- N mod 15 =\= 0, !, N1 is N-1, pairs(N1, Es, Xs, Ys).
pairs(N, [X=:=Y,Z=:=V|Es], [X,Z|Xs], [Y,V|Ys]) :- V is N // 15 mod 2, N1 is N-1, pairs(N1, Es, Xs, Ys).
:- pairs(150, Es, Xs, Ys), sat(*(Es)+0), Xs == Ys, term_variables(Xs, Vs), length(Vs, 150).
:- pairs(150, Es, Xs, Ys), sat(*(Es)+_), Xs \== Ys, term_variables(Xs, Vs), length(Vs, 160).
:- sat(X*(Y=:=Z)*(~A)), X == 1, Y == Z, A == 0.
:- sat(a=<X), var(X), sat(X=<a), X == a.
:- \+ sat(_*a), sat(X+a), var(X), X = 1.
:- sat(X+a), \+ X = 0.

% deep BDDs, and more nodes than the table has room for at first
:- length(L, 3000), sat(+L), L = [A|T], maplist(=(0), T), A == 1.
:- length(L, 3000), reverse(L, R), term_variables(R, _), sat(*(L)+_), sat(+R).
:- length(L, 200), sat(card([100], L)), sat_count(+[1|L], N), N mod 1000000007 =:= 407336795.
binomial(_, 0, 1) :- !.
binomial(N, K, B) :- N1 is N-1, K1 is K-1, binomial(N1, K1, B1), B is B1*N//K.
:- numlist(0, 12, Is), \+ ( member(K, Is), length(L, 12), sat(card([K], L)), sat_count(+[1|L], N), \+ binomial(12, K, N) ).
:- numlist(1, 300, Is), \+ ( member(I, Is), length(L, 12), K is I mod 13, sat(card([K], L)), sat_count(+[1|L], N), \+ binomial(12, K, N) ).

% labeling/1 and weighted_maximum/3 determine all values first if there is
% nothing else on the variables; with frozen goals they bind one by one
:- length(L, 60), sat(card([30], L)), findall(L, (member(_, [1,2]), once(labeling(L))), [A,A]), sumlist(A, 30), append(Z, [1|_], A), length(Z, 30), !.
:- sat(X+Y+Z), findall(X-Z, labeling([Z,X]), [0-0,0-1,1-0,1-1]), findall(X/V, labeling([V,X,X]), L), length(L, 4).
:- sat(X#Y), freeze(X, X =:= 1), findall([X,Y], labeling([X,Y]), [[1,0]]).
:- length(L, 40), sat(+L), L = [X,Y|_], freeze(X, freeze(Y, throw(woken(X,Y)))), catch(labeling(L), woken(A,B), true), A-B == 0-0, var(X).
:- sat(X=<Y), sat(a=<Z), labeling([X,Y,Z]), X-Y-Z == 0-0-1.
:- length(L, 100), sat(card([50], L)), findall(W, (between(1, 100, I), W is I-20), Ws),
   weighted_maximum(Ws, L, M), M =:= 50*(31+80)//2, append(Z, [1|_], L), length(Z, 50), !.
:- sat(X#Y), findall(M-[X,Y,Z], weighted_maximum([2,2,0], [X,Y,Z], M), L), msort(L, [2-[0,1,0],2-[0,1,1],2-[1,0,0],2-[1,0,1]]).
:- sat(X#Y), freeze(X, X =:= 1), findall(M-[X,Y], weighted_maximum([2,2], [X,Y], M), [2-[1,0]]).

% bdd_sat/2, bdd_propagate/3: small formulas and what follows from them at once
:- sat(X>=Y), sat(Y>=Z), sat(Z>=X), X == Y, Y == Z, var(X).
:- sat(X=\=Y), sat(Y#Z), X == Z, X = 1, Y == 0.
:- sat(X<Y), X-Y == 0-1.
:- sat(~(+[X,Y])), X-Y == 0-0.
:- sat(card([0,2-3],[X,Y,Z])), X = 1, Y = 0, Z == 1.
:- sat(card([],[])) -> fail ; sat(card([0],[])), sat(*([])), \+ sat(+[]).
:- sat(X+Y), sat(Z=<W), sat((X*Z)#(Y*W)), sat_count(+[1,X,Y,Z,W], 4).
:- findall(E, ( member(F, [_+foo(_), _+2, card(_,[_]), +(_), 1^_, _+"ab", 3]), catch(sat(F), error(E0,_), true), functor(E0, E, _) ), L),
   L == [domain_error,domain_error,instantiation_error,instantiation_error,domain_error,domain_error,domain_error].
% other goals on the variables are woken, for a value and for an equality
:- freeze(X, Y = seen(X)), sat(X*(Z+1)), Y == seen(1), var(Z).
:- freeze(X, X =:= 0), \+ sat(X).
:- freeze(X, Y = seen(X)), sat(X=:=Z), var(Y), Z = 1, Y == seen(1).
:- freeze(Z, Y = seen(Z)), sat(X=:=Z), var(Y), X = 0, Y == seen(0).
% the order of the solutions does not depend on what was there before
sols(L) :- findall(X-Y-Z, (sat(X+Y), labeling([X,Z,Y])), L).
:- sols(L1), \+ ( length(K, 5), sat(+K), fail ), sols(L2), L1 == L2, length(L1, 6).
many(0) :- !.
many(N) :- sat(X+Y), sat(Y=<Z), sat(X#Z), Y == Z, X = 0, Y == 1, N1 is N-1, many(N1).
:- many(5000).

% nothing is kept: once a table of all nodes stayed as big as it had been
:- use_module(library(gc)).
live(W) :- do_full_major_collection, do_full_major_collection, get_stats(L), member(live_words-W, L).
posts(N) :- ( between(1, N, _), sat(X+Y), sat(X=:=Y), fail ; true ).
:- posts(1000), live(W0), posts(100000), live(W1), W1 < W0 + 20000.
