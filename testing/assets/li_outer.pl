:- use_module('testing/assets/li_mod.pl').
:- assertz(li_log(outer)).
li_o(X) :- li_s(X).
