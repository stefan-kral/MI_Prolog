% -*- prolog -*-
% library(compat): forall/2, name/2

:- use_module(library(compat)).
:- use_module(library(lists)).

% --- forall/2 ------------------------------------------------------------------
:- forall(member(X, [1,2,3]), X > 0).
:- \+ forall(member(X, [1,-2,3]), X > 0).
:- forall(fail, fail).                                   % no solutions: true
:- forall(member(_, [a]), true), true.
:- forall(member(X, [1,2]), Y = X), var(Y).              % leaves no bindings
:- X = 5, forall(member(Y, [1,2,3]), Y < X).             % sees outer bindings
:- catch(forall(_, true), error(instantiation_error, _), true).
:- catch(forall(true, throw(oops)), oops, true).

% goals run in the caller's module
compat_positive(X) :- X > 0.
:- forall(member(X, [1,2]), compat_positive(X)).
:- \+ forall(member(X, [1,0]), compat_positive(X)).

% nested, and with cut inside the goals (local to the goals)
:- forall(member(L, [[1,2],[3]]), forall(member(X, L), integer(X))).
:- forall(member(X, [1,2]), (X > 0, !)).

% --- name/2 ----------------------------------------------------------------------
:- name(abc, L), L == [0'a, 0'b, 0'c].
:- name(123, L), L == [0'1, 0'2, 0'3].
:- name(-7, L), L == [0'-, 0'7].
:- name(1.5, L), number_codes(N, L), N =:= 1.5.
:- name(X, [0'a, 0'b]), X == ab.
:- name(X, [0'4, 0'2]), X == 42.                         % reads as a number
:- name(X, [0'4, 0'2, 0'a]), X == '42a'.                 % does not
:- name(X, [0'1, 0'., 0'5]), X == 1.5.
:- name(X, []), X == ''.
:- name(X, [a, b]), X == ab.                             % chars, as SWI
:- name(X, ['1', '2']), X == 12.
:- name([], L), L == [0'[, 0']].
:- name('hello world', L), atom_codes('hello world', L).
:- name(abc, [0'a | T]), T == [0'b, 0'c].
:- \+ name(abc, [0'x, 0'b, 0'c]).
:- catch(name(_, _), error(instantiation_error, _), true).
:- catch(name(f(x), _), error(type_error(atomic, f(x)), _), true).
