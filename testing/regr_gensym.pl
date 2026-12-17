% -*- prolog -*-
% library(gensym) (2026-12-17), as in Scryer Prolog: per-base counters,
% global and not undone on backtracking; Unique must be a variable, Base an
% atom (a non-atom fails, as atom_si/1).

:- use_module(library(gensym)).

:- gensym(rgs_a, X), X == rgs_a1.
:- gensym(rgs_a, X), X == rgs_a2.
:- gensym(rgs_b, X), X == rgs_b1.
:- reset_gensym(rgs_a), gensym(rgs_a, X), X == rgs_a1.
:- ( gensym(rgs_c, _), fail ; gensym(rgs_c, X) ), X == rgs_c2.
:- gensym('rgs d', X), X == 'rgs d1'.
:- gensym([], X), X == '[]1'.
:- catch(gensym(rgs_a, x), error(uninstantiation_error(x), _), true).
:- catch(gensym(_, _), error(instantiation_error, _), true).
:- catch(reset_gensym(_), error(instantiation_error, _), true).
:- \+ gensym(1, _).
:- \+ reset_gensym(f(x)).
