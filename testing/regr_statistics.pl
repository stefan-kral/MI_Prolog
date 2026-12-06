% -*- prolog -*-
% statistics/2: [Total, SinceLast] in whole milliseconds (integers, also for
% values below 10ms -- they used to be floats), cputime in seconds (float),
% unknown keys raise domain_error(statistics_key, Key)

:- use_module(library(lists)).

ints([A, B]) :- integer(A), integer(B), A >= 0, B >= 0.

:- statistics(runtime, X), ints(X).
:- statistics(total_runtime, X), ints(X).
:- statistics(walltime, X), ints(X).
:- statistics(cputime, X), float(X), X >= 0.0.
:- statistics(runtime, [T0, _]), statistics(runtime, [T1, D]), T is T1 - T0, integer(T), T >= 0, integer(D).
:- statistics(walltime, [W0, _]), statistics(walltime, [W1, D]), D =:= W1 - W0.
:- catch(statistics(foo, _), error(E, _), true), E == domain_error(statistics_key, foo).
:- catch(statistics(_, _), _, fail) -> true ; true.
:- findall(K, statistics(K, _), Ks), memberchk(runtime, Ks), memberchk(walltime, Ks), memberchk(cputime, Ks).
:- statistics(runtime, [1, _]) -> true ; true.         % bound total: just a unification
