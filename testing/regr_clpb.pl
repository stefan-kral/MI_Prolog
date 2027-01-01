% (2026-12-31) library(clpb), from Scryer Prolog: the documented examples,
% random constraints against the truth table, and what is different from the
% original (X^F, variables of taut/2, weighted_maximum/3); bb_b_put/2; put_assoc/4 is linear.
:- use_module(library(clpb)).
:- use_module(library(clpz)).                    % both at once: operators, hooks
:- use_module(library(lists)).
:- use_module(library(between)).
:- use_module(library(random)).
:- use_module(library(assoc)).
:- use_module(library(blackboard)).

res(Vs, G, Gs) :- call(G), copy_term(Vs, Vs1, Gs0), Vs = Vs1, Gs = Gs0.
err(G, F) :- catch((G, fail), error(E, _), true), E = F.

% ---- the documentation ----
:- sat(X*Y), X-Y == 1-1.
:- \+ sat(X * ~X).
:- taut(X * ~X, T), T == 0.
:- taut(X + ~X, T), T == 1.
:- \+ taut(_*_, _).
:- findall([X,Y,Z], (sat(X*Y + X*Z), labeling([X,Y,Z])), L), L == [[1,0,1],[1,1,0],[1,1,1]].
:- sat(X =< Y), sat(Y =< Z), taut(X =< Z, T), T == 1, res(X-Y-Z, true, Gs),
   Gs = (clpb:sat(X1=:=X2*Y1), clpb:sat(Y2=:=Y3*Z1)), [X1,X2,Y1,Y2,Y3,Z1] == [X,X,Y,Y,Y,Z].
