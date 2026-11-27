% -*- prolog -*-
% Attributed variables:
%  * get_atts/2 + put_atts/2 goal-expansion (cf63122): plain / + / - / list specs
%    over several attributes;
%  * verify_attributes/3 dispatch, incl. the multi-bind ordering -- a single
%    unification that binds several attvars runs the hook per variable in order,
%    each seeing EARLIER co-bound vars bound and LATER ones unbound (SICStus
%    library(atts) semantics); verify firing in the declaring file's own
%    directives relies on the immediate+lazy module registration (6173a37).
%
% NOTE: goal-expansion rewrites get_atts/put_atts on CLAUSE bodies, not on
% `:- Goal` directives, so every check is a clause and the directives only call
% it by name.

:- use_module(library(atts)).
:- use_module(library(lists)).
:- attribute k1/1, k2/1, other/1.

% toy constraint: an `other`-attributed var must differ from its partner's value.
% (A var with no `other` attribute -- e.g. the k1/k2 ones -- is accepted.)
verify_attributes(Var, Value, []) :-
    ( get_atts(Var, other(P)), nonvar(P), P == Value
    -> fail
    ;  true ).

differ(A, B) :- put_atts(A, other(B)), put_atts(B, other(A)).

% --- get_atts / put_atts (k1/k2) ---
t_set_get    :- put_atts(V, k1(hello)), get_atts(V, k1(hello)).
t_overwrite  :- put_atts(V, k1(a)), put_atts(V, k1(b)), get_atts(V, k1(b)), \+ get_atts(V, k1(a)).
t_minus      :- put_atts(V, k1(x)), put_atts(V, -k1(_)), \+ get_atts(V, k1(_)).
t_two_attrs  :- put_atts(V, k1(one)), put_atts(V, k2(two)), get_atts(V, k1(one)), get_atts(V, k2(two)).
t_plus       :- put_atts(V, k1(p)), get_atts(V, +k1(p)).
t_list_set   :- put_atts(V, [k1(p), k2(q)]), get_atts(V, k1(p)), get_atts(V, k2(q)).
t_list_mixed :- put_atts(V, [k1(p), k2(q)]), put_atts(V, [-k1(_), k2(r)]), \+ get_atts(V, k1(_)), get_atts(V, k2(r)).
t_list_get   :- put_atts(V, [k1(1), k2(2)]), get_atts(V, [k1(1), k2(2)]).

% --- verify_attributes dispatch + multi-bind ordering ---
% distinct values accepted (X's hook: partner unbound; Y's: already bound)
t_distinct   :- differ(X, Y), [X,Y] = [1,2], X == 1, Y == 2.
% equal values: the second variable's hook sees the first bound to 1 -> reject
t_reject_num :- \+ ( differ(X, Y), [X,Y] = [1,1] ).
t_atoms      :- differ(A, B), [A,B] = [foo,bar], A == foo, B == bar.
t_reject_eq  :- \+ ( differ(A, B), A = q, B = q ).

:- t_set_get.
:- t_overwrite.
:- t_minus.
:- t_two_attrs.
:- t_plus.
:- t_list_set.
:- t_list_mixed.
:- t_list_get.
:- t_distinct.
:- t_reject_num.
:- t_atoms.
:- t_reject_eq.
