:- use_module(library(lists)).
%  current_prolog_flag/2 enumerates the flags in alphabetical order;
%  set_prolog_flag/2 knows a flag name only exactly.

:- findall(F, current_prolog_flag(F, _), Fs), sort(Fs, Fs).
:- findall(F, current_prolog_flag(F, _), Fs), Fs = [argv|_].
:- findall(F, current_prolog_flag(F, _), Fs), append(_, [jit_big_head|Rest], Fs), memberchk(legacy_char_classification, Rest).
% `bug' is part of `debug', but no flag
:- catch(set_prolog_flag(bug, on), error(E, _), true), E == domain_error(prolog_flag, bug).
:- catch(set_prolog_flag(unknown, x), error(E, _), true), E == domain_error(flag_value, unknown+x).

% trace_lib_imports: full, brief (the default), off
:- current_prolog_flag(trace_lib_imports, V), V == brief.
:- set_prolog_flag(trace_lib_imports, full), current_prolog_flag(trace_lib_imports, V), V == full,
   set_prolog_flag(trace_lib_imports, off), current_prolog_flag(trace_lib_imports, W), W == off,
   set_prolog_flag(trace_lib_imports, brief).
:- catch(set_prolog_flag(trace_lib_imports, on), error(E, _), true),
   E == domain_error(flag_value, trace_lib_imports+on).
