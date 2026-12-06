% -*- prolog -*-
% infix minus in front of a float: read as a-2.0, not as the term a followed
% by the number -2.0 (was a syntax error); same rules as for integers

:- X = (a - 2.0), X = -(A, B), A == a, B == 2.0.
:- X = (1-2.0), X = -(A, B), A == 1, B == 2.0.
:- X = (1.0 -2.0), X = -(A, B), A == 1.0, B == 2.0.
:- X = [2.0-a, a-0.5], X = [_-_, a-H], H == 0.5.
:- X is 3.0-1.0, X == 2.0.
:- X is 10-0.5*2, X == 9.0.
:- X = (a - -2.0), X = -(a, B), B == -2.0.
:- X = (3 * -2.0), X = *(3, B), B == -2.0.
:- X = -2.0, float(X), X < 0.
:- X = f(-1.5), arg(1, X, A), A == -1.5.
:- X = [-1.5], X = [A], float(A).
:- X = (a, -2.0), X = (_, B), B == -2.0.
:- X = (- 1.5 + 2), X = +(A, 2), A == -1.5.
:- X = -(2.0), X = -(A), A == 2.0.
:- X = (a - 2), X = -(a, B), B == 2.
:- atom_to_term('p(X) :- X is 5.5-0.5', T, _), T = (p(V) :- V is E), E = -(A, B), A == 5.5, B == 0.5.
