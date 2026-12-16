% -*- prolog -*-
% verify_attributes/3 dispatch by module mask (2026-12-16): binding an
% attributed variable runs the hooks of exactly the modules with an attribute
% on it (as in SICStus), the module that declared its attributes last first;
% a variable with only frozen goals runs no hook.  The mask follows
% put_atts/del (and is restored on backtracking).

:- use_module('testing/assets/atts_mask_a.pl').
:- use_module('testing/assets/atts_mask_b.pl').

am(G, R, L) :- log_clear, ( call(G) -> R = yes ; R = no ), log(L).

:- am((ma_put(X, 1), X = 2), yes, [verify_a,goal_a]).
:- am((mb_put(X, 1), X = 2), yes, [verify_b,goal_b]).
:- am((ma_put(X, 1), mb_put(X, 1), X = 2), yes, [verify_b,verify_a,goal_a,goal_b]).
:- am((ma_put(X, 1), mb_put(X, 1), X = 1), no, [verify_b,verify_a]).
:- am((ma_put(X, 1), mb_put(X, 1), X = bad), no, [verify_b]).
:- am((freeze(X, true), X = 1), yes, []).
:- am((mb_put(X, 1), mb_del(X), X = 1), yes, []).
:- am((ma_put(X, 1), ( mb_put(X, 1), fail ; true ), X = 2), yes, [verify_a,goal_a]).
:- am((mb_put(X, 1), ( mb_del(X), fail ; true ), X = 2), yes, [verify_b,goal_b]).
:- am((ma_put(X, 1), mb_put(Y, 1), X = Y, Y = 3), yes, [verify_a,goal_a,verify_b,goal_b]).
