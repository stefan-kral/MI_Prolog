% a module with an attribute but no attribute_goal/2 (regr_attr_meta.pl)
:- module(attr_no_goal, [put_it/2]).
:- use_module(library(atts)).
:- attribute val/1.
put_it(X, V) :- put_atts(X, val(V)).
verify_attributes(_, _, []).
