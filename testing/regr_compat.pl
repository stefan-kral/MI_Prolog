% -*- prolog -*-
% library(compat): forall/2, name/2, if/3, plus/3, atomic_concat/3, atomic_list_concat/2,3

:- use_module(library(compat)).
:- use_module(library(lists)).

% --- forall/2 ------------------------------------------------------------------
:- forall(member(X, [1,2,3]), X > 0).
:- \+ forall(member(X, [1,-2,3]), X > 0).
:- forall(fail, fail).                                   % no solutions: true
:- forall(member(_, [a]), true), true.
:- forall(member(X, [1,2]), Y = X), var(Y).              % leaves no bindings
:- X = 5, forall(member(Y, [1,2,3]), Y < X).             % sees outer bindings
:- catch(forall(_, true), error(instantiation_error, _), true).
:- catch(forall(true, throw(oops)), oops, true).

% goals run in the caller's module
compat_positive(X) :- X > 0.
:- forall(member(X, [1,2]), compat_positive(X)).
:- \+ forall(member(X, [1,0]), compat_positive(X)).

% nested, and with cut inside the goals (local to the goals)
:- forall(member(L, [[1,2],[3]]), forall(member(X, L), integer(X))).
:- forall(member(X, [1,2]), (X > 0, !)).

% --- name/2 ----------------------------------------------------------------------
:- name(abc, L), L == [0'a, 0'b, 0'c].
:- name(123, L), L == [0'1, 0'2, 0'3].
:- name(-7, L), L == [0'-, 0'7].
:- name(1.5, L), number_codes(N, L), N =:= 1.5.
:- name(X, [0'a, 0'b]), X == ab.
:- name(X, [0'4, 0'2]), X == 42.                         % reads as a number
:- name(X, [0'4, 0'2, 0'a]), X == '42a'.                 % does not
:- name(X, [0'1, 0'., 0'5]), X == 1.5.
:- name(X, []), X == ''.
:- name(X, [a, b]), X == ab.                             % chars, as SWI
:- name(X, ['1', '2']), X == 12.
:- name([], L), L == [0'[, 0']].
:- name('hello world', L), atom_codes('hello world', L).
:- name(abc, [0'a | T]), T == [0'b, 0'c].
:- \+ name(abc, [0'x, 0'b, 0'c]).
:- catch(name(_, _), error(instantiation_error, _), true).
:- catch(name(f(x), _), error(type_error(atomic, f(x)), _), true).

% --- if/3 (soft cut) ---------------------------------------------------------------
all(T, G, L) :- findall(T, G, L0), L0 == L.
e(G, E) :- catch((G, fail), error(E0, _), true), E0 = E, !.
c2(1). c2(2).
:- all(X-Y, if(member(X, [1,2]), member(Y, [a,b]), Y = no), [1-a,1-b,2-a,2-b]).
:- all(X, if(fail, X = then, member(X, [e1,e2])), [e1,e2]).
:- all(X, if(c2(X), X > 1, X = no), [2]).                % Else not after a solution
:- \+ if(true, fail, true).
:- all(X, (if((c2(X), !), true, true) ; X = 9), [1,9]).   % cuts are local
:- all(X, (if(true, (c2(X), !), true) ; X = 9), [1,9]).
:- all(X, (if(fail, true, (c2(X), !)) ; X = 9), [1,9]).
:- all(X, if(if(fail, true, c2(X)), true, X = no), [1,2]).
:- e(if(_, true, true), instantiation_error).
:- e(if(3, true, true), type_error(callable, 3)).
:- e(if(true, 3, true), type_error(callable, 3)).
:- e(if(fail, true, 3), type_error(callable, 3)).
:- G = if(c2(X), Y = X, Y = no), all(Y, G, [1,2]).

% --- plus/3 ------------------------------------------------------------------------
:- plus(1, 2, X), X == 3, plus(1, Y, 3), Y == 2, plus(Z, 2, 3), Z == 1.
:- plus(1, 2, 3), \+ plus(1, 2, 4).
:- X is 10^30, plus(X, 1, Y), Y =:= X+1, plus(Z, 1, Y), Z == X.
:- e(plus(_, _, _), instantiation_error), e(plus(1, _, _), instantiation_error).
:- e(plus(a, 1, _), type_error(integer, a)), e(plus(_, 1, 2.0), type_error(integer, 2.0)).

% --- atomic_concat/3, atomic_list_concat/2,3 ----------------------------------------------
:- atomic_concat(a, 42, A), A == a42, atomic_concat(4, 2, B), B == '42', atomic_concat([], '', C), C == '[]'.
:- e(atomic_concat(_, b, _), instantiation_error), e(atomic_concat(a, f(x), _), type_error(atomic, f(x))).
:- e(atomic_concat(a, b, f(x)), type_error(atom, f(x))).
:- atomic_list_concat([a, 1, b, '', +, 2.0, [], c, -3.5], A), A == 'a1b+2.0[]c-3.5'.
:- atomic_list_concat([], A), A == '', atomic_list_concat([], x, B), B == ''.
:- atomic_list_concat([a, 42, c], '_', A), A == 'a_42_c', atomic_list_concat([a], '_', B), B == a.
:- atomic_list_concat([a, b], ', ', 'a, b'), \+ atomic_list_concat([a, b], c).
:- atomic_list_concat("abc", -, A), A == 'a-b-c'.
% splitting
:- atomic_list_concat(L, ',', 'a,1,,b'), L == [a, '1', '', b].
:- atomic_list_concat([a, X|T], --, 'a--b--c-d'), X-T == b-['c-d'].
:- atomic_list_concat(L, ',', ''), L == [''], atomic_list_concat(M, aa, aaaaa), M == ['', '', a].
:- atom_codes(A, [0xe4, 0x20ac, 0xf6]), atom_codes(S, [0x20ac]), atomic_list_concat([X, Y], S, A),
   atom_codes(X, [0xe4]), atom_codes(Y, [0xf6]).
:- \+ atomic_list_concat([x|_], ',', 'a,b').
:- e(atomic_list_concat([a, _], '', ab), domain_error(non_empty_atom, '')).
:- e(atomic_list_concat([_, b], '_', _), instantiation_error).
:- e(atomic_list_concat([a, b|_], '_', _), instantiation_error).
:- e(atomic_list_concat([a, b], _, _), instantiation_error).
:- e(atomic_list_concat([_, b], ab), instantiation_error).
:- e(atomic_list_concat([a(1), b], '_', _), type_error(atomic, a(1))).
:- e(atomic_list_concat([a, b], '_', a(1)), type_error(atom, a(1))).
:- e(atomic_list_concat([a|b], _), type_error(list, _)).
