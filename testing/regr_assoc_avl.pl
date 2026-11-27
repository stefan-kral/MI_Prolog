% -*- prolog -*-
% library(assoc) is an AVL tree: inserting keys in sorted order (the worst case
% for a plain BST, which would reach depth N) must stay height-balanced
% (~log2 N), every key must remain retrievable, and ordering/replacement must
% hold. See demos/assoc_avl_bench.pl for the performance story.

:- use_module(library(assoc)).
:- use_module(library(random)).

bld(N, A) :- empty_assoc(E), bld_(1, N, E, A).
bld_(I, N, A0, A) :- ( I > N -> A = A0
                     ; put_assoc(I, A0, I, A1), I1 is I + 1, bld_(I1, N, A1, A) ).

all_present(I, N, _) :- I > N, !.
all_present(I, N, A) :- get_assoc(I, A, I), I1 is I + 1, all_present(I1, N, A).

% 1000 sorted inserts stay balanced: height <= 15 (log2(1000)~10; a BST would be 1000)
t_balanced    :- bld(1000, A), assoc_height(A, H), H < 15, assoc_size(A, 1000).
% every inserted key is still found (and maps to itself)
t_all_present :- bld(1000, A), all_present(1, 1000, A).
% re-putting a key replaces its value and does not grow the tree
t_replace     :- empty_assoc(E), put_assoc(k, E, 1, A1), put_assoc(k, A1, 2, A2),
                 get_assoc(k, A2, V), V == 2, assoc_size(A2, 1).
% list_to_assoc + assoc_to_list round-trips in key order
t_ordered     :- list_to_assoc([3-c, 1-a, 2-b], A), assoc_to_list(A, L), L == [1-a, 2-b, 3-c].
% min/max over the balanced tree
t_min_max     :- bld(1000, A), min_assoc(A, MinK, _), MinK == 1, max_assoc(A, MaxK, _), MaxK == 1000.
% RANDOM insert also stays tight: ~1000 random keys give height < 16 (an
% unbalanced BST would be ~22 for random order -- and ~1000 for sorted order).
rnd(0, A, A) :- !.
rnd(N, A0, A) :- random(1, 1000000, K), put_assoc(K, A0, K, A1), N1 is N - 1, rnd(N1, A1, A).
t_random_bal  :- setrand(777), empty_assoc(E), rnd(1000, E, A), assoc_height(A, H), H < 16.

:- t_balanced.
:- t_all_present.
:- t_replace.
:- t_ordered.
:- t_min_max.
:- t_random_bal.
