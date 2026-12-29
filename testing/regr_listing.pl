% listing/0,1 (2026-12-18), as SWI: dynamic declaration, clauses as
% portray_clause/1 writes them, an empty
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
% if-then as an argument of (,)/2, (->)/2 and the like: with its brackets
:- dynamic(rl_i/1).
rl_i(1) :- a, (b -> c), d.
rl_i(2) :- (b -> c).
rl_i(3) :- (a ; b), (b *-> c), d.
rl_i(4) :- ((a -> b) -> c ; d).
rl_i(5) :- ((a -> b ; c) -> d).
rl_i(6) :- (a ; b -> c ; d, (e -> f)).
rl_i(7) :- ((a -> b), c ; d).
rl_i(8) :- ((a ; b) ; c).
rl_i(9) :- ((a :- b), c).
rl_i(10) :- (a, b -> (d -> e) ; f), (-), [], (-) - 1, \+ (a -> b), -(1).
rl_i(X) :- (X > 1 -> (- (a)) ; X = (:-)), (a -> b ; c ; d).
:- use_module(library(lists)).
rl_file('/tmp/mi_regr_listing.tmp').
:- findall(H-B, clause(rl_i(H), B), L), rl_file(F), with_output_to(atom(A), listing(rl_i/1)),
   open(F, write, S), write(S, A), close(S), abolish(rl_i/1), consult(F),
   findall(H-B, clause(rl_i(H), B), L1), length(L, 11), subsumes_term(L, L1), subsumes_term(L1, L).
