% Dynamic predicates (2026-12-23): facts are matched without a closure,
% clauses that cannot match are passed over, indexes on further arguments
% and one level into compounds.  Random asserts, retracts and calls, compared
% with a list of the clauses searched one by one.
:- use_module(library(lists)).
:- use_module(library(between)).
:- dynamic(dx/3).
:- dynamic(dx_seed/1).
:- dynamic(dx_n/1).

rnd(N, R) :- retract(dx_seed(S)), !, S1 is (S*1103515245 + 12345) mod 2147483648, assertz(dx_seed(S1)),
             R is (S1 >> 8) mod N.
pick(L, X) :- length(L, N), rnd(N, I), nth0(I, L, X).
atomic_(X) :- pick([a,b,c,'[]',[],1,2,3,-1,1.5,0.0,123456789012345678901234567890,"s",'',x1,x2,x3], X).
% dx_term(Vars, Depth, T)
dx_term(Vs, D, T) :- rnd(10, R), dx_term(R, Vs, D, T).
dx_term(0, Vs, _, T) :- !, pick(Vs, T).
dx_term(1, _, _, _) :- !.
dx_term(R, Vs, D, T) :- D > 0, R < 7, !, D1 is D-1, rnd(6, K), dx_comp(K, Vs, D1, T).
dx_term(_, _, _, T) :- atomic_(T).
dx_comp(0, Vs, D, f(X))     :- dx_term(Vs, D, X).
dx_comp(1, Vs, D, f(X,Y))   :- dx_term(Vs, D, X), dx_term(Vs, D, Y).
dx_comp(2, Vs, D, g(X))     :- dx_term(Vs, D, X).
dx_comp(3, Vs, D, X-Y)      :- dx_term(Vs, D, X), dx_term(Vs, D, Y).
dx_comp(4, Vs, D, [X|Y])    :- dx_term(Vs, D, X), dx_term(Vs, D, Y).
dx_comp(5, Vs, D, h(X,Y,a)) :- dx_term(Vs, D, X), dx_term(Vs, D, Y).
dx_head(dx(X,Y,Z)) :- Vs = [_,_,_,_], dx_term(Vs, 2, X), dx_term(Vs, 2, Y), dx_term(Vs, 1, Z).
dx_clause(H, B) :- dx_head(H), rnd(5, R), ( R = 0 -> H = dx(X,_,_), B = (X = X, true) ; B = true ).

% the reference: Cs, the clauses in order
ref_call([H0-B0|Cs], G, S) :- copy_term(H0-B0, H-B), ( G = H, call(B), S = G ; ref_call(Cs, G, S) ).
ref_clause([H0-B0|Cs], G, S) :- copy_term(H0-B0, H-B), ( G = H, S = G-B ; ref_clause(Cs, G, S) ).
sols(T, G, L) :- catch(findall(T, G, L), error(E,_), (functor(E, F, _), L = F)).
same(A, B) :- copy_term(A, A1), copy_term(B, B1), numv(A1), numv(B1), A1 == B1.
numv(T) :- term_variables(T, Vs), num(Vs, 0).
num([], _).
num([V|Vs], N) :- V = '$v'(N), N1 is N+1, num(Vs, N1).
% the first clause that unifies with H (as retract/1), the rest
ref_retract([C0|Cs], H, Cs) :- copy_term(C0, C-_), \+ \+ C = H, !.
ref_retract([C|Cs], H, [C|Ds]) :- ref_retract(Cs, H, Ds).

step(Cs, Ds) :- length(Cs, N), rnd(20, R), step(R, N, Cs, Ds).
step(R, N, Cs, Ds) :- N < 60, R < 11, !, dx_clause(H, B),
    ( R < 3 -> asserta((dx(_,_,_) :- true)), retract((dx(_,_,_) :- true)), Ds = Cs   % something put in front, gone again
    ; R < 5 -> asserta((H :- B)), Ds = [H-B|Cs]
    ; assertz((H :- B)), append(Cs, [H-B], Ds) ).
