% append/3 (2026-12-23): no occurs check for arguments the caller hands over
% as fresh variables; append(X,Y,L) splits L without auxiliary variables.
% Compared with app/3 below: solutions, their order, occurs_check errors,
% woken goals -- interpreted and jitted.
:- use_module(library(lists)).
:- use_module(library(between)).
app([], L, L).
app([H|T], L, [H|R]) :- app(T, L, R).

:- dynamic(ap_log/1).
:- dynamic(ap_seed/1).
w(X) :- assertz(ap_log(X)).

% the same clauses with append/3 (a) and app/3 (b)
a(1, X, Y, Z, r) :- append(X, Y, Z).
a(2, _, _, Z, A-B) :- append(A, B, Z).
a(3, X, Y, _, C) :- append(X, Y, C).
a(4, _, _, Z, P) :- append(_, [P|_], Z).
a(5, _, _, Z, A) :- append(A, A, Z).
a(6, X, _, Z, A-B) :- A = X, append(A, B, Z).
a(7, _, Y, Z, F-A) :- F = f(A), append(A, Y, Z).
a(8, X, _, Z, B) :- append(X, B, Z), nonvar(B).
a(9, X, Y, _, C) :- append(X, Y, C), append(_, [_|D], C), D \== [].
a(10, X, Y, Z, D-E) :- a_out(X, Y, D), a_split(Z, E, _).
a(11, X, _, Z, A) :- ( append(X, A, Z) -> true ; A = none ).
a(12, X, Y, Z, A) :- freeze(X, w(x(X))), freeze(A, w(a(A))), freeze(Y, w(y(Y))), append(A, Y, Z), X = A.
a(13, _, _, Z, A-B) :- A = [_|T], append(T, B, Z).
a(14, X, Y, Z, C) :- append(X, Y, C), C = Z.
a(15, X, Y, Z, D) :- append(X, B, Z), append(B, Y, D).
b(1, X, Y, Z, r) :- app(X, Y, Z).
b(2, _, _, Z, A-B) :- app(A, B, Z).
b(3, X, Y, _, C) :- app(X, Y, C).
b(4, _, _, Z, P) :- app(_, [P|_], Z).
b(5, _, _, Z, A) :- app(A, A, Z).
b(6, X, _, Z, A-B) :- A = X, app(A, B, Z).
b(7, _, Y, Z, F-A) :- F = f(A), app(A, Y, Z).
b(8, X, _, Z, B) :- app(X, B, Z), nonvar(B).
b(9, X, Y, _, C) :- app(X, Y, C), app(_, [_|D], C), D \== [].
b(10, X, Y, Z, D-E) :- app(X, Y, D), app(E, _, Z).
b(11, X, _, Z, A) :- ( app(X, A, Z) -> true ; A = none ).
b(12, X, Y, Z, A) :- freeze(X, w(x(X))), freeze(A, w(a(A))), freeze(Y, w(y(Y))), app(A, Y, Z), X = A.
b(13, _, _, Z, A-B) :- A = [_|T], app(T, B, Z).
b(14, X, Y, Z, C) :- app(X, Y, C), C = Z.
b(15, X, Y, Z, D) :- app(X, B, Z), app(B, Y, D).
a_out(X, Y, Z) :- append(X, Y, Z).          % passes a fresh argument on
a_split(Z, X, Y) :- append(X, Y, Z).

rnd(N, R) :- retract(ap_seed(S)), !, S1 is (S*1103515245 + 12345) mod 2147483648, assertz(ap_seed(S1)),
             R is (S1 >> 8) mod N.
% terms over a few shared variables: also cyclic attempts
el(Vs, D, T) :- rnd(9, R), ( R < 4 -> nth0(R, Vs, T) ; R < 6 -> nth0(R, [_,_,_,_,a,b], T)
                           ; D > 0, D1 is D-1, ( R = 6 -> T = f(X), el(Vs, D1, X) ; ls(Vs, D1, T) ) ; T = c ).
ls(Vs, D, L) :- rnd(12, R), ( R < 4 -> L = [] ; R < 6 -> I is R-4, nth0(I, Vs, L) ; R = 6 -> L = d ; R = 7 -> L = "ab"
                           ; L = [X|T], el(Vs, D, X), ls(Vs, D, T) ).

sols(G, R, L-W) :- retractall(ap_log(_)),
    catch(findall(R-G, lim(G), L), error(E,_), (functor(E, F, _), L = F)), findall(X, ap_log(X), W).
lim(G) :- retractall(ap_seed2(_)), assertz(ap_seed2(0)), call(G), retract(ap_seed2(N)), N1 is N+1, assertz(ap_seed2(N1)), ( N1 >= 6 -> ! ; true ).
:- dynamic(ap_seed2/1).
nv(A, B) :- copy_term(A, B, _), term_variables(B, Vs), nv_(Vs, 0).
nv_([], _).
nv_([V|Vs], N) :- V = '$v'(N), N1 is N+1, nv_(Vs, N1).
same(I, X, Y, Z, K) :- sols(a(I,X,Y,Z,R), k(X,Y,Z,R), S1), sols(b(I,X,Y,Z,R), k(X,Y,Z,R), S2), rel(S1, T1), rel(S2, T2), nv(T1, U1), nv(T2, U2),
    ( U1 == U2 -> true ; write(K-a(I,X,Y,Z)), nl, print(U1), nl, print(U2), nl, fail ).
rel(L-W, L1-W) :- ( atom(L) -> L1 = L ; findall(R, member(R-_, L), L1) ).
% Z a list with an end, X and Y where needed: else append(X,[a],X) runs forever
close(I, X, Y, Z) :- end(Z), ( memberchk(I, [9,14]) -> end(X), end(Y) ; true ).
end(L) :- var(L), !, L = [].
end([_|T]) :- !, end(T).
end(_).
go(0) :- !.
go(N) :- Vs = [_,_,_,_], ls(Vs, 1, X), ls(Vs, 1, Y), ls(Vs, 2, Z), rnd(15, I0), I is I0+1, close(I, X, Y, Z), same(I, X, Y, Z, N), N1 is N-1, go(N1).

run(S, N) :- retractall(ap_seed(_)), assertz(ap_seed(S)), go(N).
:- run(1, 4000).
:- mi_jit:compile_all, run(2, 4000).
% deterministic where only one split is left
det(G) :- call_cleanup(G, D = yes), D == yes.
:- det(append(_, _, [])), det(append([1], _, [1,2])), det(append(_, _, foo)).
:- findall(X-Y, append(X, Y, foo), L), L == [[]-foo].
