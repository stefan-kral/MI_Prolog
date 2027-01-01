% commit_to (2026-12-21): a commit (!, ->, \+, once/1) lowers the trail
% horizon to the remaining choicepoint's and drops the trail entries for
% variables newer than it (from 256 entries on) -- not below a barrier
% (a trail mark, the goal of catch/3, a hook).  Bindings must still be
% undone exactly as before.
:- use_module(library(lists)).
:- use_module(library(between)).

tc_p(_). tc_p(_).
% many commits that bind older and newer variables
tc_loop(0, _) :- !.
tc_loop(N, Acc) :- ( tc_p(X) -> X = N ; true ), Acc = [X|Acc1], N1 is N-1, tc_loop(N1, Acc1).

% backtracking to a choicepoint older than the loop undoes everything
:- L = f(A), ( A = 1, tc_loop(2000, _), fail ; true ), var(A), L = f(_).
:- ( member(K, [a,b]), tc_loop(1000, Xs), K == b -> length(Xs0, 3), append(Xs0, _, Xs), Xs0 == [1000,999,998] ; fail ).
% an exception after many commits inside catch/3: bindings made before
% (older variables) are undone
:- X = f(Y), catch((Y = 1, tc_loop(3000, _), throw(ball)), ball, true), var(Y), X = f(_).
% ... also from a cut in a nested call inside the catch goal
tc_cut(N) :- tc_loop(N, _), !.
tc_cut(_).
:- catch((Z = 2, tc_cut(3000), throw(b2)), b2, true), var(Z).
% \+ and findall/3 with many commits inside
:- W = g(V), \+ \+ (V = 3, tc_loop(3000, _)), var(V), W = g(_).
:- findall(N, (between(1, 3, N), tc_loop(1000, _)), Ns), Ns == [1,2,3].
% if-then-else whose condition commits a lot
:- ( tc_loop(2000, Ys), Ys = [2000|_] -> true ; fail ).
:- U = h(T), ( T = 5, tc_loop(2000, _), fail -> true ; var(T) ), U = h(_).
% woken goals (freeze) in a loop with commits
tc_frz(0) :- !.
tc_frz(N) :- freeze(F, (F > 0 -> true ; true)), ( tc_p(F) -> F = N ; true ), N1 is N-1, tc_frz(N1).
:- tc_frz(2000).
:- Q = q(R), ( R = 7, tc_frz(1000), fail ; true ), var(R), Q = q(_).
% dif/2 and attributes undone across commits
:- D = d(E), ( dif(E, a), tc_loop(1000, _), fail ; true ), E = a, D = d(a).
% jitted: the same
:- mi_jit:compile_all, L = f(A), ( A = 1, tc_loop(2000, _), fail ; true ), var(A), L = f(_).
:- X = f(Y), catch((Y = 1, tc_loop(3000, _), throw(ball)), ball, true), var(Y), X = f(_).
:- catch((Z = 2, tc_cut(3000), throw(b2)), b2, true), var(Z).
