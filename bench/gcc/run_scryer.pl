% Scryer Prolog:  scryer-prolog run_scryer.pl   dann  ?- quick.  bzw.  ?- main.
% Nicht-interaktiv:  scryer-prolog -g main -g halt run_scryer.pl
:- use_module(library(clpz)).
:- use_module(library(lists)).
:- use_module(library(format)).
:- use_module(library(between)).

cpu_ms(T) :- '$cpu_now'(S), T is round(S*1000).

:- initialization(consult(gcc_bench)).
