% The clause store of dynamic predicates (2026-12-21): asserta/assertz in
% O(1), the logical update view by generations, a first-argument index
% (from 8 clauses on), compaction of retracted clauses.
:- use_module(library(lists)).
:- use_module(library(between)).

:- dynamic(ds_a/1).
% order: asserta to the front, assertz to the end, also mixed
:- asserta(ds_a(1)), assertz(ds_a(2)), asserta(ds_a(0)), assertz(ds_a(3)),
   findall(X, ds_a(X), L), L == [0,1,2,3].
:- ( between(4, 20, I), assertz(ds_a(I)), fail ; true ), asserta(ds_a(-1)),
   findall(X, ds_a(X), L), L = [-1,0,1,2,3,4|_], length(L, 22), last(L, 20).

:- dynamic(ds_p/2).
% the index: keys of every kind, clauses with a variable first argument
% interleaved -- a call sees the matching ones and the variable ones in order
ds_fill :-
   retractall(ds_p(_,_)),
   assertz(ds_p(a, 1)), assertz(ds_p(_, v1)), assertz(ds_p(b, 2)),
   assertz(ds_p(f(x), 3)), assertz(ds_p(f(x,y), 4)), assertz(ds_p([h|t], 5)),
   assertz(ds_p(7, 6)), assertz(ds_p(123456789012345678901234567890, 7)),
   assertz(ds_p(1.5, 8)), assertz(ds_p(a-b, 9)), assertz(ds_p([], 10)),
   assertz(ds_p("s", 11)), assertz(ds_p(_, v2)), assertz(ds_p(a, 12)),
   asserta(ds_p(a, 0)), asserta(ds_p(_, v0)), assertz(ds_p(0.0, 13)).
ds_q(K, Vs) :- findall(V, ds_p(K, V), Vs).
:- ds_fill, ds_q(a, L), L == [v0,0,1,v1,v2,12].
:- ds_fill, ds_q(b, L), L == [v0,v1,2,v2].
:- ds_fill, ds_q(f(_), L), L == [v0,v1,3,v2].
:- ds_fill, ds_q(f(x,_), L), L == [v0,v1,4,v2].
:- ds_fill, ds_q([_|_], L), L == [v0,v1,5,11,v2].          % "s": a list of codes or chars
:- ds_fill, ds_q(7, L), L == [v0,v1,6,v2].
:- ds_fill, ds_q(123456789012345678901234567890, L), L == [v0,v1,7,v2].
:- ds_fill, ds_q(1.5, L), L == [v0,v1,8,v2].
:- ds_fill, ds_q(-(a,b), L), L == [v0,v1,9,v2].
:- ds_fill, ds_q([], L), L == [v0,v1,10,v2].
:- ds_fill, ds_q(-0.0, L), L = [v0,v1|_].
:- ds_fill, ds_q(nokey, L), L == [v0,v1,v2].
:- ds_fill, ds_q(_, L), length(L, 17).
% asserts after the index exists, a new key, a variable clause in front
:- ds_fill, ds_q(a, _), assertz(ds_p(c, 20)), asserta(ds_p(_, vf)), assertz(ds_p(a, 21)),
   ds_q(c, L1), L1 == [vf,v0,v1,v2,20], ds_q(a, L2), L2 == [vf,v0,0,1,v1,v2,12,21].
% clause/2 and retract/1 by key
:- ds_fill, findall(B, clause(ds_p(f(x), V), B), Bs), length(Bs, 4), V = 3.
:- ds_fill, retract(ds_p(b, 2)), ds_q(b, L), L == [v0,v1,v2].
:- ds_fill, retractall(ds_p(a, _)), ds_q(a, L), L == [], ds_q(b, L2), L2 == [2].
% a call with a key and no other candidate: deterministic
:- ds_fill, retractall(ds_p(_, v0)), retractall(ds_p(_, v1)), retractall(ds_p(_, v2)),
   call_cleanup(ds_p(b, X), Det = yes), X == 2, Det == yes.

:- dynamic((ds_c/1, ds_u/1, ds_m/2)).
% logical update view: a call sees the clauses of its start
:- retractall(ds_u(_)), ( between(1, 30, I), assertz(ds_u(I)), fail ; true ),
   findall(X, (ds_u(X), (X =:= 1 -> assertz(ds_u(99)), retract(ds_u(30)) ; true)), L),
   length(L, 30), last(L, 30), \+ ds_u(30), ds_u(99).
% ... also when the retracts compact the store meanwhile
:- retractall(ds_u(_)), ( between(1, 40, I), assertz(ds_u(I)), fail ; true ),
   findall(X, (ds_u(X), (X =:= 1 -> retractall(ds_u(_)) ; true)), L),
   length(L, 40), \+ ds_u(_).
% a counter: retract + assertz, compaction every few retracts
:- retractall(ds_c(_)), assertz(ds_c(0)),
   ( between(1, 1000, _), retract(ds_c(N)), N1 is N+1, assertz(ds_c(N1)), fail ; true ),
   findall(N, ds_c(N), L), L == [1000].
% memo: lookup by key, else assertz
:- retractall(ds_m(_, _)),
   ( between(1, 3000, I), K is I mod 500, ( ds_m(K, _) -> true ; V is K*K, assertz(ds_m(K, V)) ), fail ; true ),
   findall(K, ds_m(K, _), Ks), length(Ks, 500), ds_m(499, V), V =:= 499*499.
% retract while the caller still iterates by key
:- retractall(ds_m(_, _)), ( between(1, 20, I), assertz(ds_m(k, I)), fail ; true ),
   findall(I, (ds_m(k, I), retract(ds_m(k, I))), L), length(L, 20), \+ ds_m(_, _).
