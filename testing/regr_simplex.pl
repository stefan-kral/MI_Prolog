% (2027-01-01) library(simplex)
:- use_module(library(simplex)).
:- use_module(library(lists)).
:- use_module(library(between)).

err(G, E) :- catch((G, fail), error(E0, _), true), E0 = E.

% n(Name, C) or C
post([], S, S).
post([C|Cs], S0, S) :- ( C = n(N,D) -> constraint(N, D, S0, S1) ; constraint(C, S0, S1) ), post(Cs, S1, S).
program(Cs, S) :- gen_state(S0), post(Cs, S0, S).
values(S, Xs, Vs) :- findall(V, (member(X,Xs), variable_value(S,X,V)), Vs).

knapsack -->
   constraint([6*x(1), 4*x(2)] =< 8),
   constraint([x(1)] =< 1),
   constraint([x(2)] =< 2).
:- gen_state(S0), phrase((knapsack, maximize([7*x(1),4*x(2)])), S0, S), values(S, [x(1),x(2)], [1,1r2]), objective(S, 9).
:- gen_state(S0), phrase((knapsack, constraint(integral(x(1))), constraint(integral(x(2))), maximize([7*x(1),4*x(2)])), S0, S),
   values(S, [x(1),x(2)], [0,2]), objective(S, 8).
:- program([[0.3*x1,0.1*x2] =< 2.7, [0.5*x1,0.5*x2] = 6, [0.6*x1,0.4*x2] >= 6], S0), minimize([0.4*x1,0.5*x2], S0, S),
   values(S, [x1,x2], [15r2,9r2]), objective(S, 21r4).
:- program([[c(1),5*c(5),20*c(20)] = 111, [c(1)] =< 3, [c(5)] =< 20, [c(20)] =< 10,
            integral(c(1)), integral(c(5)), integral(c(20))], S0),
   minimize([c(1),c(5),c(20)], S0, S), values(S, [c(1),c(5),c(20)], [1,2,5]).

% no solution, no bound
:- program([[x] >= 3, [x] =< 2], S), \+ maximize([x], S, _), \+ minimize([], S, _).
:- program([[x] >= 3], S), \+ maximize([x], S, _), minimize([x], S, S1), objective(S1, 3).
:- program([[2*x] = 3, integral(x)], S), \+ maximize([x], S, _).

% all variables are >= 0; the right side may be negative
:- program([[x] >= -3], S0), minimize([x], S0, S), objective(S, 0).
:- program([[-1*x] >= -6], S0), maximize([x], S0, S), objective(S, 6).
:- program([[-x,2*3*y,x] =< 1/2], S0), maximize([y], S0, S), variable_value(S, y, 1r12).
:- program([[x,2*x] =< 4], S0), maximize([x], S0, S), variable_value(S, x, 4r3), variable_value(S, z, 0).
:- program([[x] = 0, [x,y] =< 4, [y] = 3], S0), maximize([x,y], S0, S), values(S, [x,y], [0,3]).
:- gen_state(S0), maximize([], S0, S), objective(S, 0), minimize([x], S0, S1), objective(S1, 0), variable_value(S1, x, 0).

% names, shadow prices
prices(S, Ps) :- findall(P, (member(N,[a,b,c]), shadow_price(S,N,P)), Ps).
:- program([n(a,[x,y] >= 4), n(b,[x] =< 3), n(c,[y] =< 9)], S0), minimize([2*x,3*y], S0, S), objective(S, 9), prices(S, [3,-1,0]).
:- program([n(a,[x,y] = 4), n(b,[x] =< 3), n(c,[y] =< 9)], S0), minimize([2*x,3*y], S0, S), prices(S, [3,-1,0]).
:- program([n(a,[x,y] = 4), n(b,[x] =< 3), n(c,[y] >= 2)], S0), maximize([2*x,3*y], S0, S), objective(S, 12), prices(S, [3,0,0]).
:- program([n(a,[x,y] =< 4), n(b,[x] >= 1)], S0), maximize([2*x,3*y], S0, S), prices(S, [3,-1]), \+ shadow_price(S, zz, _).
:- program([n(a,[x] =< 4)], S0), constraint_add(a, [y], S0, S1), maximize([x,2*y], S1, S), objective(S, 8), \+ constraint_add(b, [y], S0, _).

% a solved program can be continued
:- program([[x] =< 5], S0), maximize([x], S0, S1), objective(S1, 5), constraint([x] =< 3, S1, S2), \+ objective(S2, _),
   maximize([x], S2, S3), objective(S3, 3).

% errors
:- gen_state(S), err(constraint(x =< 5, S, _), type_error(list,x)), err(constraint([x] < 5, S, _), type_error(linear_constraint,_)),
   err(constraint([_] =< 5, S, _), instantiation_error), err(constraint(_, S, _), instantiation_error),
   err(constraint([x*2] =< 5, S, _), type_error(evaluable,x/0)), err(constraint([3] =< 5, S, _), type_error(_,3)),
   err(constraint([x] =< 5, foo, _), type_error(linear_program,foo)).

