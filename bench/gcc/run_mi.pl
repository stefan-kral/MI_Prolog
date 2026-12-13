% MI_Prolog (from the repository directory):
%   ./MI_Pl.opt --goal "['bench/gcc/run_mi'], main, halt"
:- use_module(library(clpz)).
:- use_module(library(lists)).
:- use_module(library(between)).

cpu_ms(T) :- statistics(runtime, [T,_]).

:- ensure_loaded('bench/gcc/gcc_bench.pl').   % MI: ensure_loaded/1 adds no .pl
