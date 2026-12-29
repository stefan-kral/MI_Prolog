% -*- prolog -*-
% Bugs of library(clpz) found by comparing random problems with brute force
% (tools/clpz_diff/truth.sh), by interrupted labeling (state.pl), and by
% large numbers (slow_all).

:- use_module(library(clpz)).
:- use_module(library(lists)).
:- use_module(library(between)).
:- use_module(library(timeout)).
:- use_module(library(engines)).

sols(T, G, Vs, L) :- findall(T, (G, label(Vs)), L0), sort(L0, L).
% the residual goals say the same as the constraints; and so do copies
same_residue(T, G, Vs) :-
    sols(T, G, Vs, L),
    findall(C, (G, copy_term(T-Vs, C-CVs, Gs), call(Gs), label(CVs)), K0), sort(K0, L),
    findall(T-Vs, G, Cs), findall(C, (member(C-CVs, Cs), label(CVs)), M0), sort(M0, L).

% --- automata with counters (state//1 and an enumerating arg/3 were missing) ---
ones(Vs, N) :- automaton(Vs, _, Vs, [source(a),sink(a)], [arc(a,0,a),arc(a,1,a,[C+1])], [C], [0], [N]).
:- sols(X/Y/N, (Vs = [X,Y], ones(Vs, N)), [X,Y,N], L), L == [0/0/0, 0/1/1, 1/0/1, 1/1/2].
:- sols(X/Y/N, (automaton([X,Y], T, [X,Y], [source(a),sink(a)], [arc(a,1,a,[C+T]),arc(a,2,a,[C*T])], [C], [1], [N])), [X,Y,N], L),
   L == [1/1/3, 1/2/4, 2/1/3, 2/2/4].

% --- residual goals ---
:- same_residue([X,Y,W], ([X,Y] ins 1..2, global_cardinality([X,Y], [1-W,2-W], [consistency(value)])), [X,Y,W]).
:- same_residue([X,V,B], (X in 1..3, V in 0..5, B #<==> (3/X #=< V)), [X,V,B]).
:- same_residue([X,Y,B], ([X,Y] ins -2..2, B #<==> (X^Y #>= 1)), [X,Y,B]).
:- same_residue([X,Y,B], (X in -1..4, Y in 0..2, B #<==> (lsb(X) #= Y)), [X,Y,B]).

% --- undefined subexpressions: the constraint is false, no error, no failure of a reified one ---
:- sols(X-Y, (X in -2..4, Y in 0..3, Y #= lsb(X)), [X,Y], L), L == [1-0, 2-1, 3-0, 4-2].
:- sols(X-Y, (X in -2..5, Y in 0..3, Y #= msb(X)), [X,Y], L), L == [1-0, 2-1, 3-1, 4-2, 5-2].
:- sols(X-Y, (X in -2..3, Y in 0..3, Y #= popcount(X)), [X,Y], L), L == [0-0, 1-1, 2-1, 3-2].
:- X = 0, \+ 1 #= lsb(X), \+ 1 #= msb(X).
:- sols(X-B, (X in -1..2, B #<==> (msb(X) #>= 0)), [X,B], L), L == [-1-0, 0-0, 1-1, 2-1].
:- sols(X-B, (X in -2..2, B #<==> (X^(-1) #= X)), [X,B], L), L == [-2-0, -1-1, 0-0, 1-1, 2-0].
:- sols(X, (X in 0..3, #\ (5^(X-2) #>= 5)), [X], L), L == [0, 1, 2].

% --- the number of values may be one of the values ---
:- sols(W, (W in 1..5, nvalue(W, [1,0,2,W])), [W], L), L == [4].
:- sols(X-W, (X in 1..2, W in 1..2\/4..5, nvalue(W, [X,0,3,W])), [X,W], L), L == [1-4, 2-4].

% --- inspection does not make a variable an integer ---
:- fd_dom(X, D), D == (inf..sup), fd_inf(X, inf), fd_sup(X, sup), fd_size(X, sup), fd_degree(X, 0),
   \+ fd_var(X), X = a.

% --- optimisation: within another one, in engines, and interrupted ---
:- findall(X-Y-Z, ([X,Y] ins 0..1, freeze(X, (Z in 0..1, once(labeling([max(Z)], [Z])))), labeling([max(X+Y)], [X,Y])), L),
   L == [1-1-1, 0-1-1, 1-0-1, 0-0-1].
opt(X, Y) :- [X,Y] ins 0..3, X+Y #> 2, labeling([min(X*Y),max(X)], [X,Y]).
:- findall(X-Y, opt(X, Y), L), L = [3-0, 0-3|_], length(L, 10),
   engines_run([findall(A-B, opt(A, B), L1), findall(A-B, opt(A, B), L2)], [the(findall(_,_,R1)), the(findall(_,_,R2))]),
   R1 == L, R2 == L, var(L1), var(L2).
:- length(Q, 8), Q ins 1..40, sum(Q, #=, S), time_out((repeat, labeling([max(S)], Q), fail), 20, R), R == time_out,
   Q = [X|_], fd_dom(X, 1..40), Q2 = [X2,_], Q2 ins 0..2, once(labeling([max(X2)], Q2)), X2 == 2.

% --- large numbers: bounds move in one step ---
quick(G) :- time_out(G, 2000, R), R == success.
big(4611686018427387901).
:- big(M), M4 is 5*M, quick((X in M..M4, X rem M #= S, S in 0..1, fd_sup(X, Sup))), Sup =:= 5*M.
:- big(M), M4 is -5*M, quick((X in M4..(-7), X rem M #= S, S in 0..1, fd_sup(X, Sup))), Sup =:= -M.
:- big(M), N is -M, quick((X in 5..M, X mod N #= -3, fd_inf(X, I))), I =:= M-3.
:- quick((X in -4..4, X^4096 #=< 40, fd_dom(X, D))), D == (-1..1).
:- quick((X in 0..100, X^1000 #>= 2, fd_inf(X, I))), I == 2.

% the residues, all small cases
up(Op, Y, L, H, Min, N)   :- ( clpz:residue_up(Op, Y, L, H, Min, N0) -> N = N0 ; N = none ).
down(Op, Y, L, H, Max, N) :- ( clpz:residue_down(Op, Y, L, H, Max, N0) -> N = N0 ; N = none ).
res(mod, X, Y, Z) :- Z is X mod Y.
res(rem, X, Y, Z) :- Z is X rem Y.
in_res(Op, X, Y, L, H) :- res(Op, X, Y, Z), Z >= L, Z =< H.
wrong(Op, Y, L, H, M) :-
    member(Op-Y, [(mod)-3, (mod)-(-4), (rem)-3, (rem)-(-4)]), A is abs(Y)-1,
    ( Op == (rem) -> Lo is -A, Hi = A ; Y > 0 -> Lo = 0, Hi = A ; Lo is -A, Hi = 0 ),
    between(Lo, Hi, L), between(L, Hi, H), between(-9, 9, M),
    ( between(M, 20, X), in_res(Op, X, Y, L, H) -> true ; X = none ),
    ( between(0, 29, D), P is M-D, in_res(Op, P, Y, L, H) -> true ; P = none ),
    \+ ( up(Op, Y, L, H, M, X), down(Op, Y, L, H, M, P) ).
:- \+ wrong(_, _, _, _, _).

% A/B in a reified constraint is undefined, too, if A or B is
:- findall(Y-B, ( Y in 0..2, B #<==> (Y / (-1 // 0) #> -5), label([Y,B]) ), L), L == [0-0, 1-0, 2-0].
:- findall(Y-Z-B, ( [Y,Z] ins 0..1, B #<==> (Y / (1 // Z) #> -5), label([Y,Z,B]) ), L), L == [0-0-0, 0-1-1, 1-0-0, 1-1-1].
:- findall(X-B, ( X in 4..8, B #<==> (X / (20 / X) #= 1), label([X,B]) ), L), L == [4-0, 5-0, 6-0, 7-0, 8-0].
:- findall(X-B, ( X in 1..3, B #<==> ((1 / X) / 1 #= 1), label([X,B]) ), L), L == [1-1, 2-0, 3-0].
