% -*- prolog -*-
% Attributed variables -- get_atts/2 and put_atts/2 goal-expansion (commit
% cf63122): the plain / + / - / list AccessSpec forms over several attributes.
%
% NOTES:
%  * goal-expansion rewrites get_atts/put_atts on CLAUSE bodies, not on `:- Goal`
%    directives, so every check is a clause and the directives only call it.
%  * verify_attributes/3 dispatch is NOT exercised here: `:- attribute` registers
%    the module in all_modules_with_attributes only at end-of-consult (pending),
%    so a hook does not fire for unifications in the declaring file's own
%    directives. (The multi-bind ordering is demonstrated separately; see TODO.)

:- use_module(library(atts)).
:- use_module(library(lists)).
:- attribute k1/1, k2/1.

% required by the attribute declaration (not exercised here -- see NOTES above)
verify_attributes(_, _, []).

% plain put then get
t_set_get    :- put_atts(V, k1(hello)), get_atts(V, k1(hello)).
% put replaces an existing value
t_overwrite  :- put_atts(V, k1(a)), put_atts(V, k1(b)), get_atts(V, k1(b)), \+ get_atts(V, k1(a)).
% minus spec removes the attribute
t_minus      :- put_atts(V, k1(x)), put_atts(V, -k1(_)), \+ get_atts(V, k1(_)).
% two independent attributes on one variable
t_two_attrs  :- put_atts(V, k1(one)), put_atts(V, k2(two)), get_atts(V, k1(one)), get_atts(V, k2(two)).
% get with a +spec requires the attribute to be present
t_plus       :- put_atts(V, k1(p)), get_atts(V, +k1(p)).
% a list of specs is applied left-to-right (set both)
t_list_set   :- put_atts(V, [k1(p), k2(q)]), get_atts(V, k1(p)), get_atts(V, k2(q)).
% a list mixing set and remove
t_list_mixed :- put_atts(V, [k1(p), k2(q)]), put_atts(V, [-k1(_), k2(r)]),
                \+ get_atts(V, k1(_)), get_atts(V, k2(r)).
% get with a list of specs
t_list_get   :- put_atts(V, [k1(1), k2(2)]), get_atts(V, [k1(1), k2(2)]).

:- t_set_get.
:- t_overwrite.
:- t_minus.
:- t_two_attrs.
:- t_plus.
:- t_list_set.
:- t_list_mixed.
:- t_list_get.
