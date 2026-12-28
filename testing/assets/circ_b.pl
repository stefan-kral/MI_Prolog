:- module(circ_b, [eb/1, cb/1]).
:- use_module('testing/assets/circ_a').
eb(2).
cb(X) :- ea(X).
