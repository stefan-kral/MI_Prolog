% -*- prolog -*-
% bagof/3, setof/3 (bagof_setof.pl) and expand_goal/2,3.
% - ^/2 (one and several), free variables, user predicates, predicates of
%   another module (the goal runs in the caller's module);
% - no output of their own (a debug write once slipped in);
% - expand_goal/2,3 apply the goal expansion of compiled clause bodies.

:- use_module(library(lists)).
:- use_module('testing/assets/bagof_mod.pl').

q(1, a, x).
q(2, b, y).
q(3, a, y).
q(2, c, x).

% --- ^/2 ----------------------------------------------------------------------
:- bagof(X, Y^q(X, Y, _Z1), L), fail ; true.          % _Z1 free: one answer per value
:- bagof(X, Y^Z^q(X, Y, Z), L), L == [1, 2, 3, 2].
:- setof(X, Y^Z^q(X, Y, Z), L), L == [1, 2, 3].
:- findall(Z-L, setof(X, Y^q(X, Y, Z), L), R), R == [x-[1, 2], y-[2, 3]].
:- findall(Z-L, bagof(X, Y^q(X, Y, Z), L), R), R == [x-[1, 2], y-[2, 3]].
:- bagof(X, Y^member(X-Y, [1-a, 2-b]), L), L == [1, 2].
:- setof(X, Y^member(X-Y, [2-a, 1-b, 2-c]), L), L == [1, 2].
:- setof(Y-X, Y^member(X-Y, [2-a, 1-b]), L), L == [a-2, b-1].    % ^ var also in template
:- \+ bagof(X, Y^q(X, Y, nope), _).

% --- free variables -------------------------------------------------------------
:- findall(Y-L, bagof(X, Z^q(X, Y, Z), L), R), R == [a-[1, 3], b-[2], c-[2]].
:- findall(Y/Z-L, setof(X, q(X, Y, Z), L), R),
   R == [a/x-[1], a/y-[3], b/y-[2], c/x-[2]].

% --- module of the goal -----------------------------------------------------------
:- mb_bag_hat(L), L == [1, 2, 3].
:- mb_set_hat(L), L == [1, 2, 3].
:- mb_bag_free(R), R == [a-[1, 3], b-[2]].
:- mb_set_free(R), R == [a-[1, 3], b-[2]].
:- bagof(X, Y^(m_bag:p(X, Y)), L), L == [1, 2, 3].             % (^ and : are both 200 xfy)
:- setof(X, m_bag:(Y^p(X, Y)), L), L == [1, 2, 3].

% --- no output of their own --------------------------------------------------------
:- with_output_to(atom(A), (setof(X, Y^q(X, Y, _), _), bagof(X2, Y2^Z2^q(X2, Y2, Z2), _))), A == ''.

% --- expand_goal/2,3 --------------------------------------------------------------
goal_expansion(twice(G), _, _, (G, G), _).

:- expand_goal(twice(a), G), G == (a, a).
:- expand_goal((b, twice(c) ; d), G), G == (b, (c, c) ; d).
:- expand_goal(\+ twice(e), G), G == (\+ (e, e)).
:- expand_goal(twice(twice(f)), G), G == ((f, f), (f, f)).
:- expand_goal(foo(x), G), G == foo(x).
:- expand_goal(V, G), G == V.
:- expand_goal(twice(g), user, G), G == (g, g).
:- expand_goal(twice(h), m_bag, G), G == twice(h).                % no hook in m_bag
:- expand_goal(m_bag:twice(i), G), G == m_bag:twice(i).
:- catch(expand_goal(1, _), error(type_error(callable, 1), _), true).

% --- ISO 8.10.2, 8.10.3: witnesses with variables ---------------------------------
% One group: the solutions whose witnesses are variants, not those whose
% witnesses unify.  (Facts: a variable in a list of the goal would itself be
% a free variable.)
w1(1, _).        w1(2, a).        w1(3, _).        w1(4, a).
w2(1, f(_, b)).  w2(2, f(_, a)).  w2(3, f(_, b)).  w2(4, f(_, a)).
w3(1, g(A, A)).  w3(2, g(_, _)).  w3(3, g(A, A)).  w3(4, g(_, _)).
w4(1, '$VAR'(0)).  w4(2, _).  w4(3, '$bagof_var'(0)).  w4(4, _).
w5(1, A, A).     w5(2, B, B).
w6(1, L) :- length(L, 40).
w6(2, L) :- length(L, 40), L = [E, E|_].
w6(3, L) :- length(L, 40).
w6(4, L) :- length(L, 40), L = [_, E|T], append(_, [E], T).
w6(5, L) :- length(L, 40), L = [E, E|_].

groups(G, S, Ss) :- findall(S, G, Ss0), sort(Ss0, Ss).

:- findall(Y/Z-S, bagof(X, (X=Y ; X=Z ; Y=1), S), R),
   R = [Y1/Z1-[Y2, Z2], 1/Z3-[V]], Y1 == Y2, Z1 == Z2, var(Z3), var(V), Y1 \== Z1.
:- bagof(f(X, Y), (X=a ; Y=b), L), L = [f(a, Y1), f(X1, b)], var(Y1), var(X1).
:- findall(Z-S, bagof(X, w1(X, Z), S), R), R = [Z1-[1, 3], Z2-[2, 4]], var(Z1), Z2 == a.
:- findall(Z-S, setof(X, w1(X, Z), S), R), R = [Z1-[1, 3], Z2-[2, 4]], var(Z1), Z2 == a.
% variants that are no neighbours: keysort/2 has f(A,b), f(B,a), f(C,b), ...
:- groups(bagof(X, w2(X, _), S), S, Ss), Ss == [[1, 3], [2, 4]].
:- groups(setof(X, w3(X, _), S), S, Ss), Ss == [[1, 3], [2, 4]].
:- groups(bagof(X, w6(X, _), S), S, Ss), Ss == [[1, 3], [2, 5], [4]].
% a witness that looks like a numbered variable is no variable
:- groups(bagof(X, w4(X, _), S), S, Ss), Ss == [[1], [2, 4], [3]].
% the solutions of a group share the variables of its witness
:- bagof(X-W, w5(X, W, Z), S), S = [1-P, 2-Q], P == Q, P == Z.
:- bagof(X-Z, w1(X, Z), S), S = [1-P, 2-a, 3-Q, 4-a], P \== Q.

% constraints stay with their variables
:- bagof(X, (member(X, [1, 2]), dif(Y, X)), L), L == [1, 2], \+ Y = 1, \+ Y = 2, Y = 3.

% errors: the culprit without its module
ce(G, C) :- catch(G, error(type_error(callable, C0), _), true), C0 == C.
:- ce(bagof(_, 1, _), 1), ce(setof(_, 1, _), 1), ce(findall(_, 1, _), 1).
:- ce(bagof(_, (true ; 4), _), (true ; 4)), ce(setof(X, X^(true ; 4), _), (true ; 4)).
:- ce(findall(_, user:(true ; 4), _), (true ; 4)), ce(call((fail, 1)), (fail, 1)).
:- catch(bagof(X, Y^_, _), error(E, _), true), E == instantiation_error.
