% -*- prolog -*-
% However the goals of a body are nested, ((a,b),c) or (a,(b,c)), and wherever
% there is a `true': the clause runs the same, cuts included, and in linear
% time; clause/2 shows it as it was given.

:- use_module(library(lists)).
:- use_module(library(between)).
:- use_module(library(terms)).

:- dynamic(cj_seed/1).
cj_seed(31).
cj_rnd(N, R) :- retract(cj_seed(S)), S1 is (S*1103515245+12345) mod 2147483648, assertz(cj_seed(S1)), R is (S1 >> 9) mod N.

% the same goals: one after the other, and nested in some way with `true's
cj_goals(0, _, _, true, true) :- !.
cj_goals(N, D, V, (G,Gs), T) :- cj_goal(D, V, G, G1), N1 is N-1, cj_goals(N1, D, V, Gs, T1), cj_join(G1, T1, T).
cj_join(A, true, A) :- cj_rnd(2, 0), !.
cj_join(A, (B,C), T) :- cj_rnd(3, K), K > 0, !, cj_join((A,B), C, T).
cj_join(A, B, T) :- cj_rnd(4, K), cj_j(K, A, B, T).
cj_j(0, A, B, (A,B)). cj_j(1, A, B, ((A,true),B)). cj_j(2, A, B, (A,(true,B))). cj_j(3, A, B, user:(A,B)).

cj_goal(D, V, G, H) :- cj_rnd(16, K), cj_g(K, D, V, G, H).
cj_g(0, _, X-_, X=1, X=1) :- !.
cj_g(1, _, _-Y, Y=2, Y=2) :- !.
cj_g(2, _, X-_, member(X,[1,2,3]), member(X,[1,2,3])) :- !.
cj_g(3, _, _-Y, member(Y,[2,1]), member(Y,[2,1])) :- !.
cj_g(4, _, _, !, !) :- !.
cj_g(5, _, X-_, nonvar(X), nonvar(X)) :- !.
cj_g(6, _, X-Y, \+ X = Y, \+ X = Y) :- !.
cj_g(7, _, _, true, (true,true)) :- !.
cj_g(8, _, _, fail, fail) :- cj_rnd(3, 0), !.
cj_g(K, D, V, G, H) :- D > 0, K >= 9, !, D1 is D-1, cj_rnd(4, N), cj_goals(N, D1, V, A, A1), cj_goals(2, D1, V, B, B1), cj_goals(1, D1, V, C, C1), cj_c(K, A, B, C, G), cj_c(K, A1, B1, C1, H).
cj_g(_, _, X-Y, cj_r(X,Y), cj_r(X,Y)).
cj_c( 9, A, B, C, (A->B;C)).
cj_c(10, A, B, _, ((true,A);B)).             % (not (A;B): A may be an if-then)
cj_c(11, A, _, _, \+ A).
cj_c(12, A, _, _, once(A)).
cj_c(13, A, _, _, call(A)).
cj_c(14, A, B, C, (A*->B;C)).
cj_c(15, A, B, _, (A->B)).
cj_r(1, 2). cj_r(2, _). cj_r(3, 1).

:- dynamic(cj_p/2).
:- dynamic(cj_q/2).
cj_check :-
    cj_rnd(7, N), cj_goals(N, 2, X-Y, G, H),
    assertz((cj_p(X,Y) :- G)), assertz(cj_p(8,8)), assertz((cj_q(X,Y) :- H)), assertz(cj_q(8,8)),
    findall(X-Y, cj_p(X,Y), L1), findall(X-Y, cj_q(X,Y), L2), findall(X-Y, G, L3), findall(X-Y, H, L4),
    clause(cj_q(X1,Y1), B1), !, retractall(cj_p(_,_)), retractall(cj_q(_,_)),
    variant(L1, L2), variant(L3, L4), variant(f(X,Y,H), f(X1,Y1,B1)).
variant(A, B) :- \+ \+ ( subsumes_term(A, B), subsumes_term(B, A) ).
:- \+ ( between(1, 5000, _), \+ cj_check ).

% errors as before
:- catch(call(((fail,1),true)), error(E,_), true), E == type_error(callable, ((fail,1),true)).
:- catch(call((true,(write(x),1))), error(E,_), true), E == type_error(callable, (true,(write(x),1))).
:- catch(assertz((cj_p(_,_) :- (a,true),3)), error(E,_), true), E = type_error(callable, _).
:- X = (G,true), G = true, call(X), call((true,true)), call(((true,true),(true,true))).

% `true' is not there when the clause runs, but clause/2 shows it
:- assertz((cj_p(X,Y) :- ((true,X=1),true),(Y=X,true))), clause(cj_p(_,_), B), B = (((true,_=1),true),(_=_,true)), cj_p(1, A), A == 1, retractall(cj_p(_,_)).

% long, nested to the left (took quadratic time: 1.8 seconds with 9000 goals)
cj_left(0, _, T, T) :- !.
cj_left(N, X, T0, T) :- N1 is N-1, cj_left(N1, X, ((T0,true),integer(X)), T).
:- cj_left(100000, X, true, B), assertz((cj_p(X,_) :- B)), cj_p(1, _), \+ cj_p(a, _), call(\+ \+ (X = 1, B)), retractall(cj_p(_,_)).

% static, interpreted and jitted
cj_s1(X, Y) :- ((member(X, [1,2,3]), X > 1), true), !, ((true, Y is X*2), Y > 0).
cj_s1(0, 0).
cj_s2(X, Y) :- (((X = 1, true) -> (true, Y = a)) ; (((X = 2)), (true, Y = b)), true).
cj_s3([], S, S).
cj_s3([X|Xs], S0, S) :- ((integer(X), X >= 0), (S1 is S0+X, true)), (cj_s3(Xs, S1, S), true).
cj_s4(X) :- (\+ (true, X = 1), (true, true)), user:((atom(X), true), true).
cj_all(L) :- findall(X-Y, ( cj_s1(X,Y) ; cj_s2(X,Y) ; member(X, [1,2,3]), cj_s2(X,Y) ; X = 0, cj_s3([1,2,3], 0, Y) ; member(X, [1,a]), Y = s4, cj_s4(X) ), L).
:- cj_all(L), L == [2-4,1-a,1-a,2-b,0-6,a-s4], mi_jit:compile_all, cj_all(L1), L1 == L.
