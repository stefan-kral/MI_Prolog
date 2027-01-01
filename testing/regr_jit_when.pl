% JIT: when(Cond,G) with Cond and G written out compiles G and tests Cond
% first (2026-12-23), as freeze/2 (regr_jit_freeze.pl).  Interpreted and
% jitted: the same answers, residual goals, wakeup order, errors.
:- use_module(library(lists)).
:- use_module(library(clpz)).
:- dynamic(wh_log/1).
w(T) :- assertz(wh_log(T)).
wh_p(1, a). wh_p(1, b). wh_p(2, c).

wh_1(X, Y, Z) :- when(ground(X+Y), Z is X+Y).
wh_2(X, Y, B) :- when(?=(X,Y), ( X == Y -> B = 1 ; B = 0 )).
wh_3(X, Y, Z) :- when(( ground(X+Y) ; ground(X+Z) ; ground(Y+Z) ), wh_plus(X, Y, Z)).
wh_plus(X, Y, Z) :- w(plus), ( var(Z) -> Z is X+Y ; var(Y) -> Y is Z-X ; X is Z-Y ).
wh_4(X, Y) :- when(nonvar(X), wh_p(X, Y)).
wh_5(X, Y) :- when(( nonvar(X), nonvar(Y) ), w(X-Y)).
wh_6(X, Y) :- when(( nonvar(X) ; nonvar(Y) ), ( w(X-Y) ; w(again), fail )).
wh_7(L) :- when(ground(L), ( length(L, N), w(N) )).
wh_8(C, X) :- when(C, w(X)).                                 % a variable condition,
wh_9(X, G) :- when(nonvar(X), G).                            % ... goal: as before
wh_10(X) :- when(nonvar(X), ( wh_p(X, Y), !, w(Y) )).        % a cut
wh_11(X) :- when(var(X), w(X)).                              % no condition
wh_12(X, Y) :- when(( nonvar(X), Y ), w(X)).
wh_13(X) :- when(nonvar(X), wh_undefined(X)).
wh_14(X, Y) :- when(nonvar(X), when(nonvar(Y), w(X+Y))), when(nonvar(X), w(second)).
wh_15(X, Y) :- when(?=(f(X,b), f(a,Y)), w(X/Y)).
wh_16(X, Y) :- when(( ?=(X,Y) ; nonvar(X) ), ( X = f(Z) -> w(Z) ; w(no) )).
wh_17(X, Y) :- when(nonvar(X), Y = 1), when(nonvar(X), w(b)), when(nonvar(Y), w(a)).
wh_18(X, Y) :- ( when(nonvar(X), X > 1), X = Y -> true ; Y = else ).
wh_19(X) :- when(ground(a), w(X)), when(nonvar(b), w(now)), when(?=(a,b), w(decided)), when(?=(X,X), w(same)).
wh_20(X) :- when(nonvar(X), wh_20r(X)).
wh_20r([]) :- w(nil).
wh_20r([H|T]) :- w(H), wh_20(T).
wh_21(X, Y) :- when(ground(f(X,[Y|X],g)), lists:member(_, [X,Y])).
wh_22(X, Y) :- when(( nonvar(X), ground(Y) ; ?=(X,Y) ), w(X=Y)).

