% for regr_guard_choicepoints.pl: in a file of its own, as the guards of an
% interpreted predicate are there when its file is loaded
:- module(guard_choicepoints_mod, [kind/2, sgn/2, shape/2, mixed/2, open_/2, two/2, late/2]).

kind(X, int)    :- integer(X).
kind(X, float)  :- float(X).
kind(X, atom)   :- atom(X).
kind(X, list)   :- X = [_|_].
kind(X, struct) :- compound(X).
kind(X, var)    :- var(X).

sgn(X, neg)  :- X < 0.
sgn(X, zero) :- X =:= 0.
sgn(X, pos)  :- X > 0.

shape(X, a)    :- X = a.
shape(X, f1)   :- X = f(_).
shape(X, f2)   :- X = f(_,_).
shape(X, f3)   :- f(_,_,_) = X.
shape(X, pair) :- X = _-_.
shape(X, seven):- 7 = X.
shape(X, nil)  :- X = [].

% the last ones by their first argument
mixed(X, n)  :- number(X).
mixed(X, a)  :- atom(X).
mixed(3, three).
mixed(b, bee).
mixed(f(_), eff).

% clauses with a rest that is not looked at keep their choicepoint
open_(X, i) :- integer(X).
open_(_, any).

two(X, u) :- integer(X).
two(X, v) :- atom(X).
two(X, w) :- X = w.
late(X, p) :- var(X).
late(X, q) :- integer(X).
late(X, r) :- atom(X).
