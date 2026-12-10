% -*- prolog -*-
% current_op/3 with the operator unbound enumerates the operators sorted by
% name (independent of the hash function); the sorted list is cached and
% must follow op/3: added, changed and removed operators.
:- use_module(library(lists)).

ops(L) :- findall(O, current_op(_, _, O), L).
sorted(L) :- \+ (append(_, [A,B|_], L), A @> B).        % duplicates allowed

:- ops(L), L = [First|_], First == (*).
:- ops(L), sorted(L).                                     % sorted by name
:- \+ (current_op(_, _, O), O == (===>)).
:- op(700, xfx, ===>), current_op(P, T, ===>), P == 700, T == xfx,
   ops(L), memberchk(===>, L), sorted(L).
:- op(200, xfy, ===>), findall(P-T, current_op(P, T, ===>), L), L == [200-xfy].
:- op(0, xfx, ===>), \+ current_op(_, _, ===>), ops(L), \+ memberchk(===>, L).
:- findall(T, current_op(_, T, -), Ts), Ts == [fy, yfx].  % per name: prefix before infix
