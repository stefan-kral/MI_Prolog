%  helper module for regr_meta_closure.pl: meta predicates whose
%  closure argument is resolved in the caller's module
:- module(regr_meta_closure_mod, [app/2, app/3, app/4]).
:- meta_predicate app(0,?), app(1,?,?), app(2,?,?,?).
app(G, _)          :- call(G).
app(G, _, X)       :- call(G, X).
app(G, _, X, Y)    :- call(G, X, Y).
