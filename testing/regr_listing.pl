% listing/0,1 (2026-12-18), as SWI: dynamic declaration, clauses as
% portray_clause/1 writes them (without its leading empty line), an empty
% line after each predicate; Name, Name/Arity, Name//Arity, M:Spec, lists.
:- dynamic(rl_d/1).
rl_d(1).
rl_d(2).
rl_s(X) :- X > 1, \+ rl_d(X).
rl_s(a).
rl_g --> [hello].
:- with_output_to(atom(A), listing(rl_d)),
   A == ':- dynamic rl_d/1.\n\nrl_d(1).\nrl_d(2).\n\n'.
:- with_output_to(atom(A), listing(rl_s/1)),
   A == 'rl_s(A) :-\n   A>1,\n   \\+rl_d(A).\nrl_s(a).\n\n'.
:- with_output_to(atom(A), listing([rl_d/1, rl_s])),
   atom_concat(':- dynamic rl_d/1.\n\nrl_d(1).\nrl_d(2).\n\nrl_s(A)', _, A).
:- with_output_to(atom(A), listing(rl_g//0)), atom_concat('rl_g(A,B) :-', _, A).
:- with_output_to(atom(A), listing(user:rl_d/1)), atom_concat(':- dynamic rl_d/1.', _, A).
:- with_output_to(atom(A), listing(rl_nothing)), A == ''.
:- with_output_to(atom(A), listing(rl_nomod:foo)), A == ''.
:- retract(rl_d(1)), with_output_to(atom(A), listing(rl_d)), A == ':- dynamic rl_d/1.\n\nrl_d(2).\n\n'.
:- catch(listing(_), error(instantiation_error, _), true).
:- catch(call_without_side_effects(listing(rl_d)), error(permission_error(side_effect, io, _), _), true).
:- catch(call_without_side_effects(portray_clause(x)), error(permission_error(side_effect, io, _), _), true).
