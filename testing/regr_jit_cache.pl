% (2027-01-01) the JIT's cache without generating the code: the same predicates
% in other surroundings (library predicates that are redefined, flags) and again
:- use_module(library(lists)).
file('/tmp/mi_regr_jit_cache_m.pl').
module(Text) :- file(F), open(F, write, S), write(S, ':- module(mi_rjc,[q/2]).\n'), write(S, Text), close(S), consult(F).
variant(1, ':- dynamic(q/2).\nq(1,a).\nq(2,b).\n', [1-a,2-b]).
variant(2, 'q(1,a).\nq(2,b).\nq(3,c).\n', [1-a,2-b,3-c]).
variant(3, 'q(X,Y) :- r(X), Y = f(X).\nr(1).\nr(4).\n', [1-f(1),4-f(4)]).
variant(4, ':- dynamic(q/2).\nq(1,a).\nq(X,b) :- X = 2.\n', [1-a,2-b]).
variant(5, 'q(X,Y) :- X == 1, !, Y = x.\nq(7,y).\n', [7-y]).
p(X,Y) :- mi_rjc:q(X,Y).
p1(X,L) :- ( mi_rjc:q(X,Y) -> L = [Y] ; L = [] ).
p2(X) :- \+ mi_rjc:q(X,_), !.
p2(X) :- mi_rjc:q(X,Y), Y \== b.
check(N) :- variant(N, Text, All), module(Text), mi_jit:compile_preds([p/2,p1/2,p2/1]),
   findall(X-Y, p(X,Y), L), L == All,
   ( All = [_-A|_], N < 5 -> p1(1, [A]) ; p1(1, [x]) ), p1(99, []), p2(99), ( N < 5 -> p2(1) ; true ),
   ( N =:= 1 -> \+ p2(2) ; true ),
   mi_jit:explain(p1/2, Ds), Ds = [_|_], mi_jit:explain(p/2, Ds1), Ds1 = [_|_], mi_jit:reset.
:- check(1), check(2), check(3), check(4), check(5).
:- check(5), check(4), check(3), check(2), check(1), check(1).
:- set_prolog_flag(jit_sync_ite, false), check(1), check(2), set_prolog_flag(jit_sync_ite, true), check(2).
% the decisions are the same whether the code was generated or not
:- variant(2, T, _), module(T), mi_jit:compile_preds(p1/2), mi_jit:explain(p1/2, D1), mi_jit:reset, mi_jit:compile_preds(p1/2), mi_jit:explain(p1/2, D2), D1 == D2, mi_jit:reset.
% a predicate that cannot be compiled, again
:- dynamic(dd/1).
dd(1).
u(X) :- mi_rjc:nicht_da(X).
ok(X) :- dd(X).
twice(G) :- call(G), mi_jit:reset, call(G), mi_jit:reset.
:- twice(( mi_jit:compile_preds([u/1,ok/1]), mi_jit:explain(u/1, R), R = rejected(_), mi_jit:explain(ok/1, [_|_]), ok(1) )).
