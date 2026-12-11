% -*- prolog -*-
% library/lists_extra.pl: the Prolog part of library(lists), consulted into
% module lists when the library is registered.  Its goal_expansion/5 rewrites
% goals of the library's callers -- here append(Xs, [E], Ys) to
% lists:append_item(Xs, E, Ys) -- whichever module they are compiled in, if
% the predicate is imported from lists.

:- use_module(library(lists)).
:- use_module('testing/assets/lists_extra_mod.pl').
:- use_module('testing/assets/lists_extra_own.pl').

% the rule lives in module lists
:- lists:goal_expansion(append(a, [b], c), _, user, G, _), G == lists:append_item(a, b, c).

% expanded: a one-element list
:- expand_goal(append(X, [Y], Z), G), G == lists:append_item(X, Y, Z).
:- expand_goal(append(X, [f(Y)], Z), G), G == lists:append_item(X, f(Y), Z).
:- expand_goal((a, append(X, [1], Z) ; b), G), G == (a, lists:append_item(X, 1, Z) ; b).
% not expanded: a free list (the rule binds nothing), longer lists, partial ones
:- expand_goal(append(X, L, Z), G), G == append(X, L, Z), var(L).
:- expand_goal(append(X, [1, 2], Z), G), G == append(X, [1, 2], Z).
:- expand_goal(append(X, [1|T], Z), G), G == append(X, [1|T], Z).
:- expand_goal(append(X, [], Z), G), G == append(X, [], Z).
:- expand_goal(append([a], X), G), G == append([a], X).       % append/2

% in compiled clauses, and the answers stay those of append/3
le_one(A, B, C)  :- append(A, [B], C).
le_free(A, B, C) :- append(A, B, C).
:- le_one([1, 2], 3, L), L == [1, 2, 3].
:- findall(A-B, le_one(A, B, [1, 2]), L), L == [[1]-2].
:- \+ le_one(_, _, []).
:- findall(A-B, le_free(A, B, [1]), L), L == [[]-[1], [1]-[]].
:- assertz((le_dyn(A, B, C) :- append(A, [B], C))), le_dyn([x], y, L), L == [x, y].

% a module importing only append/3: still expanded (qualified), still works
:- mo_expanded(G), G = lists:append_item(_, _, _).
:- mo_one([1], 2, L), L == [1, 2].
% a module with its own append/3: left alone
:- mown_expanded(G), G = append(_, [_], _).
:- mown_one([1], 2, R), R == own(2).

% transpose/2 with no columns: [] / [[]] / [[],[]] -> [] (as SWI clpfd, Scryer)
:- transpose([], T), T == [].
:- transpose([[]], T), T == [].
:- transpose([[],[]], T), T == [].
:- transpose([[1,2],[3,4]], T), T == [[1,3],[2,4]].
:- \+ transpose([[1],[2,3]], _).
