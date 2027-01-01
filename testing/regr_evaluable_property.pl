% -*- prolog -*-
% evaluable_property/2, checked against what is/2 does.

:- use_module(library(lists)).

e(G, E) :- catch((G, fail), error(E0, _), true), E0 = E, !.
all(T, G, L) :- findall(T, G, L0), ( L0 == L -> true ; writeq(user_error, L0), nl(user_error), fail ).

:- all(P, evaluable_property(abs(_), P), [built_in, static, template(abs(number), number)]).
:- all(P, evaluable_property(pi, P), [built_in, static, template(pi, float)]).
:- all(A-R, evaluable_property(1 // 2, template(A, R)), [(integer // integer)-integer]).
:- all(T-R, evaluable_property(abs(_), template(abs(T), R)), [number-number]).
:- evaluable_property(foo:X, _) -> fail ; var(X).
:- evaluable_property(abs(_), built_in), evaluable_property(log(_), static), evaluable_property(log(_,_), static).
:- \+ evaluable_property(abs(_), (dynamic)), \+ evaluable_property(abs(_), foreign).
:- \+ evaluable_property(abs(_), template(_, float)), \+ evaluable_property(abs(_), template(sin(_), _)).
:- \+ evaluable_property(foo(_), _), \+ evaluable_property(abs, _), \+ evaluable_property(abs(_,_), _), \+ evaluable_property(pi(_), _).
:- e(evaluable_property(_, _), instantiation_error), e(evaluable_property(_, static), instantiation_error).
:- e(evaluable_property(1, _), type_error(callable, 1)).
:- e(evaluable_property(abs(_), 1), domain_error(evaluable_property, 1)).
:- e(evaluable_property(foo(_), foobar), domain_error(evaluable_property, foobar)).
:- e(evaluable_property(abs(_), template(_)), domain_error(evaluable_property, template(_))).

% all that is/2 knows (op1_fn, op2_fn, EVAL_Other_cases in MI_Pl.mlp)
known(0, [pi, e, epsilon]).
known(1, [+, -, \, abs, acos, acosh, asin, asinh, atan, atanh, ceiling, cos, cosh, exp, float,
          float_fractional_part, float_integer_part, floor, log, log10, log2, lsb, msb, popcount,
          round, rational, rationalize, numerator, denominator, sign, sin, sinh, sqrt, tan, tanh, truncate]).
known(2, [*, **, +, -, /, //, /\, <<, >>, \/, ^, atan2, copysign, div, gcd, lcm, log, max, min,
          mod, rem, xor, rdiv, rationalize, round]).

% values that every function takes, of the type of the argument
arg(integer, 1).  arg(float, 1.0).  arg(number, 1).  arg(number, 1.0).
arg(rational, 1).  arg(rational, 1r2).
type(X, T) :- ( integer(X) -> T = integer ; float(X) -> T = float ; T = rational ).
fits(T, T).
fits(_, number).
fits(integer, rational).
args([], []).
args([T|Ts], [X|Xs]) :- arg(T, X), args(Ts, Xs).
wrong([integer|_], 1.0).
wrong([float|_], 1).

value(log(_,1), _) :- !.               % base 1, atanh(1): undefined
value(log(_,1.0), _) :- !.
value(log(1,_), _) :- !.
value(log(1.0,_), _) :- !.
value(atanh(_), _) :- !.
value(E, V) :- X is E, type(X, T), fits(T, V), !.
value(E, V) :- writeq(user_error, E-V), nl(user_error), fail.

check(N, F) :-
    functor(G, F, N),
    evaluable_property(G, template(T, V)), T =.. [F|Ts],
    \+ ( args(Ts, Xs), E =.. [F|Xs], \+ value(E, V) ),
    ( wrong(Ts, W) -> length(Ws, N), maplist(=(W), Ws), E1 =.. [F|Ws],
                      Ts = [T1|_], e(_ is E1, type_error(T1, W))
    ; true ),
    !.
check(N, F) :- writeq(user_error, F/N), nl(user_error), fail.
:- \+ ( known(N, Fs), member(F, Fs), \+ check(N, F) ).
% a value of type number is of both types, depending on the arguments
:- \+ ( known(N, Fs), N > 0, member(F, Fs), functor(G, F, N), evaluable_property(G, template(T, number)),
        \+ member(F, [/, **]),             % of integers: float, unless the flag prefer_rationals is on
        T =.. [_|Ts],
        \+ ( arg(integer, I), length(Ts, N), findall(I, member(_, Ts), Is), E1 =.. [F|Is], X1 is E1, integer(X1),
             arg(float, R), findall(R, member(_, Ts), Rs), E2 =.. [F|Rs], X2 is E2, float(X2) ) ).
