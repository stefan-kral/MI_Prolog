%  helper module for regr_strip_module.pl
:- module(regr_strip_module_mod, [rsm_strip/3]).
:- meta_predicate rsm_strip(0, ?, ?).
rsm_strip(G, M, P) :- strip_module(G, M, P).
