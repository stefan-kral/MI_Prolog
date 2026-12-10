% -*- prolog -*-
% freeze/2 and binding a frozen variable to another variable (11 Dec 2026).
%  * X = Y with Y attributed (constraints, dif/2, freeze/2) woke X's frozen
%    goal at once, with X still unbound: freeze(X, (X > 0 -> ...)) then raised
%    instantiation_error, freeze(X, fail) made X = Y fail.  freeze/2 waits for
%    a nonvar; on X = Y it now moves to Y (SWI, SICStus).
%  * Goals frozen on one variable were woken newest first; now in the order
%    they were frozen (SWI, SICStus).
%  * findall/3 copies frozen goals of non-ground solutions.

:- use_module(library(clpz)).

:- dynamic(wl/1).
w(T) :- assertz(wl(T)).
log(L) :- findall(T, retract(wl(T)), L).

% not woken by aliasing
:- freeze(X, w(x)), Y in 0..3, X = Y, log(L), L == [].
:- freeze(X, w(x)), dif(Y, a), X = Y, log(L), L == [].
:- freeze(X, w(x)), freeze(Y, w(y)), X = Y, log(L), L == [].
:- freeze(X, fail), Y in 0..3, X = Y.
:- freeze(X, (X > 0 -> true ; true)), Y in 0..3, X = Y.
% ... but by the binding that follows
:- freeze(X, w(x)), Y in 0..3, X = Y, Y = 2, log(L), L == [x].
:- \+ (freeze(X, fail), Y in 0..3, X = Y, Y = 1).
:- freeze(X, (X > 0 -> w(pos) ; w(nonpos))), X in -1..1, Y in 0..1, X = Y, Y = 1, log(L), L == [pos].
:- freeze(X, w(x)), freeze(Y, w(y)), X = Y, Y = 1, log(L), L == [x,y].
% residual goal follows the variable (SWI 9: frozen/2 also lists the clpfd goals)
:- freeze(X, true), Y in 0..3, X = Y, frozen(Y, G), G = freeze(V, _), V == Y.

% creation order
:- freeze(X, w(a)), freeze(X, w(b)), X = 1, log(L), L == [a,b].
:- freeze(X, w(a)), X = Y, freeze(Y, w(b)), Y = 1, log(L), L == [a,b].
:- freeze(X, a), freeze(X, b), frozen(X, G), G = (freeze(_, user:a), freeze(_, user:b)).

% dif/2 and when/2 still react to aliasing
:- \+ (dif(X, Y), X = Y).
:- \+ (dif(X, Y), X in 0..2, Y in 0..2, X = Y).
:- when(?=(X, Z), w(eq)), dif(Y, a), X = Y, Y = Z, log(L), L == [eq].
:- when(nonvar(X), w(nv)), dif(Y, a), X = Y, log(L1), L1 == [], Y = b, log(L2), L2 == [nv].

% findall/3
:- findall(X, (freeze(X, w(no)), Y in 0..2, X = Y), [C]), frozen(C, G), G = freeze(_, _), log(L), L == [].
:- findall(X, freeze(X, w(c)), [C]), C = 1, log(L), L == [c].
:- findall(X, dif(X, a), [C]), \+ C = a.
