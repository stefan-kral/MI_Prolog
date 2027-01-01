%  (2026-12-21) JIT: a variable confined to one disjunct (first occurring
%  there, used nowhere else) is named directly in it -- e.g. the output of
%  a functional form: z_pred(V1, V3) in between1dX of clpz becomes
%  let v3 = fn__z_pred_2_io v1 (plan_body, case I_Or).  Same answers, in
%  the same order, interpreted and jitted, also on backtracking.
:- use_module(library(lists)).
:- use_module(library(ints)).

down(L, U, X) :- ( L == U -> X = U ; X = U ; z_pred(U, U0), down(L, U0, X) ).
alt3(X, Y) :- ( Y = a(X) ; atom_length(X, N), Y = len(N) ; succ(M, 3), Y = s(M, X) ).
nested(X, R) :- ( X > 0, ( succ(X, S), R = up(S) ; z_pred(X, P), R = down(P) ) ; R = zero ).

ob_all :-
    findall(X, down(1, 4, X), L1), L1 == [4, 3, 2, 1],
    findall(Y, alt3(abc, Y), L2), L2 == [a(abc), len(3), s(2, abc)],
    findall(R, nested(5, R), L3), L3 == [up(6), down(4), zero],
    findall(R, nested(0, R), L4), L4 == [zero],
    catch((alt3(f(x), _), fail ; true), _, true).
:- ob_all.
:- mi_jit:compile_all, ob_all.
