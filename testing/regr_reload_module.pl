% -*- prolog -*-
% Files with a module declaration, loaded more than once: use_module/1,2 and
% ensure_loaded/1 load them once; consult/1 loads them again, what they define
% replaces the old.  A file whose module is defined by another file is not
% read (its clauses used to end up in module user).  Files that use each other.

:- use_module(library(lists)).
:- use_module(library(timeout)).
:- use_module(library(atts)).

:- dynamic(rm_log/1).
:- dynamic(rm_slow/0).
log(L) :- findall(X, retract(rm_log(X)), L0), L0 == L.
all(X, G, L) :- findall(X, G, L0), L0 == L.
undefined(G) :- catch((G, fail), error(existence_error(procedure, _), _), true).

file('/tmp/mi_regr_reload_module.pl').
file2('/tmp/mi_regr_reload_module_2.pl').
put(F, Cs) :- open(F, write, S), put_(Cs, S), close(S).
put_([], _).
put_([C|Cs], S) :- writeq(S, C), write(S, '.\n'), put_(Cs, S).
load(F) :- consult(F).

v1([(:- module(rm_m, [rm_p/1, rm_q/1, rm_v/2])),
    (:- use_module(library(atts))), (:- attribute(rm_a/1)),
    (:- assertz(user:rm_log(load))),
    rm_p(1), rm_p(2), (rm_q(X) :- rm_h(X)), rm_h(old),
    (rm_v(Y, N) :- put_atts(Y, rm_a(N))),
    (verify_attributes(_, _, []) :- assertz(user:rm_log(old)))]).
v2([(:- module(rm_m, [rm_p/1, rm_q/1, rm_v/2, rm_n/1])),
    (:- use_module(library(atts))), (:- attribute(rm_a/1)),
    (:- assertz(user:rm_log(load))),
    rm_p(3), (rm_q(X) :- rm_h(X)), rm_h(new), rm_n(4),
    (:- (catch(user:rm_slow, _, fail) -> repeat, fail ; true)),
    (rm_v(Y, N) :- put_atts(Y, rm_a(N))),
    (verify_attributes(_, _, []) :- assertz(user:rm_log(new))), rm_p(5)]).

:- file(F), v1(Cs), put(F, Cs), use_module(F), log([load]).
user_p(X) :- rm_p(X).
:- all(X, user_p(X), [1, 2]), rm_v(X, 1), X = a, log([old]).

% once
:- file(F), use_module(F), ensure_loaded(F), use_module(F, [rm_p/1]), log([]).
:- file(F), atom_concat(F0, '.pl', F), use_module(F0), log([]).
:- file(F), rm_other:use_module(F), log([]), all(X, user_p(X), [1, 2]).

% again: replaced for the callers, too
:- file(F), v2(Cs), put(F, Cs), load(F), log([load]).
:- all(X, user_p(X), [3, 5]), all(X, rm_q(X), [new]), all(X, rm_n(X), [4]).
:- rm_v(X, 1), X = a, log([new]).
:- file(F), load(F), load(F), log([load, load]), all(X, user_p(X), [3, 5]).

% again, interrupted; then use_module/1 loads it
:- assertz(rm_slow).
:- file(F), time_out(load(F), 60, R), R == time_out, log([load]).
:- all(X, user_p(X), [3]), all(X, rm_q(X), [new]).
:- retract(rm_slow), file(F), use_module(F), log([load]), all(X, user_p(X), [3, 5]).
:- rm_v(X, 1), X = a, log([new]).

% another file with a module of this name; nothing of it is read
:- file2(F), put(F, [(:- module(rm_m, [rm_z/1])), rm_z(1), (:- assertz(rm_log(rest)))]), load(F), log([]).
:- undefined(rm_z(_)), all(X, user_p(X), [3, 5]).

:- use_module('testing/assets/circ_a.pl').
:- all(X, ca(X), [2]), all(X, ea(X), [1]), all(X, circ_b:cb(X), [1]).
