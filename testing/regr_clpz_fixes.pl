% -*- prolog -*-
% library(clpz): bugs found by a differential stress test against SWI-Prolog's
% clpfd (all expected values below agree with SWI).
%  * labeling([min]/[max]/[ffc]) selected an already bound list element and
%    then did get_atts/2 on it: uninstantiation_error in atts:get_att1/3;
%  * kill_entailed/1 removed attributes of bound auxiliaries
%    (reification, element/3): uninstantiation_error in atts:del_att/2;
%  * global_cardinality/2: scc/2 had no case for gcc_successors -> failed;
%  * tuples_in/2: tuple_domain was a half-converted DCG -> existence error;
%  * cumulative/2: sum/3 did not accept #Area (single_value/2) -> failed;
%  * x_leq_y_plus_c left a variable with a one-element domain unbound;
%  * X #= Y^2 with Y unbounded failed: native cis_max(sup,sup,_) (and
%    cis_min(inf,inf,_)) failed;
%  * 0^N evaluated to 1 for every N >= 0 (engine arithmetic), so
%    X #= Y^2 lost the solution Y = 0.

:- use_module(library(clpz)).
:- use_module(library(lists)).

count(G, N) :- findall(x, G, L), length(L, N).

cq(N, Opts, Qs) :- length(Qs, N), Qs ins 1..N, cq_safe(Qs), labeling(Opts, Qs).
cq_safe([]).
cq_safe([Q|Qs]) :- cq_noatt(Q, Qs, 1), cq_safe(Qs).
cq_noatt(_, [], _).
cq_noatt(Q, [Q1|Qs], D) :- Q #\= Q1, abs(Q - Q1) #\= D, D1 is D + 1, cq_noatt(Q, Qs, D1).

% --- arithmetic ------------------------------------------------------------
:- X is 0^2, X == 0.
:- X is 0^1, X == 0.
:- X is 0^0, X == 1.
:- X is 0^100, X == 0.

% --- labeling options --------------------------------------------------------
t_min :- count(cq(8, [min], _), 92), cq(8, [min], Q), Q == [1,7,5,8,2,4,6,3].
t_max :- count(cq(8, [max], _), 92), cq(8, [max], Q), Q == [1,5,8,6,3,7,2,4].
t_ffc :- count(cq(8, [ffc], _), 92).
t_maxdown :- cq(8, [max,down], Q), Q == [8,2,4,1,7,5,3,6].
:- t_min.
:- t_max.
:- t_ffc.
:- t_maxdown.

% --- reification, element/3 --------------------------------------------------
t_reif1 :- count(([A,B] ins 0..3, (A #< B) #<==> R, label([A,B,R])), 16).
t_reif2 :- count(([A,B] ins 0..2, (A #= 1 #\/ B #= 2) #==> R, label([A,B,R])), 13).
t_reif3 :- [A,B] ins 0..1, (A #< B) #<==> R, B = 0, R == 0, A in 0..1.
t_elem :- count((X in 1..4, element(X, [3,1,4,1], V), label([X,V])), 4).
:- t_reif1.
:- t_reif2.
:- t_reif3.
:- t_elem.

% --- global_cardinality/2 ----------------------------------------------------
t_gcc1 :- count((length(Vs,4), Vs ins 1..3, global_cardinality(Vs, [1-2,2-1,3-1]), label(Vs)), 12).
t_gcc2 :- count((length(Vs,2), Vs ins 1..2, global_cardinality(Vs, [1-1,2-1])), 1).
t_gcc3 :- count((length(Vs,2), Vs ins 1..2, global_cardinality(Vs, [1-1,2-1]), label(Vs)), 2).
:- t_gcc1.
:- t_gcc2.
:- t_gcc3.

% --- tuples_in/2 ---------------------------------------------------------------
t_tup1 :- count((tuples_in([[X,Y]], [[1,2],[2,3],[3,1],[2,2]]), label([X,Y])), 4).
t_tup2 :- tuples_in([[X,Y]], [[1,2],[2,3],[3,1],[2,2]]), X = 2, fd_dom(Y, D), D == (2..3).
t_tup3 :- count((tuples_in([[X,Y],[Y,Z]], [[1,2],[2,3],[3,1]]), label([X,Y,Z])), 3).
t_tup4 :- tuples_in([[X]], [[1],[3]]), fd_dom(X, D), D == (1\/3).
t_tup5 :- \+ (tuples_in([[_,Y]], [[1,2],[2,3]]), Y = 4).
:- t_tup1.
:- t_tup2.
:- t_tup3.
:- t_tup4.
:- t_tup5.

% --- cumulative/2 ---------------------------------------------------------------
t_cum1 :- cumulative([task(0,2,E,1,_)], [limit(1)]), E == 2.
t_cum2 :- count(([S1,S2] ins 0..3, cumulative([task(S1,2,_,1,_),task(S2,2,_,1,_)], [limit(1)]), label([S1,S2])), 6).
t_cum3 :- count((Ss = [S1,S2,S3], Ss ins 0..4,
                 cumulative([task(S1,2,_,1,_),task(S2,2,_,1,_),task(S3,2,_,2,_)], [limit(2)]), label(Ss)), 30).
t_cum4 :- \+ cumulative([task(0,2,_,1,_),task(1,2,_,1,_)], [limit(1)]).
:- t_cum1.
:- t_cum2.
:- t_cum3.
:- t_cum4.

% --- singleton domains are bound --------------------------------------------------
t_chain1 :- [A,B,C] ins 1..3, A #< B, B #< C, A == 1, B == 2, C == 3.
t_chain2 :- [A,B,C] ins 1..3, chain(#<, [A,B,C]), A == 1.
:- t_chain1.
:- t_chain2.

% --- powers ---------------------------------------------------------------------------
t_pow1 :- count(([X,Y] ins 0..9, X #= Y^2, label([X,Y])), 4).
t_pow2 :- Y in 0..1, X #= Y^2, var(Y), fd_dom(X, D), D == (0..1).
t_pow3 :- X #= Y^2, X = 0, Y == 0.
t_pow4 :- X #= Y^2, X = 4, fd_dom(Y, D), D == (-2\/2).
t_pow5 :- count((X #= Y^3, Y in -2..2, label([Y])), 5).
t_pow6 :- count((X #= Y*Y, Y in 0..3, label([Y])), 4).
t_pow7 :- X #= Y^2, var(X), var(Y).
:- t_pow1.
:- t_pow2.
:- t_pow3.
:- t_pow4.
:- t_pow5.
:- t_pow6.
:- t_pow7.

% circuit([]) holds (as SWI clpfd); was: fail (0 SCCs =\= 1)
:- circuit([]).
:- length(Vs, N), circuit(Vs), !, N == 0.
:- \+ (circuit([A,B]), A == 1), circuit([C,D]), C == 2, D == 1.
