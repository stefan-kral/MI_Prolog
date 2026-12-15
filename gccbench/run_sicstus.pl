% SICStus Prolog mit CLP(Z) (https://github.com/triska/clpz):
%   clpz.pl in den Library-Pfad legen oder den Pfad unten anpassen.
%   sicstus -l run_sicstus.pl   dann  ?- quick.  bzw.  ?- main.
:- use_module(library(clpz)).
:- use_module(library(lists)).

cpu_ms(T) :- statistics(runtime, [T,_]).

:- ensure_loaded(gcc_bench).
