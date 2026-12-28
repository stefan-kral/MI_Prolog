:- module(circ_a, [ca/1, ea/1]).
% circ_a and circ_b use each other (regr_reload_module.pl)
:- use_module('testing/assets/circ_b.pl').
ca(X) :- eb(X).
ea(1).
