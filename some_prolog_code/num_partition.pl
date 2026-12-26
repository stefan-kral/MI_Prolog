:- use_module(library(clpz)).
:- use_module(library(lambda)).

x_squared(X,Sq) :- Sq is X*X.

partition(N, Xs) :-
    length(Xs, N),
    Xs ins 0..1,
    Xs = [1|_],              % Symmetrie: 1 liegt in Hälfte A
    numlist(1, N, Is),
    maplist(x_squared, Is, Qs),
    2*H #= N,
    4*S #= N*(N+1),
    12*T #= N*(N+1)*(2*N+1),
    sum(Xs, #=, H),          % gleich viele Elemente
    scalar_product(Is, Xs, #=, S),
    scalar_product(Qs, Xs, #=, T).

half(Xs, As) :-
    findall(I, nth1(I, Xs, 1), As).



%%%
/*
with SWI

7 ?- time(findall(t,(partition(8,Xs), label(Xs), half(Xs,As)),Ns)),length(Ns,N).
% 19,595 inferences, 0.002 CPU in 0.002 seconds (99% CPU, 8215933 Lips)
Ns = [t],
N = 1.

8 ?- time(findall(t,(partition(12,Xs), label(Xs), half(Xs,As)),Ns)),length(Ns,N).
% 258,431 inferences, 0.018 CPU in 0.019 seconds (98% CPU, 14048981 Lips)
Ns = [t],
N = 1.

9 ?- time(findall(t,(partition(16,Xs), label(Xs), half(Xs,As)),Ns)),length(Ns,N).
% 3,654,623 inferences, 0.136 CPU in 0.138 seconds (99% CPU, 26859391 Lips)
Ns = [t, t, t, t, t, t, t],
N = 7.

10 ?- time(findall(t,(partition(20,Xs), label(Xs), half(Xs,As)),Ns)),length(Ns,N).
% 52,743,947 inferences, 1.633 CPU in 1.647 seconds (99% CPU, 32293939 Lips)
Ns = [t, t, t, t, t, t, t, t, t|…],
N = 24.

11 ?- time(findall(t,(partition(24,Xs), label(Xs), half(Xs,As)),Ns)),length(Ns,N).
% 774,035,357 inferences, 23.773 CPU in 23.967 seconds (99% CPU, 32559287 Lips)
Ns = [t, t, t, t, t, t, t, t, t|…],
N = 296.

12 ?- time(findall(t,(partition(28,Xs), label(Xs), half(Xs,As)),Ns)),length(Ns,N).
% 11,488,367,294 inferences, 350.855 CPU in 351.900 seconds (100% CPU, 32743923 Lips)
Ns = [t, t, t, t, t, t, t, t, t|…],
N = 1443.

*/

