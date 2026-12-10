% -*- prolog -*-
% Goals woken inside native nondeterministic built-ins (10 Dec 2026).
% length/2, append/3, select/3 and permutation/2 bind a variable and then
% search on by themselves (push a choicepoint, loop).  The goals woken by that
% binding used to run only at the next solution, so a failing goal pruned
% nothing:
%   freeze(T,fail), L=[a|T], length(L,N)      did not terminate (SWI: fails)
%   freeze(T,fail), append(_,[b],[a|T])        did not terminate
%   freeze(T,fail), select(x,[a|T],_)          did not terminate
%   freeze(X,X>1), permutation(L,[X|_])        woke X once per permutation
% Fix: pl_step (flush the wakeup queue) where the Prolog definition of the
% predicate makes its recursive call.  Run interpreted, then after jit/1.

:- use_module(library(lists)).
:- dynamic(seen/1).

% 1. finite failure (each used to loop)
t_len  :- \+ ( freeze(T, fail), L = [a|T], length(L, _) ).
t_app1 :- \+ ( freeze(T, fail), append(_, [b], [a|T]) ).
t_app2 :- \+ ( freeze(T, fail), Z = [a|T], append(_, [], Z) ).
t_sel  :- \+ ( freeze(T, fail), select(x, [a|T], _) ).

% 2. the woken goal sees the state right after the step (as in Prolog)
see(T) :- copy_term(T, C), assertz(seen(C)).
seen_list(L) :- findall(S, seen(S), L), retractall(seen(_)).
s_len(L)  :- freeze(T, see(T)), Xs = [a|T], length(Xs, N), N >= 3, !, seen_list(L).
s_app(L)  :- freeze(T, see(T)), append(X, _, [a|T]), length(X, 3), !, seen_list(L).
s_sel(L)  :- freeze(T, see(T)), select(x, [a|T], R), R = [_,_], !, seen_list(L).

% 3. permutation/2 prunes: X's goal runs once per value of X, not once per
%    permutation (interleaved generate and test)
p_count(N) :- retractall(seen(_)),
              ( freeze(X, (assertz(seen(X)), X > 1)), permutation([1,2,3,4], [X|_]), fail ; true ),
              findall(S, seen(S), L), length(L, N), retractall(seen(_)).
p_sorted(L) :- findall(S, (S = [A,B,C,D], freeze(A, freeze(B, A =< B)), freeze(B, freeze(C, B =< C)),
                           freeze(C, freeze(D, C =< D)), permutation([4,3,2,1], S)), L).
% a woken goal binds a later position of the output list
p_bind(L) :- findall(X-Y-Z, (freeze(X, Y = 3), permutation([1,2,3], [X,Y,Z])), L).

check :-
    t_len, t_app1, t_app2, t_sel,
    s_len(L1), L1 = [[], [_|V1]], var(V1),
    s_app(L2), L2 = [[_|V2]], var(V2),
    s_sel(L3), L3 = [[x|V3]], var(V3),
    p_count(4),
    p_sorted(L4), L4 == [[1,2,3,4]],
    p_bind(L5), L5 == [1-3-2, 2-3-1].

:- check.
:- jit([t_len/0, t_app1/0, t_app2/0, t_sel/0, see/1, seen_list/1, s_len/1, s_app/1, s_sel/1,
        p_count/1, p_sorted/1, p_bind/1, check/0]).
:- check.
