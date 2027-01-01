% a clause of the module's own takes the place of an import (2026-12-23):
% clauses read before it -- in this file or in files loaded earlier, also
% jitted -- call the own predicate, too (as call/N, the JIT and SWI do);
% other modules keep the library's
:- use_module(library(system)).
:- use_module(library(file_systems)).

io_file(N, F) :- environ('TMPDIR', D), !, atom_concat(D, N, F).
io_file(N, F) :- atom_concat('/tmp', N, F).
io_write(F, Ls) :- open(F, write, S), io_lines(Ls, S), close(S).
io_lines([], _).
io_lines([L|Ls], S) :- write(S, L), nl(S), io_lines(Ls, S).

io_a(['% file a: imports, callers of several kinds',
      ':- use_module(library(lists)).',
      'io_1(X) :- append(X, _, [1]), !.',
      'io_2(X) :- X = keins, fail.',
      'io_2(X) :- append(X, _, [1]), !.',
      'io_3(X) :- ( append(X, _, [1]) -> true ; X = nein ).',
      'io_4(X) :- call(append(X, _, [1])), !.',
      'io_5(X) :- G = append(X, _, [1]), call(G), !.',
      'io_6(X) :- \\+ \\+ append(_, _, [1]), append([X], [], [X]), !.',
      ':- dynamic(io_7/1).',
      'io_7(X) :- append(X, _, [1]), !.',
      'io_8(X) :- reverse([X], [1]).']).
io_m(['% a module with its own import',
      ':- module(io_m, [io_m1/1, io_m2/1]).',
      ':- use_module(library(lists)).',
      'io_m1(X) :- append(X, _, [1]), !.',
      'io_m2(X) :- user:append(X, _, [1]), !.']).
io_b(['% file b: a caller, then the own definition',
      'io_9(X) :- append(X, _, [1]), !.',
      'append(mein, _, _).',
      ':- io_9(X), X == mein.',              % at once, not only after the file
      'append([_], _, _).',
      'io_10(X) :- append(X, _, [1]), !.']).

io_all([A,B,C,D,E,F,G,H,I,J]) :-
    io_1(A), io_2(B), io_3(C), io_4(D), io_5(E), io_6(F), io_7(G), io_8(H), io_m1(I), io_m2(J).

:- io_file('/mi_io_a.pl', A), io_a(La), io_write(A, La),
   io_file('/mi_io_m.pl', M), io_m(Lm), io_write(M, Lm),
   io_file('/mi_io_b.pl', B), io_b(Lb), io_write(B, Lb),
   consult(A), use_module(M).
:- io_all(L), L = [[],[],[],[],[],_,[],1,[],[]].
:- mi_jit:compile_all, io_all(L), L = [[],[],[],[],[],_,[],1,[],[]].
:- io_file('/mi_io_b.pl', B), consult(B).
:- io_all(L), L = [mein,mein,mein,mein,mein,_,mein,1,[],mein].
:- io_9(X), io_10(Y), X == mein, Y == mein.
:- findall(X, append(X, _, _), L), L = [mein,[_]].
:- mi_jit:compile_all, io_all(L), L = [mein,mein,mein,mein,mein,_,mein,1,[],mein].
:- io_9(X), io_10(Y), X == mein, Y == mein.
% again (a reload): the same
:- io_file('/mi_io_b.pl', B), consult(B), io_all(L), L = [mein,mein,mein,mein,mein,_,mein,1,[],mein].
:- io_file('/mi_io_a.pl', A), delete_file(A), io_file('/mi_io_b.pl', B), delete_file(B),
   io_file('/mi_io_m.pl', M), delete_file(M).
