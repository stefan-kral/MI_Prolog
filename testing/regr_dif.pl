% -*- prolog -*-
% dif/2: sound disequality constraint.
%  * immediate decision (entailed / disentailed) and suspension;
%  * wakeup on binding AND on aliasing of two variables;
%  * one constraint suspended on several variables, entailment drops it;
%  * backtracking restores suspensions (trailed state);
%  * occurs_check=error (default): X and f(X) can never be equal;
%  * residual goals: copy_term/3, frozen/2, no stale dif once entailed.

:- use_module(library(lists)).

% --- immediate decisions -------------------------------------------------
:- dif(a, b).
:- \+ dif(a, a).
:- \+ dif(X, X).
:- \+ dif(f(X,Y), f(X,Y)).
:- dif(1, 1.0).
:- dif(f(a), g(a)).
:- dif(f(a,b), f(a)).

% --- suspension and wakeup -----------------------------------------------
:- dif(X, a), X = b.
:- \+ (dif(X, a), X = a).
:- dif(X, Y), X = a, Y = b.
:- \+ (dif(X, Y), X = a, Y = a).
:- \+ (dif(X, Y), X = Y).                         % aliasing
:- \+ (dif(X, Y), X = Z, Z = Y).                  % aliasing via a third var
:- \+ (X = Y, dif(X, Y)).
:- dif(X, Y), \+ X = Y.

% --- several variables ---------------------------------------------------
:- dif(f(X,Y), f(a,b)), X = a.
:- \+ (dif(f(X,Y), f(a,b)), X = a, Y = b).
:- dif(f(X,Y), f(a,b)), X = a, Y = c.
:- dif(f(X,Y), f(a,b)), X = c, Y = b.
:- \+ (dif(f(A,C), f(B,D)), A = B, C = D).
:- dif(f(A,C), f(B,D)), A = B, C = x, D = y.
:- \+ (dif([X|T], [1,2,3]), X = 1, T = [2,3]).
:- dif([X|T], [1,2,3]), X = 1, T = [2,4].
:- \+ (dif(f(X,Y), f(Y,X)), X = Y).

% --- backtracking --------------------------------------------------------
:- dif(X, a), (X = a ; X = b), X == b.
:- findall(X, (member(X, [a,b,c]), dif(X, b)), L), L == [a,c].
:- dif(X, a), findall(X, member(X, [a,b,a,c]), L), L == [b,c].
:- (dif(X, a), X = a ; true), var(X).

% --- occurs check (finite trees) -----------------------------------------
:- dif(X, f(X)).

% --- interaction with freeze/2 -------------------------------------------
:- dif(X, a), freeze(X, Y = woken), X = b, Y == woken.
:- \+ (freeze(X, true), dif(X, a), X = a).

% --- residual goals --------------------------------------------------------
:- dif(X, Y), copy_term(X-Y, A-B, Gs), Gs = dif(A,B).
:- dif(X, a), frozen(X, G), G == dif(X,a).
% entailed -> removed from the other variable too
:- dif(f(X,Y), f(a,b)), X = c, frozen(Y, G), G == true.
% shared record appears once
:- dif(X, Y), copy_term(X-Y, _, Gs), Gs = dif(_,_).

% --- n-queens with dif: all 92 solutions of 8 queens ----------------------
queens(N, Qs) :-
    upto(1, N, Ns), length(Qs, N), no_attack(Qs, 1), permutation(Ns, Qs).
upto(I, N, L) :- ( I > N -> L = [] ; L = [I|L1], I1 is I+1, upto(I1, N, L1) ).
no_attack([], _).
no_attack([Q|Qs], _) :- no_attack_(Qs, Q, 1), no_attack(Qs, 1).
no_attack_([], _, _).
no_attack_([Q|Qs], Q0, D) :-
    freeze(Q, freeze(Q0, (abs(Q-Q0) =\= D))), dif(Q, Q0),
    D1 is D+1, no_attack_(Qs, Q0, D1).
:- findall(Qs, queens(8, Qs), L), length(L, 92).

% --- the same dif posted again is not posted twice (2026-12-19) -----------
:- dif(X, a), dif(X, a), frozen(X, G), G == dif(X,a).
:- dif(X, Y), dif(Y, X), dif(X, Y), copy_term(X-Y, _, Gs), Gs = dif(_,_).
:- dif(f(X,Y), f(a,b)), dif(f(X,Y), f(a,b)), copy_term(X-Y, _, Gs), Gs = dif(_,_).
:- dif(X, a), dif(X, b), dif(X, a), frozen(X, G), G = (dif(X,_), dif(X,_)).
:- \+ (dif(X, a), dif(X, a), X = a).
:- dif(X, a), dif(X, a), X = b.
% a freeze/2 whose goal is dif/2 is not a dif record
:- freeze(X, dif(X, a)), dif(X, a), frozen(X, G), G = (_, _).
