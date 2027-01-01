% (2026-12-21) attributed variables without a trail entry each: the chain
% e_last_attvar is cut back on backtracking by creation stamp (a_born),
% bound ones newer than the trail horizon are pruned; e_pending_wakeups is
% trailed once per horizon; every choicepoint / trail mark gets its own
% horizon.  First property of Wielemaker/Neumerkel (precise GC):
% freeze(X,G), X = 1 in a deterministic loop runs in constant space.
:- use_module(library(lists)).
:- use_module(library(between)).

ac_loop(0) :- !.
ac_loop(N) :- freeze(X, ac_dummy(X)), X = 1, N1 is N-1, ac_loop(N1).
ac_dummy(_).
:- ac_loop(100000).
% attributed variables made after a choicepoint are gone after backtracking
:- ( freeze(_, true), fail ; true ), call_residue_vars(true, Vs), Vs == [].
:- call_residue_vars(( freeze(A, true), ( freeze(_, true), fail ; true ) ), Vs), Vs == [A].
:- call_residue_vars(( ac_loop(1000), freeze(B, true) ), Vs), Vs == [B].
% ... and after an exception caught by catch/3
:- catch(( freeze(_, true), freeze(_, true), throw(x) ), x, true),
   call_residue_vars(true, Vs), Vs == [].
% woken goals and backtracking
:- findall(Y, ( freeze(X, Y = X), member(X, [a,b,c]) ), Ys), Ys == [a,b,c].
:- findall(X, ( freeze(X, X \== b), member(X, [a,b,c]) ), Xs), Xs == [a,c].
:- findall(X-Y, ( dif(X, Y), member(X, [1,2]), member(Y, [1,2]) ), Ps), Ps == [1-2,2-1].
:- freeze(T, fail), L = [a|T], \+ length(L, 3).
:- findall(N, ( freeze(T, true), L = [a|T], between(1, 3, N), length(L, N) ), Ns), Ns == [1,2,3].
% a woken goal that leaves a choicepoint, then failure into it
:- findall(Z, ( freeze(X, member(Z, [1,2,3])), X = go ), Zs), Zs == [1,2,3].
% wakeups pending while a choicepoint is pushed (append/3 binds, then searches)
:- findall(A-B, ( freeze(A, A \== [x]), append(A, B, [x,y]) ), Ps), Ps == [[]-[x,y],[x]-[y],[x,y]-[]].   % woken on [x|_]
% many attributed variables, some kept: residuals still right
:- call_residue_vars(( between(1, 2000, I), freeze(X, true), ( I mod 500 =:= 0 -> true ; X = 1 ), I >= 2000 -> true ; true ), Vs),
   length(Vs, 1).
:- mi_jit:compile_all, ac_loop(100000),
   findall(X, ( freeze(X, X \== b), member(X, [a,b,c]) ), Xs), Xs == [a,c].
