% -*- prolog -*-
% X \= Y is \+ X = Y: goals waiting on the variables (dif/2, freeze/2, when/2,
% constraints) have a say.  They run once, also in conditions.

:- use_module(library(lists)).
:- use_module(library(clpz)).

:- dynamic(log/1).
logged(L) :- findall(X, retract(log(X)), L).
l(X) :- assertz(log(X)).

:- dif(X, a), X \= a, var(X), X = b.
:- dif(X, a), f(X, b) \= f(a, b).
:- dif(X, Y), X \= Y, \+ X = Y.
:- dif(X-Y, 1-2), X = 1, Y \= 2, \+ Y \= 3.
:- freeze(X, X == x1), 2 \= X, \+ x1 \= X.
:- freeze(X, true), \+ X \= a.
:- freeze(X, (fail ; true)), \+ X \= a.
:- freeze(X, Y = 1), \+ X \= a, var(Y).
:- freeze(X, Y = 2), dif(Y, 2), X \= 7, var(Y).
:- when(ground(X-Y), X < Y), X = 3, Y \= 2, \+ Y \= 4.
:- X in 1..3, X \= 4, \+ X \= 2.
:- freeze(X, throw(ball)), catch((X \= a, fail), B, true), B == ball.
:- freeze(X, call_cleanup((true ; true), l(cleanup))), \+ X \= a, logged(L), L == [cleanup].
% plain terms: as ever
:- a \= b, \+ a \= a, \+ _ \= a, \+ X \= X, f(_, a) \= f(_, b), \+ f(_, a) \= f(b, _).

c(1, X) :- ( X \= a -> true ; fail ).
c(2, X) :- ( ( X \= a ; X = c ) -> true ; fail ).
c(3, X) :- ( ( X \= a, X \= b ) -> true ; true ).
c(4, X) :- ( nonvar(X) ; X \= a ), !.
c(5, X) :- g(X), !.
c(6, X) :- \+ ( X \= a, fail ).
c(7, X) :- once(X \= a).
c(8, X) :- G = (X \= a), call(G).
g(X) :- X \= a.
% each with a goal that lets nothing through, and logs
runs(K, L) :- \+ \+ ( freeze(X, (l(X), fail)), c(K, X) ), logged(L).
conds :- findall(L, (member(K, [1,2,3,4,5,6,7,8]), runs(K, L)), Ls),
    Ls == [[a], [a], [a,b], [a], [a], [a], [a], [a]].
:- conds.
:- findall(K, (member(K, [1,2,3,4,5,6,7,8]), dif(X, a), c(K, X)), L), L == [1,2,3,4,5,6,7,8].

% --- subsumes_term/2: waiting goals have a say as well ------------------------------
su(1, X, Y) :- subsumes_term(X, Y).
su(2, X, Y) :- ( subsumes_term(X, Y) -> true ; fail ).
su(3, X, Y) :- \+ \+ subsumes_term(X, Y).
su(4, X, Y) :- G = subsumes_term(X, Y), call(G).
all_su(X, Y)  :- \+ ( member(K, [1,2,3,4]), \+ su(K, X, Y) ).
none_su(X, Y) :- \+ ( member(K, [1,2,3,4]), su(K, X, Y) ).
sus :-
    \+ \+ ( dif(X1, a), none_su(X1, a), all_su(X1, b), all_su(X1, _), all_su(X1, X1), var(X1), X1 = c ),
    \+ \+ ( dif(X2, Y2), none_su(f(X2,Y2), f(1,1)), all_su(f(X2,Y2), f(1,2)), none_su(X2, Y2) ),
    \+ \+ ( freeze(X3, X3 == b), none_su(f(X3), f(a)), all_su(f(X3), f(b)) ),
    % Specific must stay as it is
    \+ \+ ( freeze(X4, Z4=1), none_su(X4, f(Z4)), all_su(X4, f(_)), var(Z4) ),
    \+ \+ ( freeze(X5, Z5=W5), none_su(X5, f(Z5,W5)), Z5 \== W5 ),
    % the first solution of the goals, once; variables of Specific wake nothing
    \+ \+ ( freeze(X6, (l(1) ; l(2))), su(2, X6, a), logged(L6), L6 == [1] ),
    \+ \+ ( freeze(X7, (l(1), fail ; l(2))), findall(x, su(1, X7, a), L7), L7 == [x], logged(M7), M7 == [1,2] ),
    \+ \+ ( freeze(X8, l(1)), all_su(_, X8), logged(L8), L8 == [] ),
    \+ \+ ( freeze(X9, call_cleanup((true ; true), l(cleanup))), su(1, X9, a), logged(L9), L9 == [cleanup] ).
plain :- all_su(f(_), f(_)), all_su(g(A,A), g(b,b)), none_su(g(B,B), g(b,c)), none_su(f(C), f(f(C))), none_su(a, _), all_su(D, D),
    none_su(f(E,F), f(F,E)).
:- sus, plain.

% the same compiled
:- mi_jit:compile_all.
:- conds.
:- findall(K, (member(K, [1,2,3,4,5,6,7,8]), dif(X, a), c(K, X)), L), L == [1,2,3,4,5,6,7,8].
:- sus, plain.
