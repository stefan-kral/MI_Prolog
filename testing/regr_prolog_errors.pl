%  Prolog errors where MI used to raise OCaml exceptions (failwith, Sys_error)
%  and related fixes (2026-12-15).

:- use_module(library(lists)).
:- use_module(library(pairs)).
:- use_module(library(random)).

rpe_err(G, E) :- catch((G, E = none), error(E, _), true).

% consult/1: lists, compound specs, errors
:- rpe_err(consult(123), E), E == type_error(source_sink, 123).
:- rpe_err(consult(f(x,y)), E), E == type_error(source_sink, f(x,y)).
:- rpe_err(consult(_), E), E == instantiation_error.
:- consult([]).
:- rpe_err(consult('/nonexistent/rpe_nope'), E), E == existence_error(source_sink, '/nonexistent/rpe_nope').
:- rpe_err(consult([library(between)]), E), E == none.
:- rpe_err(consult(library(rpe_no_such_library)), E),
   E == existence_error(source_sink, library(rpe_no_such_library)).

% open/3: no OCaml Sys_error
:- rpe_err(open('/nonexistent/rpe_dir/x', write, _), E),
   E == existence_error(source_sink, '/nonexistent/rpe_dir/x').
:- rpe_err(open('/nonexistent/rpe_dir/x', read, _), E),
   E == existence_error(source_sink, '/nonexistent/rpe_dir/x').
:- rpe_err(open('/tmp', write, _), E), E == permission_error(open, source_sink, '/tmp').

% the reader: syntax errors with a proper description and context
rpe_syn(A, D, C) :- catch(atom_to_term(A, _, _), error(syntax_error(D), C), true).
:- rpe_syn('a `b', D, C), D == illegal_character, C == atom_to_term/3.
:- rpe_syn('X = 0\'\\z', D, _), D == undefined_char_escape(z).
:- rpe_syn('\'a\\qb\'', D, _), D == undefined_char_escape(q).
:- atom_codes(A, [0'', 0'a, 10, 0'b, 0'']), rpe_syn(A, D, _), D == newline_in_quoted.
:- rpe_syn('\'a\\x41b\'', D, _), D == bad_escape_sequence.
:- rpe_syn('foo(', _, C), C == atom_to_term/3.
:- catch(term_to_atom(_, 'foo('), error(syntax_error(_), C), true), C == term_to_atom/2.
:- atom_to_term('\'a\\x41\\b\'', T, _), T == aAb.

% group_values_to_pairs/3: Goal runs once per value; failure fails
rpe_parity(X, K) :- K is X mod 2.
rpe_twice(X, K) :- member(K, [X, X]).
rpe_gt1(X, x) :- X > 1.
:- group_values_to_pairs(rpe_parity, [1,2,3,4], P), P == [1-[1,3], 0-[2,4]].
:- group_values_to_pairs(rpe_twice, [1,2,1], P), P == [1-[1,1], 2-[2]].
:- \+ group_values_to_pairs(rpe_gt1, [1,2], _).
:- group_values_to_pairs(rpe_parity, [], P), P == [].
:- group_values_to_pairs(rpe_parity, [5], P), P == [1-[5]].

% e_n_repeated/3 with a non-ground element: the same term N times
:- e_n_repeated(f(X), 2, L), L = [A, B], A == f(X), B == f(X).
:- e_n_repeated(a, 3, L), L == [a,a,a].

% random_select(?X, +List, ?Rest) (was: arguments swapped)
:- random_select(X, [a], R), X == a, R == [].
:- random_select(X, [a,b,c], R), sort([X|R], [a,b,c]).
:- \+ random_select(_, [], _).

% numeric escapes in quoted text: reading continues after the closing \
% (was: characters after the escape were skipped)
:- X = 'a\x41\b', X == aAb.
:- X = '\101\bc', X == 'Abc'.
:- X = 'x\x41\\x42\y', X == xABy.
