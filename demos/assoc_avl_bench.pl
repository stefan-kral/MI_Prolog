% -*- prolog -*-
% ===========================================================================
% library(assoc): AVL balancing vs. a plain BST -- a performance demonstration
% ===========================================================================
%
% library(assoc) keeps a key->value map as a balanced binary search tree. The
% worst case for an *un*balanced BST is inserting keys in SORTED order: the tree
% degenerates into a linked list of depth N, so every lookup is O(N). An AVL
% tree rebalances on insert and stays at depth ~log2(N), so lookups are O(log N).
%
% Run:   ./MI_Pl demos/assoc_avl_bench.pl  --goal "main, halt"
% (or, inside the toplevel:  ?- [ 'demos/assoc_avl_bench' ], main. )
%
% Measured here (sorted insert 1..N, then 20 passes of get_assoc over all keys):
%
%        |   plain BST (before)    |      AVL (after)
%    N    | height |  lookup (ms)  | height |  lookup (ms)
%  -------+--------+---------------+--------+--------------
%   1000  |   1000 |      124      |   10   |      7
%   2000  |   2000 |      484      |   11   |     14
%   4000  |   4000 |     1928      |   12   |     34
%   8000  |   8000 |      --       |   13   |     68
%  16000  |  16000 |      --       |   14   |    154
%
% BST lookups grow ~4x per doubling of N (quadratic total: O(N) per lookup);
% AVL lookups grow ~2x (near-linear total: O(log N) per lookup). At N=4000 the
% AVL map answers the same lookups ~57x faster, and the gap keeps widening.
%
% Note: the *build* phase is dominated here by GC over the accumulating
% persistent tree versions (true for either tree), so lookup time and tree
% height are the honest measures of the balancing win.

:- use_module(library(assoc)).

% build an assoc by inserting the keys 1..N (with value = key) in SORTED order
% -- the degenerate case for an unbalanced BST. (if-then-else keeps it
% deterministic, so intermediate trees are not pinned by choice points.)
build(N, A) :- empty_assoc(E), build_(1, N, E, A).
build_(I, N, A0, A) :-
    (   I > N
    ->  A = A0
    ;   put_assoc(I, A0, I, A1), I1 is I + 1, build_(I1, N, A1, A)
    ).

% look up every key 1..N and sum the values (R times, to amplify the cost)
passes(_, _, 0, S, S) :- !.
passes(A, N, R, S0, S) :-
    sumget(A, 1, N, 0, P), S1 is S0 + P, R1 is R - 1, passes(A, N, R1, S1, S).
sumget(_, I, N, S, S) :- I > N, !.
sumget(A, I, N, S0, S) :-
    get_assoc(I, A, V), S1 is S0 + V, I1 is I + 1, sumget(A, I1, N, S1, S).

bench(N, R) :-
    build(N, A),
    assoc_height(A, H),
    statistics(walltime, _),
    passes(A, N, R, 0, _),
    statistics(walltime, [_, LookupMs]),
    write(result(n(N), height(H), lookups(R, N), lookup_ms(LookupMs))), nl.

main :-
    write('library(assoc) -- sorted insert, then 20 lookup passes:'), nl,
    bench(1000, 20),
    bench(2000, 20),
    bench(4000, 20),
    bench(8000, 20).
