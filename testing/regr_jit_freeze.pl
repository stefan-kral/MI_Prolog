% JIT: freeze(X,G) with G written out compiles G (2026-12-23), instead of
% converting the term on every call.  Interpreted and jitted: the same
% answers, residual goals, wakeup order, errors.
:- use_module(library(lists)).
:- use_module(library(clpz)).
:- dynamic(fz_log/1).
:- dynamic(fz_dyn/1).
w(T) :- assertz(fz_log(T)).
fz_dyn(1). fz_dyn(3).
fz_p(1, a). fz_p(1, b). fz_p(2, c).

fz_1(X, Y) :- freeze(X, freeze(Y, X =< Y)).
fz_2(X, Y) :- freeze(X, fz_p(X, Y)).
fz_3(X, Y) :- freeze(X, ( X > 0 -> Y = pos ; X < 0 -> Y = neg ; Y = null )).
fz_4(X, Y) :- freeze(X, ( Y = X ; Y = f(X) ; fz_p(X, Y) )).
fz_5(X, Y) :- freeze(X, ( w(a(X)), w(b), \+ X = 3, once(fz_p(X, Y)), w(c(Y)) )).
fz_6(X, Y) :- freeze(X, ( Z is X + 1, w(Z), Y = Z )).            % Z only in the goal
fz_7(X, G) :- freeze(X, G).                                      % a variable goal
fz_8(X, Y) :- freeze(X, ( fz_p(X, Y), ! )).                      % a cut: local
fz_9(X, Y) :- freeze(X, lists:member(Y, [X,z])).
fz_10(X) :- freeze(X, fz_dyn(X)).
fz_11(X) :- freeze(X, w(1)), freeze(X, w(2)), freeze(X, w(3)).
fz_12(X, Y) :- freeze(X, Y = 1), freeze(X, w(second)), freeze(Y, w(first)).   % Y's goal before the second
fz_13(X) :- freeze(X, ( X = f(A), freeze(A, w(A)), A = 7, w(end) )).
fz_14(X, Y) :- freeze(X, true), freeze(Y, fail), w(both).
fz_15(X, Y) :- ( freeze(X, X > 1), X = Y -> true ; Y = else ).
fz_16(X, L) :- freeze(X, call(append(L, [X], [1,2]))).
fz_17(X, Y) :- freeze(f(X), Y = 1), freeze(a, w(now)).
fz_18(X, Y) :- freeze(X, fz_undefined(X, Y)).
fz_19(X) :- freeze(X, ( X = 1 *-> w(eins) ; w(sonst) )).
fz_20(X, Y) :- freeze(X, ( var(Y) -> freeze(Y, w(Y-X)) ; w(X-Y) )).
fz_21(X) :- freeze(X, fz_21r(X)).                                % recursion through freeze
fz_21r([]) :- w(nil).
fz_21r([H|T]) :- w(H), fz_21(T).
fz_22(X) :- freeze(X, ( X, w(ja) )).                             % a variable in the goal
fz_23(X) :- freeze(X, 1).
fz_24(X, Y) :- freeze(X, ( fail ; Y = 2 )).
fz_25(X, Y) :- freeze(X, X \== Y).

