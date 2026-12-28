li_p(1).
li_q(X) :- li_p(X).
li_p2(X) :- li_q(X), li_later(X).
:- include('testing/assets/li_inc.pl').
li_later(1).
:- initialization(assertz(li_log(init))).
