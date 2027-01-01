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
% Fix: PL_STEP (flush the wakeup queue) where the Prolog definition of the
% predicate makes its recursive call.  Second round, same pattern: member/2,
% nth0/3, nth1/3, last/2, same_length/2, maplist/2,3,4, append/5,
% correspond/4, scanlist/4,5, cumlist/4, seq//1.
% Run interpreted, then after jit/1.

:- use_module(library(lists)).
:- dynamic(seen/1).

% 1. finite failure (each used to loop)
t_len  :- \+ ( freeze(T, fail), L = [a|T], length(L, _) ).
t_app1 :- \+ ( freeze(T, fail), append(_, [b], [a|T]) ).
t_app2 :- \+ ( freeze(T, fail), Z = [a|T], append(_, [], Z) ).
t_sel  :- \+ ( freeze(T, fail), select(x, [a|T], _) ).
f3(_, A, A).
f4(_, _, A, A).
t2(member)      :- \+ ( freeze(T, fail), member(x, [a|T]) ).
t2(nth0)        :- \+ ( freeze(T, fail), nth0(_, [a|T], x) ).
t2(nth1)        :- \+ ( freeze(T, fail), nth1(_, [a|T], x) ).
t2(last)        :- \+ ( freeze(T, fail), last([a|T], x) ).
t2(same_length) :- \+ ( freeze(T, fail), same_length([a|T], _) ).
t2(same_len2)   :- \+ ( freeze(T, fail), same_length(_, [a|T]) ).
t2(maplist2)    :- \+ ( freeze(T, fail), maplist(=(a), [a|T]) ).
t2(maplist3)    :- \+ ( freeze(T, fail), maplist(=, [a|T], _) ).
t2(maplist4)    :- \+ ( freeze(T, fail), maplist(f3, [a|T], _, _) ).
t2(append5)     :- \+ ( freeze(T, fail), append(_, [], [a|T], [], _) ).
t2(correspond)  :- \+ ( freeze(T, fail), correspond(x, [a|T], _, _) ).
t2(scanlist4)   :- \+ ( freeze(T, fail), scanlist(f3, [a|T], 0, _) ).
t2(scanlist5)   :- \+ ( freeze(T, fail), scanlist(f4, [a|T], _, 0, _) ).
t2(cumlist)     :- \+ ( freeze(T, fail), cumlist(f3, [a|T], 0, _) ).
t2(seq)         :- \+ ( freeze(T, fail), phrase((seq(_), [x]), [a|T]) ).
t2_all :- \+ ( member(N, [member, nth0, nth1, last, same_length, same_len2, maplist2, maplist3,
                          maplist4, append5, correspond, scanlist4, scanlist5, cumlist, seq]),
                \+ t2(N) ).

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
    t_len, t_app1, t_app2, t_sel, t2_all,
    s_len(L1), L1 = [[], [_|V1]], var(V1),
    s_app(L2), L2 = [[_|V2]], var(V2),
    s_sel(L3), L3 = [[x|V3]], var(V3),
    p_count(4),
    p_sorted(L4), L4 == [[1,2,3,4]],
    p_bind(L5), L5 == [1-3-2, 2-3-1].

:- check.
:- mi_jit:compile_preds([t_len/0, t_app1/0, t_app2/0, t_sel/0, f3/3, f4/4, t2/1, t2_all/0, see/1, seen_list/1, s_len/1, s_app/1, s_sel/1,
        p_count/1, p_sorted/1, p_bind/1, check/0]).
:- check.