fg((fz_1(X,Y), member(X-Y,[1-2,2-1,2-2,a-1])), X-Y).
fg((fz_1(X,Y), Y=3, X=2), X-Y). fg((fz_1(X,Y), Y=3, X=4), X-Y). fg(fz_1(1,2), ja). fg(fz_1(2,1), ja).
fg((fz_1(X,Y), copy_term(X-Y,C,Gs)), C-Gs). fg((fz_1(X,Y), X=1, frozen(Y,G)), Y-G).
fg((fz_1(X,Y), X=Y, frozen(X,G)), X-Y-G). fg((fz_1(X,Y), X=Y, X=1), X-Y).
fg((fz_2(X,Y), member(X,[1,2,3])), X-Y). fg((fz_2(X,Y), frozen(X,G)), X-Y-G). fg(fz_2(1,Y), Y).
fg((fz_2(X,_), Y in 0..3, X=Y, Y=1), Y). fg((fz_2(X,b), X=Z, Z=1), X).
fg((fz_3(X,Y), member(X,[1,-1,0])), X-Y). fg((fz_3(X,_), X=a), X). fg((fz_3(X,_), X=Z, copy_term(Z,C,Gs)), C-Gs).
fg((fz_4(X,Y), member(X,[1,2])), X-Y). fg(fz_4(2,Y), Y).
fg((fz_5(X,Y), member(X,[1,3,2])), X-Y). fg(fz_5(4,Y), Y).
fg((fz_6(X,Y), X=1), Y). fg((fz_6(X,Y), copy_term(X-Y,C,Gs)), C-Gs). fg((fz_6(X,_), X=a), X).
fg((fz_6(X,Y), findall(Y, member(X,[1,2]), L)), L-Y).
fg((fz_7(X, w(X)), X=1), X). fg((fz_7(X, fz_p(X,Y)), X=1), Y). fg(fz_7(_, _), x). fg(fz_7(1, _), x). fg(fz_7(1, 2), x).
fg((fz_8(X,Y), X=1), Y). fg((fz_8(X,Y), member(X,[2,1])), Y). fg((fz_8(X,_), frozen(X,G)), G).
fg((fz_9(X,Y), X=1), Y). fg((fz_9(X,_), frozen(X,G)), G).
fg((fz_10(X), member(X,[1,2,3])), X). fg((fz_10(X), assertz(fz_dyn(2)), X=2, retract(fz_dyn(2))), X).
fg((fz_11(X), X=1), X). fg((fz_11(X), X=Y, freeze(Y,w(4)), Y=1), X). fg((fz_11(X), frozen(X,G)), G).
fg((fz_12(X,Y), X=1), Y). fg((fz_12(X,_), f(X)=f(1)), X).
fg((fz_13(X), X=f(_)), X). fg((fz_13(X), X=g(_)), X). fg(fz_13(f(7)), ja). fg(fz_13(f(8)), ja).
fg((fz_14(X,Y), f(X,Y)=f(1,_)), X). fg((fz_14(X,Y), f(X,Y)=f(1,2)), X).
fg(fz_15(X,1), X). fg(fz_15(X,2), X). fg(fz_15(_,Y), Y). fg(fz_15(0,Y), Y).
fg((fz_16(X,L), X=2), L). fg((fz_16(X,L), X=3), L).
fg(fz_17(X,Y), X-Y). fg((fz_18(X,_), X=1), x). fg(fz_18(1,_), x). fg((fz_18(X,Y), frozen(X,G)), Y-G).
fg((fz_19(X), member(X,[1,2])), X).
fg((fz_20(X,Y), X=1, Y=2), ja). fg((fz_20(X,Y), Y=2, X=1), ja). fg((fz_20(X,Y), f(X,Y)=f(1,2)), ja). fg((fz_20(X,X), X=2), ja).
fg((fz_21(L), length(L,3)), L). fg((fz_21(L), L=[a|T], T=[b]), L). fg((fz_21(L), L=[a|T], frozen(T,G)), G).
fg((fz_22(X), X=true), X). fg((fz_22(X), X=fail), X). fg((fz_22(X), X=1), X). fg(fz_23(_), x). fg(fz_23(1), x).
fg((fz_24(X,Y), X=1), Y). fg((fz_24(X,Y), X=1, Y=3), Y).
fg((fz_25(X,Y), Y=1, X=1), x). fg((fz_25(X,Y), Y=1, X=2), x). fg((fz_25(X,X), X=2), x). fg((fz_25(X,_), X=2), X).
% abort in the middle, then again: nothing left behind
fg((fz_11(X), catch((X=1, throw(ball)), ball, true)), X).
fg((fz_5(X,Y), ( X=3 ; X=1 )), X-Y).

fz_log(L) :- findall(T, retract(fz_log(T)), L).
fz_all(Rs) :- findall(G-L, ( fg(G,T), fz_log(_), catch(findall(T, G, L0), E, L0 = E), fz_log(W), fz_names(L0-W, L) ), Rs).
fz_names(L0, L) :- copy_term(L0, L, _), term_variables(L, Vs), fz_num(Vs, 0).    % comparable by ==
fz_num([], _).
fz_num([V|Vs], N) :- V = v(N), N1 is N + 1, fz_num(Vs, N1).
fz_diff([], [], _).
fz_diff([G-A|As], [_-B|Bs], I) :- ( A == B -> true ; write(I-G), nl, print(A), nl, print(B), nl, fail ), I1 is I + 1, fz_diff(As, Bs, I1).

:- dynamic(fz_int/1).
:- fz_all(R1), assertz(fz_int(R1)), length(R1, 135).
:- mi_jit:compile_all, fz_all(R2), fz_int(R1), fz_diff(R1, R2, 1).
% the goal is compiled, not converted at run time
:- mi_jit:explain(fz_1/2, Ds), memberchk(decision(_, _, frozen_code, _), Ds).
:- mi_jit:explain(fz_21/1, Ds), memberchk(decision(_, _, direct_call(_), _), Ds).
% ... but for a variable goal, a cut, *->, something undefined
:- ( member(P, [fz_7/2, fz_8/2, fz_18/2, fz_19/1, fz_22/1, fz_23/1]), mi_jit:explain(P, Ds), memberchk(decision(_, _, frozen_code, _), Ds) -> fail ; true ).
% the answers themselves, not only the same in both ways
:- fz_log(_), fz_12(X, Y), X = 1, Y == 1, fz_log(L), L == [first,second].
:- fz_1(X, Y), X = 1, frozen(Y, G), G = freeze(V, 1 =< W), V == Y, W == Y.
:- fz_2(X, Y), frozen(X, G), G = freeze(_, user:fz_p(_, Z)), Z == Y.
% a goal frozen by jitted code whose predicate is loaded anew before it runs
fz_file(V) :- open('/tmp/mi_regr_jit_freeze.pl', write, S),
              write(S, 'fz_r(X) :- freeze(X, fz_g(X)).\nfz_g(X) :- w('), write(S, V), write(S, '(X)).\n'), close(S).
:- fz_log(_), fz_file(old), consult('/tmp/mi_regr_jit_freeze.pl'), mi_jit:compile_all, call(fz_r(X)), X = 1, call(fz_r(Y)),
   fz_file(new), consult('/tmp/mi_regr_jit_freeze.pl'), Y = 2, call(fz_r(Z)), Z = 3,
   mi_jit:compile_all, call(fz_r(U)), U = 4, fz_log(L), L == [old(1),new(2),new(3),new(4)].
