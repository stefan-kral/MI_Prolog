% interpreter: first-argument indexing of small integers by value
% (2026-12-22); variable clauses keep their place, big integers and floats
% go through all integer clauses
ix(0, a). ix(2, b). ix(62, c). ix(5, d).
iv(1, x). iv(X, v(X)). iv(1, y). iv(2, z). iv(100000000000000000000, big). iv(-3, n).
:- call_cleanup(ix(62, c), Det = yes), Det == yes.
:- call_cleanup(ix(0, X), Det = yes), Det == yes, X == a.
:- \+ ix(7, _), \+ ix(2, a), \+ ix(1.0, _), \+ ix(100000000000000000000, _).
:- findall(Y, iv(1, Y), L), L == [x, v(1), y].
:- findall(Y, iv(2, Y), L), L == [v(2), z].
:- findall(Y, iv(7, Y), L), L == [v(7)].
:- findall(Y, iv(-3, Y), L), L == [v(-3), n].
:- findall(Y, iv(100000000000000000000, Y), L), L == [v(100000000000000000000), big].
:- findall(Y, iv(1.0, Y), L), L == [v(1.0)].
:- findall(K-Y, iv(K, Y), L), L = [1-x, A-v(B), 1-y, 2-z, 100000000000000000000-big, -3-n], A == B.
:- call_cleanup(iv(-3, n), Det = yes), Det == yes.
