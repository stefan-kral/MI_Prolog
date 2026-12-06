% -*- prolog -*-
% Registration consistency: every Semidet/Det entry of a built-in or library
% predicate names its positional OCaml function (plSx__f_a, plDx__f_a); the
% JIT calls it directly when the name resolves with the right type
% (otherwise it falls back to the array form).  jit_positional_bad/1 lists
% the names that do not resolve -- registration slips: missing export in the
% library's signature, wrong module or function name.  Expected: none.
%
% Also: det built-ins on the fast path (no frame of their own) run in the
% module of the clause, not of its caller (ctx_in).

:- use_module(library(answer_sequences)).
:- use_module(library(assoc)).
:- use_module(library(atoms)).
:- use_module(library(atts)).
:- use_module(library(between)).
:- use_module(library(blackboard)).
:- use_module(library(compat)).
:- use_module(library(file_systems)).
:- use_module(library(floats)).
:- use_module(library(gc)).
:- use_module(library(ints)).
:- use_module(library(lists)).
:- use_module(library(mutable)).
:- use_module(library(pairs)).
:- use_module(library(random)).
:- use_module(library(samsort)).
:- use_module(library(si)).
:- use_module(library(stars)).
:- use_module(library(system)).
:- use_module(library(termio)).
:- use_module(library(terms)).
:- use_module(library(time)).
:- use_module(library(timeout)).
:- use_module(library(types)).
:- use_module(library(clpz)).

:- jit_positional_bad(L), ( L == [] -> true ; write(bad_positional_names(L)), nl, fail ).

% det/semidet built-ins in a loop (jitted: positional calls)
:- dynamic(fact/1).
add_facts(0) :- !.
add_facts(N) :- assertz(fact(N)), N1 is N - 1, add_facts(N1).
:- retractall(fact(_)), add_facts(100), findall(X, fact(X), Xs), length(Xs, 100), Xs = [100|_].

mut_loop(M, 0) :- !, get_mutable(V, M), V == 1000.
mut_loop(M, N) :- get_mutable(V, M), V1 is V + 1, update_mutable(V1, M), N1 is N - 1, mut_loop(M, N1).
:- create_mutable(0, M), mut_loop(M, 1000).

% update_mutable/2 undone on backtracking
mut_bt(M, R) :- ( update_mutable(x, M), fail ; get_mutable(R, M) ).
:- create_mutable(a, M), mut_bt(M, R), R == a.

% the module a det built-in runs in: the clause's (m1), not the caller's (user)
:- m1:assertz((add_in_m1(X) :- assertz(m1_fact(X)), true)).
:- m1:add_in_m1(7), m1:m1_fact(7), \+ catch(user:m1_fact(7), _, fail).
call_m1(X) :- m1:add_in_m1(X), true.
:- call_m1(8), m1:m1_fact(8), \+ catch(user:m1_fact(8), _, fail).
