% -*- prolog -*-
% library(clpz): bugs found by the random differential test
% tools/clpz_diff (MI against SWI-Prolog's clpfd, Scryer's clpz as tie
% breaker), 10 Dec 2026.  Each directive is the reduced failing case.
% Expected answers agree with Scryer; with SWI too, except where noted.

:- use_module(library(clpz)).
:- use_module(library(lists)).

sols(Vs, G, L) :- findall(Vs, G, L0), sort(L0, L).

% 1. domain_removeX/3: removing a value from inf..sup compared sup with `>`
%    (type_error(evaluable, sup/0)), so X #\= 0 failed for a fresh X.
:- X #\= 0, fd_dom(X, D), D == (inf.. -1 \/ 1..sup).
:- X #\= 1, fd_dom(X, D), D == (inf..0 \/ 2..sup).

% 2. merge_intervals/2: keysort/2 puts the integer keys before `inf' (the
%    original's bounds are n(N), after inf), so a union with an inf-U interval
%    lost its negative half: Y in -4..1, Z #= abs(Y) gave Z in 0..1 and pruned
%    Y to 0..1.
:- Y in -4..1, Z #= abs(Y), fd_dom(Z, DZ), DZ == (0..4), fd_dom(Y, DY), DY == (-4..1).
:- sols(X, (X in 0..5, abs(X*X) #< abs(X-4), label([X])), L), L == [0,1].
:- clpz:merge_intervals([0-sup,inf-0,2-3,inf-(-5)], M), M == [inf-sup].
:- clpz:merge_intervals([5-6,inf-(-3)], M), M == [inf-(-3),5-6].

% 3. scalar_product_eq: a variable bound before its propagator was made (by
%    the multiples/3 constraints of a zero sum) made var_varstate/2 fail; the
%    constraint then failed silently.
:- sols([Y,W], (Y in -2.. -1, W in -3.. -1, 3*Y - 2*W #= 0, label([Y,W])), L), L == [[-2,-3]].
:- sols([Y,W], (Y in 1..2, W in 1..3, 3*Y #= 2*W, label([Y,W])), L), L == [[2,3]].

% 4. x_neq_y_plus_z: `Z = 0' instead of `Z == 0' bound a free Z to 0.
:- Y + Z #\= X, X = 2, Y = 2, var(Z), fd_dom(Z, D), D == (inf.. -1 \/ 1..sup).
:- sols([X,Y], (X in 1..4, Y in 2..5, Y + X // Y #\= X, label([X,Y])), L),
   L == [[1,2],[1,3],[1,4],[1,5],[2,2],[2,3],[2,4],[2,5],[3,3],[3,4],[3,5],[4,4],[4,5]].

% 5. all_distinct/1 with an unbounded variable: domain_to_list/2 enumerated
%    inf..sup (type_error(integer, sup)).
:- X in -3.. -2 \/ 0, all_distinct([X,Y]), fd_dom(Y, D), D == (inf..sup).
:- sols(X, (all_distinct([X]), X in -3.. -3, label([X])), L), L == [-3].

% 6. all_different/1 with integers in the list: not implemented (threw
%    nyi__all_different__handle_nonvars_upfront).
:- sols(X, (X in 1..3, all_different([2,X]), label([X])), L), L == [1,3].
:- all_different([1,2]).
:- \+ all_different([1,1]).
:- X in 1..2, Y in 1..3, all_different([1,X,Y]), X == 2, Y == 3.
:- sols([X,Y], (X in 1..3, Y in 1..3, all_different([X,Y,2]), label([X,Y])), L), L == [[1,3],[3,1]].
:- \+ (all_different([A,B,_]), A = 1, B = 1).

% 7. pmin/pmax: `M cis min(..)' without integer(M) (the original's n(M) cis
%    fails for inf/sup) passed inf/sup to domain_remove_*_than/3.
:- B #= min(_, _), B #\= 0.
:- B #= max(_, _), B #\= 5.
:- B #= min(_, _), Z #= 0 rem B, Z == 0.

% 8. pmod, both arguments free: Z was bounded by -(YMax-1)..YMax-1, wrong for
%    negative divisors (-2 mod -4 = -2 with Y in -4..2); and it failed when Z
%    was already an integer.
:- X in -2..1, Y in -4..2, M #= X mod Y, X = -2, Y = -4, M == -2.
:- X in -2..1, Y in -4..2, M #= X mod Y, fd_dom(M, D), D == (-3..1).
:- sols([X,Y], (X in 0..5, Y in 1..3, X mod Y #= 1, label([X,Y])), L), L == [[1,2],[1,3],[3,2],[4,3],[5,2]].
:- X in -2..1, Y in -4..2, Z #= X div Y, X = -2, Y = -4, Z == 0.

% 9. Unifying two FD variables moved their pending propagators into a queue
%    that nobody ran (variables_same_queue/1 made its own); they stayed
%    `queued' and were never triggered again.
:- sols(A, (A in -3..2, A #\= max(-2, max(A,A)), label([A])), L), L == [-3].
:- \+ (A in -3..2, B #= max(A,A), Z #= max(-2,B), A #\= Z, A = -1).

% 10. Mutable propagators cache each variable's attribute mutable; after
%     Var = Other the cached one was stale, and binding through it checked
%     the wrong domain and dropped the other variable's constraints.
:- \+ (M #= 7 mod A, Z #= A div M, Z #> 5, A = 3).
:- \+ (M #= -1 mod A, Z #= A div M, Z #< 0, A = 2).
:- sols(A, (0 #> A div (-1 mod A), element(A, [-1, A], A), label([A])), L), L == [].

% 11. rel_tuple propagator: a `{ memberchk(...) }' left over from the DCG
%     original (existence_error(procedure, clpz:{}/1)) once the tuple was
%     ground.
:- sols([X,Y,Z], (X in 0..5, tuples_in([[X,Y,Z]], [[2,-1,2],[2,3,2],[2,3,2]]), label([X,Y,Z])), L),
   L == [[2,-1,2],[2,3,2]].

% Where SWI-Prolog 9.0.4's clpfd is wrong (its own pdiv propagator), MI and
% Scryer agree:
:- sols(D, (D in -2..3, D div -2 #\= 0, label([D])), L), L == [-2,1,2,3].

% --- second round (11 Dec 2026): steps/aliasing, residuals, globals ------

% 12. copy_term/3 (engine): residual goals mentioning further attributed
%     variables (the auxiliary of abs/1 here) must bring their goals too.
:- Y in 0..5, abs(Y) rem 2 #> 0, copy_term(Y, C, G),
   findall(C, (call(G), label([C])), L), L == [1,3,5].

% 13. assign_value_vm_q/3, unsafe_assign_value_q/4: the variable may have been
%     bound meanwhile by nested propagation (uninstantiation_error in
%     atts:del_att/2 with labeling([bisect])).
:- findall([B,C,A,D,E], (A in -1..0, lex_chain([[B,C],[D,E]]), B+E-D #= A+abs(E),
           E in -2..1, A div (3*A) #>= (C+B)*abs(E), B in -1..3, C in 0..1\/3..4,
           D in -3..2\/4..5, labeling([bisect],[B,C,A,D,E])), L), length(L, 19).

% 14. serialized/2: earliest/latest_start_time and the bound checks compared
%     inf/sup arithmetically (the original's n(EST) fails for them).
:- findall(Y-Z, (serialized([Y,Z], [2,2]), Y in 0..3, Z in 0..3, label([Y,Z])), L),
   L == [0-2,0-3,1-3,2-0,3-0,3-1].
:- serialized([Y,_], [2,2]), fd_dom(Y, D), D == (inf..sup).

% 15. findall/3 (engine) keeps the constraints of non-ground solutions, like
%     SWI and Scryer (plCopyTerm dropped them).
:- findall(X, X in 0..2, [C]), fd_dom(C, D), D == (0..2).
:- findall(X-Y, (X in 0..2, Y #= X + 1), [A-B]), A = 1, B == 2.
:- findall(X, (X in 0..2, X #\= 1), [C]), findall(C, label([C]), L), L == [0,2].
:- findall([X,Y], (Y in -2..1, lex_chain([[X],[Y],[X]]), X in 0..2), [C]),
   findall(C, label(C), L), L == [[0,0],[1,1]].
