% clpz: posting a constraint again adds no second propagator (2026-12-18):
% propagator_posted/1 (native) finds an identical live propagator on the
% first variable.
:- use_module(library(clpz)).
:- use_module(library(mutable)).
:- use_module(library(lists)).
rcd_nprops(X, N) :- clpz:fd_get(X, _, fd_props(G, B, O)), length(G, A), length(B, Bn), length(O, C), N is A+Bn+C.
:- X in 0..9, Y in 0..9, X #\= Y, rcd_nprops(X, N1), X #\= Y, X #\= Y, Y #\= X, rcd_nprops(X, N2), N1 == N2.
:- X in 0..9, Y in 0..9, X #>= Y, rcd_nprops(X, N1), X #>= Y, rcd_nprops(X, N2), N1 == N2.
:- X in 0..9, Y in 0..9, X #\= Y, rcd_nprops(X, N1), Y #\= 3, X #\= 4, rcd_nprops(X, N2), N2 > N1 - 1.
% the constraints still work, with reification as well
:- X in 0..2, Y in 0..2, X #\= Y, X #\= Y, findall(X-Y, label([X, Y]), L), length(L, 6).
:- X in 0..1, X #\= 0, B #<==> (X #\= 0), X #\= 0, B == 1, X == 1.
% further apart: all propagators of the variable are searched
rcd_neq(X, V) :- V in 0..9, X #\= V.
:- X in 0..9, Y in 0..9, X #\= Y, maplist(rcd_neq(X), [A, B, C, D, E, F]), rcd_nprops(X, N1),
   X #\= Y, rcd_nprops(X, N2), N2 == N1, N1 >= 7.
