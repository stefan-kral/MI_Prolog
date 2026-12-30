% -*- prolog -*-
% A static predicate defined again, by another file or by [user] again: the new
% definition takes the place of the old one, with a warning (as SWI, Scryer,
% Trealla).  It was one permission_error per clause, and the old one stayed.

:- use_module(library(lists)).
:- use_module(library(file_systems)).

all(X, G, L) :- findall(X, G, L0), ( L0 == L -> true ; writeq(user_error, L0), nl(user_error), fail ).
undefined(G) :- catch((G, fail), error(existence_error(procedure, _), _), true).
file(N, F) :- atom_concat('/tmp/mi_regr_redefine_', N, F0), atom_concat(F0, '.pl', F).
put(N, Cs) :- file(N, F), open(F, write, S), put_(Cs, S), close(S).
put_([], _).
put_([C|Cs], S) :- writeq(S, C), write(S, '.\n'), put_(Cs, S).
load(N, Cs) :- put(N, Cs), file(N, F), consult(F).
again(N) :- file(N, F), consult(F).
% as typed after [user]. up to the end of the file
user(Cs) :- put(user, Cs), file(user, F), open(F, read, S), current_input(I),
            set_input(S), catch(consult(user), E, true), set_input(I), close(S), ( var(E) -> true ; throw(E) ).

:- user([rp([],1), (rp([_|Xs],X+Y) :- rp(Xs,X), rp(Xs,Y))]), all(X, rp([a],X), [1+1]).
:- user([rp([],1), (rp([_|Xs],X+Y) :- rp(Xs,X), rp(Xs,Y))]), all(X, rp([a],X), [1+1]).
:- user([rp([],2)]), all(X, rp(_,X), [2]).

caller(X) :- rd(X).
:- user([rd(u1), rd(u2), rkeep(1)]), all(X, caller(X), [u1,u2]).
:- user([rd(u3)]), all(X, caller(X), [u3]), all(X, rkeep(X), [1]).    % (the others stay)
:- load(a, [rd(a1), rd(a2), ra(1), (rda(X) :- rd(X))]), all(X, caller(X), [a1,a2]), all(X, rda(X), [a1,a2]).
:- load(b, [rd(b1), (rd(X) :- X = b2)]), all(X, caller(X), [b1,b2]), all(X, rda(X), [b1,b2]).
:- again(a), all(X, caller(X), [a1,a2]).
:- again(a), again(b), again(b), all(X, caller(X), [b1,b2]).
:- user([rd(u4)]), all(X, caller(X), [u4]).

% a file loaded again without the predicate: only its own definition goes
:- load(b, [rb(1)]), all(X, caller(X), [u4]).
:- load(a, [rd(a3)]), all(X, caller(X), [a3]), undefined(ra(_)).
:- load(a, [ra(1)]), undefined(rd(_)), undefined(caller(_)).
:- user([rd(u5)]), all(X, caller(X), [u5]).

% static and dynamic
:- user([(:- dynamic(rd/1)), rd(d1)]), all(X, caller(X), [d1]), assertz(rd(d2)), all(X, caller(X), [d1,d2]).
:- user([rd(d3)]), all(X, caller(X), [d1,d2,d3]).                      % dynamic: added

% neither a multifile predicate, nor a system one, nor that of another module
:- user([(:- multifile(rm/1)), rm(1)]), load(b, [rm(2)]), all(X, rm(X), [1,2]).
:- load(b, [atom_length(1,2), rb(2)]), atom_length(abc, 3), all(X, rb(X), [2]).
:- load(m, [(:- module(rmod, [])), user:rkeep(2), rkeep(3)]), all(X, rkeep(X), [1]), all(X, rmod:rkeep(X), [3]).
:- again(m), all(X, rkeep(X), [1]).

% two definitions in one file are not two: the clauses are discontiguous
:- load(b, [rt(1), rs(1), rt(2)]), all(X, rt(X), [1,2]).
:- member(N, [a,b,m,user]), file(N, F), delete_file(F), fail ; true.
