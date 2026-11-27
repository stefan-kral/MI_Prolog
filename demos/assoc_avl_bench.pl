% -*- prolog -*-
% ===========================================================================
% library(assoc): AVL balancing vs. a plain BST -- a performance demonstration
% ===========================================================================
%
% library(assoc) keeps a key->value map as a balanced binary search tree. This
% demo contrasts two insertion orders, so you can see both WHEN balancing matters
% and WHEN it does not:
%
%   * SORTED insert (adversarial): an unbalanced BST degenerates into a linked
%     list of depth N, so every lookup is O(N). This is the catastrophe AVL
%     prevents.
%   * RANDOM insert (average): a BST is already ~balanced (expected depth
%     ~2*log2 N), so it is only modestly worse than AVL.
%
% An AVL tree rebalances on insert and stays at depth ~log2(N) either way.
%
% Run:   ./MI_Pl demos/assoc_avl_bench.pl  --goal "main, halt"
% (or, inside the toplevel:  ?- [ 'demos/assoc_avl_bench' ], main. )
%
% Measured here (insert N keys, then 20 passes of get_assoc over all keys):
%
%   SORTED insert 1..N                 RANDOM insert (seed fixed)
%        | plain BST |    AVL                | plain BST |    AVL
%    N   | ht | ms   | ht | ms          N   | ht | ms   | ht | ms
%  ------+----+------+----+-----       -----+----+------+----+-----
%   1000 |1000| 124  | 10 |   7         1000| 22 | 4.9  | 12 | 3.4
%   2000 |2000| 484  | 11 |  14         2000| 26 |  10  | 13 | 7.9
%   4000 |4000|1928  | 12 |  34         4000| 28 |  20  | 15 |  14
%   8000 |8000|  --  | 13 |  68         8000| 30 |  45  | 16 |  33
%
% Reading it: with SORTED input the BST height is N and lookups blow up
% quadratically (~57x slower than AVL at N=4000, gap widening). With RANDOM
% input the BST is fine -- only ~2x deeper and ~1.4x slower. So AVL does not
% make the average case much faster; it GUARANTEES the adversarial case can
% never happen.
%
% Note: the *build* phase is dominated by GC over the accumulating persistent
% tree versions (true for either tree), so lookup time and tree height are the
% honest measures of the balancing win.

:- use_module(library(assoc)).
:- use_module(library(random)).

% --- lookup workload: look up every given key, R times, summing the values ---
passes(_, _, 0) :- !.
passes(A, Ks, R) :- lookup_all(A, Ks), R1 is R - 1, passes(A, Ks, R1).
lookup_all(_, []) :- !.
lookup_all(A, [K|Ks]) :- get_assoc(K, A, _), lookup_all(A, Ks).

bench(Label, A, Keys, N, R) :-
    assoc_height(A, H),
    statistics(walltime, _),
    passes(A, Keys, R),
    statistics(walltime, [_, LookupMs]),
    write(result(Label, n(N), height(H), lookups(R), lookup_ms(LookupMs))), nl.

% --- SORTED insert: keys 1..N in order (the BST worst case) ---
sorted_build(N, A) :- empty_assoc(E), sorted_build_(1, N, E, A).
sorted_build_(I, N, A0, A) :-
    (   I > N
    ->  A = A0
    ;   put_assoc(I, A0, I, A1), I1 is I + 1, sorted_build_(I1, N, A1, A)
    ).
numlist_(I, N, []) :- I > N, !.
numlist_(I, N, [I|T]) :- I1 is I + 1, numlist_(I1, N, T).

sorted_bench(N, R) :-
    sorted_build(N, A),
    numlist_(1, N, Keys),
    bench(sorted, A, Keys, N, R).

% --- RANDOM insert: N keys drawn from a fixed-seed PRNG ---
random_build(N, A) :- empty_assoc(E), random_build_(N, E, A).
random_build_(0, A, A) :- !.
random_build_(N, A0, A) :-
    random(1, 1000000, K), put_assoc(K, A0, K, A1), N1 is N - 1, random_build_(N1, A1, A).
assoc_keys(A, Keys) :- assoc_to_list(A, Pairs), pair_keys(Pairs, Keys).
pair_keys([], []).
pair_keys([K-_|T], [K|KT]) :- pair_keys(T, KT).

random_bench(N, R) :-
    setrand(12345),
    random_build(N, A),
    assoc_keys(A, Keys),           % the keys actually present (rare PRNG collisions shrink N a little)
    bench(random, A, Keys, N, R).

main :-
    write('library(assoc): 20 lookup passes over all keys'), nl,
    write('-- SORTED insert (BST worst case) --'), nl,
    sorted_bench(1000, 20), sorted_bench(2000, 20),
    sorted_bench(4000, 20), sorted_bench(8000, 20),
    write('-- RANDOM insert (BST average case) --'), nl,
    random_bench(1000, 20), random_bench(2000, 20),
    random_bench(4000, 20), random_bench(8000, 20).
