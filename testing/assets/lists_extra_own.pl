% for testing/regr_lists_extra.pl: a module with its own append/3
:- module(m_le_own, [mown_one/3, mown_expanded/1]).
append(_, [B], own(B)).
mown_one(A, B, C) :- append(A, [B], C).
mown_expanded(G) :- expand_goal(append(_, [_], _), G).