% transportation/4, assignment/2
:- transportation([12,7,14], [3,9,3,18], [[20,40,70,50],[100,60,90,80],[10,110,30,200]], P), P == [[0,0,0,12],[0,1,0,6],[3,8,3,0]].
:- \+ transportation([5], [3], [[1]], _), \+ assignment([[1,2],[3]], _), assignment([], []).
:- transportation([1r2,1r2], [1], [[1],[2]], P), P == [[1r2],[1r2]].
:- assignment([[10,19,8,15],[10,18,7,17],[13,16,9,14],[12,19,8,18]], P), P == [[0,0,0,1],[1,0,0,0],[0,1,0,0],[0,0,1,0]].

% Random programs: no other change of the right sides brings more than the prices say;
% the plans cost what the linear program says.
r(S0, S, Lo, Hi, X) :- S is (S0*1103515245+12345) mod 2147483648, X is Lo+(S//65536) mod (Hi-Lo+1).
rs(0, S, S, _, _, []) :- !.
rs(N, S0, S, Lo, Hi, [X|Xs]) :- r(S0, S1, Lo, Hi, X), N1 is N-1, rs(N1, S1, S, Lo, Hi, Xs).
terms([], _, []).
terms([C|Cs], I, [C*x(I)|Ts]) :- I1 is I+1, terms(Cs, I1, Ts).
cons(0, _, S, S, []) :- !.
cons(K, N, S0, S, [c(K,T,Op,B)|Cs]) :-
   rs(N, S0, S1, -3, 6, C), terms(C, 1, T), r(S1, S2, 0, 9, O), ( O < 5 -> Op = (=<) ; O < 9 -> Op = (>=) ; Op = (=) ),
   r(S2, S3, 0, 20, B), K1 is K-1, cons(K1, N, S3, S, Cs).
named([], []).
named([c(K,T,Op,B)|Cs], [n(K,C)|Ns]) :- C =.. [Op,T,B], named(Cs, Ns).
optimum(max, O, S0, S) :- maximize(O, S0, S).
optimum(min, O, S0, S) :- minimize(O, S0, S).
solve(Cs, D, O, S) :- named(Cs, Ns), program(Ns, S0), optimum(D, O, S0, S).
problem(Seed, Cs, D, O) :-
   r(Seed, S1, 2, 4, N), r(S1, S2, 1, 5, K), cons(K, N, S2, S3, Cs), rs(N, S3, S4, -4, 7, Oc), terms(Oc, 1, O),
   r(S4, _, 0, 1, X), ( X = 0 -> D = max ; D = min ).
change([], [], [], [], G, G).
change([c(K,T,Op,B)|Cs], [P|Ps], [E|Es], [c(K,T,Op,B1)|Ds], G0, G) :- B1 is B+E, G1 is G0+P*E, change(Cs, Ps, Es, Ds, G1, G).
check(Seed) :-
   problem(Seed, Cs, D, O), solve(Cs, D, O, S), objective(S, V),
   findall(P, (member(c(K,_,_,_),Cs), shadow_price(S,K,P)), Ps), length(Cs, N),
   \+ ( between(1, 6, J), Seed1 is Seed+J, rs(N, Seed1, _, -2, 2, Es), change(Cs, Ps, Es, Cs1, 0, G),
        solve(Cs1, D, O, S1), objective(S1, V1), ( D = max -> V1 > V+G ; V1 < V+G ), print(wrong(Seed,Es)), nl ).
:- findall(x, (between(1,300,I), Seed is I*7919, check(Seed)), L), length(L, N), N > 80.

row(N, S0, S, R) :- rs(N, S0, S, -4, 12, R).
rows(0, _, S, S, []) :- !.
rows(M, N, S0, S, [R|Rs]) :- row(N, S0, S1, R), M1 is M-1, rows(M1, N, S1, S, Rs).
split(T, [_], [T]) :- !.
split(T, [W|Ws], [D|Ds]) :- D is min(T,W), T1 is T-D, split(T1, Ws, Ds).
cost([], _, O, O).
cost([R|Rs], I, O0, O) :- findall(C*x(I,J), nth1(J,R,C), L), append(L, O0, O1), I1 is I+1, cost(Rs, I1, O1, O).
plan_cost(P, Cs, V) :- findall(X, (nth1(I,P,R), nth1(I,Cs,C), nth1(J,R,A), nth1(J,C,B), X is A*B), Xs), sumlist(Xs, V).
check_plan(I) :-
   Seed is I*104729, r(Seed, R0, 1, 5, M), r(R0, R1, 1, 5, N), rs(M, R1, R2, 0, 9, Ss), sumlist(Ss, T), rs(N, R2, R3, 0, 9, Ws),
   split(T, Ws, Ds), rows(M, N, R3, _, Cs), transportation(Ss, Ds, Cs, P), plan_cost(P, Cs, V),
   findall([x(I1,J1)|Xs] = A, (nth1(I1,Ss,A), J1 = 1, findall(x(I1,J2), (between(2,N,J2)), Xs)), C1),
   findall([x(1,J1)|Xs] = A, (nth1(J1,Ds,A), findall(x(I2,J1), (between(2,M,I2)), Xs)), C2),
   append(C1, C2, C3), program(C3, S0), cost(Cs, 1, [], O), minimize(O, S0, S), objective(S, V).
:- findall(x, (between(1,200,I), check_plan(I)), L), length(L, 200).
