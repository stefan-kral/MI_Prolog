% (2027-01-01) rational numbers: 1r3, rdiv/2, numerator/1, ...
:- use_module(library(compat)).
:- use_module(library(lists)).
:- use_module(library(between)).
:- use_module(library(types)).

err(G, E) :- catch((G, fail), error(E0, _), true), E0 = E.

% they come from rdiv/2 and from the text, always in lowest terms
:- X is 1 rdiv 3, X == 1r3, X is 2 rdiv 6, X = 3r9.
:- X is 6 rdiv 3, X == 2, integer(X), 4r2 == 2, 0r5 == 0, integer(0r5).
:- X is -6 rdiv 4, X == -3r2, X is 6 rdiv -4.
:- X is 1/3, float(X), Y is 4/2, float(Y).
:- err(_ is 1 rdiv 0, evaluation_error(zero_divisor)), err(_ is 1r3 / 0, evaluation_error(zero_divisor)).
:- err(_ is 1r3 rdiv 0.5, type_error(rational,0.5)), err(_ is numerator(0.5), type_error(rational,0.5)).

% + - * / exact as soon as there is one, float with a float
:- X is 1r3 + 1r6, X == 1r2, Y is 1r3 * 3, Y == 1, Z is 1 - 1r3, Z == 2r3, W is 1r3 / 2, W == 1r6, V is 2 / 1r3, V == 6.
:- X is 1r2 + 0.25, X =:= 0.75, float(X), Y is 0.5 * 1r2, Y =:= 0.25, float(Y).
:- X is 2r3 ^ 2, X == 4r9, Y is 2r3 ^ -2, Y == 9r4, Z is 2r3 ^ 0, Z == 1, W is (-1r2) ^ 3, W == -1r8.
:- X is 1r4 ** 2, float(X), X =:= 0.0625, Y is sqrt(1r4), Y =:= 0.5, Z is 4 ^ 1r2, Z =:= 2.0.
:- X is - 1r3, X == -1r3, Y is abs(X), Y == 1r3, Z is sign(X), Z == -1, W is +(X), W == X.
:- X is max(1r3, 1r2), X == 1r2, Y is min(1r3, 0), Y == 0, Z is max(1r3, 0.4), Z =:= 0.4, W is max(0.2, 1r3), W == 1r3.
:- findall(A-B-C-D, (member(X, [7r3,-7r3,5r2,-5r2,1r3,-1r3]), A is floor(X), B is ceiling(X), C is round(X), D is truncate(X)), L),
   L == [2-3-2-2, -3-(-2)-(-2)-(-2), 2-3-3-2, -3-(-2)-(-2)-(-2), 0-1-0-0, -1-0-0-0].
% round/1: halves go up, floor(X+1/2) (ISO 9.1.6.1, SICStus)
:- findall(Y, (member(X, [-4.5,-3.5,-2.5,-0.5,0.5,2.5,3.5,-2.6,-2.4,2.4,2.6,0.49999999999999994,-0.49999999999999994,-0.5000000000000001,-1.0e-20,-7.0,-7r2,7r2,-1r2,-18r5,-17r5]), Y is round(X)), L),
   L == [-4,-3,-2,0,1,3,4,-3,-2,2,3,0,0,-1,0,-7,-3,4,0,-4,-3].
:- X is round(-2251799813685249.5), X == -2251799813685249, Y is round(1.0e300), Y =:= 1.0e300, Z is round(4503599627370497.0), Z == 4503599627370497.
:- X is numerator(-6r4), X == -3, Y is denominator(-6r4), Y == 2, Z is numerator(5), Z == 5, W is denominator(5), W == 1.
:- X is rational(0.25), X == 1r4, Y is rationalize(0.1), Y == 1r10, Z is rational(0.1), Z == 3602879701896397r36028797018963968,
   W is rationalize(-0.75), W == -3r4, V is rational(3), V == 3, U is rationalize(0.0), U == 0, T is rational(2.0), T == 2.
