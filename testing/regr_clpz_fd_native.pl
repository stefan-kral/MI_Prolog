% -*- prolog -*-
% clpz: put_terminating/4 native (library(xclpz) put_terminating_/5,
% 2026-12-16) and in Prolog (clpz:fd_native(_, false))
% give the same answers.

:- use_module(library(clpz)).
:- use_module(library(lists)).

rfn_queens(N, Qs) :- length(Qs, N), Qs ins 1..N, rfn_safe(Qs), labeling([ff], Qs).
rfn_safe([]).
rfn_safe([Q|Qs]) :- rfn_noatt(Q, Qs, 1), rfn_safe(Qs).
rfn_noatt(_, [], _).
rfn_noatt(Q, [Q1|Qs], D) :- Q #\= Q1, abs(Q - Q1) #\= D, D1 is D + 1, rfn_noatt(Q, Qs, D1).

rfn_puzzle([S,E,N,D] + [M,O,R,E] = [M,O,N,E,Y]) :-
    Vars = [S,E,N,D,M,O,R,Y], Vars ins 0..9, all_different(Vars),
    S*1000 + E*100 + N*10 + D + M*1000 + O*100 + R*10 + E #=
    M*10000 + O*1000 + N*100 + E*10 + Y, M #\= 0, S #\= 0, label(Vars).

rfn_inf(R) :- X #> 3, Y #= X + 2, Y #< 100, Z #= X*X, fd_dom(X, DX), fd_dom(Z, DZ), R = DX-DZ.

