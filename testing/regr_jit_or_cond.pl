% JIT: a condition that ends in a disjunction of semidet goals needs no
% choicepoint (2026-12-23): a || b, a's bindings undone before b; the first
% solution only, the variables of a disjunct created there
:- use_module(library(lists)).
oc_1(X, R) :- ( ( X = a ; X = b ; X = f(_) ) -> R = ja(X) ; R = nein ).
oc_2(X, R) :- ( nonvar(X), ( X = p(C) ; X = q(C) ) -> R = C ; R = nein(X) ).
oc_3(X, Y, R) :- ( ( X = 1, Y = 2 ; X = 1, Y = 3 ; Y = 4 ) -> R = X-Y ; R = nein(X,Y) ).
oc_4(X, R) :- ( ( X = g(A,A) ; X = g(A,_), A == z ; X = h(B), integer(B), B > 1 ) -> R = ja ; R = nein ).
oc_5(X, R) :- ( \+ ( X = 1 ; X = 2 ) -> R = X ; R = eins_zwei(X) ).
oc_6(X, R) :- ( ( X > 1 ; X < -1 ) -> R = gross ; R = klein ).
oc_7(X, R) :- ( ( X = 1 ; X = 2 ), X > 1 -> R = X ; R = nein(X) ).      % not at the end: a choicepoint
oc_8(X, R) :- \+ ( X = f(Y), ( Y = 1 ; Y = 2 ) ), R = X.
oc_8(_, zweite).
oc_9(X, R) :- ( ( X = 1 ; atom_length(X, L), L > 2 ) -> R = ja(X) ; R = nein ).
oc_10(X, Y, R) :- ( ( freeze(Z, Z > 5), Z = X ; Y = 7 ) -> R = Z-Y ; R = nein ).
oc_11(X, R) :- ( ( X = 1 ; true ) -> R = X ; R = nein ).
oc_12(X, R) :- ( ( fail ; X = 1 ; false ) -> R = X ; R = nein ).
oc_13(X, Y, R) :- ( X = 1, ( Y = 2 ; Y = 3 ) -> R = X-Y ; X = Y -> R = gleich(X) ; R = nein ).
oc_14(X) :- ( ( X = 1 ; X = 2 ) -> true ; true ), !.

oc_g(oc_1(a,R),R). oc_g(oc_1(b,R),R). oc_g(oc_1(f(1),R),R). oc_g(oc_1(c,R),R). oc_g(oc_1(X,R),X-R).
oc_g(oc_2(p(1),R),R). oc_g(oc_2(q(2),R),R). oc_g(oc_2(r(2),R),R). oc_g(oc_2(X,R),X-R).
oc_g(oc_3(X,Y,R),R-X-Y). oc_g(oc_3(X,3,R),R-X). oc_g(oc_3(X,4,R),R-X). oc_g(oc_3(1,Y,R),R-Y).
oc_g(oc_3(X,9,R),R-X). oc_g(oc_3(X,X,R),R-X).
oc_g(oc_4(g(1,1),R),R). oc_g(oc_4(g(z,1),R),R). oc_g(oc_4(g(1,2),R),R). oc_g(oc_4(h(1),R),R). oc_g(oc_4(h(2),R),R).
oc_g(oc_4(g(X,Y),R),R-X-Y).
oc_g(oc_5(1,R),R). oc_g(oc_5(2,R),R). oc_g(oc_5(3,R),R). oc_g(oc_5(X,R),R-X).
oc_g(oc_6(0,R),R). oc_g(oc_6(5,R),R). oc_g(oc_6(-5,R),R). oc_g(oc_6(a,R),R).
oc_g(oc_7(X,R),R-X). oc_g(oc_7(1,R),R).
oc_g(oc_8(f(1),R),R). oc_g(oc_8(f(3),R),R). oc_g(oc_8(f(X),R),R-X).
oc_g(oc_9(1,R),R). oc_g(oc_9(abc,R),R). oc_g(oc_9(ab,R),R). oc_g(oc_9(2.5,R),R).
oc_g(oc_10(6,Y,R),R-Y). oc_g(oc_10(5,Y,_),Y). oc_g(oc_10(5,8,R),R).
oc_g(oc_11(X,R),R-X). oc_g(oc_11(3,R),R). oc_g(oc_12(X,R),R-X). oc_g(oc_12(2,R),R).
oc_g(oc_13(X,Y,R),R-X-Y). oc_g(oc_13(2,2,R),R). oc_g(oc_13(1,1,R),R). oc_g(oc_13(1,3,R),R). oc_g(oc_13(2,Y,R),R-Y).
% attributed variables: a binding in the first disjunct is undone, its goal run
oc_g((freeze(X, X > 1), oc_1(X,R)), R).
oc_g((freeze(X, X > 1), oc_7(X,R)), R-X).
oc_g((freeze(X, X > 1), oc_5(X,R), R = eins_zwei(_)), x).
oc_g((freeze(X, X \== 1), oc_12(X,_)), nein).
oc_all(Rs) :- findall(G-L, ( oc_g(G,T), catch(findall(T, G, L0), error(E,_), L0 = E), oc_names(L0, L) ), Rs).
oc_names(L0, L) :- copy_term(L0, L), term_variables(L, Vs), oc_num(Vs, 0).    % comparable by ==
oc_num([], _).
oc_num([V|Vs], N) :- N1 is N + 1, catch(V = v(N), _, true), oc_num(Vs, N1).
oc_diff([], [], _).
oc_diff([_-A|As], [_-B|Bs], I) :- ( A == B -> true ; write(I-A-B), nl, fail ), I1 is I + 1, oc_diff(As, Bs, I1).

:- dynamic(oc_int/1).
:- oc_all(R1), assertz(oc_int(R1)).
:- mi_jit:compile_all, oc_all(R2), oc_int(R1), length(R1, 54), oc_diff(R1, R2, 1).
:- call_cleanup(oc_14(_), D = det), D == det.
