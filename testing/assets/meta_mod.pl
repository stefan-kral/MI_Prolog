% an imported meta-predicate (regr_attr_meta.pl)
:- module(meta_mod, [twice/1, apply_to/2]).
:- meta_predicate(twice(0)).
:- meta_predicate(apply_to(1, ?)).
twice(G) :- call(G), call(G).
apply_to(P, X) :- call(P, X).
