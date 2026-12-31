% (2026-12-31) random/3: every number of a range of any size, each as likely.
% Ranges above 2^48 had gaps, near 2^62 small numbers were more likely, and
% 2^2000 was a crash (Z.Overflow).
:- use_module(library(random)).
:- use_module(library(between)).
:- use_module(library(lists)).

% 6000 numbers, one third each (2000 +- 36; 8 sigma)
thirds(N) :-
    findall(D, (between(1, 6000, _), random(0, N, X), D is X*3//N), L), msort(L, M),
    clumped(M, [0-A,1-B,2-C]), A > 1700, B > 1700, C > 1700.
:- setrand(20261231), thirds(3), thirds(3145728), thirds(3298534883328).
:- N is 3*2^60, thirds(N).
:- N is 3*2^62, thirds(N).
:- N is 3*2^200, thirds(N).

% no gaps: the low bits vary, too
low_bits(E) :- N is 2^E+1, findall(B, (between(1, 1000, _), random(0, N, X), B is X /\ 7), L), sort(L, [0,1,2,3,4,5,6,7]).
:- low_bits(47), low_bits(48), low_bits(49), low_bits(61), low_bits(62), low_bits(63), low_bits(1000).

in_range(Lo, Hi) :- \+ ( between(1, 200, _), random(Lo, Hi, X), \+ ( integer(X), Lo =< X, X < Hi ) ).
:- in_range(-3, 3), in_range(5, 6), N is 2^2000, M is -N, in_range(M, N), K is N+2, in_range(N, K).
:- L is 2^48, H is L+1, in_range(0, L), in_range(0, H), I is 2^62-1, in_range(0, I), J is -(2^62), in_range(J, I).
% all of a small range far out
:- L is 2^100, H is L+3, findall(D, (between(1, 200, _), random(L, H, X), D is X-L), Ds), sort(Ds, [0,1,2]).
:- \+ random(3, 3, _), \+ random(3, 2, _), N is 2^100, \+ random(N, N, _), \+ random(N, 0, _).
:- catch((random(a, b, _), fail), error(E, _), true), E == type_error(integer, a).
:- setrand(5), N is 2^300, random(0, N, X), setrand(5), random(0, N, Y), X == Y.
