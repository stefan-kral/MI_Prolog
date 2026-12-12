%  N queens with tuples_in/2 -- benchmark contributed by Stefan Kral
%  (2026-12-12).  Every pair of queens is constrained by a table: the
%  allowed pairs of rows for two queens D columns apart (variant tab), or
%  arithmetically (variant arith, for comparison).  Changes for the
%  collection: comments and identifiers in English.
%
%  ?- all(queens_tab, 8, Count).        % Count = 92

:- use_module(library(clpz)).
:- use_module(library(lists)).
:- use_module(library(between)).

% the allowed pairs for two queens D columns apart
allowed(N, D, Ts) :-
    findall([A,B], ( between(1, N, A), between(1, N, B),
                     A =\= B, abs(A-B) =\= D ), Ts).

% variant tab: tuples_in/2
queens_tab(N, Qs) :-
    length(Qs, N), Qs ins 1..N,
    pairs(Qs, N, tab).

% variant arith: arithmetic constraints
queens_arith(N, Qs) :-
    length(Qs, N), Qs ins 1..N,
    pairs(Qs, N, arith).

pairs([], _, _).
pairs([Q|Qs], N, M) :- pairs_(Qs, Q, 1, N, M), pairs(Qs, N, M).

pairs_([], _, _, _, _).
pairs_([Q|Qs], Q0, D, N, M) :-
    constr(M, Q0, Q, D, N),
    D1 is D + 1,
    pairs_(Qs, Q0, D1, N, M).

constr(tab, Q0, Q, D, N)   :- allowed(N, D, Ts), tuples_in([[Q0,Q]], Ts).
constr(arith, Q0, Q, D, _) :- Q0 #\= Q, abs(Q0 - Q) #\= D.

all(Variant, N, Count) :-
    G =.. [Variant, N, Qs],
    findall(Qs, (G, labeling([ff], Qs)), L),
    length(L, Count).
