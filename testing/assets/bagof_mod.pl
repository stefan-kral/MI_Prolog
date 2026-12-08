% module for testing/regr_bagof_setof.pl: bagof/setof must run the goal in
% the caller's module (here: m_bag's own p/2, not visible from user)
:- module(m_bag, [mb_bag_hat/1, mb_set_hat/1, mb_bag_free/1, mb_set_free/1]).

p(1, a).
p(2, b).
p(3, a).

mb_bag_hat(L) :- bagof(X, Y^p(X, Y), L).
mb_set_hat(L) :- setof(X, Y^p(X, Y), L).
mb_bag_free(R) :- findall(Y-L, bagof(X, p(X, Y), L), R).
mb_set_free(R) :- findall(Y-L, setof(X, p(X, Y), L), R).
