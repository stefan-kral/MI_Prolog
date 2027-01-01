% -*- prolog -*-
% Attributed variables and meta-predicates -- fixes of 10 Dec 2026, found
% by a neighbouring session:
%  1. goals woken by a built-in's binding were lost after backtracking into
%     a choicepoint the built-in pushed while they were pending
%     (flush_wakeups drained the queue without trailing it):
%     freeze(X,fail), permutation([1,2,3],[X,Y,Z]) had 3 solutions;
%  2. a module with an attribute but no attribute_goal/2 made every
%     copy_term/3 and findall/3 of a variable raise instantiation_error;
%  3. the JIT ignored meta_predicate: a goal passed to an imported
%     meta-predicate ran in the callee's module;
%  4. freez.pl had no meta_predicate (its goals ran in module freez).
% Run interpreted, then the same after jit/1.

:- use_module(library(lists)).
:- use_module('testing/assets/attr_no_goal.pl').
:- use_module('testing/assets/meta_mod.pl').
:- use_module('freez.pl').

% 1. wakeups and built-ins that push choicepoints after binding
w_perm(L) :- findall(X-Y-Z, (freeze(X, fail), permutation([1,2,3], [X,Y,Z])), L).
w_perm_ok(N) :- findall(X-Y-Z, (freeze(X, true), permutation([1,2,3], [X,Y,Z])), L), length(L, N).
w_app(L) :- findall(X, (freeze(X, fail), append(X, _, [1,2])), L).
w_app_pos(L) :- findall(X, (freeze(X, (X = [_|_] -> true ; fail)), append(X, _, [1,2])), L).
w_sel(L) :- findall(X, (freeze(X, X > 1), select(X, [1,2,3], _)), L).
w_nth(L) :- findall(X, (freeze(X, X \== b), nth0(_, [a,b,c], X)), L).

% 2. attribute without attribute_goal/2
a_findall(L) :- findall(X, X = 1, L).
a_copy(C, R) :- put_it(Y, 1), copy_term(f(Y), C, R).
a_freeze(R) :- freeze(Z, true), copy_term(Z, _, R).

% 3. meta-predicates
hello(X) :- X = hi.
m_twice :- twice(hello(_)).
m_apply(X) :- apply_to(hello, X).
m_qualified :- twice(user:hello(_)).
m_var :- G = hello(_), twice(G).

% 4. freez
ord1(X) :- assertz(fz_seen(X)).
:- dynamic(fz_seen/1).
f_run(L) :- retractall(fz_seen(_)), freez(X, ord1(X)), X = 1, findall(S, fz_seen(S), L).
f_findall(L) :- findall(X, (freez(X, X \== b), member(X, [a,b,c])), L).
f_residue(R) :- freez(Y, ord1(Y)), copy_term(Y, _, R).

check :-
    w_perm(L1), L1 == [],
    w_perm_ok(6),
    w_app(L2), L2 == [],
    w_app_pos(L3), L3 == [[1],[1,2]],
    w_sel(L4), L4 == [2,3],
    w_nth(L5), L5 == [a,c],
    a_findall(L6), L6 == [1],
    a_copy(C, R), C = f(V), var(V), R == true,
    a_freeze(R2), R2 = freeze(_, true),
    m_twice, m_apply(X), X == hi, m_qualified, m_var,
    f_run(L7), L7 == [1],
    f_findall(L8), L8 == [a,c],
    f_residue(R3), R3 = freez:freez(_, user:ord1(_)).

:- check.
:- mi_jit:compile_preds([w_perm/1, w_perm_ok/1, w_app/1, w_app_pos/1, w_sel/1, w_nth/1, a_findall/1, a_copy/2,
        a_freeze/1, hello/1, m_twice/0, m_apply/1, m_qualified/0, m_var/0, ord1/1, f_run/1,
        f_findall/1, f_residue/1, check/0]).
:- check.
