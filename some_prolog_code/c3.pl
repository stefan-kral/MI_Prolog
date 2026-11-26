% with if-then-else instead of !/0.
% this is a version of `crypt.pl`, somewhat stratified!

sum2(ARG1,ARG2,ARG3,ARG4) :-
    (  ARG1 = [A | AL], ARG2 = [B | BL], ARG3 = Carry
    -> z_z_sum(A,B,AB),
       z_z_sum(AB,Carry,X), % X is (A + B + Carry),
       z_mod10(X,C), %C is X mod 10,
       z_div10(X,NewCarry), % NewCarry is X // 10,
       ARG4 = [C | CL],
       sum2(AL, BL, NewCarry, CL)
    ;  ARG1 = [], ARG2 = BL, ARG3 = 0, ARG4 = BL
    -> true
    ;  ARG1 = AL, ARG2 = [], ARG3 = 0, ARG4 = AL
    -> true
    ;  ARG1 = [], ARG2 = [B | BL], ARG3 = Carry
    -> z_z_sum(B,Carry,X), % X is B + Carry,
       z_div10(X,NewCarry), % is X // 10,
       z_mod10(X,C),        % is X mod 10,
       ARG4 = [C | CL],
       sum2([], BL, NewCarry, CL)
    ;  ARG1 = [A | AL], ARG2 = [], ARG3 = Carry
    -> z_z_sum(A,Carry,X), % X is A + Carry,
       z_div10(X,NewCarry), % is X // 10,
       z_mod10(X,C),        % is X mod 10,
       ARG4 = [C | CL],
       sum2([], AL, NewCarry, CL)
    ;  ARG1 = [], ARG2 = [], ARG3 = Carry, ARG4 = [Carry]
    ).

sum2(AL, BL, CL) :-
	sum2(AL, BL, 0, CL).


mult([], _, Carry, Lst) :-
	z_mod10(Carry,C),    % C is Carry mod 10,
	z_div10(Carry,Cend), % ,CCend is Carry // 10,
        Lst = [C, Cend].
mult([A | AL], D, Carry, Lst) :-
    z_z_prod(A,D,AD), % AD is A*D,
    z_z_sum(AD,Carry,X), % X is A * D + Carry,
	z_mod10(X,B), % B is X mod 10,
	z_div10(X,NewCarry), % NewCarry is X // 10,
        Lst = [B | BL] ,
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
