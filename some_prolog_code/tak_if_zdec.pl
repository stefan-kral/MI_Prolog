
%:- ensure_loaded(harness).

% :- use_module(library(ints)).

data(triple(18, 12, 6)).

benchmark(triple(X, Y, Z), Out) :-
	tak(X, Y, Z, Out).

tak(X,Y,Z,A) :-
    (  X =< Y
    -> Z = A
    ;% X > Y,
       z_dec(X,X1), % X1 is X - 1,
       tak(X1,Y,Z,A1),
       z_dec(Y,Y1), % Y1 is Y - 1,
       tak(Y1,Z,X,A2),
       z_dec(Z,Z1), % Z1 is Z - 1,
       tak(Z1,X,Y,A3),
       tak(A1,A2,A3,A)
    ).