fg((wh_1(X,Y,Z), X=1, Y=2), Z). fg((wh_1(X,Y,Z), Y=1, X=2), Z). fg(wh_1(1,2,Z), Z). fg((wh_1(X,_,Z), X=1), Z).
fg((wh_1(X,Y,_), X=1, Y=a), x). fg((wh_1(X,Y,Z), copy_term(X+Y+Z,C,Gs)), C-Gs). fg((wh_1(X,X,Z), X=4), Z).
fg((wh_1(X,Y,Z), member(X-Y,[1-2,3-4,5-_])), Z). fg((wh_1(X,Y,Z), X=1, frozen(Y,G)), Y-Z-G). fg((wh_1(X,Y,9), X=1, Y=2), x).
fg((wh_2(X,Y,B), X=Y), B). fg((wh_2(X,Y,B), X=1, Y=2), B). fg((wh_2(X,Y,B), X=f(_), Y=f(_)), B). fg((wh_2(X,Y,B), X=f(A), Y=f(C), A=C), B).
fg((wh_2(X,Y,B), X=f(A), Y=g(A)), B). fg((wh_2(X,_,B), X=1), B). fg(wh_2(1,1,B), B). fg(wh_2(1,2,B), B). fg(wh_2(1.0,1,B), B).
fg(wh_2(X,X,B), B). fg(wh_2(f(X),f(X),B), B). fg(wh_2(f(_),g(_),B), B). fg(wh_2(f(X),f(Y),B), X-Y-B). fg(wh_2(X,f(X),B), B).
fg((wh_2(X,Y,1), copy_term(X+Y,C,Gs)), C-Gs). fg((wh_2(X,Y,1), X=1, Y=2), x). fg((wh_2(X,Y,B), dif(X,Y)), B). fg((X in 0..3, wh_2(X,Y,B), X=Y), B).
fg((wh_3(X,Y,Z), Z=5, X=2), Y). fg((wh_3(X,Y,Z), X=5, Y=2), Z). fg((wh_3(X,Y,Z), f(Y,Z)=f(1,2)), X). fg((wh_3(X,Y,Z), f(X,Y,Z)=f(1,2,3)), ja).
fg((wh_3(X,Y,Z), f(X,Y,Z)=f(1,2,4)), nein). fg(wh_3(1,_,3), x). fg((wh_3(X,_,_), X=1, frozen(X,G)), G). fg((wh_3(X,Y,Z), X=Y, Y=2), Z).
fg((wh_3(X,Y,Z), X=1, Y=1, frozen(Z,G)), Z-G). fg((wh_3(X,Y,Z), copy_term([X,Y,Z],C,Gs)), C-Gs).
fg((wh_4(X,Y), member(X,[1,2,3])), X-Y). fg(wh_4(1,Y), Y). fg((wh_4(X,Y), frozen(X,G)), X-Y-G). fg((wh_4(X,Y), X=Z, frozen(Z,G)), Y-Z-G). fg((wh_4(X,_), Y in 0..3, X=Y, Y=1), Y).
fg((wh_5(X,Y), X=1, w(m), Y=2), x). fg((wh_5(X,Y), Y=1, w(m), X=2), x). fg(wh_5(1,2), x). fg((wh_5(1,Y), Y=2), x). fg((wh_5(X,X), X=2), x). fg((wh_5(X,Y), f(X,Y)=f(1,2)), x).
fg((wh_6(X,Y), X=1, Y=2), X-Y). fg((wh_6(X,Y), Y=2, X=1), X-Y). fg((wh_6(X,Y), f(X,Y)=f(1,2)), X-Y). fg(wh_6(X,1), X). fg((wh_6(X,Y), X=Y, frozen(X,G)), X-G).
fg((wh_7([a|T]), T=[b|U], w(m), U=[]), x). fg((wh_7([X,Y]), Y=1, X=f(Z), Z=1), x). fg((wh_7(L), L=[1|T], frozen(T,G)), G). fg(wh_7([]), x). fg((wh_7([X|T]), T=t, X=1), x).
fg((wh_8(nonvar(X), X), X=1), X). fg(wh_8(_, 1), x). fg(wh_8(foo, 1), x). fg(wh_8(ground(1), 1), x). fg(wh_8((nonvar(_),foo), 1), x).
fg((wh_9(X, w(X)), X=1), x). fg(wh_9(_, _), x). fg(wh_9(1, _), x). fg(wh_9(_, 1), x). fg((wh_10(X), X=1), x). fg((wh_10(X), frozen(X,G)), G).
fg(wh_11(_), x). fg(wh_11(1), x). fg(wh_12(_, _), x). fg((wh_12(X, nonvar(X)), X=1), x). fg((wh_13(X), X=1), x). fg(wh_13(1), x). fg((wh_13(X), frozen(X,G)), G).
fg((wh_14(X,Y), X=1, w(m), Y=2), x). fg((wh_14(X,Y), Y=2, w(m), X=1), x). fg((wh_14(X,Y), f(X,Y)=f(1,2)), x). fg((wh_14(X,X), X=1), x). fg((wh_14(X,Y), X=1, frozen(Y,G)), G).
fg((wh_15(X,Y), X=a, w(m), Y=b), x). fg((wh_15(X,Y), X=c), Y). fg((wh_15(X,Y), Y=c), X). fg((wh_15(X,Y), X=Y), X). fg((wh_15(X,Y), frozen(X,G)), Y-G). fg(wh_15(a,b), x).
fg((wh_16(X,Y), X=Y), x). fg((wh_16(X,_), X=f(1)), x). fg((wh_16(_,Y), Y=f(1)), x). fg((wh_16(X,Y), Y=1, X=2), x). fg(wh_16(f(2),_), x).
fg((wh_17(X,Y), X=1), Y). fg((wh_17(X,_), X=Z, Z=1), x). fg(wh_18(X,1), X). fg(wh_18(X,2), X). fg(wh_18(_,Y), Y). fg(wh_18(0,Y), Y). fg(wh_18(5,Y), Y).
fg(wh_19(X), X). fg((wh_20(L), length(L,3)), L). fg((wh_20(L), L=[a|T], T=[b|U], frozen(U,G)), G). fg((wh_21(X,Y), X=1, Y=2), x). fg((wh_21(X,Y), X=[Z], Y=Z, frozen(Z,G)), G).
fg((wh_22(X,Y), X=Y), x). fg((wh_22(X,Y), X=1, w(m), Y=1), x). fg((wh_22(X,Y), X=f(_), w(m), Y=f(2)), x). fg((wh_22(X,_), frozen(X,G)), G). fg(wh_22(1,2), x).
fg((wh_14(X,Y), catch((X=1, throw(ball)), ball, true), Y=1), X). fg((wh_3(X,Y,Z), ( X=1, Y=2 ; Z=3, Y=1 ; true )), X-Y-Z).

