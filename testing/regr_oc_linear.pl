% JIT (2026-12-24): no occurs checks for (parts of) an argument whose
% variables occur nowhere else -- a new variable, a term of new variables --
% and for the second occurrence of a head variable first met in one.  All
% others stay: the same answers and occurs_check errors, interpreted and
% jitted.  Random programs: tools/oc_diff/gen.py.
:- use_module(library(lists)).
app([], L, L).
app([H|T], L, [H|R]) :- app(T, L, R).
tv(V, [[V]]) :- var(V), !.
tv(A, [[]]) :- atomic(A), !.
tv([A|B], [G,[G1|A1],[G2|A2]]) :- tv(A, [G1|A1]), tv(B, [G2|A2]), app(G1, G2, G).
tw(V, W, W, V).
tx(f(A,B), A, B).
ty(f(A,B), A, A, B).            % the third occurrence of A: checked
tz([A|T], g(A,A,T)).
ta(X, [X,X]).
tb(f(X), X, X).
tc(X, Y) :- td(X, Y, _).
td(X, f(X,Z), Z).

g(1, app([X,Y], [Z], R), [X,Y,Z,R]).      g(2, app(X, Y, [a,f(Z)]), X-Y-Z).
g(3, app([X], Y, [f(X)|Y]), X-Y).         g(4, app([a], X, X), X).
g(5, app([], X, [X]), X).                 g(6, app([a|T], T, [a,b,b]), T).
g(7, tv([X,a|Y], L), X-Y-L).              g(8, tv(X, [X]), X).
g(9, tv(X, [[f(X)]]), X).                 g(10, tw(X, Y, f(Y), Z), X-Y-Z).
g(11, tw(X, Y, f(X), Y), X-Y).            g(12, tw(X, f(X), Y, g(Y)), X-Y).
g(13, tx(f(A,B), g(B), g(A)), A-B).       g(14, tx(f(_,_), Z, h(Z)), Z).
g(15, tx(f(A,A), Z, h(Z)), A-Z).          g(16, tx(f(_,B), h(B), _), B).
g(17, ty(f(_,_), Z, f(Z), _), Z).         g(18, ty(f(_,_), Z, Z, f(Z)), Z).
g(19, ty(f(A,_), Z, Y, _), A-Z-Y).        g(20, ty(f(_,_), f(Y), Y, _), Y).
g(21, tz([_|_], g(X,f(X),_)), X).         g(22, tz([_|T], g(X,X,[X|T])), X-T).
g(23, tz([A|_], g(X,X,h(X))), A-X).       g(24, ta(f(Y), [_,Y]), Y).
g(25, ta(_, [Y,f(Y)]), Y).                g(26, ta(X, [X,_]), X).
g(27, tb(f(_), Y, h(Y)), Y).              g(28, tb(_, Y, h(Y)), Y).
g(29, tb(Y, Y, _), Y).                    g(30, tc(X, X), X).
g(31, tc(X, f(Y,X)), X-Y).                g(32, tc(_, f(Y,h(Y))), Y).
g(33, (A = [_|T], app(A, T, [a,b,b])), A).
g(34, (tx(f(A,B), X, Y), A = Y, X = h(B)), A-B).
g(35, (tx(Z, X, Y), Y = Z), X-Y).         g(36, (app([X|T], R, R1), T = [], R1 = [f(X)|_]), X-R).

sols(L) :- findall(I-S, ( g(I, G, T), catch(findall(T, lim(G), L0), error(E,_), ( functor(E, F, _), L0 = F )),
                          term_variables(L0, Vs), num(Vs, 0), S = L0 ), L).
:- dynamic(cnt/1).
lim(G) :- retractall(cnt(_)), assertz(cnt(0)), call(G), retract(cnt(N)), N1 is N+1, assertz(cnt(N1)), ( N1 >= 5 -> ! ; true ).
num([], _).
num([V|Vs], N) :- V = '$v'(N), N1 is N+1, num(Vs, N1).
:- dynamic(res/1).
:- sols(L), assertz(res(L)), length(L, 36), findall(I, member(I-occurs_check, L), Is), length(Is, N), N >= 12.
:- mi_jit:compile_all, sols(L), res(L0), ( member(I-S, L), memberchk(I-S0, L0), S \== S0 -> write(I), nl, print(S0), nl, print(S), nl, fail ; true ).
