%  Workshop assignment with nvalue/2 -- after a benchmark Stefan Kral had
%  from another session (2026-12-13; this is a re-implementation from its
%  description).  N participants, M workshops; everyone names 3 wishes and
%  attends one of them; friends attend the same workshop.  A workshop takes
%  place if at least one participant attends it: as many as possible
%  should, so maximize K with nvalue(K, Xs) and labeling([max(K)], Xs).
%  Variant decomp: a reified decomposition instead of nvalue/2.  Instances
%  are reproducible: a linear congruential generator with a seed.
%
%  ?- workshops(nvalue, 20, 12, 1, K).

:- use_module(library(clpz)).
:- use_module(library(lists)).

% the generator: S -> S'
lcg(S0, S) :- S is (S0 * 1103515245 + 12345) mod 2147483648.

% a number in 1..M from the state
lcg_in(M, S0, S, X) :- lcg(S0, S), X is 1 + (S >> 16) mod M.

% three distinct wishes in 1..M
wishes(M, S0, S, [A,B,C]) :-
    lcg_in(M, S0, S1, A),
    other(M, [A], S1, S2, B),
    other(M, [A,B], S2, S, C).

other(M, Taken, S0, S, X) :-
    lcg_in(M, S0, S1, Y),
    (  memberchk(Y, Taken) -> other(M, Taken, S1, S, X)
    ;  X = Y, S = S1
    ).

all_wishes(0, _, S, S, []) :- !.
all_wishes(N, M, S0, S, [W|Ws]) :-
    wishes(M, S0, S1, W),
    N1 is N - 1,
    all_wishes(N1, M, S1, S, Ws).

% up to N // 5 friend pairs I-J (I < J, everyone in at least one pair)
% with a wish in common
friends(N, Wss, S0, Ps) :-
    P is N // 5,
    friends_(P, N, Wss, S0, 0, [], Ps).

friends_(0, _, _, _, _, _, []) :- !.
friends_(_, _, _, _, 1000, _, []) :- !.
friends_(P, N, Wss, S0, Tries, Used, Ps) :-
    lcg_in(N, S0, S1, I), lcg_in(N, S1, S2, J),
    nth1(I, Wss, WI), nth1(J, Wss, WJ),
    (  I < J, \+ memberchk(I, Used), \+ memberchk(J, Used),
       member(W, WI), memberchk(W, WJ)
    -> Ps = [I-J|Ps1], P1 is P - 1,
       friends_(P1, N, Wss, S2, 0, [I,J|Used], Ps1)
    ;  Tries1 is Tries + 1,
       friends_(P, N, Wss, S2, Tries1, Used, Ps)
    ).

instance(N, M, Seed, Wss, Ps) :-
    all_wishes(N, M, Seed, S, Wss),
    friends(N, Wss, S, Ps).

model(Variant, N, M, Seed, K, Xs) :-
    instance(N, M, Seed, Wss, Ps),
    length(Xs, N),
    maplist(attend, Xs, Wss),
    maplist(together(Xs), Ps),
    count(Variant, M, K, Xs).

attend(X, [A,B,C]) :- X in A \/ B \/ C.

together(Xs, I-J) :- nth1(I, Xs, XI), nth1(J, Xs, XJ), XI #= XJ.

count(nvalue, _, K, Xs) :- nvalue(K, Xs).
count(decomp, M, K, Xs) :-
    ws_upto(1, M, Ws),
    maplist(takes_place(Xs), Ws, Bs),
    sum(Bs, #=, K).

takes_place(Xs, W, B) :-
    maplist(attends(W), Xs, As),
    sum(As, #=, S),
    B #<==> (S #>= 1).           % B: someone attends workshop W

attends(W, X, A) :- A #<==> (X #= W).

ws_upto(L, H, []) :- L > H, !.
ws_upto(L, H, [L|Ls]) :- L1 is L + 1, ws_upto(L1, H, Ls).

workshops(Variant, N, M, Seed, K) :-
    model(Variant, N, M, Seed, K, Xs),
    once(labeling([max(K)], Xs)).