wh_log(L) :- findall(T, retract(wh_log(T)), L).
wh_all(Rs) :- findall(G-L, ( fg(G,T), wh_log(_), catch(findall(T, G, L0), E, L0 = E), wh_log(W), wh_names(L0-W, L) ), Rs).
wh_names(L0, L) :- copy_term(L0, L, _), term_variables(L, Vs), wh_num(Vs, 0).    % comparable by ==
wh_num([], _).
wh_num([V|Vs], N) :- V = v(N), N1 is N + 1, wh_num(Vs, N1).
wh_diff([], [], _).
wh_diff([G-A|As], [_-B|Bs], I) :- ( A == B -> true ; write(I-G), nl, print(A), nl, print(B), nl, fail ), I1 is I + 1, wh_diff(As, Bs, I1).

:- dynamic(wh_int/1).
:- wh_all(R1), assertz(wh_int(R1)), length(R1, N), N == 189.
:- mi_jit:compile_all, wh_all(R2), wh_int(R1), wh_diff(R1, R2, 1).
% the goal is compiled ...
:- ( member(P, [wh_1/3,wh_2/3,wh_3/3,wh_4/2,wh_5/2,wh_6/2,wh_7/1,wh_14/2,wh_15/2,wh_16/2,wh_19/1,wh_20/1,wh_21/2,wh_22/2]),
     mi_jit:explain(P, Ds), \+ memberchk(decision(_, _, frozen_code, _), Ds) -> write(P), nl, fail ; true ).
% ... but for a variable condition or goal, a cut, something undefined, no condition
:- ( member(P, [wh_8/2,wh_9/2,wh_10/1,wh_11/1,wh_12/2,wh_13/1]), mi_jit:explain(P, Ds), memberchk(decision(_, _, frozen_code, _), Ds) -> write(P), nl, fail ; true ).
% the answers themselves
:- wh_log(_), wh_3(X, Y, Z), Z = 5, X = 2, Y == 3, wh_log(L), L == [plus].
:- wh_2(X, Y, B), X = f(A), var(B), Y = f(C), var(B), A = C, B == 1.
:- wh_1(X, Y, _), X = 1, frozen(Y, G), G = when(ground(1+V), _ is 1+W), V == Y, W == Y.
% a goal waiting in jitted code whose predicate is loaded anew before it runs
wh_file(V) :- open('/tmp/mi_regr_jit_when.pl', write, S),
              write(S, 'wh_r(X) :- when(nonvar(X), wh_g(X)).\nwh_g(X) :- w('), write(S, V), write(S, '(X)).\n'), close(S).
:- wh_log(_), wh_file(old), consult('/tmp/mi_regr_jit_when.pl'), mi_jit:compile_all, call(wh_r(X)), X = 1, call(wh_r(Y)),
   wh_file(new), consult('/tmp/mi_regr_jit_when.pl'), Y = 2, call(wh_r(Z)), Z = 3,
   mi_jit:compile_all, call(wh_r(U)), U = 4, wh_log(L), L == [old(1),new(2),new(3),new(4)].
