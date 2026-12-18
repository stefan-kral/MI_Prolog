% maplist/foldl with closures of 8 or more arguments (2026-12-18): prepare_N
% took at most 7 and ended MI with Invalid_argument("MI_Pl.prepare_1").
:- use_module(library(lists)).
rca_p(A,B,C,D,E,F,G,H,X,Y) :- Y is A+B+C+D+E+F+G+H+X.
rca_q(A,B,C,D,E,F,G,H,I,J,X) :- X = f(A,B,C,D,E,F,G,H,I,J).
:- maplist(rca_p(1,2,3,4,5,6,7,8), [10,20], Ys), Ys == [46,56].
:- maplist(rca_q(1,2,3,4,5,6,7,8,9,10), [X1,X2]), X1 == f(1,2,3,4,5,6,7,8,9,10), X2 == X1.
:- foldl(rca_p(1,1,1,1,1,1,1), [1,2,3], 0, S), S == 27.
