% call(G) with G written out is compiled as the goal G itself (2026-12-23),
% unless that would differ: a cut of its own, a variable or non-callable
% subgoal (type errors at the conversion, ISO 7.8.3)
cl_p(1). cl_p(2). cl_p(3).
cl_a(X) :- call((cl_p(X), X > 1)).
cl_b(X) :- call((cl_p(X), !)).
cl_c :- call((fail, 1)).
cl_d(G) :- call((fail, G)).
cl_e(X) :- call(( cl_p(X), X > 1 -> true ; X = none )).
cl_f(X) :- cl_p(X), call(X >= 2), !.
cl_f(none).
cl_g(X) :- call(user:cl_p(X)).
cl_h(X) :- once((cl_p(X), !)).
cl_h(zweite).
cl_i :- call(1).
cl_j(X) :- G = cl_p(X), call(G).
cl_k(X) :- call(call(cl_p(X))).
cl_l(X) :- call(\+ cl_p(9)), X = ja.
cl_m(X) :- call(freeze(X, cl_p(X))), X = 2.
cl_n(X) :- call(X = 1), call(call((X = 1 ; X = 2))).
cl_o(X) :- cl_p(X), \+ call(!).
cl_o(letzte).
cl_lp(0) :- !.
cl_lp(N) :- N1 is N-1, call(cl_lp(N1)).
cl_r(T, G, R) :- catch(findall(T, G, R), error(R, _), true).
cl_all([R1,R2,R3,R4,R5,R6,R7,R8,R9,R10,R11,R12,R13,R14,R15,R16,R17]) :-
    cl_r(X,cl_a(X),R1), cl_r(X,cl_b(X),R2), cl_r(x,cl_c,R3), cl_r(x,cl_d(1),R4),
    cl_r(x,cl_d(true),R5), cl_r(X,cl_e(X),R6), cl_r(X,cl_f(X),R7), cl_r(X,cl_g(X),R8),
    cl_r(X,cl_h(X),R9), cl_r(x,cl_i,R10), cl_r(X,cl_j(X),R11), cl_r(X,cl_k(X),R12),
    cl_r(X,cl_l(X),R13), cl_r(X,cl_m(X),R14), cl_r(X,cl_n(X),R15), cl_r(X,cl_o(X),R16),
    cl_r(x,cl_lp(300000),R17).
cl_exp([[2,3],[1],type_error(callable,(fail,1)),type_error(callable,(fail,1)),[],[2],[2],
        [1,2,3],[1,zweite],type_error(callable,1),[1,2,3],[1,2,3],[ja],[2],[1],[letzte],[x]]).
:- cl_all(R), cl_exp(E), R == E.
:- mi_jit:compile_all, cl_all(R), cl_exp(E), R == E.
% the clause as written: clause/2 still shows call/1
:- dynamic(cl_dy/1).
cl_dy(X) :- call(cl_p(X)).
:- clause(cl_dy(_), B), B = call(cl_p(_)).
