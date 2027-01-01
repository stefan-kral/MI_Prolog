% JIT fact tables (2026-12-24): the trail entries of the variables a call
% binds are made once for all rows; the argument whose bucket is used is not
% tested again.  Random calls of tables (ft/4, fu/3, jitted) against the same
% facts as dynamic clauses: answers, order, what is left bound afterwards.
:- use_module(library(lists)).
:- use_module(library(between)).
:- use_module(library(clpz)).
:- dynamic(fr_seed/1).
:- dynamic(dt/4).
:- dynamic(du/3).
:- dynamic(fr_log/1).
rnd(N, R) :- retract(fr_seed(S)), !, S1 is (S*1103515245 + 12345) mod 2147483648, assertz(fr_seed(S1)),
             R is (S1 >> 8) mod N.
val(1, V) :- rnd(6, V).
val(2, V) :- rnd(5, I), nth0(I, [a,b,c,[],'[]'], V).
val(3, V) :- rnd(9, I), nth0(I, [a,1,f(a),f(1),[a],"ab",1.5,123456789012345678901234567890,g(a,1)], V).
val(4, V) :- rnd(200, V).
gen_t(0) :- !.
gen_t(N) :- val(1,A), val(2,B), val(3,C), val(4,D), assertz(dt(A,B,C,D)), val(3,E), val(1,F), assertz(du(E,F,F)), M is N-1, gen_t(M).
:- assertz(fr_seed(7)), gen_t(120).
:- open('/tmp/mi_regr_jit_facts_bind.pl', write, S),
   ( dt(A,B,C,D), writeq(S, ft(A,B,C,D)), write(S, '.\n'), fail ; true ),
   ( du(A,B,C), writeq(S, fu(A,B,C)), write(S, '.\n'), fail ; true ), close(S).
:- set_prolog_flag(double_quotes, chars), consult('/tmp/mi_regr_jit_facts_bind.pl').

garg(Vs, _, A) :- rnd(10, R), R < 5, !, I is R mod 4, nth0(I, Vs, A).
garg(_, _, _) :- rnd(4, 0), !.
garg(Vs, _, f(X)) :- rnd(8, 0), !, nth0(0, Vs, X).
garg(_, K, A) :- val(K, A).
goal(Vs, T, D) :- rnd(3, R), ( R < 2 -> garg(Vs,1,A), garg(Vs,2,B), garg(Vs,3,C), garg(Vs,4,E), T = ft(A,B,C,E), D = dt(A,B,C,E)
                             ; garg(Vs,3,A), garg(Vs,1,B), garg(Vs,1,C), T = fu(A,B,C), D = du(A,B,C) ).
% a goal around one or two calls
wrap(0, G, _, G, _).
wrap(1, G1, G2, (G1, G2), _).
wrap(2, G1, G2, (G1, !, G2), _).
wrap(3, G1, G2, ( G1 -> G2 ; true ), _).
wrap(4, G1, G2, ( \+ G1 ; G2 ), _).
wrap(5, G1, G2, ( catch((G1, throw(b)), b, true), G2 ), _).
wrap(6, G1, G2, ( G1, once(G2) ), _).
wrap(7, G1, G2, ( findall(x, G1, L), length(L, N), X = N, G2 ), [X|_]).
wrap(8, G1, G2, ( G1, X == Y ; G2 ), [X,Y|_]).
attr(0, _).
attr(1, [A,B|_]) :- freeze(A, assertz(fr_log(A))), freeze(B, ( assertz(fr_log(b(B))), B \== a )).
attr(2, [A,B|_]) :- dif(A, B).
attr(3, [A|_])   :- A in 0..3.
attr(4, [A,B|_]) :- A = B.
attr(5, [A,B,C|_]) :- when((nonvar(A);nonvar(B)), C = 1).
sols(G, Vs, L-W) :- retractall(fr_log(_)), catch(findall(Vs, call(G), L0), error(E,_), functor(E, L0, _)), findall(X, fr_log(X), W0), nv(L0-W0, L-W).
nv(A, B) :- copy_term(A, B, _), term_variables(B, Vs), nv_(Vs, 0).
nv_([], _).
nv_([V|Vs], N) :- V = '$v'(N), N1 is N+1, nv_(Vs, N1).
go(0) :- !.
go(N) :- Vs = [_,_,_,_], goal(Vs, T1, D1), goal(Vs, T2, D2), rnd(9, W), wrap(W, T1, T2, T, Vs), wrap(W, D1, D2, D, Vs), rnd(9, A0), A is max(0, A0-3),
    sols((attr(A,Vs), T), Vs, S1), sols((attr(A,Vs), D), Vs, S2),
    % a clpz variable against an atom: the error comes only if no other
    % argument has ruled the row out before
    ( S1 == S2 -> true ; A = 3, ( S1 = type_error-_ ; S2 = type_error-_ ) -> true ; write(N-A-T), nl, print(S1), nl, print(S2), nl, fail ), term_variables(Vs, Ws), length(Ws, 4), N1 is N-1, go(N1).
run(S, N) :- retractall(fr_seed(_)), assertz(fr_seed(S)), go(N).
:- run(1, 1500).
:- mi_jit:compile_all, mi_jit:explain(ft/4, Ds), member(decision(_,_,K,_), Ds), K == fact_table -> true ; mi_jit:explain(ft/4, Ds), print(Ds), nl, fail.
:- run(2, 4000).
% an attributed variable twice in the call: was bound twice (to 1 and to a)
fr_t(A) :- freeze(A, true), ft(A, A, _, _).
:- \+ fr_t(_).
