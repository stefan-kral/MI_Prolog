% attribute module for testing/regr_atts_mask.pl
:- module(atm_a, [ma_put/2, log/1, log_clear/0]).
:- use_module(library(atts)).
:- attribute a/1.
:- dynamic(logged/1).
log(L) :- findall(X, logged(X), L).
log_clear :- retractall(logged(_)).
ma_put(V, X) :- put_atts(V, a(X)).
verify_attributes(V, Y, [atm_a:assertz(logged(goal_a))]) :-
    assertz(logged(verify_a)),
    get_atts(V, a(X)), X \== Y.
