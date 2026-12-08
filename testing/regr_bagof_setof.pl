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
