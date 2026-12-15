%  workloads for bench/lambda/run.sh: each w(Name, Goal) runs its goal
%  once; run.sh loads either library(lambda) (native) or lambda_pl.pl first.
:- use_module(library(lists)).
:- use_module(library(between)).

lb_list(N, L) :- findall(I, between(1, N, I), L).
lb_dbl(X, Y) :- Y is 2*X.
lb_mul(X, Y, Z) :- Z is X*Y.

w(plain_pred,   (lb_list(1000, L), maplist(lb_dbl, L, _))).
w(map_arith,    (lb_list(1000, L), maplist(\X^Y^(Y is 2*X), L, _))).
w(map_pred,     (lb_list(1000, L), maplist(\X^Y^lb_dbl(X,Y), L, _))).
w(map_partial,  (lb_list(1000, L), maplist(\X^lb_dbl(X), L, _))).
w(map3,         (lb_list(1000, L), maplist(\X^Y^Z^lb_mul(X,Y,Z), L, L, _))).
w(foldl_sum,    (lb_list(1000, L), foldl(\X^A0^A^(A is A0+X), L, 0, _))).
w(free_var,     (lb_list(1000, L), N = 7, maplist(N+\X^Y^(Y is X+N), L, _))).
w(big_body,     (lb_list(1000, L),
                 maplist(\X^Y^(T = f(X,X,X,X,X,X,X,X), arg(8, T, Y)), L, _))).
w(nondet,       (lb_list(300, L),
                 findall(Y, (member(X, L), call(\A^B^member(B, [A,A,A]), X, Y)), _))).
w(hat_only,     (between(1, 1000, I), call(X^Y^lb_dbl(X,Y), I, _), fail ; true)).

% result check: the same for all three variants
lb_check(R) :-
    lb_list(5, L),
    maplist(\X^Y^(Y is 2*X), L, R1),
    foldl(\X^A0^A^(A is A0+X), L, 0, R2),
    N = 7, maplist(N+\X^Y^(Y is X+N), L, R3),
    findall(Y, (member(X, [1,2]), call(\A^B^member(B, [A,A]), X, Y)), R4),
    catch(call(\X^Y^true, 1), error(E, _), true),
    R = [R1, R2, R3, R4, E].

lb_run(Name, K) :-
    w(Name, G),
    statistics(runtime, [T0, _]),
    ( between(1, K, _), \+ \+ call(G), fail ; true ),
    statistics(runtime, [T1, _]),
    T is T1 - T0,
    write(time(Name, T)), nl.
