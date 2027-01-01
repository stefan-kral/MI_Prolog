% -*- prolog -*-
% occurs_check=error and clause indexing: a clause must not be passed over
% because of a later argument when unifying the arguments before it raises an
% error.  px: static, indexed; po: the head unified in the body, no index;
% pd: dynamic.  (Random predicates: tools/oc_diff/idx.sh.)

:- use_module(library(lists)).
:- dynamic(pd/4).

:- ensure_loaded('testing/index_occurs_preds').

:- retractall(pd(_,_,_,_)), assertz(pd(X, X, _, a)), assertz(pd(X, f(X), _, b)), assertz(pd(X, [X], [_|_], 1)),
   assertz(pd(_, Y, Y, [a])), assertz(pd(X, Z, Z, g(X))), assertz(pd(_, _, _, 2)),
   assertz(pd(X, _, X, h(_,_,_))), assertz(pd(_, h(X,X), k(_,X), b)), assertz(pd(X, _, _-X, [])).

arg_term(_, _, T) :- member(T, [a, b, 1, 2, [], [a]]).
arg_term(X, Y, T) :- member(T, [X, Y, f(X), [X], f(_), h(X,Y), h(Y,f(Y)), k(X,Y), g(X), X-Y, h(X,Y,a)]).

% the solutions up to an error, then the error
:- dynamic(sol/1).
sols(G, T, L) :-
    retractall(sol(_)),
    catch(( call(G), \+ \+ (term_variables(T, Vs), nv(Vs, 0), assertz(sol(T))), fail ; true ),
          error(E, _), ( functor(E, F, _), assertz(sol(F)) )),
    findall(S, retract(sol(S)), L).
nv([], _).
nv(['$V'(N)|Vs], N) :- M is N+1, nv(Vs, M).

differs(P, Q, t(A,B,C,D)) :-
    arg_term(X, Y, A), arg_term(X, Y, B), arg_term(X, Y, C), member(D, [_, a, b, 1, 2, 7, 8, 12, [a], [], g(X), h(a,Y,b)]),
    G =.. [P,A,B,C,D], H =.. [Q,A,B,C,D],
    sols(G, A+B+C+D, L), sols(H, A+B+C+D, M), L \== M.

:- \+ differs(px, po, _).
:- \+ differs(pd, po, _).
:- \+ differs(pj, pk, _).

% the errors themselves
err(G) :- catch((G, fail), error(E, _), true), functor(E, occurs_check, _).
:- err(px(A, f(A), _, zz)).
:- err(px(A, A, _, zz)).
:- err(pj(_, A, f(A), 9)).

% no choicepoint where no error is possible (the JIT indexes the first
% argument only: not compared there)
det(G) :- prolog:call_det(user:G, D), !, ( D == true -> true ; predicate_is_jitted ).
predicate_is_jitted :- mi_jit:explain(pq/3, _).
:- det(pq(1, _, a)), det(pq(_, _, b)), det(pq(u, u, a)), det(pq(f(1), f(1), c)), det(pq(f(1), _, c)).
