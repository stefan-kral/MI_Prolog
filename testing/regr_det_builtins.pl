% -*- prolog -*-
% Builtins that are semidet with functional forms (2026-12-16): the
% interpreter (SemidetPred) and the JIT (fn__* functional forms, used for a
% goal that is not the last one) give the same answers and errors.

rdb_u1(A, N) :- atom_chars(A, L), N = L.
rdb_u2(C, K1) :- char_code(C, K), K1 is K+1.
rdb_u3(K, C1) :- K1 is K+1, char_code(C, K1), atom_length(C, C1).
rdb_u4(T, P) :- strip_module(T, M, P0), P = M-P0.
rdb_u5(T, N) :- term_variables(T, Vs), N = Vs.
rdb_u6(T, X) :- copy_term_nat(T, C), X = c(C).
rdb_u7(N, M) :- number_codes(N, Cs), atom_codes(A, Cs), atom_length(A, M).
rdb_u8(A, X) :- atom_to_term(A, T, B), X = T-B.
rdb_u9(T, X) :- term_to_atom(T, A), atom_length(A, X).
rdb_u10(X) :- current_output(S), X = s(S).
rdb_u11(L, X) :- number_chars(N, L), X is N*2.
rdb_u12(A, X) :- term_to_atom(T, A), X = t(T).
rdb_u13(T, X) :- copy_term(T, C), X = c(C).
rdb_u14(T, X) :- copy_term(T, C, G), X = c(C, G).

rdb_r(G, R) :- catch((G -> R = G ; R = no), error(E, _), R = ex(E)).
rdb_goals([rdb_u1(abc,_), rdb_u1(_,_), rdb_u2(a,_), rdb_u2(ab,_), rdb_u3(97,_), rdb_u3(-5,_),
           rdb_u4(m:x,_), rdb_u4(x,_), rdb_u5(f(X,Y,X,Y),_), rdb_u6(f(X,X),_), rdb_u7(123,_),
           rdb_u7(_,_), rdb_u8('f(A,B,A)',_), rdb_u8('f(',_), rdb_u9(g(x),_), rdb_u9(_,_),
           rdb_u10(_), rdb_u11(['4','2'],_), rdb_u11([x],_), rdb_u12('h(Z, z)',_),
           rdb_u13(f(Q,Q),_), rdb_u14(f(Q),_)]).
rdb_all(Rs) :- rdb_goals(Gs), findall(R, (member(G, Gs), rdb_r(G, R)), Rs).

:- use_module(library(lists)).
:- dynamic(rdb_saved/1).
:- rdb_all(Rs), assertz(rdb_saved(Rs)).
:- rdb_all([_,_,R2,R3|_]), R2 = rdb_u2(a,98), R3 = ex(type_error(character,ab)).
:- mi_jit:compile_preds([rdb_u1/2, rdb_u2/2, rdb_u3/2, rdb_u4/2, rdb_u5/2, rdb_u6/2, rdb_u7/2, rdb_u8/2,
        rdb_u9/2, rdb_u10/1, rdb_u11/2, rdb_u12/2, rdb_u13/2, rdb_u14/2]).
:- rdb_all(Rs), rdb_saved(Rs0), Rs =@= Rs0.
% semidet: no choicepoint left
:- atom_codes(abc, L), L == [0'a,0'b,0'c].
:- \+ atom_chars(abc, [a,b]).
:- copy_term(f(X), Y), Y = f(Z), var(Z), X \== Z.
:- freeze(V, true), copy_term(V, W), frozen(W, G), G \== true.