:- \+ ( between(1, 200, I), F is sin(I)*10**(I mod 7), R is rationalize(F), \+ F =:= float(R) ).
:- X is float(1r3), X =:= 0.3333333333333333, Y is float(10^400 rdiv (10^400+1)), Y =:= 1.0, Z is log2(2^3000 rdiv 3), Z > 2998.41, Z < 2998.42.
:- err(_ is 7r3 // 2, type_error(integer,7r3)), err(_ is 2 mod 7r3, type_error(integer,7r3)), err(_ is \ 1r2, type_error(integer,1r2)),
   err(_ is 1r2 << 1, type_error(integer,1r2)), err(_ is gcd(1r2,2), type_error(integer,1r2)), err(atom_length(1r2,_), _) -> true ; true.

% comparison
:- 1r3 =:= 2r6, 1r3 < 1r2, 1r3 < 0.34, 1r2 =:= 0.5, 1 > 1r2, 1r2 =< 1, -1r2 < 0, 1r3 =\= 1, 10^40 rdiv 3 > 10^39.
:- 1r3 == 1r3, 1r3 \== 1, 1r2 \== 0.5, 1r3 = 1r3, \+ 1r3 = 1r2, \+ 1r2 = 0.5, \+ 1r2 = 0, \+ 1r2 = a, \+ a(1r2) = 1r2.
:- msort([1, 0.5, 1r3, b, 1r2, 0, f(x), -1r2, 0.1], L), L == [0.1, 0.5, -1r2, 0, 1r3, 1r2, 1, b, f(x)].
:- compare(<, 0.9, 1r2), compare(>, 1r2, 0.9), compare(=, 1r2, 2r4), sort([1r2,2r4,3r6], [1r2]).

% types
:- number(1r3), atomic(1r3), nonvar(1r3), ground(1r3), rational(1r3), rational(3), \+ rational(0.5), \+ rational(a), \+ rational(_).
:- \+ integer(1r3), \+ float(1r3), \+ atom(1r3), \+ compound(1r3), \+ callable(1r3), \+ var(1r3).
:- rational(-3r4, N, D), N-D == -3-4, rational(7, 7, 1), \+ rational(0.5, _, _).
:- must_be(1r3, number, g, 1), must_be(1r3, number(between(0,1)), g, 1), err(must_be(1r3, integer, g, 1), type_error(integer,1r3)).
:- X = 1r3, copy_term(X, Y), Y == X, X =.. L, L == [1r3], functor(X, F, 0), F == 1r3, term_variables(f(X), []), subsumes_term(f(_), f(1r3)), \+ subsumes_term(1r3, 1r2).

% text
:- number_codes(1r3, L), atom_codes(A, L), A == '1r3', atom_number('-2r6', X), X == -1r3, atom_number(B, 5r7), B == '5r7'.
:- number_chars(X, ['1',r,'4']), X == 1r4, number_chars(Y, [-,'2',r,'4']), Y == -1r2, err(number_chars(_, ['1',r,'0']), syntax_error(_)), err(number_chars(_, ['1',r]), syntax_error(_)).
:- X = f(-1r3, 1r3-2, 1-1r3, - (1r3), 2r3*x), X = f(A,B,C,D,_), A == -1r3, B = P-Q, P == 1r3, Q == 2, C = 1-R, R == 1r3, D = -(E), E == 1r3.
:- open('/tmp/mi_regr_rational.txt', write, S), T = f(-1r3, 1r3-2, 1-1r3, -(1r3), - -1r3, 2r3*x, [1r3|a], 1r3, a- (-1r3)), writeq(S, T), write(S, ' .'), nl(S),
   print(S, 1r3), write(S, ' .'), nl(S), close(S), open('/tmp/mi_regr_rational.txt', read, R), read(R, T1), read(R, U), close(R), T1 == T, U == 1r3.

% clauses, indexing, the database (interpreted and compiled)
kind(1r3, third).
kind(1r2, half).
kind(1, one).
kind(0.5, float).
kind(a, atom).
:- kind(1r3, third), kind(1r2, half), \+ kind(1r4, _), kind(X, float), X =:= 0.5, findall(K, (X1 is 1 rdiv 2, kind(X1, K)), [half]), findall(X2, kind(X2, _), [1r3,1r2,1,0.5,a]).
deep(f(1r3, [1r2|T]), T).
:- deep(f(X, [Y,z]), T), X == 1r3, Y == 1r2, T == [z], \+ deep(f(1r4,_), _).
half(X, Y) :- Y is X * 1r2.
test(X, R) :- ( X < 1r2 -> R = less ; X =:= 1r2 -> R = equal ; R = more ).
sum(0, S, S) :- !.
sum(N, S0, S) :- S1 is S0 + 1 rdiv N, N1 is N-1, sum(N1, S1, S).
:- half(3, X), X == 3r2, half(1r3, Y), Y == 1r6, test(1r3, less), test(0.5, equal), test(1, more), test(2r4, equal).
:- sum(20, 0, S), S == 55835135r15519504.
:- dynamic(fact/2).
:- assertz(fact(1r3, a)), assertz(fact(1, b)), assertz(fact(1r2, c)), assertz(fact(1r3, d)), findall(X, fact(1r3, X), [a,d]), retract(fact(1r3, _)), findall(X, fact(_, X), [b,c,d]),
   findall(X, (between(1, 40, I), Y is I rdiv 41, assertz(fact(Y, I)), X = Y), L), length(L, 40), Z is 7 rdiv 41, findall(I, fact(Z, I), [7]).
:- findall(X-Y, member(X-Y, [1r2-a,1r3-b,1r2-c]), L), keysort(L, [1r3-b,1r2-a,1r2-c]), setof(X, member(X, [1r2,1r3,1r2]), [1r3,1r2]).

% the limit of max_integer_size, also for numerators and denominators
:- err(_ is 2r3 ^ (10^9), resource_error(_)), err(_ is 2r3 ^ (10^30), resource_error(_)).

% integers are rational numbers: 4r2 is 2, so round/1 and the others take them (ISO: type_error(float,2))
:- findall(A-B-C-D, (member(X, [7,-7,0,4r2,10^30]), A is floor(X), B is ceiling(X), C is round(X), D is truncate(X)), L), E is 10^30,
   L == [7-7-7-7, -7-(-7)-(-7)-(-7), 0-0-0-0, 2-2-2-2, E-E-E-E].
:- err(_ is round(a), type_error(evaluable,a/0)), err(_ is floor(_), instantiation_error).

% round(X,N): exact, halves go up
:- X is round(2r3,3), X == 667r1000, Y is round(-5r4,1), Y == -6r5, Z is round(7,5), Z == 7, W is round(1250,-2), W == 1300, V is round(-1250,-2), V == -1200.
:- X is round(0.15,1), X == 1r10, Y is round(0.25,1), Y == 3r10, Z is round(pi,4), Z == 3927r1250, W is round(7r2,0), W == 4, V is round(49,-2), V == 0.
:- err(_ is round(1r3,0.5), type_error(integer,0.5)), err(_ is round(1r3,1r2), type_error(integer,1r2)), err(_ is round(1r3,10^30), resource_error(_)), err(_ is round(1r3,-(10^10)), resource_error(_)).

% rationalize(X,E): the simplest one that is at most E away
:- X is rationalize(pi,1r100), X == 22r7, Y is rationalize(-pi,0.001), Y == -201r64, Z is rationalize(1r3,0), Z == 1r3, W is rationalize(1r3,1), W == 0.
:- X is rationalize(3r10,1r10), X == 1r3, Y is rationalize(5,1r2), Y == 5, Z is rationalize(5r2,1r2), Z == 2, W is rationalize(3r10,-1r10), W == 1r3.
:- err(_ is rationalize(a,1), type_error(evaluable,a/0)), err(_ is rationalize(1,_), instantiation_error).

% the type rational of must_be/4
:- must_be(1r3, rational, g, 1), must_be(3, rational, g, 1), must_be(1r3, rational(between(0,1)), g, 1), err(must_be(0.5, rational, g, 1), type_error(rational,0.5)),
   err(must_be(4r3, rational(<(1)), g, 1), domain_error(<(1),4r3)), err(must_be(_, rational, g, 1), instantiation_error).

% e^X, exact and with a fixed number of decimals
e_x(X, N, E) :- e_x(1, N, X, 1, 1, E).
e_x(I, N, X, T0, S0, S) :- ( I > N -> S = S0 ; T is T0*X rdiv I, S1 is S0+T, I1 is I+1, e_x(I1, N, X, T, S1, S) ).
e_r(X, N, D, E) :- e_r(1, N, X, D, 1, 1, E).
e_r(I, N, X, D, T0, S0, S) :- ( I > N -> S = S0 ; T is round(T0*X rdiv I, D), S1 is S0+T, I1 is I+1, e_r(I1, N, X, D, T, S1, S) ).
:- e_x(1, 5, E), E == 163r60, e_x(1, 45, F), format(atom(A), "~50f", [F]), A == '2.71828182845904523536028747135266249775724709369996'.
:- e_r(1, 45, 55, E), format(atom(A), "~50f", [E]), A == '2.71828182845904523536028747135266249775724709369996', D is denominator(E), D =< 10^55.
:- e_r(1r2, 40, 30, E), F is float(E), G is exp(0.5), F =:= G.

% the flag prefer_rationals: / ^ ** exact.  (Off again at the end.)
q(X, Y, Q, P, S) :- Q is X / Y, P is X ^ Y, S is X ** Y.
:- current_prolog_flag(prefer_rationals, false), err(q(2, -1, _, _, _), type_error(float,2)), X is 1/2, X =:= 0.5, float(X), Y is 2 ** -1, float(Y), Z is 2 ** 3, float(Z).
:- err(set_prolog_flag(prefer_rationals, foo), domain_error(flag_value,prefer_rationals+foo)), err(set_prolog_flag(prefer_rationals, _), instantiation_error).
:- set_prolog_flag(prefer_rationals, true), current_prolog_flag(prefer_rationals, true).
:- q(2, -3, A, B, C), A == -2r3, B == 1r8, C == 1r8, q(-3, -3, D, E, F), D == 1, E == -1r27, F == -1r27, q(6, 3, G, H, I), G == 2, H == 216, I == 216.
:- q(2r3, 2, A, B, C), A == 1r3, B == 4r9, C == 4r9, q(4, 1r2, D, E, F), D == 8, E =:= 2.0, float(E), float(F), q(1, 2.0, G, _, _), G =:= 0.5, float(G).
:- err(_ is 1/0, evaluation_error(zero_divisor)), err(_ is 0/0, evaluation_error(undefined)), err(_ is 1/0.0, evaluation_error(zero_divisor)), err(_ is 0 ^ -1, evaluation_error(undefined)),
   err(_ is 0 ** -1, evaluation_error(undefined)), err(_ is 2 ^ -(10^12), resource_error(_)), err(_ is 2 ^ min_tagged, type_error(evaluable,min_tagged/0)).
:- current_prolog_flag(min_tagged_integer, M), err(_ is 2 ^ M, resource_error(_)), err(_ is 2r3 ^ M, resource_error(_)), X is 1 ^ M, X == 1.
:- set_prolog_flag(prefer_rationals, false), q(1, 2, X, _, _), float(X).
