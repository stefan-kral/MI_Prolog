:- module(li_mod, [li_r/1, li_s/1, li_n/1]).
% loaded by regr_load_interrupt.pl: interrupted in the middle as long as user:li_slow holds
:- use_module(library(atts)).
:- attribute li_a/1.
li_r(1).
li_s(X) :- li_r(X).
:- ( catch(user:li_slow, _, fail) -> repeat, fail ; true ).
li_r(2).
li_n(R) :- put_atts(X, li_a(1)), ( X = 7 -> R = yes ; R = no ).
verify_attributes(X, Y, []) :- get_atts(X, li_a(N)), Y =:= N+6.