step(R, _, Cs, Ds) :- R < 15, Cs = [_|_], !, dx_head(H),
    ( catch(ref_retract(Cs, H, Ds0), error(_,_), fail)
      -> ( catch(retract((H :- _)), error(_,_), fail) -> true ; write(no_retract(H)), nl, fail ), Ds = Ds0
    ; ( catch(retract((H :- _)), error(_,_), fail) -> write(retracted(H)), nl, fail ; true ), Ds = Cs ).
step(15, _, Cs, Ds) :- !, dx_head(H), H = dx(X,_,_), H2 = dx(X,_,_), catch(ref_del(Cs, H2, Ds0), error(_,_), Ds0 = err),
    ( Ds0 == err -> Ds = Cs ; retractall(H2), Ds = Ds0 ).
step(_, _, Cs, Cs).
ref_del([], _, []).
ref_del([C-B|Cs], H, Ds) :- copy_term(C, C1), ( \+ C1 = H -> Ds = [C-B|Es] ; Ds = Es ), ref_del(Cs, H, Es).

check(Cs) :- dx_head(G), check(Cs, G), G = dx(X,Y,Z), check(Cs, dx(X,_,_)), check(Cs, dx(_,Y,_)), check(Cs, dx(_,_,Z)).
check(Cs, G) :- sols(S1, ref_call(Cs, G, S1), L1), sols(G, dx_call(G), L2),
    ( same(L1, L2) -> true ; write(call(G)), nl, print(L1), nl, print(L2), nl, fail ),
    sols(S2, ref_clause(Cs, G, S2), M1), sols(G-B, clause(G, B), M2),
    ( same(M1, M2) -> true ; write(clause(G)), nl, print(M1), nl, print(M2), nl, fail ).
dx_call(G) :- G = dx(X,Y,Z), dx(X,Y,Z).
% the clauses themselves, in order
store(Cs) :- findall(H-B, (H = dx(_,_,_), clause(H, B)), L), same(L, Cs).

dx_run(0, Cs) :- !, store(Cs).
dx_run(N, Cs) :- step(Cs, Ds), ( store(Ds) -> true ; write(store_differs), nl, halt ), check(Ds), !, N1 is N-1, dx_run(N1, Ds).
dx_go(Seed, N) :- retractall(dx(_,_,_)), retractall(dx_seed(_)), assertz(dx_seed(Seed)), dx_run(N, []).

:- between(1, 8, S), \+ dx_go(S, 250) -> write(failed), nl, fail ; true.
:- mi_jit:compile_all, ( between(11, 18, S), \+ dx_go(S, 250) -> write(failed), nl, fail ; true ).

% passed over: no choicepoint left
:- dynamic(dy/3).
:- ( between(1, 50, I), J is I mod 7, assertz(dy(foo(I), J, [I])), fail ; true ).
det(G) :- call_cleanup(G, D = yes), D == yes.
:- det(dy(foo(17), _, _)), det(dy(_, _, [23])), det(dy(foo(50), 1, _)), findall(X, dy(foo(X), 3, _), L), L == [3,10,17,24,31,38,45].
% logical update view through an index
:- findall(X, ( dy(foo(X), 3, _), ( X = 3 -> assertz(dy(foo(99), 3, x)), retract(dy(foo(45), _, _)) ; true ) ), L), L == [3,10,17,24,31,38,45],
   findall(X, dy(foo(X), 3, _), L2), L2 == [3,10,17,24,31,38,99].
% occurs_check error: a head with a variable twice is not passed over
:- dynamic(dz/3).
:- assertz(dz(V, V, b)), catch((dz(X, f(X), a), R = yes ; R = no), error(E, _), R = error), !, R == error.
% an attributed variable: goals woken as before
:- dynamic(dw/2).
:- assertz(dw(1, a)), assertz(dw(2, b)), assertz(dw(3, c)),
   freeze(X, X > 1), findall(X-Y, dw(X, Y), L), L == [2-b,3-c].
