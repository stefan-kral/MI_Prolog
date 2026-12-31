% (2026-12-31) library(types) as in SICStus: all type terms, and the
% second argument of error/2 repeats the error with goal and argument
% number.  (The bulk of the cases: testing/px/portable/types.*)
:- use_module(library(types)).
:- use_module(library(mutable)).
:- use_module(library(lists)).
:- use_module(library(clpz)).

e(G, R) :- catch((G -> R = ok ; R = no), error(A, B), R = A/B).
v(R, S) :- subsumes_term(R, S), subsumes_term(S, R).
t(G, S) :- e(G, R), ( v(R, S) -> true ; print(G), write(' : '), print(R), nl, fail ).

% ---- types ----
:- create_mutable(1, M), t(must_be(M, mutable, f, 1), ok).
:- create_mutable(1, M), e(must_be(M, simple, f, 1), type_error(simple,_)/_).
:- t(must_be(_, mutable, f, 1), instantiation_error/instantiation_error(f,1)).
:- t(must_be([], atom, f, 1), ok).
:- t(must_be('ä', character, f, 1), ok).
:- t(must_be('', character, f, 1), type_error(character,'')/type_error(f,1,character,'')).
:- t(must_be(1, character, f, 1), type_error(character,1)/type_error(f,1,character,1)).
:- t(must_be(0x10FFFF, character_code, f, 1), ok).
:- t(must_be(0x110000, character_code, f, 1), representation_error(character_code)/representation_error(f,1,character_code)).
:- t(must_be(0xD800, character_code, f, 1), representation_error(character_code)/representation_error(f,1,character_code)).
:- t(must_be(1 << 100, character_code, f, 1), type_error(integer,1<<100)/type_error(f,1,integer,1<<100)).
:- t(must_be([], order, f, 1), domain_error(order,[])/domain_error(f,1,order,[])).
:- t(must_be("ab", list(character), f, 1), ok).
:- t(must_be(_, list, f, 1), instantiation_error/instantiation_error(f,1)).
:- t(must_be([1|a], list(integer), f, 1), type_error(list,[1|a])/type_error(f,1,list,[1|a])).
:- t(must_be([_,3], list(var_or(integer)), f, 1), ok).
:- t(must_be([[1],[x]], list(list(integer)), f, 1), type_error(integer,x)/type_error(f,1,integer,x)).
:- t(must_be(1.5, integer(>(0)), f, 1), type_error(integer,1.5)/type_error(f,1,integer,1.5)).
:- t(must_be(3, number(=<(2.5)), f, 1), domain_error(=<(2.5),3)/domain_error(f,1,=<(2.5),3)).
:- t(must_be(_, oneof([a]), f, 1), instantiation_error/instantiation_error(f,1)).
% pred_spec: what is certainly wrong comes first
:- t(must_be(_/_, pred_spec, f, 1), instantiation_error/instantiation_error(f,1)).
:- e(must_be(1/_, pred_spec, f, 1), type_error(pred_spec,_)/_).
:- e(must_be([_,b], pred_spec_tree, f, 1), type_error(pred_spec_tree,_)/_).
:- t(must_be(m:[a/1,(b/2,[])], pred_spec_tree, f, 1), ok).
:- t(must_be([a/1|b/2], pred_spec_tree, f, 1), type_error(pred_spec_tree,[a/1|b/2])/type_error(f,1,pred_spec_tree,[a/1|b/2])).

% ---- not a type ----
:- e(must_be(x, _, f, 1), instantiation_error/instantiation_error(must_be(x,_,f,1),2)).
:- e(must_be(x, list(_), f, 1), domain_error(typeterm,list(_))/domain_error(must_be(_,_,_,_),2,typeterm,_)).
:- e(must_be(_, var_or(foo), f, 1), domain_error(typeterm,var_or(foo))/_).
:- e(must_be(1, integer(between(a,2)), f, 1), domain_error(typeterm,_)/_).
:- e(must_be(1, oneof(a), f, 1), domain_error(typeterm,oneof(a))/_).

% ---- illarg ----
:- t(illarg(existence(file,x,m), f(x), 1), existence_error(file,x)/existence_error(f(x),1,file,x,m)).
:- t(illarg(permission(open,file,m), f(x), 1), permission_error(open,file,x)/permission_error(f(x),open,file,x,m)).
:- t(illarg(permission(open,file,m), f(x), 1, y), permission_error(open,file,y)/permission_error(f(x),open,file,y,m)).
:- e(illarg(_, f, 0), instantiation_error/instantiation_error(illarg(_,f,0,_),1)).
:- t(illarg(type(integer), f(1), 1, x), type_error(integer,x)/type_error(f(1),1,integer,x)).
:- e(illarg(type(nonsense), f(1), 1), domain_error(typeterm,nonsense)/_).
:- e(illarg(f(x), f, 0), domain_error(illarg_error,f(x))/_).
% no such argument: the culprit is a variable
:- e(illarg(force_type(atom), f(1), 3), type_error(atom,V)/_), var(V).
:- e(illarg(force_type(atom), f(1), 0), type_error(atom,V)/_), var(V).

% ---- the terms are ordinary ones (=.., copies, writing) ----
:- e(illarg(resource(memory), f, 0), R/C), R =.. [resource_error,memory], C =.. [resource_error,f,memory],
   copy_term(R-C, D), D == resource_error(memory)-resource_error(f,memory).
:- e(illarg(evaluation(undefined), f(0), 1), R/_), R == evaluation_error(undefined), functor(R, evaluation_error, 1).

% ---- clpz passes goal and argument number ----
:- X in 1..sup, e(labeling([], [X]), R), R = instantiation_error/instantiation_error(labeling(_,_),2).
:- e(labeling([foo], [1]), R), R = domain_error(_,_)/_.
