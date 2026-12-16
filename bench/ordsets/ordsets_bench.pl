%  workloads for bench/ordsets/run.sh, portable (MI, SWI, Scryer): the
%  library is loaded by run.sh.  ob_run(Name, K): K repetitions of the
%  workload, prints "time Name Ms" (CPU, statistics(runtime)).

ob_iota(N, Step, Off, L) :- findall(X, (between(1, N, I), X is I*Step+Off), L).
ob_pseudo(N, M, L) :- findall(X, (between(1, N, I), X is (I*7919) mod M), L).

ob_data(a, A) :- ob_iota(20000, 2, 0, A).
ob_data(b, B) :- ob_iota(20000, 3, 0, B).
ob_data(m, M) :- ob_iota(2000, 2, 0, M).
ob_data(fa, FA) :- findall(f(X), (between(1, 20000, I), X is I*2), FA).
ob_data(fb, FB) :- findall(f(X), (between(1, 20000, I), X is I*3), FB).
ob_data(ps, Ps) :- findall(S, (between(1, 100, J), ob_iota(50, J, J, S)), Ps).
ob_data(raw, R) :- ob_pseudo(5000, 3001, R).
ob_data(ins, R) :- ob_pseudo(1000, 100003, R).

ob_w(union, [a,b], [A,B], ord_union(A, B, _)).
ob_w(union_f, [fa,fb], [A,B], ord_union(A, B, _)).
ob_w(subtract, [a,b], [A,B], ord_subtract(A, B, _)).
ob_w(intersection, [a,b], [A,B], ord_intersection(A, B, _)).
ob_w(symdiff, [a,b], [A,B], ord_symdiff(A, B, _)).
ob_w(subset, [a], [A], (ord_subset(A, A))).
ob_w(disjoint, [a,b], [A,B], (\+ ord_disjoint(A, B))).
ob_w(memberchk, [m], [M], ob_memberchk(M)).
ob_w(add_element, [ins], [R], ob_add(R, [], _)).
ob_w(union_all, [ps], [Ps], ord_union(Ps, _)).
ob_w(list_to_set, [raw], [R], list_to_ord_set(R, _)).

ob_memberchk(A) :- ( between(1, 2000, I), X is I*3, ord_memberchk(X, A), fail ; true ).
ob_add([], S, S).
ob_add([X|Xs], S0, S) :- ord_add_element(S0, X, S1), ob_add(Xs, S1, S).

ob_run(Name, K) :-
    ob_w(Name, Ds, Vs, G),
    ob_datas(Ds, Vs),
    statistics(runtime, [T0, _]),
    ( between(1, K, _), \+ \+ call(G), fail ; true ),
    statistics(runtime, [T1, _]),
    T is T1 - T0,
    write(time(Name, T)), nl.
ob_datas([], []).
ob_datas([D|Ds], [V|Vs]) :- ob_data(D, V), ob_datas(Ds, Vs).

% a check that every system computes the same
ob_check(C) :-
    ob_data(a, A), ob_data(b, B), ob_data(ps, Ps), ob_data(raw, R), ob_data(ins, I),
    ord_union(A, B, U), ord_subtract(A, B, S), ord_intersection(A, B, N), ord_symdiff(A, B, D),
    ord_union(Ps, UA), list_to_ord_set(R, L), ob_add(I, [], AI),
    length(U, LU), length(S, LS), length(N, LN), length(D, LD), length(UA, LUA), length(L, LL),
    length(AI, LAI), C = [LU, LS, LN, LD, LUA, LL, LAI].