:- res(X, sat(1#X#a#b), clpb:sat(X1=:=a#b)), X1 == X.
:- res(X-Y, sat(X#Y), clpb:sat(X1=\=Y1)), X1-Y1 == X-Y.
:- findall(X-Y-Z-M, (sat(X#Y), weighted_maximum([1,2,1], [X,Y,Z], M)), L), L == [0-1-1-3].
:- length(Vs, 120), sat_count(+Vs, A), sat_count(*(Vs), B),
   A == 1329227995784915872903807060280344575, B == 1.
:- X = 1+0, sat(X =:= 1), X = 1+0.
:- \+ ( sat(X =:= 1), X = 1+0 ).
nand_gate(X, Y, Z) :- sat(Z =:= ~(X*Y)).
xor_(X, Y, Z) :- nand_gate(X, Y, T1), nand_gate(X, T1, T2), nand_gate(Y, T1, T3), nand_gate(T2, T3, Z).
:- xor_(x, y, Z), taut(Z =:= x#y, T), T == 1.
:- findall(X-Y-Z, (xor_(X, Y, Z), labeling([X,Y,Z])), L), msort(L, M), M == [0-0-0,0-1-1,1-0-1,1-1-0].
all_cards([], _, []).
all_cards([Ls|Lss], Cs, [card(Cs,Ls)|R]) :- all_cards(Lss, Cs, R).
pigeon(I, J, Rows, Cs) :-
    length(Rows, I), length(Row, J), maplist(same_length(Row), Rows), transpose(Rows, TRows),
    all_cards(Rows, [1], C1), all_cards(TRows, [0,1], C2), append(C1, C2, Cs).
:- pigeon(7, 6, _, Cs), \+ sat(*(Cs)).
:- findall(Rows, (pigeon(2, 3, Rows, Cs), sat(*(Cs)), append(Rows, Vs), labeling(Vs)), L), length(L, 6).

% ---- modes ----
:- asserta(clpb:monotonic), sat(v(X) =:= 1#1), X == 0.
:- err(sat(_ =:= 1), instantiation_error).
:- retract(clpb:monotonic).
:- asserta(clpb:clpb_residuals(bdd)), res(X-Y, sat(X#Y), Gs), Gs = clpb:'$clpb_bdd'([_-(v(X1,_)->_;_),_,_]), X1 == X.
:- retract(clpb:clpb_residuals(bdd)).
:- length(Vs, 12), sat(card([4], Vs)), random_labeling(7, Vs), sumlist(Vs, 4).
% each solution as likely
:- numlist(1, 300, Is),
   findall(X-Y, (member(I, Is), sat(X+Y), random_labeling(I, [X,Y])), L), msort(L, M), clumped(M, C),
   C = [(0-1)-A, (1-0)-B, (1-1)-D], A > 60, B > 60, D > 60.

% ---- errors ----
:- err(sat(f(x)), domain_error(clpb_expr,f(x))).
:- err(sat(_+2), domain_error(clpb_expr,_+2)).
:- err(labeling([a]), domain_error(clpb_variable,a)).
:- err(labeling(x), type_error(list,x)).
:- err(labeling([_|_]), instantiation_error).
:- err((sat(X+_), X = 2), domain_error(clpb_expr,2)).
:- err((sat(X+_), X = f(a)), domain_error(clpb_expr,f(a))).

% ---- corrections of the original ----
:- sat(X^(X#Y)), X = Y.
:- sat(X^(X#Y)), sat(X =:= Y).
:- sat(X^(X*Y#Z)), X = 0, copy_term(Y-Z, _, G), G = clpb:sat(_), sat(Y =:= 0), Z == 1.
:- sat(X^(X*Y)), Y == 1, var(X), sat(~X), X == 0.
:- sat(X * X^(~X)), X == 1.                      % free and bound
:- err((sat(X^Y), X = 2), domain_error(clpb_expr,2)).
:- taut(X + ~X, 1), X = 1.
:- taut(X + ~X, 1), X = Y, sat(~Y), X == 0.
:- taut(X + ~X, 1), X = a.
:- err((taut(X + ~X, 1), X = 2), domain_error(clpb_expr,2)).

:- findall(X-Y-Z-M, (sat((X + ~X)*(Y=<Z)), weighted_maximum([3,1,1], [X,Y,Z], M)), L), L == [1-1-1-5].

% ---- against the truth table ----
bool(0). bool(1).
% F over Vs (integers or variables), a and b: ev(F, A-B, Value)
ev(X, _, X) :- integer(X), !.
ev(a, A-_, A) :- !.
ev(b, _-B, B) :- !.
ev(~P, E, R) :- !, ev(P, E, A), R is 1-A.
ev(P*Q, E, R) :- !, ev(P, E, A), ev(Q, E, B), R is A*B.
ev(P+Q, E, R) :- !, ev(P, E, A), ev(Q, E, B), R is max(A,B).
ev(P#Q, E, R) :- !, ev(P, E, A), ev(Q, E, B), R is xor(A,B).
ev(P=:=Q, E, R) :- !, ev(P, E, A), ev(Q, E, B), ( A =:= B -> R = 1 ; R = 0 ).
ev(P=\=Q, E, R) :- !, ev(P, E, A), ev(Q, E, B), ( A =\= B -> R = 1 ; R = 0 ).
ev(P=<Q, E, R) :- !, ev(P, E, A), ev(Q, E, B), ( A =< B -> R = 1 ; R = 0 ).
ev(P>=Q, E, R) :- !, ev(Q=<P, E, R).
ev(P<Q, E, R) :- !, ev(P, E, A), ev(Q, E, B), ( A < B -> R = 1 ; R = 0 ).
ev(P>Q, E, R) :- !, ev(Q<P, E, R).
ev(ex(V,F), E, R) :- !, ( bool(V), ev(F, E, 1) -> R = 1 ; R = 0 ).
ev(+(L), E, R) :- !, evs(L, E, Vs), ( memberchk(1, Vs) -> R = 1 ; R = 0 ).
ev(*(L), E, R) :- !, evs(L, E, Vs), ( memberchk(0, Vs) -> R = 0 ; R = 1 ).
ev(card(Is,L), E, R) :- evs(L, E, Vs), sumlist(Vs, S),
    ( ( member(S, Is) ; member(A-B, Is), S >= A, S =< B ) -> R = 1 ; R = 0 ).
evs([], _, []).
evs([F|Fs], E, [V|Vs]) :- ev(F, E, V), evs(Fs, E, Vs).

% a random formula, for clpb and for ev/3 (there X^F with a variable of its own)
rf(D, Vs, As, F, G) :- random(0, 14, K), ( D =:= 0 -> leaf(Vs, As, F), G = F ; D1 is D-1, rf(K, D1, Vs, As, F, G) ).
leaf(Vs, As, F) :- random(0, 10, K), ( K < 8 -> random_member(F, Vs) ; random_member(F, As) ).
rf(0, D, Vs, As, ~F, ~G) :- !, rf(D, Vs, As, F, G).
rf(K, D, Vs, As, F, G) :- K < 10, !, nth1(K, [*,+,#,=:=,=\=,=<,>=,<,>], Op),
    rf(D, Vs, As, P, P1), rf(D, Vs, As, Q, Q1), F =.. [Op,P,Q], G =.. [Op,P1,Q1].
rf(10, D, Vs, As, X^F, ex(Y,H)) :- !, random_member(X, Vs), rf(D, Vs, As, F, G), subst(G, X, Y, H).
rf(11, _, Vs, _, card(Is,L), card(Is,L)) :- !, random_member(Is, [[0],[1],[2],[0,2],[1-2]]), random_permutation(Vs, L).
rf(12, _, Vs, _, +L, +L) :- !, random_subseq_(Vs, L).
rf(_, _, Vs, _, *(L), *(L)) :- random_subseq_(Vs, L).
random_subseq_([], []).
random_subseq_([X|Xs], L) :- random_subseq_(Xs, L0), ( maybe -> L = [X|L0] ; L = L0 ).
subst(F, X, Y, G) :- ( var(F) -> ( F == X -> G = Y ; G = F ) ; atomic(F) -> G = F
                     ; F =.. [Op|As], maplist(subst_(X, Y), As, Bs), G =.. [Op|Bs] ).
subst_(X, Y, F, G) :- subst(F, X, Y, G).

forms(0, _, _, [], []) :- !.
forms(N, Vs, As, [F|Fs], [G|Gs]) :- rf(3, Vs, As, F, G), N1 is N-1, forms_(N1, Vs, As, Fs, Gs).
% X^F in the first one only: 0^F, X bound by then, is no formula
forms_(0, _, _, [], []) :- !.
forms_(N, Vs, As, Fs, Gs) :- rf(3, Vs, As, F, G),
    ( clpb:quantifies(F) -> forms_(N, Vs, As, Fs, Gs)
    ; Fs = [F|Fs1], Gs = [G|Gs1], N1 is N-1, forms_(N1, Vs, As, Fs1, Gs1) ).
all_true(Gs, E) :- \+ ( member(G, Gs), \+ ev(G, E, 1) ).
bools([]). bools([V|Vs]) :- bool(V), bools(Vs).

% without atoms: solutions, count, taut, aliasing, residual goals, optimum
case(I) :-
    S is I*7919+1, setrand(S), length(Vs, 4), random(1, 4, N), forms(N, Vs, [0,1], Fs, Gs),
    findall(Vs, (bools(Vs), all_true(Gs, 0-0)), T),
    ( findall(Vs, (maplist(sat, Fs), labeling(Vs)), L0), msort(L0, L), L == T -> true ; bad(labeling, Fs) ),
    ( T == [] -> true
    ; length(T, C), ( \+ \+ ( maplist(sat, Fs), sat_count(+[1|Vs], C1), C1 =:= C ) -> true ; bad(count, Fs) ),
      ( \+ \+ ( maplist(sat, Fs), \+ ( nth0(J, Vs, V), integer(V), member(R, T), nth0(J, R, W), W =\= V ) ) -> true ; bad(fixed, Fs) ),
      % what has the same value in all solutions is bound, or aliased
      ( \+ \+ ( maplist(sat, Fs), \+ ( nth0(J, Vs, V), \+ integer(V), column(J, T, [W]), integer(W) ) ) -> true ; bad(not_fixed, Fs) ),
      ( \+ \+ ( maplist(sat, Fs), \+ ( nth0(J, Vs, V), nth0(K, Vs, W), J < K, V \== W, var(V), var(W),
                                      \+ ( member(R, T), nth0(J, R, X), nth0(K, R, Y), X =\= Y ) ) ) -> true ; bad(alias, Fs) ),
      % the residual goals say the same
      ( findall(Ws, (maplist(sat, Fs), copy_term(Vs, Ws, H), call(H), labeling(Ws)), L2), msort(L2, L3), L3 == T -> true ; bad(residual, Fs) ),
      findall(M, (member(R, T), weight([3,-1,2,-2], R, 0, M)), Ms), max_member(Max, Ms),
      findall(R, (member(R, T), weight([3,-1,2,-2], R, 0, Max)), Best),
      ( findall(Vs-M, (maplist(sat, Fs), wmax([3,-1,2,-2], Vs, M), labeling(Vs)), B0), msort(B0, B1),
        findall(R-Max, member(R, Best), B1) -> true ; bad(maximum, Fs) )
    ),
    Vs = [P,Q|_],
    ( findall(Vs, (maplist(sat, Fs), P = Q, labeling(Vs)), L4), msort(L4, L5), findall(R, (R = [Z,Z|_], member(R, T)), L6), msort(L6, L5) -> true ; bad(unify, Fs) ).
% weighted_maximum/3 is for unbound variables, all different
wmax(Ws, Vs, M) :- ( unbound(Vs), term_variables(Vs, Us), same_length(Us, Vs) -> weighted_maximum(Ws, Vs, M)
                   ; findall(M0, (labeling(Vs), weight(Ws, Vs, 0, M0)), Ms), max_member(M, Ms), labeling(Vs), weight(Ws, Vs, 0, M) ).
unbound([]).
unbound([V|Vs]) :- var(V), unbound(Vs).
column(J, T, Ws) :- findall(W, (member(R, T), nth0(J, R, W)), Ws0), sort(Ws0, Ws).
weight([], [], M, M).
weight([W|Ws], [V|Vs], M0, M) :- M1 is M0+W*V, weight(Ws, Vs, M1, M).

% with atoms: for all a, b there must be values of the variables
case_atoms(I) :-
    S is I*104729+1, setrand(S), length(Vs, 3), random(1, 3, N), forms(N, Vs, [a,b], Fs, Gs),
    ( bool(A), bool(B), \+ ( bools(Vs), all_true(Gs, A-B) ) -> Ok = no ; Ok = yes ),
    % sat/1 one after the other may fail only if the conjunction does
    ( \+ maplist(sat, Fs) -> Ok2 = no ; Ok2 = yes ),
    ( Ok == Ok2 -> true ; bad(atoms(Ok,Ok2), Fs) ).
bad(What, Fs) :- write(bad(What)), write(' '), print(Fs), nl, fail.

cases(N) :- \+ ( between(1, N, I), \+ case(I) ), \+ ( between(1, N, I), \+ case_atoms(I) ).
:- cases(150).
:- mi_jit:compile_all(clpb), mi_jit:compile_all, cases(150).

% ---- with clpz ----
:- X in 0..1, X #= Y*Y, sat(A+B), A #= 0, B == 1, Y #\= 0, X == 1.

% ---- bb_b_put/2, bb_b_get/2 ----
:- \+ bb_b_get(nokey, _).
:- bb_b_put(k, f(X)), bb_b_get(k, f(Y)), X == Y.
:- \+ bb_b_get(k, _).                             % the directive before is over
:- bb_b_put(k, 1), ( bb_b_put(k, 2), bb_b_put(k, 3), fail ; bb_b_get(k, V) ), V == 1.
:- bb_b_put(k, 1), \+ \+ bb_b_put(k, 2), bb_b_get(k, V), V == 1.
:- bb_b_put(k, 1), catch((bb_b_put(k, 2), throw(x)), x, true), bb_b_get(k, V), V == 1.
:- bb_b_put(k, 1), ( bb_b_put(k, 2) -> true ), bb_b_get(k, V), V == 2, bb_put(k, 9), bb_b_get(k, 2), bb_get(k, 9).
:- bb_b_put(k, 1), clpb:bb_b_put(k, 2), bb_b_get(k, 1), clpb:bb_b_get(k, 2).

% ---- a loop of put_assoc/4 (24 s for 20000 keys) ----
fill(N, N, A, A) :- !.
fill(I, N, A0, A) :- K is (I*7919) mod 1000003, put_assoc(K, A0, I, A1), I1 is I+1, fill(I1, N, A1, A).
:- empty_assoc(E), statistics(runtime, [T0|_]), fill(0, 20000, E, A), statistics(runtime, [T1|_]),
   T1-T0 < 5000, assoc_size(A, 20000), get_assoc(7919, A, 1).
% the occurs check where it matters
:- empty_assoc(E), err(put_assoc(k, E, f(A), A), occurs_check(_,_)).
