% -*- prolog -*-
% M:G in the body of a clause, in a directive or in a conjunction that is
% called, M known at run time only (2027-01-02): call(M:G).  It was an
% instantiation_error when the clause was loaded or the goal was called.

:- use_module(library(lists)).

mr_app(M, X) :- M:append([a], [b], X).
mr_g(1).
mr_g(2).
mr_goal(M, G) :- M:G.
mr_nested(M, G) :- lists:M:G.
mr_control(M, X) :- ( M:mr_g(X) -> true ; M:fail ), \+ M:fail, once(M:mr_g(_)).
mr_cut(M, X) :- M:mr_g(X), M: ! .            % as in call/1: local
mr_cut(_, 3).
:- dynamic(mr_dyn/2).
:- assertz((mr_dyn(M, X) :- M:mr_g(X))).

err(G, E) :- catch((G, fail), error(E1, _), true), E1 == E.

mr_test :-
    mr_app(lists, [a,b]),
    mr_goal(user, (mr_g(X), X > 1)), X == 2,
    mr_nested(user, mr_g(Y)), Y == 1,
    mr_control(user, 1),
    findall(Z, mr_cut(user, Z), [1,2,3]),
    findall(Z, mr_dyn(user, Z), [1,2]),
    err(mr_app(_, _), instantiation_error),
    err(mr_app(1, _), type_error(atom, 1)),
    err(mr_goal(user, _), instantiation_error),
    err(mr_goal(user, 1), type_error(callable, 1)),
    err(_:foo, instantiation_error),
    err(call(_:foo), instantiation_error),
    err((true, _:foo), instantiation_error),
    err(call(lists:(_:foo)), instantiation_error),
    err(\+ _:foo, instantiation_error).

:- mr_test.
:- M = lists, M:append([a], [b], X), X == [a,b].
:- mi_jit:compile_all.
:- mr_test.
