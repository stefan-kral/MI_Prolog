% -*- prolog -*-
% library(blackboard): bb_get/2 gives a copy.  It used to unify with the stored
% term itself: bindings of its variables stayed, even after the query.

:- use_module(library(blackboard)).

:- bb_put(k, f(X, Y, X)), bb_get(k, f(1, 2, Z)), Z == 1, X = a, Y = b.
:- bb_get(k, T), T = f(A, B, C), var(A), var(B), A == C, A \== B.
:- bb_get(k, T1), bb_get(k, T2), T1 = f(1, _, _), T2 = f(A, _, _), var(A).
:- bb_get(k, f(_, _, _)), \+ bb_get(k, g(_)), bb_get(k, f(1, _, D)), D == 1.
:- bb_put(g, f(a, [1, 2])), bb_get(g, f(X, L)), X == a, L == [1, 2], \+ bb_get(g, f(b, _)).
:- bb_put(k, h(_)), bb_get(k, T), T = h(V), var(V).
:- bb_delete(k, h(3)), \+ bb_get(k, _), \+ bb_delete(k, _).
:- bb_inc(n), bb_inc(n), bb_get(n, N), N == 2, bb_put(n, 5), bb_inc(n), bb_get(n, M), M == 6.
:- findall(K, current_key(K), Ks), Ks == [g, n].
