%  get_mutable_arg/3 and update_mutable_arg/3 (library(mutable)).

:- use_module(library(mutable)).
:- use_module(library(lists)).

% get_mutable_arg(+N, +M, ?A) == get_mutable(T, M), arg(N, T, A)
:- create_mutable(t(a, [1,2], X, f(X)), M), get_mutable_arg(1, M, A), A == a.
:- create_mutable(t(a, [1,2]), M), get_mutable_arg(2, M, [H|_]), H == 1.
:- create_mutable(t(a, b, c, d, e), M), get_mutable_arg(5, M, E), E == e.
:- create_mutable(f(x), M), get_mutable_arg(1, M, x).
:- create_mutable([h|t], M), get_mutable_arg(1, M, H), H == h, get_mutable_arg(2, M, T), T == t.
:- create_mutable(a-b, M), get_mutable_arg(2, M, B), B == b.
:- create_mutable(t(a), M), \+ get_mutable_arg(2, M, _).
:- create_mutable(t(a), M), \+ get_mutable_arg(0, M, _).
:- create_mutable(t(a), M), \+ get_mutable_arg(1, M, b).
:- create_mutable(atom, M), catch(get_mutable_arg(1, M, _), error(type_error(compound, atom), _), true).
:- create_mutable(t(a), M), catch(get_mutable_arg(-1, M, _), error(domain_error(not_less_than_zero, -1), _), true).
:- catch(get_mutable_arg(1, _, _), error(instantiation_error, _), true).
:- create_mutable(t(a), M), catch(get_mutable_arg(_, M, _), error(instantiation_error, _), true).
% the argument shares variables with the stored term
:- create_mutable(t(X, g(X)), M), get_mutable_arg(2, M, g(Y)), Y = 7, X == 7.
% occurs check still applies when the argument variable is not fresh
:- create_mutable(t(f(Z)), M), catch((get_mutable_arg(1, M, Z), fail), error(occurs_check(_,_),_), true).

% update_mutable_arg(+N, +M, +A): replaces argument N, backtrackable
:- create_mutable(t(a, b, c), M), update_mutable_arg(2, M, x), get_mutable(T, M), T == t(a, x, c).
:- create_mutable(t(a, b, c, d), M), update_mutable_arg(4, M, z), get_mutable(T, M), T == t(a, b, c, z).
:- create_mutable(f(a), M), update_mutable_arg(1, M, b), get_mutable(T, M), T == f(b).
:- create_mutable([a|b], M), update_mutable_arg(2, M, [c]), get_mutable(T, M), T == [a, c].
:- create_mutable(a-b, M), update_mutable_arg(1, M, z), get_mutable(T, M), T == z-b.
:- create_mutable(t(a, b), M), \+ update_mutable_arg(3, M, x), get_mutable(T, M), T == t(a, b).
:- create_mutable(atom, M), \+ update_mutable_arg(1, M, x).
:- create_mutable(t(a), M), catch(update_mutable_arg(-1, M, x), error(domain_error(not_less_than_zero, -1), _), true).
% the old term is not modified
:- T0 = t(a, b), create_mutable(T0, M), update_mutable_arg(1, M, z), T0 == t(a, b).
% undone on backtracking
:- create_mutable(t(a, b), M),
   ( update_mutable_arg(1, M, z), get_mutable(t(z, b), M), fail ; true ),
   get_mutable(T, M), T == t(a, b).
:- create_mutable(t(0), M),
   ( update_mutable_arg(1, M, 1), get_mutable_arg(1, M, 1), fail
   ; update_mutable_arg(1, M, 2), get_mutable_arg(1, M, 2), fail
   ; true ),
   get_mutable(T, M), T == t(0).
% in findall/3 (copies the goal: independent mutables, see regr_mutable_copy.pl)
:- create_mutable(t(0), M),
   findall(V, ( member(I, [1, 2, 3]), update_mutable_arg(1, M, I), get_mutable_arg(1, M, V) ), Vs),
   Vs == [1, 2, 3], get_mutable(T, M), T == t(0).
% twice in one branch, then backtracking restores the original
:- create_mutable(t(a, b), M),
   ( update_mutable_arg(1, M, x), update_mutable_arg(2, M, y), get_mutable(t(x, y), M), fail ; true ),
   get_mutable(T, M), T == t(a, b).
