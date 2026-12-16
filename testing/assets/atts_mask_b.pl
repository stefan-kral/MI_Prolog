% attribute module for testing/regr_atts_mask.pl
:- module(atm_b, [mb_put/2, mb_del/1]).
:- use_module(library(atts)).
:- attribute b/1.
mb_put(V, X) :- put_atts(V, b(X)).
mb_del(V) :- put_atts(V, -b(_)).
verify_attributes(_, Y, [atm_a:assertz(logged(goal_b))]) :-
    assertz(atm_a:logged(verify_b)), Y \== bad.
