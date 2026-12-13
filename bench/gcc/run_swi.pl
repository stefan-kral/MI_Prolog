% SWI-Prolog:  swipl run_swi.pl   dann  ?- quick.  bzw.  ?- main.
% Nicht-interaktiv:  swipl -g main -t halt run_swi.pl
:- use_module(library(clpfd)).
:- use_module(library(lists)).

cpu_ms(T) :- statistics(cputime, S), T is round(S*1000).

:- ensure_loaded(gcc_bench).
