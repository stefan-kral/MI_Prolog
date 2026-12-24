% driver for bench/jit_bench.sh: print the first result, then time N runs
:- set_prolog_flag(double_quotes, codes).   % the benchmarks are DEC-10 era
:- use_module(library(between)).
:- use_module(library(lists)).
:- use_module(library(compat)).    % name/2 (flatten)
jit_drv_run(N) :-
    data(D), ( benchmark(D, R0) -> true ; R0 = 'FAILED' ),
    write(result), write(' '), writeq(R0), nl,
    statistics(runtime, [T0,_]),
    ( between(1, N, _), data(D1), (benchmark(D1, _) -> true), fail ; true ),   % fresh data: zebra binds it
    statistics(runtime, [T1,_]),
    T is T1 - T0, write(time_ms(T)), nl.
