% for testing/regr_lists_extra.pl
:- module(m_le_only, [mo_one/3, mo_expanded/1]).
:- use_module(library(lists), [append/3]).      % append_item/3 NOT imported
mo_one(A, B, C) :- append(A, [B], C).
mo_expanded(G) :- expand_goal(append(_, [_], _), G).
