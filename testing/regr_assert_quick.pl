% assertz/1, asserta/1 (2026-12-24): facts for an existing dynamic predicate
% are copied in one pass, without goal expansion and compilation; other
% clauses are compiled when they first run.
:- use_module(library(lists)).
:- use_module(library(between)).
:- use_module(library(mutable)).
:- use_module(library(engines)).
:- dynamic(aq/1).
:- dynamic(aq/2).
:- dynamic(aq/3).
:- dynamic(aq0/0).
all(P, L) :- findall(P, P, L).
clean :- retractall(aq(_)), retractall(aq(_,_)), retractall(aq(_,_,_)).

% the copy: variables, sharing between head arguments, every kind of term
:- clean, assertz(aq(X, Y, f(X,_,Y))), clause(aq(A,B,C), Body), Body == true, C = f(A1,D,B1), A1 == A, B1 == B, var(D), D \== A, var(X), var(Y).
:- clean, T = [1, -3, 123456789012345678901234567890, 1.5, a, [], '[]', "str", 'A b', a-b, [x|_], f(g(h(_))), {z}, -(1), - 1, "", 0.0],
   assertz(aq(T)), aq(S), subsumes_term(S, T), subsumes_term(T, S), aq(S2), S2 = [1|_].
:- clean, X = f(Y), Y = g(Z), Z = 3, assertz(aq(X)), aq(R), R == f(g(3)).            % bound variables
:- clean, X = f(Y), ( Y = 1, assertz(aq(X)), fail ; true ), aq(R), R == f(1), var(Y).   % undone afterwards
:- clean, length(L, 100), assertz(aq(L)), aq(M), length(M, 100), term_variables(M, Vs), length(Vs, 100).   % many variables
:- clean, length(L, 100), assertz(aq(L,L)), aq(M, N), M == N.
:- clean, freeze(X, true), assertz(aq(X, X)), aq(A, B), A == B, frozen(A, G), G == true.   % attributes are not copied
:- clean, create_mutable(1, M), assertz(aq(M)), aq(M2), get_mutable(V, M2), V == 1, update_mutable(2, M2), get_mutable(W, M), W == 1.
:- clean, assertz(aq0), assertz(aq0), findall(x, aq0, L), L == [x,x], retractall(aq0).
% order, modules
:- clean, assertz(aq(2)), asserta(aq(1)), assertz(user:aq(3)), assertz((aq(4) :- true)), all(aq(_), L), L == [aq(1),aq(2),aq(3),aq(4)].
:- assertz(aqm:p(1)), assertz(aqm:p(2)), findall(X, aqm:p(X), L), L == [1,2].
:- assertz(aq_new(1)), assertz(aq_new(2)), findall(X, aq_new(X), L), L == [1,2].      % creates the predicate
% errors
err(G, E) :- catch((G, E0 = none), error(E0, _), true), E = E0.
:- err(assertz(_), E), E == instantiation_error.
:- err(assertz(3), E), E = type_error(callable, 3).
:- err(assertz((_ :- true)), E), E == instantiation_error.
:- err(assertz((aq(_) :- 4)), E), E = type_error(callable, _).            % at once, not when it runs
:- err(assertz((aq(1) :- (foo, 4))), E), E = type_error(callable, _).
aq_static(1).
:- err(assertz(atom_length(_,_)), E), E = permission_error(modify, static_procedure, _).
:- err(assertz(foo:4), E), E = type_error(callable, _).

% rules: compiled when they first run
:- clean, assertz((aq(X,Y) :- X > 0, !, aq_later(X, Y))), assertz(aq(_, neg)), aq(-1, A), A == neg.
:- err(aq(1, _), E), E = existence_error(procedure, _).
aq_later(X, Y) :- Y is X * 2.
:- aq(3, Y), Y == 6, call_cleanup(aq(4, 8), D = det), D == det.
:- clean, assertz((aq(X) :- member(X, [1,2,3]), X > 1)), all(aq(_), L), L == [aq(2),aq(3)], clause(aq(Z), B), B = (lists:member(Z1,_) , _) -> Z1 == Z ; true.
:- clean, assertz((aq(N) :- N > 0, M is N-1, aq(M))), assertz(aq(0)), aq(1000).       % calls itself
:- clean, assertz((aq(X) :- X = 1, assertz((aq(Y) :- Y = 2)))), assertz((aq(X) :- X = 3)),
   findall(X, aq(X), L), L == [1,3], findall(X, aq(X), L2), L2 == [1,3,2].              % logical update view
% first run in several engines at once
aq_sum(S) :- findall(Y, (between(1, 40, I), aq(I, Y)), L), sum(L, 0, S).
sum([], S, S).
sum([X|Xs], A, S) :- B is A + X, sum(Xs, B, S).
:- clean, ( between(1, 40, I), assertz((aq(I, Y) :- Z is I*I, Y = Z, aq_later(I, _))), fail ; true ),
   engines_run([aq_sum(S1), aq_sum(S2), aq_sum(S3), aq_sum(S4)], Rs), !, Rs = [the(_),the(_),the(_),the(_)],
   aq_sum(S0), findall(S, member(the(aq_sum(S)), Rs), Ss), Ss == [S0,S0,S0,S0].
% a goal_expansion/5 hook sees the body goals, as before
:- dynamic(goal_expansion/5).
goal_expansion(aq_old(X), _, _, aq_later(X, _), []).
:- clean, assertz((aq(X) :- aq_old(X))), clause(aq(1), B), B = aq_later(1, _).
:- retractall(goal_expansion(_,_,_,_,_)).
% jitted callers see the clauses, too
aq_call(X, Y) :- aq(X, Y).
:- mi_jit:compile_all, clean, assertz(aq(1, a)), aq_call(1, Y), Y == a, assertz((aq(X, b) :- X = 1)), findall(Y2, aq_call(1, Y2), L), L == [a,b].
% retract, clause/2 and listing of them
:- clean, assertz(aq(1,a)), assertz((aq(2,X) :- X = b)), retract((aq(2,V) :- V = b)), \+ aq(2,_), retract(aq(1,W)), W == a, \+ clause(aq(_,_), _).
