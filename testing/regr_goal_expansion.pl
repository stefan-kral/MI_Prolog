% -*- prolog -*-
% goal_expansion/5: a hook whose first solution binds variables of the goal
% (it does not match the goal as written) is ignored, with a warning, and its
% bindings are undone -- they used to stay, and changed the clause (even its
% head).  A hook that only inspects the goal expands it as before.

:- use_module(library(lists)).

% careless: [E] unifies with a variable argument too
goal_expansion(append(Xs, [E], Ys), _, _, ge_app_item(Xs, E, Ys), _).
% careful: checks, binds nothing of the goal
goal_expansion(ge_app(Xs, L, Ys), _, _, ge_app_item(Xs, E, Ys), _) :-
    nonvar(L), L = [E|T], T == [].
% binds two goal variables to each other
goal_expansion(ge_alias(X, Y), _, _, true, _) :- X = Y.
% binds nothing: same variable twice
goal_expansion(ge_same(X, X), _, _, true, _).

:- dynamic(ge_log/1).
ge_app_item(Xs, E, Ys) :- assertz(ge_log(item)), lists:append(Xs, [E], Ys).   % not expanded (module lists)
ge_app(Xs, L, Ys) :- append(Xs, L, Ys).
ge_alias(_, _) :- assertz(ge_log(alias_called)).
ge_same(_, _) :- assertz(ge_log(same_called)).

t_var(A, B, C)   :- append(A, B, C).          % expansion ignored (B is a variable)
t_one(A, B, C)   :- append(A, [B], C).        % expanded
t_cvar(A, B, C)  :- ge_app(A, B, C).          % careful hook: no match
t_cone(A, B, C)  :- ge_app(A, [B], C).        % careful hook: expanded
t_cmore(A, C)    :- ge_app(A, [x, y], C).     % careful hook: no match
t_alias(P, Q)    :- ge_alias(P, Q).           % expansion ignored, P and Q stay apart
t_same(P)        :- ge_same(P, P).            % expanded to true

log(L) :- findall(X, retract(ge_log(X)), L).

:- log(_).
:- findall(A-B, t_var(A, B, [1,2]), L), L == [[]-[1,2], [1]-[2], [1,2]-[]], log([]).
:- t_one([1], 2, L), L == [1,2], log([item]).
:- findall(A-B, t_cvar(A, B, [1,2]), L), L == [[]-[1,2], [1]-[2], [1,2]-[]], log([]).
:- t_cone([1], 2, L), L == [1,2], log([item]).
:- t_cmore([1], L), L == [1,x,y], log([]).
:- t_alias(a, b), log([alias_called]).
:- t_same(a), log([]).

% the same through assertz and expand_goal
:- assertz((t_avar(A, B, C) :- append(A, B, C))),
   findall(A-B, t_avar(A, B, [1]), L), L == [[]-[1], [1]-[]], log([]).
:- expand_goal(append(A, B, C), G), G == append(A, B, C), var(B).
:- expand_goal(append(A, [B], C), G), G == ge_app_item(A, B, C).
:- expand_goal(ge_alias(P, Q), G), G == ge_alias(P, Q), P \== Q.
:- expand_goal(ge_same(P, P), G), G == true.
