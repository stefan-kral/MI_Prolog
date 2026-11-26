% A generic benchmark harness -*- prolog -*- 
:- use_module(library(terms)).

runtime_entry(start) :-
    bench(1000).

bench(Count) :-
    cputime(T0),
    dodummy(Count),
    cputime(T1),
    dobench(Count),
    cputime(T2),
    Time is (T2-T1)-(T1-T0),

    data(Data),
    (  benchmark(Data, Result)
    -> terms:term_size(Result, ResultSize),
       (  ResultSize < 100
       -> numbervars(Result,0,_),
          writeq(data_result(Data,Result))
       ;  open('/tmp/result.pl',write,S,[type(text)]),
          writeq(S,Result),nl(S),
          close(S),
          writeq(data_resultSize(Data,ResultSize))
       ),
       nl
    ;  writeq(test_failed(Data)),nl,halt
    ),

    write(count_time(Count,Time)),nl.
%	format('~|~t~d~8+ iterations taking ~|~t~d~6+ msec~n', [Count,Time]).

dobench(Count) :-
    data(Data),
    repeat(Count),
    (benchmark(Data, _Result) -> true),
    fail.
dobench(_).

dodummy(Count) :-
    data(List),
    repeat(Count),
    dummy(List,_),
    fail.
dodummy(_).

dummy(_,_).

/*
repeat(_N).
repeat(N) :-
	N > 1,
	N1 is N - 1,
	repeat(N1).
*/
cputime(T) :-
    statistics(runtime, [T, _]).