rfn_all(R) :-
    findall(Qs, rfn_queens(6, Qs), A),
    findall(P, (rfn_puzzle(P)), B),
    rfn_inf(C),
    findall(X-Y, (X in 1..5, Y in 1..5, X + Y #= 6, X #< Y, label([X,Y])), D),
    R = [A, B, C, D].

:- rfn_all(R1), clpz:fd_native(Old, false), rfn_all(R2), clpz:fd_native(_, Old),
   R1 == R2, R1 = [A|_], length(A, 4).

% arithmetic propagators native (neq_num_q_/4, pneq_/5, absdiff_neq_/6,
% xlyc_/6, spe_/7): same residual domains as in Prolog, also for
% infinite bounds (X #\= Y on two unconstrained variables failed once).
rfn_ar(G, Vs, R) :-
    (   call(G) -> maplist(fd_dom, Vs, R) ; R = fail ).
rfn_ar_cases([
    t((X #\= Y), [X,Y]),
    % x_leq_y_plus_c does not wake itself (natively, finite domains only:
    % without bounds the result depends on every run)
    t((X in 1..50, Y in 1..50, X #> Y, Y #> X), [X,Y]),
    t((X in 1..50, Y in 3..9 \/ 20..40, X #< Y, Y #=< X + 7), [X,Y]),
    t((X in inf..3, Y in inf..12, X #=< Y + (-4), Y #=< X + (-2)), [X,Y]),
    t((X in inf..3, Y in inf..12, (Y #< X) #<==> (X #> 3), X #=< Y + (-4), Y #=< X + (-2)), [X,Y]),
    t((A #= abs(X), X #\= A), [A,X]),
    t((X #\= A, A #>= 0), [X,A]),
    t((X #\= A, X in 0..3, A in 0..3), [X,A]),
    t((X #\= Y + 0), [X,Y]),
    t((X + Y #= 5, X #\= Y), [X,Y]),
    t((X in 0..9, Y in 0..9, abs(X-Y) #\= 3, X #= 4), [X,Y]),
    t((X in 0..20, Y in 3..8, X #=< Y + 2), [X,Y]),
    t((X #=< Y + 2, Y #< 5), [X,Y]),
    t((X in 0..9, Y in 0..9, Z in 0..9, 3*X + 2*Y - Z #= 11, X #>= 3), [X,Y,Z]),
    t((X in 0..9, Y in 0..9, 2*X + 4*Y #= 7), [X,Y])
]).
rfn_ar_all(Rs) :- rfn_ar_cases(Cs), findall(R, (member(t(G,Vs),Cs), rfn_ar(G,Vs,R)), Rs).
:- rfn_ar_all(R1), clpz:fd_native(Old, false), rfn_ar_all(R2), clpz:fd_native(_, Old),
   R1 == R2, R1 = [[_,_]|_].

% reified_eq_/8, pgeq_/5, pmax_/6 (2026-12-17): same residual domains as in
% Prolog (fd_native(_, false))
rfn_pr_cases([
    t((X in 0..9, Y in 0..9, B #<==> (X #= Y), X #> 3), [X,Y,B]),
    t((X in 0..3, Y in 5..9, B #<==> (X #= Y)), [X,Y,B]),
    t((X in 0..9, B #<==> (X #= 4), X #\= 4), [X,B]),
    t((X in 0..9, Y in 0..9, B #<==> (X #= Y), B #= 0, X #= 2), [X,Y,B]),
    t((X in 0..9, Y in 3..12, X #>= Y), [X,Y]),
    t((X in 0..9, X #>= 4), [X]),
    t((X in 0..9, Y in 9..20, X #>= Y), [X,Y]),
    t((X in 0..9, Y in 2..5, Z #= max(X,Y)), [X,Y,Z]),
    t((Y in 2..5, Z #= max(3,Y)), [Y,Z]),
    t((X in 0..9, Y in 2..5, Z #= max(X,Y), X #< 4), [X,Y,Z]),
    t((X in 0..9, Y in 10..15, Z #= max(X,Y)), [X,Y,Z])
]).
rfn_pr_all(Rs) :- rfn_pr_cases(Cs), findall(R, (member(t(G,Vs),Cs), rfn_ar(G,Vs,R)), Rs).
:- rfn_pr_all(R1), clpz:fd_native(Old, false), rfn_pr_all(R2), clpz:fd_native(_, Old),
   R1 == R2, R1 = [[_,_,_]|_].

% pplus_/6 (2026-12-22): Z = X + Y, same residual domains as in Prolog
rfn_pp_cases([
    t((X in 0..9, Y in 0..9, Z in 0..9, X + Y #= Z), [X,Y,Z]),
    t((X in 0..9, Y in 0..9, Z in 0..9, X + Y #= Z, Z #< 5, X #> 1), [X,Y,Z]),
    t((X in 0..9, Y in 0..9, Z in 0..9, X + Y #= Z, X #= 3), [X,Y,Z]),
    t((X in 0..9, Y in 0..9, Z in 0..9, X + Y #= Z, Y #= 4), [X,Y,Z]),
    t((X in 0..9, Y in 0..9, Z in 0..9, X + Y #= Z, Z #= 7), [X,Y,Z]),
    t((X in 0..9, Y in {1,3,5,7}, X + Y #= Z, Z #= 8), [X,Y,Z]),
    t((X in 0..20, Y in {2,4,10}, 3 + Y #= Z, X #= Z), [X,Y,Z]),
    t((X in 0..9, Y in 0..9, X + Y #= Z, Z in 20..30), [X,Y,Z]),
    t((X #> 3, Y in 0..5, X + Y #= Z), [X,Y,Z]),
    t((X #> 3, Y #< 5, X + Y #= Z, Z #= 10), [X,Y,Z]),
    t((X in 0..9, Y in 0..9, Z in 0..9, X + Y #= Z, X = Y), [X,Y,Z]),
    t((X in 0..9, Y in 0..9, Z in 0..9, X + Y #= Z, X = Z), [X,Y,Z]),
    t((X in -5..5, Y in -5..5, Z in -2..2, X + Y #= Z, X #> 3), [X,Y,Z])
]).
rfn_pp_all(Rs) :- rfn_pp_cases(Cs), findall(R, (member(t(G,Vs),Cs), rfn_ar(G,Vs,R)), Rs).
:- rfn_pp_all(R1), clpz:fd_native(Old, false), rfn_pp_all(R2), clpz:fd_native(_, Old),
   R1 == R2, R1 = [[_,_,_]|_].

% ptimes_/6 (2026-12-22): X * Y = Z, same residual domains as in Prolog
rfn_pt_cases([
    t((X in 0..9, Y in 0..9, Z in 0..20, X * Y #= Z), [X,Y,Z]),
    t((X in -5..5, Y in -5..5, Z in 3..7, X * Y #= Z), [X,Y,Z]),
    t((X in 1..9, Y in 2..9, X * Y #= Z), [X,Y,Z]),
    t((X #> 0, Y #> 0, X * Y #= Z, Z #< 30), [X,Y,Z]),
    t((X in 0..9, Y in 0..9, X * Y #= 12), [X,Y]),
    t((X in -9..9, Y in -9..9, X * Y #= -12), [X,Y]),
    t((X in -9..9, Y in -9..9, X * Y #= 0), [X,Y]),
    t((Y in 0..9, Z #= 3 * Y), [Y,Z]),
    t((Y in {1,4,7}, Z #= -3 * Y), [Y,Z]),
    t((Y in 0..9, Z in 0..13, 4 * Y #= Z), [Y,Z]),
    t((Y in -9..9, Z in {-8,-3,5,12}, Y * -4 #= Z), [Y,Z]),
    t((X #> 2, Y in -3..3, Z #= X*Y), [X,Y,Z]),
    t((X in inf..(-2), Y in inf..(-3), Z #= X*Y), [X,Y,Z]),
    t((X in 1..10, Y in 1..10, Z #= X*Y, Z in 50..60), [X,Y,Z]),
    t((X in -10..10, Y in -10..10, Z #= X*Y, Z in 50..60), [X,Y,Z]),
    t((X in 0..5, X * X #= Z), [X,Z]),
    t((X in 0..9, Y in 0..9, X * Y #= Y), [X,Y]),
    t((X in 2..3, Y in 2..3, Z #= X*Y, Z in 7..8), [X,Y,Z])
]).
rfn_pt_all(Rs) :- rfn_pt_cases(Cs), findall(R, (member(t(G,Vs),Cs), rfn_ar(G,Vs,R)), Rs).
:- rfn_pt_all(R1), clpz:fd_native(Old, false), rfn_pt_all(R2), clpz:fd_native(_, Old),
   R1 == R2, R1 = [[_,_,_]|_].

% pdiffnu_/6 (2026-12-22): all_different/1, a bound variable's value leaves
% the others' domains; same residual domains and solutions as in Prolog
rfn_ad_cases([
    t((Vs = [X,Y,Z], Vs ins 1..3, all_different(Vs), X = 2), [X,Y,Z]),
    t((Vs = [X,Y,Z], Vs ins 1..3, all_different(Vs), X = 2, Y = 1), [X,Y,Z]),
    t((Vs = [X,Y,Z], Vs ins 1..2, all_different(Vs)), [X,Y,Z]),
    t((Vs = [X,Y,Z], X in 1..5, Y in {2,4}, Z in 4..9, all_different(Vs), Y = 4), [X,Y,Z]),
    t((Vs = [X,Y,Z], Vs ins 0..9, all_different(Vs), Z = 5, X = Y), [X,Y,Z]),
    t((Vs = [X,Y,Z], all_different(Vs), Y = 3, X in 3..4), [X,Y,Z])
]).
rfn_ad_all(Rs) :-
    rfn_ad_cases(Cs), findall(R, (member(t(G,Vs),Cs), rfn_ar(G,Vs,R)), Rs0),
    findall(L, (length(L, 5), L ins 1..6, all_different(L), label(L)), Ls), length(Ls, N),
    Rs = [N|Rs0].
:- rfn_ad_all(R1), clpz:fd_native(Old, false), rfn_ad_all(R2), clpz:fd_native(_, Old),
   R1 == R2, R1 = [720|_].

% element/3 with N == V (2026-12-22): one domain gets both results; the
% Prolog version (fd_native off) put the two in turn and looped
rfn_el(Rs) :-
    findall(D, (element(X, [Y,-1,Y], X), fd_dom(X, D)), R1),
    findall(X-Y, (element(X, [Y,-1,Y,0], X), Y in -5..5, label([X,Y])), R2),
    findall(D, (Z in inf..0, element(X, [Y,-1,Y,0], X), #\ (Y #< Z - Y), fd_dom(X, D)), R3),
    Rs = [R1, R2, R3].
:- rfn_el(R1), clpz:fd_native(Old, false), rfn_el(R2), clpz:fd_native(_, Old),
   R1 == R2, R1 = [[1\/3], [1-1,3-3], [1\/3]].

% fd_get/3, fd_getD/2, fd_getXDom/2, fd_var/1 (native semidet built-ins,
% 2026-12-23): as fd_get_pl/3, fd_getD_pl/2, on variables with and without
% attributes, bound terms; the default state goes on backtracking
rfn_g_term(X) :- X in 1..5.
rfn_g_term(X) :- X in 1..5, X #\= 3, X #< _.
rfn_g_term(_).
rfn_g_term(X) :- freeze(X, true).
rfn_g_term(3).
rfn_g_term(f(_)).
rfn_g_term(a).
rfn_g(G, X, Vs, R) :- findall(X-Vs, G, L), rfn_g_canon(L, R).
rfn_g_canon(L, N-Ds) :- length(L, N), findall(D, member(_-[D|_], L), Ds).
:- \+ ( rfn_g_term(X),
        rfn_g(clpz:fd_get(X, D, P), X, [D,P], R1), rfn_g(clpz:fd_get_pl(X, E, Q), X, [E,Q], R2),
        R1 \== R2 ).
:- \+ ( rfn_g_term(X), clpz:fd_get(X, D, P), clpz:fd_get_pl(X, E, Q), D-P \== E-Q ).
:- \+ ( rfn_g_term(X), clpz:fd_get_pl(X, D, P), clpz:fd_get(X, E, Q), D-P \== E-Q ).
:- \+ ( rfn_g_term(X), clpz:fd_getD(X, M), \+ (clpz:fd_getD_pl(X, N), M == N) ).
:- \+ ( rfn_g_term(X), clpz:fd_getD_pl(X, M), \+ (clpz:fd_getD(X, N), M == N) ).
:- \+ fd_var(_), \+ fd_var(1), \+ clpz:fd_getXDom(_, _), \+ clpz:fd_getXDom(1, _).
:- freeze(X, true), \+ fd_var(X), clpz:fd_get(X, [inf-sup], fd_props([],[],[])), fd_var(X), frozen(X, G), G \== true.
:- X in 1..5, fd_var(X), clpz:fd_getXDom(X, D-_), D == [1-5], \+ clpz:fd_get(X, [1-4], _), clpz:fd_get(X, [1-5], _).
:- ( clpz:fd_get(X, _, _), fd_var(X), fail ; \+ fd_var(X) ).          % undone
:- ( clpz:fd_getD(X, _), X #> 3, fail ; \+ fd_var(X) ), X = a.

% init_propagator/2 native, init_propagator_pl/2 in Prolog (2026-12-24): a
% propagator goes into the same class of fd_props(Ground,Bounds,Others),
% for each one named by wake_constraint_*/1 and for some others; nothing
% happens to a bound variable.
rfn_constraint(C) :- clpz:wake_constraint_when_ground(C).
rfn_constraint(C) :- clpz:wake_constraint_on_bounds(C).
rfn_constraint(C) :-
    member(C, [pdistinct(_), pplus6(_,_,_), pneq(_), pgeq(_,_,_), ptimes(_,_,_),
               reified_and(_,_,_,_,_), oneground(_,_,_), pcumulative(_)]).
rfn_class(G, P, Ls) :-
    X in 0..9, X #\= 3, call(G, X, P), call(G, X, P), call(G, 5, P),
    clpz:fd_get(X, _, fd_props(As, Bs, Os)),
    findall(L, (member(Ps, [As,Bs,Os]), length(Ps, L)), Ls).
rfn_classes(Ds) :-
    findall(N-Ls, ( rfn_constraint(C), functor(C, N, _), member(M, [plain,mutable]),
                    (  M == plain -> P = propagatr(C, _) ; clpz:make_propagator(C, P) ),
                    rfn_class(clpz:init_propagator, P, Ls),
                    rfn_class(clpz:init_propagator_pl, P, Ls2),
                    Ls2 == Ls ), Ds).
:- findall(C, rfn_constraint(C), Cs), length(Cs, N), N2 is 2*N,
   rfn_classes(Ds), length(Ds, N2),
   memberchk(pneq-[G1,0,0], Ds), G1 >= 2, memberchk(pgeq-[_,2,0], Ds),
   memberchk(ptimes-[_,0,2], Ds).
