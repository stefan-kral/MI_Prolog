% (2026-12-31) ?=/2 as a goal, atom_number/2 (library(compat)), and the
% text of a float that is too large: representation_error(max_float).
:- use_module(library(lists)).
:- use_module(library(compat)).
:- use_module(library(termio)).

err(G, F) :- catch((G, fail), error(E, _), true), E == F.

% ---- ?=/2: identical, or not unifiable ----
:- ?=(a, a), ?=(a, b), ?=(1, 1.0), ?=([], []), ?=(f(a), g(a)), ?=("ab", "ab").
:- ?=(X, X), ?=(f(X,Y), f(X,Y)), ?=(f(X,b), f(Y,c)), ?=(f(X), Y-X).
:- \+ ?=(_, _), \+ ?=(X, f(Y)), \+ ?=(f(X), f(a)), \+ ?=(f(X,Y), f(Y,X)), \+ ?=(_, a).
:- X = f(_), \+ ?=(X, f(_)), ?=(X, X).
:- ?=(X, f(X)).                                          % finite trees
:- \+ ?=(X, f(Y)), var(X), var(Y).                       % binds nothing
:- G = ?=(a, X), \+ call(G), X = a, call(G).
% the condition of the same name of when/2
:- when(?=(X,Y), Z = 1), \+ ?=(X,Y), var(Z), X = a, \+ ?=(X,Y), var(Z), Y = b, ?=(X,Y), Z == 1.
% in terms of its definition
d(X, Y) :- ( X == Y -> true ; X \= Y ).
el(a). el(_). el(f(_)). el(f(a)). el(g(_,_)). el([]). el([_|_]).
:- \+ ( el(A), el(B), el(C), T1 = t(A,C,A), T2 = t(B,B,C),
        ( ?=(T1,T2) -> R1 = y ; R1 = n ), ( d(T1,T2) -> R2 = y ; R2 = n ), R1 \== R2 ).

% ---- atom_number/2 ----
an(A, N) :- atom_number(A, M), M == N.
:- an('12', 12), an('-1', -1), an('+1', 1), an('1.5', 1.5), an('-0.0', -0.0), an('0x1F', 31), an('0''a', 97).
:- an('123456789012345678901234567890', 123456789012345678901234567890).
no(A) :- \+ atom_number(A, _).
:- no(a), no(''), no('12a'), no(' 1'), no('1 '), no('- 1'), no('--1'), no('+'), no('-'), no('1.'), no('/**/1'),
   no('1/**/'), no('1+1'), no([]), no('1.0e400'), no('-1.0e400'), no('+-1').
:- atom_number(A, 42), A == '42', atom_number(B, -2.5), B == '-2.5'.
:- atom_number('01', 1), \+ atom_number('1', 2), \+ atom_number('1', 1.0), \+ atom_number('1', a).
:- err(atom_number(_, _), instantiation_error).
:- err(atom_number(_, foo), type_error(number,foo)).
:- err(atom_number(12, _), type_error(atom,12)).
:- err(atom_number(f(x), _), type_error(atom,f(x))).

% ---- floats too large to be represented ----
:- err(number_codes(_, [0'1,0'.,0'0,0'e,0'4,0'0,0'0]), representation_error(max_float)).
:- err(number_chars(_, ['1','.','0',e,'4','0','0']), representation_error(max_float)).
:- err(number_chars(_, "-1.0e400"), representation_error(max_float)).
:- err(read_from_atom('1.0e400.', _), representation_error(max_float)).
:- err(read_from_atom('f(-1.0e400).', _), representation_error(max_float)).
:- number_chars(X, "1.7976931348623157e308"), Y is X, Y > 1.0e308.
:- number_chars(X, "1.0e-400"), X =:= 0.
:- name(X, "1.0e400"), atom(X).
% arithmetic: still an error of evaluation
:- err(_ is 10.0**400, evaluation_error(float_overflow)).
:- err(_ is 1.0e308*10, evaluation_error(float_overflow)).
