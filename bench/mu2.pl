% -*- prolog -*-


data([m,u,i,i,u]).

rule1([i], [i,u]).
rule1([H|X], [H|Y]) :-
    rule1(X, Y).

concatenate([], X, X).
concatenate([A|B], X, [A|B1]) :-
    concatenate(B, X, B1).

rule2([m|X], [m|Y]) :- 
    append(X, X, Y).

rule3([i,i,i|X], [u|X]).
rule3([H|X], [H|Y]) :-
    rule3(X, Y).

rule4([u,u|X], X).
rule4([H|X], [H|Y]) :-
    rule4(X, Y).

rule(1, S, R) :- rule1(S, R).
rule(2, S, R) :- rule2(S, R).
rule(3, S, R) :- rule3(S, R).
rule(4, S, R) :- rule4(S, R).

theorem([m,i], _, [[a|[m,i]]]).
theorem(R, Depth, [[N|R]|P]) :-
%    succ(D,Depth),
    Depth > 0,
    D is Depth-1,
    theorem(S, D, P),
    rule(N, S, R).


benchmark(Data, Out) :-
    length(Data, Len),
    theorem(Data, Len, Out).
