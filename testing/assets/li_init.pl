:- module(li_init, [li_t/1]).
li_t(1).
:- initialization((user:li_slow, repeat, fail ; true)).
:- initialization(assertz(user:li_log(second))).
li_t(2).
