% A generic benchmark harness

cputime(T) :-
	statistics(runtime, [T, _]).

dobench(Count) :-
	data(Data),
	repeat(Count),
	(benchmark(Data, _Result) -> true),
	fail.
dobench(_).

dummy(_,_).

dodummy(Count) :-
	data(List),
	repeat(Count),
	dummy(List,_),
	fail.
dodummy(_).


bench(Count) :-
	cputime(T0),
	dodummy(Count),
	cputime(T1),
	dobench(Count),
	cputime(T2),
	Time is (T2-T1)-(T1-T0),
	format('~|~t~d~8+ iterations taking ~|~t~d~6+ msec~n', [Count,Time]).

runtime_entry(start) :-
	bench(1000).


%repeat(_N).
%repeat(N) :-%
%	N > 1,
%	N1 is N - 1,
%	repeat(N1).

