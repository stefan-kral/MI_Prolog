% member/2, memberchk/2 (2026-12-23): elements whose structure differs from
% X's are passed over by a test that binds nothing -- not if the unification
% would raise an occurs_check error or call an attribute hook before it gets
% to the difference.  (Goals of two variables made equal: in either order.)  Compared with mem/2, memchk/2 below: solutions, order,
% errors, woken goals and hooks -- interpreted and jitted.
:- use_module(library(lists)).
:- use_module(library(between)).
:- use_module(library(clpz)).
mem(X, [X|_]).
mem(X, [_|T]) :- mem(X, T).
memchk(X, L) :- mem(X, L), !.
:- dynamic(mp_log/1).
:- dynamic(mp_seed/1).
w(X) :- assertz(mp_log(X)).

rnd(N, R) :- retract(mp_seed(S)), !, S1 is (S*1103515245 + 12345) mod 2147483648, assertz(mp_seed(S1)),
             R is (S1 >> 8) mod N.
tm(Vs, D, T) :- rnd(20, R), tm(R, Vs, D, T).
tm(R, Vs, _, T) :- R < 8, !, I is R mod 4, nth0(I, Vs, T).
tm(R, Vs, D, T) :- R < 14, D > 0, !, D1 is D-1, rnd(8, K), st(K, Vs, D1, T).
tm(_, _, _, T) :- rnd(12, I), nth0(I, [a,b,1,2,[],'[]',1.0,"ab",123456789012345678901234567890,a,b,1], T).
st(0, Vs, D, f(X)) :- tm(Vs, D, X).
st(1, Vs, D, g(X)) :- tm(Vs, D, X).
st(2, Vs, D, f(X,Y)) :- tm(Vs, D, X), tm(Vs, D, Y).
st(3, Vs, D, X-Y) :- tm(Vs, D, X), tm(Vs, D, Y).
st(4, Vs, D, [X|Y]) :- tm(Vs, D, X), tm(Vs, D, Y).
st(5, Vs, D, h(X,Y,Z)) :- tm(Vs, D, X), tm(Vs, D, Y), tm(Vs, D, Z).
st(6, Vs, D, h(X,Y,Z)) :- tm(Vs, D, X), tm(Vs, D, Y), tm(Vs, D, Z).
st(7, Vs, D, h(X,Y,Z,Y)) :- tm(Vs, D, X), tm(Vs, D, Y), tm(Vs, D, Z).
el(Vs, T) :- rnd(3, R), ( R = 0 -> tm(Vs, 2, T) ; rnd(8, K), st(K, Vs, 1, T) ).
ls(0, _, T) :- !, rnd(8, R), ( R = 0 -> T = d ; T = [] ).
ls(N, Vs, [X|T]) :- el(Vs, X), N1 is N-1, ls(N1, Vs, T).
attr(0, _).
attr(1, [A,B|_]) :- freeze(A, w(a(A))), freeze(B, w(b(B))).
attr(2, [A,B|_]) :- dif(A, B).
attr(3, [A,B|_]) :- A in 0..1, A #< B.
attr(4, [A,_,C|_]) :- when(?=(A,C), w(ac)).

sols(G, T, L-W) :- retractall(mp_log(_)), catch(findall(T, G, L0), error(E,_), (functor(E, F, _), L0 = F)), findall(X, mp_log(X), W1), nv(L0-W1, L-W2), log_sort(W2, W).
% the log: only what was called, in standard order
log_sort(L, S) :- findall(F-t, (member(T,L), ( compound(T) -> functor(T,F,_) ; F = T )), Ks), keysort(Ks, S).
nv(A, B) :- copy_term(A, B, _), term_variables(B, Vs), nv_(Vs, 0).
nv_([], _).
nv_([V|Vs], N) :- V = '$v'(N), N1 is N+1, nv_(Vs, N1).
same(K, G1, G2, T) :- sols(G1, T, S1), sols(G2, T, S2), ( S1 == S2 -> true ; write(K-G1), nl, print(S1), nl, print(S2), nl, fail ).
go(0) :- !.
go(N) :- Vs = [_,_,_,_], el(Vs, X), rnd(6, Len), ls(Len, Vs, L), rnd(8, A0), A is max(0, A0-3),
    same(N-A, (attr(A,Vs), member(X,L)), (attr(A,Vs), mem(X,L)), X-Vs),
    same(N-A, (attr(A,Vs), memberchk(X,L)), (attr(A,Vs), memchk(X,L)), X-Vs), N1 is N-1, go(N1).
run(S, N) :- retractall(mp_seed(_)), assertz(mp_seed(S)), go(N).
:- run(1, 4000).
:- mi_jit:compile_all, run(2, 4000).

det(G) :- call_cleanup(G, D = yes), D == yes.
:- det(member(k(2)-V, [k(1)-a,k(2)-b,k(3)-c])), V == b.
:- det(member(h(_,2,_), [h(a,1,b),h(_,_,_),h(c,3,d)])).
% the error comes before the argument that differs
:- catch(( member(h(X,X,a), [h(Y,f(Y),b)]) -> R = yes ; R = no ), error(E,_), R = error), R == error.
:- \+ member(h(a,X,f(X)), [h(b,Y,Y)]).
