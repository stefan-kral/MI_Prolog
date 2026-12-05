% -*- prolog -*-
% If-then-else must undo the bindings of a FAILED condition before it takes
% the else branch -- also for variables created after the last choicepoint
% (the engine only trails those that are older than it).  MI used to keep
% them: ( X = 4, fail -> true ; true ) left X = 4.

:- use_module(library(clpz)).
:- use_module(library(lists)).

ite_p(A, A) :- fail.
ite_p2(A, B) :- A = B, fail.
ite_p3(L-U, L) :- L < U.

% --- variables made after the last choicepoint -----------------------------
% (each test is a clause body: a directive's variables are older than the
% choicepoints of its own execution, so they were always trailed)
ite_t1 :- ( X = 4, fail -> true ; true ), var(X).
:- ite_t1.
ite_t2 :- ( ite_p(4, X) -> true ; true ), var(X).
:- ite_t2.
ite_t3 :- ( ite_p2(4, X) -> true ; true ), var(X).
:- ite_t3.
ite_t4 :- ( ite_p3(4-4, X) -> true ; true ), var(X).
:- ite_t4.
ite_t5 :- ( f(X, b) = f(a, c) -> true ; true ), var(X).
:- ite_t5.
ite_t6 :- ( call(ite_p(4, X)) -> true ; true ), var(X).
:- ite_t6.
ite_t7 :- ( X = 1, Y = 2, fail -> true ; true ), var(X), var(Y).
:- ite_t7.
ite_t8 :- ( ( X = 1 ; X = 2 ), X > 5 -> true ; true ), var(X).
:- ite_t8.
% the else branch sees the unbound variable
ite_t9 :- ( X = 4, fail -> R = then ; R = else(X) ), R = else(V), var(V).
:- ite_t9.
% nested
ite_t10 :- ( ( X = 1, fail -> true ; X = 2 ), fail -> true ; true ), var(X).
:- ite_t10.
% inside a clause body
ite_q(X, R) :- ( ite_p(4, X) -> R = then ; R = else ).
ite_t11 :- ite_q(X, R), var(X), R == else.
:- ite_t11.
% through an alias
ite_t12 :- X = Y, ( Y = 4, fail -> true ; true ), var(X).
:- ite_t12.
% the then branch keeps its bindings
ite_t13 :- ( X = 4 -> true ; true ), X == 4.
:- ite_t13.
% soft-cut and negation for comparison
ite_t14 :- ( X = 4, fail *-> true ; true ), var(X).
:- ite_t14.
ite_t15 :- \+ ( X = 4, fail ), var(X).
:- ite_t15.

% --- clpz labeling relied on the bug (findom_fininf_removed/3) -------------
:- findall(X, (X in 1..2 \/ 5..5 \/ 9..10, labeling([step], [X])), L), L == [1,2,5,9,10].
:- findall(X, (X in 1..2 \/ 5..5 \/ 9..10, labeling([step,down], [X])), L), L == [10,9,5,2,1].
:- findall(X, (X in 1..3 \/ 7..9, X #\= 2, label([X])), L), L == [1,3,7,8,9].
ite_queens(N, Qs) :- length(Qs, N), Qs ins 1..N, ite_safe(Qs), labeling([step], Qs).
ite_safe([]).
ite_safe([Q|Qs]) :- ite_noatt(Q, Qs, 1), ite_safe(Qs).
ite_noatt(_, [], _).
ite_noatt(Q, [Q1|Qs], D) :- Q #\= Q1, abs(Q - Q1) #\= D, D1 is D + 1, ite_noatt(Q, Qs, D1).
:- findall(Q, ite_queens(8, Q), L), length(L, 92).
:- ite_queens(12, Q), ground(Q).
