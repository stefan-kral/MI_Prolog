%  (2026-12-21) The evaluable functors added in 28e85f0: e/0, log2/1,
%  lsb/1, popcount/1, sinh/1, cosh/1, tanh/1, copysign/2, log/2 (and log/1,
%  log2/1, log/2 of integers beyond the float range) --
%  values, types and errors, interpreted and jitted (ev_all/0 runs once
%  before and once after mi_jit:compile_all).  Floats compared to 1e-12 (relative).

:- use_module(library(lists)).

close_to(X, Y) :- float(X), abs(X - Y) =< 1.0e-12 * max(1.0, abs(Y)).

ok(G, Expected) :-
    catch(( G = (X is _), call(G) ), E, (write(unexpected(G, E)), nl, fail)),
    (   integer(Expected) -> X == Expected
    ;   close_to(X, Expected)
    ->  true
    ;   write(wrong(G, got(X), expected(Expected))), nl, fail
    ).
er(G, F) :-
    catch(( call(G), write(no_error(G)), nl, fail ), error(E, _),
          ( subsumes_term(F, E) -> true ; write(wrong_error(G, E)), nl, fail )).

% one predicate per kind of check, so mi_jit:compile_all compiles the expressions
ev_e     :- ok(X is e, 2.718281828459045), ok(Y is e * 2, 5.43656365691809),
            X > 2.718281828459, Y > 5.4.
ev_log2  :- ok(_ is log2(8), 3.0), ok(_ is log2(1), 0.0), ok(_ is log2(0.5), -1.0),
            ok(_ is log2(2^100), 100.0), ok(_ is log2(1024.0), 10.0),
            er(_ is log2(0), evaluation_error(undefined)),
            er(_ is log2(-1), evaluation_error(undefined)),
            er(_ is log2(a), type_error(evaluable, a/0)).
ev_lsb   :- ok(_ is lsb(8), 3), ok(_ is lsb(1), 0), ok(_ is lsb(12), 2),
            ok(_ is lsb(2^100), 100), ok(_ is lsb(3 * 2^70), 70),
            er(_ is lsb(0), domain_error(not_less_than_one, 0)),
            er(_ is lsb(-4), domain_error(not_less_than_one, -4)),
            er(_ is lsb(1.0), type_error(integer, 1.0)).
ev_msb   :- ok(_ is msb(8), 3), ok(_ is msb(1), 0), ok(_ is msb(15), 3), ok(_ is msb(2^100), 100),
            er(_ is msb(0), domain_error(not_less_than_one, 0)),
            er(_ is msb(-4), domain_error(not_less_than_one, -4)),
            er(_ is msb(1.0), type_error(integer, 1.0)).
ev_popcount :-
            ok(_ is popcount(7), 3), ok(_ is popcount(0), 0), ok(_ is popcount(255), 8),
            ok(_ is popcount(2^100 - 1), 100), ok(_ is popcount(2^100), 1),
            er(_ is popcount(-1), domain_error(not_less_than_zero, -1)),
            er(_ is popcount(1.0), type_error(integer, 1.0)).
ev_hyp   :- ok(_ is sinh(0), 0.0), ok(_ is sinh(1), 1.1752011936438014),
            ok(_ is sinh(-1.0), -1.1752011936438014),
            ok(_ is cosh(0), 1.0), ok(_ is cosh(1), 1.5430806348152437),
            ok(_ is tanh(0), 0.0), ok(_ is tanh(1), 0.7615941559557649), ok(_ is tanh(1000), 1.0),
            er(_ is sinh(1000), evaluation_error(float_overflow)),
            er(_ is cosh(1000), evaluation_error(float_overflow)).
ev_copysign :-
            ok(_ is copysign(2, -0.0), -2.0), ok(_ is copysign(2, 0.0), 2.0),
            ok(_ is copysign(-2.5, 1), 2.5), ok(_ is copysign(2, -3), -2.0),
            X is copysign(0, -1), X == -0.0,
            er(_ is copysign(a, 1), type_error(evaluable, a/0)).
ev_log   :- ok(_ is log(8), 2.0794415416798357), ok(_ is log(e), 1.0),
            ok(_ is log(2^2000), 1386.2943611198906),
            er(_ is log(0), evaluation_error(undefined)),
            er(_ is log(-1), evaluation_error(undefined)),
            er(_ is log(0.0), evaluation_error(undefined)).
% log(B, X): ln X / ln B, as SWI and Trealla
ev_log_2 :- ok(_ is log(2, 8), 3.0), ok(_ is log(10, 1000), 3.0),
            ok(_ is log(2.0, 0.5), -1.0), ok(_ is log(2, 1), 0.0),
            ok(_ is log(2, 2^2000), 2000.0), ok(_ is log(10, 10^400), 400.0),
            ok(_ is log2(2^2000), 2000.0),
            er(_ is log(1, 8), evaluation_error(zero_divisor)),
            er(_ is log(1, 1), evaluation_error(undefined)),
            er(_ is log(2, 0), evaluation_error(undefined)),
            er(_ is log(0, 8), evaluation_error(undefined)),
            er(_ is log(2, -8), evaluation_error(undefined)),
            er(_ is log(-2, 8), evaluation_error(undefined)).

ev_all :- ev_e, ev_log2, ev_lsb, ev_msb, ev_popcount, ev_hyp, ev_copysign, ev_log, ev_log_2.

:- ev_all.
:- mi_jit:compile_all, ev_all.
