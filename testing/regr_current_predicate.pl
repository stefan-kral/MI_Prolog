% current_predicate/1 (2026-12-22): the user-defined procedures, static or
% dynamic, own or imported from a library; not the built-ins (ISO 8.8.2)
:- use_module(library(lists)).

cp_static(1).
cp_rule(X) :- cp_static(X).
:- dynamic(cp_dyn/2).

:- current_predicate(cp_static/1).
:- current_predicate(cp_rule/1).
:- current_predicate(cp_dyn/2).
:- current_predicate(append/3).                 % imported from library(lists)
:- current_predicate(lists:append/3).
:- \+ current_predicate(write/1).               % built-in
:- \+ current_predicate(atom_length/2).
:- \+ current_predicate(cp_nope/7).
:- current_predicate(cp_rule/A), A == 1.
:- findall(A, current_predicate(cp_static/A), [1]).
:- findall(P, current_predicate(P), Ps), memberchk(cp_rule/1, Ps), \+ memberchk(write/1, Ps).
:- catch(current_predicate(4), error(type_error(predicate_indicator, 4), _), true).
