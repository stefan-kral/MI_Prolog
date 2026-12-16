% -*- prolog -*-
% clpz: fd_get/3 and put_terminating/4 native (library(xclpz) fd_get_/3,
% put_terminating_/5, 2026-12-16) and in Prolog (clpz:fd_native(_, false))
% give the same answers.

:- use_module(library(clpz)).
:- use_module(library(lists)).

rfn_queens(N, Qs) :- length(Qs, N), Qs ins 1..N, rfn_safe(Qs), labeling([ff], Qs).
rfn_safe([]).
rfn_safe([Q|Qs]) :- rfn_noatt(Q, Qs, 1), rfn_safe(Qs).
rfn_noatt(_, [], _).
rfn_noatt(Q, [Q1|Qs], D) :- Q #\= Q1, abs(Q - Q1) #\= D, D1 is D + 1, rfn_noatt(Q, Qs, D1).

rfn_puzzle([S,E,N,D] + [M,O,R,E] = [M,O,N,E,Y]) :-
    Vars = [S,E,N,D,M,O,R,Y], Vars ins 0..9, all_different(Vars),
    S*1000 + E*100 + N*10 + D + M*1000 + O*100 + R*10 + E #=
    M*10000 + O*1000 + N*100 + E*10 + Y, M #\= 0, S #\= 0, label(Vars).

rfn_inf(R) :- X #> 3, Y #= X + 2, Y #< 100, Z #= X*X, fd_dom(X, DX), fd_dom(Z, DZ), R = DX-DZ.

rfn_all(R) :-
    findall(Qs, rfn_queens(6, Qs), A),
    findall(P, (rfn_puzzle(P)), B),
    rfn_inf(C),
    findall(X-Y, (X in 1..5, Y in 1..5, X + Y #= 6, X #< Y, label([X,Y])), D),
    R = [A, B, C, D].

:- rfn_all(R1), clpz:fd_native(Old, false), rfn_all(R2), clpz:fd_native(_, Old),
   R1 == R2, R1 = [A|_], length(A, 4).
