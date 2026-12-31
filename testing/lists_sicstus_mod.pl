% for regr_lists_sicstus.pl: the predicates given to library(lists) are local
:- module(lists_sicstus_mod, [m_group/1, m_maplist/1, m_call/1, m_late/1]).
:- use_module(library(lists)).
parity(X, Y) :- (X-Y) mod 2 =:= 0.
le(X, Y) :- X =< Y.
one(X) :- X == 1 ; X == 2.
m_group(G) :- group(parity, [1,3,2,5], G).
m_maplist(L) :- maplist(group(one), [[1,a],[2,b]], L, [[a],[b]]).
m_call(M-R) :- G = select_max(le), call(G, M, [4,5], R).
same(X, X).
m_late(G) :- call((G0 = [1,1,2], group(same, G0, G))).
