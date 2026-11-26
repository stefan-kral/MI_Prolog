% with if-then-else instead of !/0.
% this is a version of `crypt.pl`, somewhat stratified!

sum2(ARG1,ARG2,ARG3,ARG4) :-
    (  ARG1 = [A | AL], ARG2 = [B | BL], ARG3 = Carry, ARG4 = [C | CL]
    -> X is (A + B + Carry),
       C is X mod 10,
       NewCarry is X // 10,
       sum2(AL, BL, NewCarry, CL)
    ;  ARG1 = [], ARG2 = BL, ARG3 = 0, ARG4 = BL
    -> true
    ;  ARG1 = AL, ARG2 = [], ARG3 = 0, ARG4 = AL
    -> true
    ;  ARG1 = [], ARG2 = [B | BL], ARG3 = Carry, ARG4 = [C | CL]
    -> X is B + Carry,
       NewCarry is X // 10,
       C is X mod 10,
       sum2([], BL, NewCarry, CL)
    ;  ARG1 = [A | AL], ARG2 = [], ARG3 = Carry, ARG4 = [C | CL]
    -> X is A + Carry,
       NewCarry is X // 10,
       C is X mod 10,
       sum2([], AL, NewCarry, CL)
    ;  ARG1 = [], ARG2 = [], ARG3 = Carry, ARG4 = [Carry]
    ).

sum2(AL, BL, CL) :-
	sum2(AL, BL, 0, CL).


mult([], _, Carry, [C, Cend]) :-
	C is Carry mod 10,
	Cend is Carry // 10.
mult([A | AL], D, Carry, [B | BL] ) :-
	X is A * D + Carry,
	B is X mod 10,
	NewCarry is X // 10,
	mult(AL, D, NewCarry, BL).

mult(AL, D, BL) :- mult(AL, D, 0, BL).


zero([]).
zero([0 | L]) :- zero(L).

odd(1).
odd(3).
odd(5).
odd(7).
odd(9).

even(0).
even(2).
even(4).
even(6).
even(8).

lefteven(2).
lefteven(4).
lefteven(6).
lefteven(8).

crypt(Out) :-
	odd(A), even(B), even(C), even(E),
	mult([C, B, A], E, [I, H, G, F | X]),
 	lefteven(F), odd(G), even(H), even(I), lefteven(D), zero(X),
	mult([C, B, A], D, [L, K, J | Y]),
	lefteven(J), odd(K), even(L), zero(Y),
	sum2([I, H, G, F], [0, L, K, J], [P, O, N, M | Z]),
    odd(M), odd(N), even(O), even(P), zero(Z),
    Out = t(A, B, C, D, E, F, G, H, I, J, K, L, M, N, O, P).
	% write(' '), write(A), write(B), write(C), nl,
	% write('  '), write(D), write(E), nl,
	% write(F), write(G), write(H), write(I), nl,
	% write(J), write(K), write(L), nl,
	% write(M), write(N), write(O), write(P), nl.

benchmark(_Data, Out) :-
	crypt(Out).

data(_).
