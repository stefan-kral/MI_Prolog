% -*- prolog -*-
% Conditions of interpreted clauses that call static predicates: those whose
% clauses are tests (pure built-ins, facts, cuts, ->, ;, \+) run without a
% choicepoint (static_test_run).  Same answers as when they are called via
% findall/3.  (Random programs: tools/oc_diff/ctl.sh FROM TO statics.)

:- use_module(library(lists)).
:- dynamic(ist_d/1).  :- dynamic(ist_n/1).
ist_d(1). ist_d(3). ist_d(f(_)).

ist_any(_).
ist_op(+). ist_op(-). ist_op(*). ist_op(mod).
ist_num(1). ist_num(2). ist_num(100000000000000000000). ist_num(1.5).
ist_range(X) :- X > 2, X < 10.
ist_cut(X) :- X < 3, !.
ist_cut(X) :- X mod 2 =:= 0, !, fail.
ist_cut(_).
ist_str(f(_,b)).
ist_str([X|_]) :- integer(X).
ist_str(g(X,Y)) :- X == Y.
ist_ite(X) :- ( X = f(Y), Y > 1 -> true ; X = g(_) -> fail ; atom(X) ).
ist_or(X) :- ( X == a ; X == b ), !.
ist_or(X) :- ist_d(X).
ist_out(X, small) :- X < 3, !.
ist_out(X, Y) :- X < 6, !, Y = mid.
ist_out(_, big).
ist_gen(X, Y) :- ist_d(X), Y is 1.
ist_gen(9, 2).
ist_eq(X, X).                                  % not a test: X twice
ist_rec([]).
ist_rec([X|Xs]) :- atom(X), ist_rec(Xs).       % not a test: recursive
ist_eff(X) :- X > 1, assertz(ist_n(X)).        % not a test: side effect
ist_zero.
ist_two(f(_)).
ist_two(2) :- ist_d(1).
ist_sw :- ist_d(3), \+ ist_d(4).
ist_many(1). ist_many(2). ist_many(3). ist_many(4). ist_many(5). ist_many(6).
ist_many(7). ist_many(8). ist_many(9). ist_many(X) :- X > 20. ist_many(a).

ist_val(X) :- member(X, [1,2,3,4,7,8,30,-1,a,b,+,mod,[],[1],[a],[a,b],f(1),f(2),f(a,b),f(b,a),g(1),g(x,x),g(x,y),"ab",
                         1.5,100000000000000000000,_]).
ist_1(ist_any).  ist_1(ist_op).  ist_1(ist_num). ist_1(ist_range). ist_1(ist_cut). ist_1(ist_str).
ist_1(ist_ite).  ist_1(ist_or).  ist_1(ist_rec). ist_1(ist_many).

ist_t(ist_any, X, R)   :- ( ist_any(X) -> R = y(X) ; R = n(X) ).
ist_t(ist_op, X, R)    :- ( ist_op(X) -> R = y(X) ; R = n(X) ).
ist_t(ist_num, X, R)   :- ( ist_num(X) -> R = y(X) ; R = n(X) ).
ist_t(ist_range, X, R) :- ( ist_range(X) -> R = y(X) ; R = n(X) ).
ist_t(ist_cut, X, R)   :- ( ist_cut(X) -> R = y(X) ; R = n(X) ).
ist_t(ist_str, X, R)   :- ( ist_str(X) -> R = y(X) ; R = n(X) ).
ist_t(ist_ite, X, R)   :- ( ist_ite(X) -> R = y(X) ; R = n(X) ).
ist_t(ist_or, X, R)    :- ( ist_or(X) -> R = y(X) ; R = n(X) ).
ist_t(ist_rec, X, R)   :- ( ist_rec(X) -> R = y(X) ; R = n(X) ).
ist_t(ist_many, X, R)  :- ( ist_many(X) -> R = y(X) ; R = n(X) ).
ist_u(ist_any, X, R)   :- \+ ist_any(X), R = n(X).
ist_u(ist_op, X, R)    :- \+ ist_op(X), R = n(X).
ist_u(ist_num, X, R)   :- \+ ist_num(X), R = n(X).
ist_u(ist_range, X, R) :- \+ ist_range(X), R = n(X).
ist_u(ist_cut, X, R)   :- \+ ist_cut(X), R = n(X).
ist_u(ist_str, X, R)   :- \+ ist_str(X), R = n(X).
ist_u(ist_ite, X, R)   :- \+ ist_ite(X), R = n(X).
ist_u(ist_or, X, R)    :- \+ ist_or(X), R = n(X).
ist_u(ist_rec, X, R)   :- \+ ist_rec(X), R = n(X).
ist_u(ist_many, X, R)  :- \+ ist_many(X), R = n(X).
% the reference
ist_rt(P, X, R) :- G =.. [P,X], findall(X, call((G, !)), L), ( L = [X1|_] -> X = X1, R = y(X) ; R = n(X) ).
ist_ru(P, X, R) :- G =.. [P,X], findall(X, call((G, !)), L), L == [], R = n(X).

