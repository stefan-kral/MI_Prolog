% -*- prolog -*-
% Arithmetic in clause bodies (is/2 and the comparisons): the JIT compiles
% them to direct calls of the evaluator's functions.  jit_diff runs these
% interpreted and jitted; the results (and the errors) must be the same.

:- use_module(library(lists)).
:- use_module(library(between)).

ar(X, Y, Z, R) :- R is X + Y * Z - (X // 2) mod 3.
ar_f(X, Y, R) :- R is X / Y + sqrt(abs(X)) - float(Y) ** 2.
ar_mixed(X, Y, R) :- R is max(X, Y) + min(X, 2.5) * sign(Y) - truncate(X).
ar_bits(X, Y, R) :- R is (X << 3) >> 1 /\ Y \/ xor(X, Y) + \ X.
ar_big(X, R) :- R is X * X * X - 1 + 2 ^ 70.
ar_pow(X, Y, R) :- R is X ^ Y.
ar_misc(X, R) :- R is gcd(X, 12) + lcm(X, 4) + X rem 7 + X div 3 + abs(-X).
ar_un(X, R) :- R is -X + (+X) + round(X / 3) + ceiling(X / 7) + floor(X / 5).
ar_trig(X, R) :- R is sin(X) + cos(X) + atan2(X, 2) + exp(0) + log(X) + pi.
ar_expr(E, R) :- R is E + 1.                       % E bound to an expression at run time
ar_cmp(X, Y, R) :- ( X + 1 < Y * 2 -> R = lt ; X =:= Y -> R = eq ; R = other ).
ar_cmp_f(X, Y, R) :- ( X / 2 >= Y -> R = ge ; R = lt ).
ar_cmps(X, Y, R) :- findall(C, ( member(C, [lt,gt,le,ge,eq,ne]), ar_c(C, X, Y) ), R).
ar_c(lt, X, Y) :- X < Y.
ar_c(gt, X, Y) :- X > Y.
ar_c(le, X, Y) :- X =< Y.
ar_c(ge, X, Y) :- X >= Y.
ar_c(eq, X, Y) :- X =:= Y.
ar_c(ne, X, Y) :- X =\= Y.
ar_lhs(X, R) :- ( 3 is X + 1 -> R = yes ; R = no ).
ar_lhsf(X, R) :- ( 3.0 is X + 1 -> R = yes ; R = no ).

% the small-integer fast paths (Jit.z_add, ...) at the edges of an OCaml int
% (max_int = 4611686018427387903 on 64 bits): overflow goes to Zarith
z_add(X, Y, R) :- R is X + Y.
z_sub(X, Y, R) :- R is X - Y.
z_mul(X, Y, R) :- R is X * Y.
z_neg(X, R) :- R is -X.
z_divs(X, Y, [Q, D, R, M]) :- Q is X // Y, D is X div Y, R is X rem Y, M is X mod Y.
z_gd2(X, R) :- X mod 2 =:= 0, !, R = even.           % a guard with mod
z_gd2(_, odd).
z_gd(X, Y, R) :- X =< Y, !, R = le.               % a guard clause
z_gd(_, _, gt).

try(G, R) :- catch((G -> R = ok(G) ; R = failed), E, (E = error(F, _) -> R = error(F) ; R = ball(E))).

:- try(ar(10, 3, 4, R), T), T == ok(ar(10,3,4,20)).
:- try(ar(10, 3.0, 4, R), T), T == ok(ar(10,3.0,4,20.0)).
:- try(ar_f(9, 2, R), T), T = ok(ar_f(_,_,R)), float(R).
:- try(ar_mixed(7, -3, R), T), T == ok(ar_mixed(7,-3,R)).          % truncate/1 of an integer: as it is (not ISO)
:- try(ar_mixed(7.5, -3, R), T), T == ok(ar_mixed(7.5,-3,-2.0)).
:- try(ar_bits(5, 12, R), T), T == ok(ar_bits(5,12,7)).
:- try(ar_big(12345678901, R), T), T = ok(ar_big(_,R)), R > 2^70.
:- try(ar_pow(2, 100, R), T), T = ok(ar_pow(2,100,R)), R =:= 2^100.
:- try(ar_pow(0, 3, R), T), T == ok(ar_pow(0,3,0)).
:- try(ar_pow(2, -1, _), T), T = error(_).
:- try(ar_pow(2.0, -1, R), T), T == ok(ar_pow(2.0,-1,0.5)).
:- try(ar_misc(30, R), T), T = ok(_).
:- try(ar_un(17, R), T), T = ok(_).
:- try(ar_trig(2, R), T), T = ok(_).
:- try(ar_expr(3*4-2, R), T), T == ok(ar_expr(3*4-2,11)).
:- try(ar_expr(pi, R), T), T = ok(_).
:- try(ar_expr(foo, _), T), T == error(type_error(evaluable, foo/0)).
:- try(ar_expr(_, _), T), T == error(instantiation_error).
:- try(ar(a, 1, 1, _), T), T == error(type_error(evaluable, a/0)).
:- try(ar(10, _, 1, _), T), T == error(instantiation_error).
:- try(ar(10, 0, 1, _), T), T = ok(_).
:- try(ar_f(1, 0, _), T), T = error(_).
:- try(ar_misc(0, R), T), T == ok(ar_misc(0,12)).
:- try(ar_bits(1.0, 2, _), T), T = error(type_error(integer, _)).
:- try(ar_cmp(1, 2, R), T), T == ok(ar_cmp(1,2,lt)).
:- try(ar_cmp(5, 5, R), T), T == ok(ar_cmp(5,5,lt)).
:- try(ar_cmp(9, 5, R), T), T == ok(ar_cmp(9,5,other)).
:- try(ar_cmp(a, 5, _), T), T == error(type_error(evaluable, a/0)).
:- try(ar_cmp(5, 5.0, R), T), T == ok(ar_cmp(5,5.0,lt)).
:- try(ar_cmp_f(9, 4, R), T), T == ok(ar_cmp_f(9,4,ge)).
:- try(ar_cmps(1, 2, R), T), T == ok(ar_cmps(1,2,[lt,le,ne])).
:- try(ar_cmps(2.0, 2, R), T), T == ok(ar_cmps(2.0,2,[le,ge,eq])).
:- try(ar_cmps(12345678901234567890, 1, R), T), T == ok(ar_cmps(12345678901234567890,1,[gt,ge,ne])).
:- try(ar_lhs(2, R), T), T == ok(ar_lhs(2,yes)).
:- try(ar_lhs(2.0, R), T), T == ok(ar_lhs(2.0,no)).
:- try(ar_lhsf(2.0, R), T), T == ok(ar_lhsf(2.0,yes)).
:- try(ar_lhsf(2, R), T), T == ok(ar_lhsf(2,no)).
:- try(z_add(4611686018427387903, 1, R), T), T == ok(z_add(4611686018427387903,1,4611686018427387904)).
:- try(z_add(-4611686018427387904, -1, R), T), T == ok(z_add(-4611686018427387904,-1,-4611686018427387905)).
:- try(z_add(4611686018427387904, -1, R), T), T == ok(z_add(4611686018427387904,-1,4611686018427387903)).
:- try(z_add(-3, 5, R), T), T == ok(z_add(-3,5,2)).
:- try(z_sub(-4611686018427387904, 1, R), T), T == ok(z_sub(-4611686018427387904,1,-4611686018427387905)).
:- try(z_sub(4611686018427387903, -1, R), T), T == ok(z_sub(4611686018427387903,-1,4611686018427387904)).
:- try(z_sub(0, -4611686018427387904, R), T), T == ok(z_sub(0,-4611686018427387904,4611686018427387904)).
:- try(z_sub(4611686018427387904, 1, R), T), T == ok(z_sub(4611686018427387904,1,4611686018427387903)).
:- try(z_sub(3, 5, R), T), T == ok(z_sub(3,5,-2)).
:- try(z_neg(-4611686018427387904, R), T), T == ok(z_neg(-4611686018427387904,4611686018427387904)).
:- try(z_neg(4611686018427387903, R), T), T == ok(z_neg(4611686018427387903,-4611686018427387903)).
:- try(z_neg(-4611686018427387905, R), T), T == ok(z_neg(-4611686018427387905,4611686018427387905)).
:- try(z_mul(1073741823, 1073741823, R), T), T == ok(z_mul(1073741823,1073741823,1152921502459363329)).
:- try(z_mul(1073741824, 1073741824, R), T), T == ok(z_mul(1073741824,1073741824,1152921504606846976)).
:- try(z_mul(-1073741824, 1073741824, R), T), T == ok(z_mul(-1073741824,1073741824,-1152921504606846976)).
:- try(z_mul(3037000499, 3037000499, R), T), T == ok(z_mul(3037000499,3037000499,9223372030926249001)).
:- try(z_mul(4611686018427387903, 2, R), T), T == ok(z_mul(4611686018427387903,2,9223372036854775806)).
:- try(z_mul(-4611686018427387904, -1, R), T), T == ok(z_mul(-4611686018427387904,-1,4611686018427387904)).
:- try(z_mul(-7, 6, R), T), T == ok(z_mul(-7,6,-42)).
:- try(ar_cmps(4611686018427387903, 4611686018427387904, R), T),
   T == ok(ar_cmps(4611686018427387903,4611686018427387904,[lt,le,ne])).
:- try(ar_cmps(-4611686018427387904, -4611686018427387905, R), T),
   T == ok(ar_cmps(-4611686018427387904,-4611686018427387905,[gt,ge,ne])).
:- try(ar_cmps(-4611686018427387904, -4611686018427387904, R), T),
   T == ok(ar_cmps(-4611686018427387904,-4611686018427387904,[le,ge,eq])).
:- try(ar_cmps(4611686018427387904, 4611686018427387904, R), T),
   T == ok(ar_cmps(4611686018427387904,4611686018427387904,[le,ge,eq])).
:- findall(R, (member(X-Y, [1-2, 2-1, 4611686018427387903-4611686018427387904,
                             4611686018427387904-4611686018427387903, 5-5.0, 5.5-5]),
               z_gd(X, Y, R)), L), L == [le, gt, le, gt, le, gt].
:- try(z_gd(a, 1, _), T), T == error(type_error(evaluable, a/0)).
% both_z_fit_int: a small and a big integer are not both small (engine fix)
:- 4611686018427387903 < 4611686018427387904, 1 < 4611686018427387904,
   -4611686018427387904 > -4611686018427387905, \+ 4611686018427387903 >= 4611686018427387904.
:- findall(X, between(4611686018427387902, 4611686018427387905, X), L),
   L == [4611686018427387902, 4611686018427387903, 4611686018427387904, 4611686018427387905].
:- findall(X, between(-4611686018427387905, -4611686018427387903, X), L),
   L == [-4611686018427387905, -4611686018427387904, -4611686018427387903].
% //, div, rem, mod: every sign, zero, the overflow min_int // -1, big operands
:- try(z_divs(7, 2, R), T), T == ok(z_divs(7,2,[3,3,1,1])).
:- try(z_divs(-7, 2, R), T), T == ok(z_divs(-7,2,[-3,-4,-1,1])).
:- try(z_divs(7, -2, R), T), T == ok(z_divs(7,-2,[-3,-4,1,-1])).
:- try(z_divs(-7, -2, R), T), T == ok(z_divs(-7,-2,[3,3,-1,-1])).
:- try(z_divs(6, 3, R), T), T == ok(z_divs(6,3,[2,2,0,0])).
:- try(z_divs(-6, 3, R), T), T == ok(z_divs(-6,3,[-2,-2,0,0])).
:- try(z_divs(0, 5, R), T), T == ok(z_divs(0,5,[0,0,0,0])).
:- try(z_divs(1, 7, R), T), T == ok(z_divs(1,7,[0,0,1,1])).
:- try(z_divs(-1, 7, R), T), T == ok(z_divs(-1,7,[0,-1,-1,6])).
:- try(z_divs(-4611686018427387904, -1, R), T), T == ok(z_divs(-4611686018427387904,-1,[4611686018427387904,4611686018427387904,0,0])).
:- try(z_divs(-4611686018427387904, 1, R), T), T == ok(z_divs(-4611686018427387904,1,[-4611686018427387904,-4611686018427387904,0,0])).
:- try(z_divs(4611686018427387903, -1, R), T), T == ok(z_divs(4611686018427387903,-1,[-4611686018427387903,-4611686018427387903,0,0])).
:- try(z_divs(-4611686018427387904, 2, R), T), T == ok(z_divs(-4611686018427387904,2,[-2305843009213693952,-2305843009213693952,0,0])).
:- try(z_divs(1180591620717411303429, 7, R), T), T == ok(z_divs(1180591620717411303429,7,[168655945816773043347,168655945816773043347,0,0])).
:- try(z_divs(-1180591620717411303429, 7, R), T), T == ok(z_divs(-1180591620717411303429,7,[-168655945816773043347,-168655945816773043347,0,0])).
:- try(z_divs(7, 1180591620717411303429, R), T), T == ok(z_divs(7,1180591620717411303429,[0,0,7,7])).
:- try(z_divs(1180591620717411303429, -1180591620717411303429, R), T), T == ok(z_divs(1180591620717411303429,-1180591620717411303429,[-1,-1,0,0])).
:- try(z_divs(4611686018427387903, 4611686018427387903, R), T), T == ok(z_divs(4611686018427387903,4611686018427387903,[1,1,0,0])).
:- try(z_divs(7, 0, _), T), T == error(evaluation_error(zero_divisor)).
:- try(z_divs(4611686018427387904, 0, _), T), T == error(evaluation_error(zero_divisor)).
:- try(z_divs(7.0, 2, _), T), T == error(type_error(integer, 7.0)).
:- try(z_divs(a, 2, _), T), T == error(type_error(evaluable, a/0)).
:- try(z_divs(_, 2, _), T), T == error(instantiation_error).
:- findall(R, (member(X, [4, 7, -4, -7, 4611686018427387904, 4611686018427387905]), z_gd2(X, R)), L),
   L == [even, odd, even, odd, even, odd].
:- try(z_gd2(2.0, _), T), T == error(type_error(integer, 2.0)).
% integer_rounding_function describes //: it truncates
:- current_prolog_flag(integer_rounding_function, toward_zero), -7 // 2 =:= -3, 7 // -2 =:= -3.
