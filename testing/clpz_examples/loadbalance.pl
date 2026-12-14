%  Load balancing with maximum/2 (as in SICStus): N jobs with given
%  durations (a linear congruential generator, seed 1) on K machines;
%  minimize the makespan, the largest machine load.  Variant maximum: the
%  global constraint maximum(Makespan, Loads); variant decomp: Makespan
%  #= max(...max(L1, L2)..., LK).  Symmetry: job 1 goes to machine 1.
%
%  ?- balance(maximum, 10, 3, M).

:- use_module(library(clpz)).
:- use_module(library(lists)).

lb_lcg(S0, S) :- S is (S0 * 1103515245 + 12345) mod 2147483648.

durations(0, _, []) :- !.
durations(N, S0, [D|Ds]) :-
    lb_lcg(S0, S), D is 1 + (S >> 16) mod 20,
    N1 is N - 1, durations(N1, S, Ds).

balance(Variant, N, K, M) :-
    durations(N, 1, Ds),
    length(Ms, N), Ms ins 1..K, Ms = [1|_],
    lb_loads(1, K, Ms, Ds, Loads),
    makespan(Variant, M, Loads),
    once(labeling([min(M)], Ms)).

lb_loads(I, K, _, _, []) :- I > K, !.
lb_loads(I, K, Ms, Ds, [L|Ls]) :-
    lb_on(Ms, I, Bs),
    scalar_product(Ds, Bs, #=, L),
    I1 is I + 1,
    lb_loads(I1, K, Ms, Ds, Ls).

lb_on([], _, []).
lb_on([M|Ms], I, [B|Bs]) :- B #<==> (M #= I), lb_on(Ms, I, Bs).

makespan(maximum, M, Loads) :- maximum(M, Loads).
makespan(decomp, M, [L|Ls]) :- lb_max(Ls, L, M).

lb_max([], E, M) :- M #= E.
lb_max([L|Ls], E, M) :- lb_max(Ls, max(E, L), M).
