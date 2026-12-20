% JIT: X = T with X a first occurrence is a renaming (2026-12-20): X names
% T, no variable is created, nothing is unified
jr_chain(A, F) :- A = B, B = C, C = D, D = E, E = F.
jr_term(A, X) :- X0 = f(A, Y), Y = g, X = X0.
jr_both(X) :- A = B, B = 1, X = A.
jr_ite(C, X) :- ( C == a -> Y = 1 ; Y = 2 ), X = Y.
jr_branch(C, X) :- ( C == a -> Z = Q, Q = 1, X = Z ; X = 0 ).
jr_dcg([]) --> [].
jr_dcg([X|Xs]) --> [X], jr_dcg(Xs).
jr_rev(L, R) :- jr_rev(L, [], R).
jr_rev([], A, R) :- R0 = A, R = R0.
jr_rev([X|Xs], A0, R) :- A1 = [X|A0], jr_rev(Xs, A1, R).
jr_steadfast(A, B) :- integer(A), !, B = A.
jr_steadfast(_, other).
jr_all :-
   jr_chain(1, X1), X1 == 1, \+ jr_chain(1, 2),
   jr_term(a, X2), X2 == f(a, g),
   jr_both(X3), X3 == 1,
   jr_ite(a, X4), X4 == 1, jr_ite(b, X5), X5 == 2,
   jr_branch(a, X6), X6 == 1, jr_branch(b, X7), X7 == 0,
   phrase(jr_dcg(L), [p,q,r]), L == [p,q,r],
   jr_rev([1,2,3], R), R == [3,2,1],
   \+ jr_steadfast(1, other), jr_steadfast(x, Y), Y == other.
:- jr_all.
:- jit_all, jr_all.
% first-argument indexing after clauses with a variable first argument
% (2026-12-20): (C1 ; C2 ; C3 ; switch(C4..C7)), the same answers
jx(X, R) :- X == a1, !, R = 1.
jx(X, R) :- X == a2, !, R = 2.
jx(X, R) :- X == a3, !, R = 3.
jx(foo(A), R) :- !, R = f(A).
jx(bar(B), R) :- !, R = b(B).
jx(baz(C), R) :- !, R = z(C).
jx(_, R) :- R = other.
jy(_, first).
jy(a, a).
jy(f(X), f(X)).
jy(_, last).
jx_all :-
   findall(X-R, (member(X, [a1,a2,a3,foo(1),bar(2),baz(3),qux,f(9)]), jx(X, R)), L),
   L == [a1-1,a2-2,a3-3,foo(1)-f(1),bar(2)-b(2),baz(3)-z(3),qux-other,f(9)-other],
   findall(R, jx(_, R), L2), L2 = [f(_)],
   findall(R, jy(a, R), L3), L3 == [first, a, last],
   findall(R, jy(f(1), R), L4), L4 == [first, f(1), last],
   findall(R, jy(b, R), L5), L5 == [first, last],
   findall(R, jy(_, R), L6), L6 = [first, a, f(_), last].
:- use_module(library(lists)).
:- jx_all.
:- jit_all, jx_all.
