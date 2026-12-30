% -*- prolog -*-
% :- multifile, lists of predicate indicators in declarations, :- include.
% (run_tests.sh runs in the root of the repository)

:- use_module(library(lists)).

% --- declarations: a predicate indicator, a sequence, a list, with a module ----------
:- dynamic(d1/0).
:- dynamic((d2/1, d3/2)).
:- dynamic([d4/3, d5/4]).
:- dynamic([]).
:- dynamic user:(d6/1, d7/1).
:- dynamic user:[d8/1].
:- discontiguous([x/1, y/1]).
:- multifile m1/1.
:- multifile m1/1, m2/1.
x(1). y(1). x(2). y(2).

dyn(H) :- predicate_property(H, dynamic).
:- dyn(d1), dyn(d2(_)), dyn(d3(_,_)), dyn(d4(_,_,_)), dyn(d5(_,_,_,_)), dyn(d6(_)), dyn(d7(_)), dyn(d8(_)).
:- \+ d1, \+ d5(_,_,_,_).
:- findall(X, x(X), [1,2]).
:- predicate_property(m2(_), multifile), \+ m2(_).      % declared: no existence_error

% --- a predicate in two files; loading one again replaces its own clauses only ---------
:- dynamic(seen/1).
note(X) :- assertz(seen(X)).
ps(L) :- findall(X, p(X), L).
two(X) :- ( p(X) -> true ; fail ).
a :- consult('testing/load_src/multi_a.pl').
b :- consult('testing/load_src/multi_b.pl').
ds(L) :- findall(X, dy(X), L).

:- initialization((a, ps([a1,a2]), ds([a]))).
:- initialization((b, ps([a1,a2,b1,b2]), ds([a,b]), two(b2), \+ two(b3))).
:- initialization((a, ps([a1,a2,b1,b2]), ds([a,b]))).           % in their old place
:- initialization((b, ps([a1,a2,b1,b2]), ds([a,b]))).
:- initialization((a, a, b, a, ps([a1,a2,b1,b2]), ds([a,b]))).
:- initialization((assertz(dy(c)), b, ds([a,b,c]))).
:- initialization(\+ seen(_)).
:- initialization(findall(X, hook(X), [b])).                      % user:hook(b): once
:- initialization((catch(assertz(p(c)), error(E, _), true),
                   E == permission_error(modify, static_procedure, p/1))).
:- initialization((predicate_property(p(_), multifile), predicate_property(p(_), static))).

% --- :- include: as if the text stood there -----------------------------------------------
:- initialization((consult('testing/load_src/incl_main.pl'),
                   findall(X, i(X), L), L == [0,1,2,3], k(3), \+ k(2),
                   findall(S, seen(S), Ss), Ss == [main, [0,1,2,3]])).
:- initialization((consult('testing/load_src/incl_main.pl'),
                   findall(X, i(X), L), L == [0,1,2,3])).
