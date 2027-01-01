% (2027-01-01) relative file names in include/1, consult/1, ensure_loaded/1, use_module/1,2:
% from the directory of the file that is read, then from the working directory (as SWI)
:- use_module(library(file_systems)).

dir('/tmp/mi_regr_paths').
path(R, P) :- dir(D), atom_concat(D, '/', D1), atom_concat(D1, R, P).
mk(R) :- path(R, P), ( directory_exists(P) -> true ; make_directory(P) ).
file(R, Lines) :- path(R, P), open(P, write, S), put_lines(Lines, S), close(S).
put_lines([], _).
put_lines([L|Ls], S) :- write(S, L), nl(S), put_lines(Ls, S).
:- dir(D), ( directory_exists(D) -> true ; make_directory(D) ).
:- mk(a), mk('a/b'), mk(c), mk(other).
:- file('a/main.pl', [':- include(\'inc1.pl\').', ':- include(\'b/inc2\').', ':- consult(con).', ':- ensure_loaded(\'b/ens.pl\').',
                      ':- use_module(\'../c/rlp_mod\').', ':- use_module(\'b/rlp_mod2\', [rlp_m2/1]).', ':- [\'b/lst\'].',
                      ':- initialization(rlp_late).', 'rlp_late :- catch(consult(\'b/late\'), _, true).', ':- consult(both).',
                      ':- include(\'b/bad\').', ':- catch(consult(nowhere), error(E,_), true), assertz(rlp_err(E)).', 'rlp_end.']),
   file('a/inc1.pl', ['rlp_i1.']), file('a/b/inc2.pl', ['rlp_i2.', ':- include(inc3).', 'rlp_i2b.']),
   file('a/b/inc3.pl', ['rlp_i3(b).']), file('a/inc3.pl', ['rlp_i3(a).']), file('a/con.pl', ['rlp_con.']), file('a/b/ens.pl', ['rlp_ens.']),
   file('c/rlp_mod.pl', [':- module(rlp_mod,[rlp_m1/1]).', ':- use_module(rlp_sib).', 'rlp_m1(X) :- rlp_sb(X).']),
   file('c/rlp_sib.pl', [':- module(rlp_sib,[rlp_sb/1]).', 'rlp_sb(1).']), file('a/b/rlp_mod2.pl', [':- module(rlp_mod2,[rlp_m2/1]).', 'rlp_m2(2).']),
   file('a/b/lst.pl', ['rlp_lst.']), file('a/b/late.pl', ['rlp_late_loaded.']), file('a/both.pl', ['rlp_both(dir).']), file('both.pl', ['rlp_both(cwd).']),
   file('only.pl', ['rlp_only.']), file('a/needs_only.pl', [':- consult(only).']),
   file('a/b/bad.pl', [':- catch(consult(nowhere2), _, true).', 'rlp_bad.']).

no(G) :- catch((G, fail ; true), error(existence_error(procedure,_),_), true).
:- dynamic(rlp_err/1).
:- path('a/main', P), consult(P).
:- rlp_i1, rlp_i2, rlp_i2b, findall(X, rlp_i3(X), [b]), rlp_con, rlp_ens, rlp_m1(1), rlp_m2(2), rlp_lst, rlp_both(dir), rlp_bad, rlp_end.
:- rlp_err(E), E == existence_error(source_sink,nowhere).
:- no(rlp_late_loaded).                        % an initialization goal: the file has been read
% not in the directory of the file, but in the working directory
:- current_directory(D0), dir(D), ( current_directory(_, D), path('a/needs_only', P), consult(P), rlp_only -> OK = y ; OK = n ), current_directory(_, D0), OK == y.
% the working directory changes while a file with a relative name is read
:- file('a/cd.pl', [':- use_module(library(file_systems)).', ':- path(other, P), current_directory(_, P).', ':- consult(con2).', ':- include(inc4).']),
   file('a/con2.pl', ['rlp_con2.']), file('a/inc4.pl', ['rlp_i4.']),
   current_directory(D0), dir(D), ( current_directory(_, D), consult('a/cd'), rlp_con2, rlp_i4 -> OK = y ; OK = n ), current_directory(_, D0), OK == y.
% a module that is used again by another relative name is loaded once
:- path('c/rlp_mod', P), use_module(P), path('a/b/again', Q), file('a/b/again.pl', [':- use_module(\'../../c/rlp_mod.pl\').', 'rlp_again(X) :- rlp_m1(X).']), consult(Q), rlp_again(1).
% after an interruption the directory is this file's again
:- use_module(library(timeout)).
:- file('a/loop.pl', [':- repeat, fail.']), path('a/loop', P), time_out(consult(P), 50, R), R == time_out, no(rlp_z), catch(consult(con), error(existence_error(source_sink,con),_), true).