ist_res(G, R, S) :- catch(findall(R, G, S0), error(E,_), ( functor(E, F, _), S0 = F )), copy_term(S0, S).
ist_same(A, B) :- \+ \+ ( numv(A), numv(B), A == B ).
numv(T) :- term_variables(T, Vs), numvs(Vs, 0).
numvs([], _).
numvs([v(N)|Vs], N) :- N1 is N+1, numvs(Vs, N1).
ist_ok :- \+ ( ist_1(P), ist_val(X),
               ( G = ist_t(P,X,R), H = ist_rt(P,X,R) ; G = ist_u(P,X,R), H = ist_ru(P,X,R) ),
               ist_res(G, R, S1), ist_res(H, R, S2), \+ ist_same(S1, S2), write(G-S1-S2), nl ).

% output arguments, the next solution, woken goals, effects once
ist_c(1, L)  :- findall(X-Y, ( member(X, [1,4,8]), ( ist_out(X, Y) -> true ; Y = none ) ), L).
ist_c(2, L)  :- findall(X, ( ist_gen(X, Y), Y > 1 -> true ; X = none ), L).
ist_c(3, L)  :- findall(X, ( ist_num(X), X > 1 -> true ; X = none ), L).
ist_c(4, L)  :- findall(X-Y, ( freeze(X, member(Y, [1,2,3])), ( ist_num(X), Y > 1 -> true ; Y = none ) ), L).
ist_c(5, L)  :- findall(X, ( freeze(X, X > 1), ( ist_num(X) -> true ; X = none ) ), L).
ist_c(6, L)  :- retractall(ist_n(_)), ( ist_eff(5), fail -> true ; true ), ( ist_eff(6) -> true ; true ), findall(X, ist_n(X), L).
ist_c(7, L)  :- findall(X, ( ist_zero, ist_sw, ist_eq(X, 5) -> true ; X = none ), L).
ist_c(8, L)  :- findall(X, ( member(X, [a,b,1]), \+ ( ist_or(X), \+ ist_op(X) ) ), L).
ist_c(9, L)  :- findall(e, ( \+ ( ist_two(X), freeze(X, X == 2) ) ), L).
ist_e(9, []).
ist_e(1, [1-small,4-mid,8-big]).  ist_e(2, [9]).  ist_e(3, [2]).  ist_e(4, [1-2]).  ist_e(5, [2]).
ist_e(6, [5,6]).  ist_e(7, [5]).  ist_e(8, []).
ist_cs :- \+ ( ist_e(N, L), \+ ( ist_c(N, L1), L1 == L ), write(ist_c(N)), nl ).

% limits see the goals of the predicate
ist_lim :- call_with_depth_limit(( ist_range(5) -> true ; true ), 100, D), D >= 1,
           call_with_inference_limit(( ist_range(5) -> true ; true ), 1000, R), nonvar(R).

:- ist_ok.
:- ist_cs.
:- ist_lim.
:- mi_jit:compile_all.
:- ist_ok.
:- ist_cs.
