% -*- prolog -*-
% call_with_inference_limit/3 and call_with_depth_limit/3.
% Expected values follow SWI-Prolog; checks that depend on how many
% inferences a built-in costs (which differs between systems) use ranges.

:- use_module(library(lists)).
:- use_module(library(between)).

loop :- loop.
cnt(0) :- !.
cnt(N) :- N1 is N-1, cnt(N1).
p :- q.
q :- r.
r.
nat(0).
nat(N) :- nat(M), N is M+1.
gen(X) :- member(X, [1,2,3,4,5,6,7,8,9,10]), cnt(5).
forall_(C, A) :- \+ (C, \+ A).

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% call_with_inference_limit/3

% --- results -----------------------------------------------------------------
:- call_with_inference_limit(true, 10, R), R == !.
:- call_with_inference_limit(cnt(5), 100, R), R == !.
:- call_with_inference_limit(member(X, [1,2,3]), 10, R), X == 1, R == true.
:- findall(X-R, call_with_inference_limit(member(X,[1,2,3]), 10, R), L),
   L == [1-true, 2-true, 3-!].
:- \+ call_with_inference_limit(fail, 10, _).
:- call_with_inference_limit(loop, 1000, R), R == inference_limit_exceeded.
:- \+ call_with_inference_limit(true, 10, x).               % Result unified at exit

% --- exceeding undoes Goal's bindings and is deterministic -----------------
:- call_with_inference_limit((X = 1, loop), 1000, R), var(X), R == inference_limit_exceeded.
:- findall(R, call_with_inference_limit((member(_,[a,b]), loop), 100, R), L),
   L == [inference_limit_exceeded].

% --- counting: predicate calls and redos (backtracking into a choicepoint);
%     is/2, =/2 and other inline built-ins are free, as in SWI.  SWI counts
%     calls only, so its numbers are lower when clauses are retried. -------
:- call_with_inference_limit(p, 2, R), R == inference_limit_exceeded.   % p,q,r
:- call_with_inference_limit(p, 3, R), R == !.
:- call_with_inference_limit(cnt(100), 100, R), R == inference_limit_exceeded.
:- call_with_inference_limit(cnt(100), 1000, R), R == !.
:- call_with_inference_limit((X = 1, Y is X + 1, X \= Y), 5, R), R == !.  % (nearly) free
% loops driven by built-in generators are caught via their redos
:- call_with_inference_limit((repeat, fail), 10000, R), R == inference_limit_exceeded.
:- call_with_inference_limit((length(_, N), N > 1000000000), 10000, R), R == inference_limit_exceeded.
:- call_with_inference_limit(findall(X, between(1, 100000, X), _), 1000, R), R == inference_limit_exceeded.

% --- the budget is per solution (re-armed on backtracking into Goal) -------
:- findall(X-R, call_with_inference_limit(gen(X), 30, R), L), length(L, 10),
   last(L, 10-!).
:- findall(N, (call_with_inference_limit(nat(N), 50, R), (R == inference_limit_exceeded -> ! ; N >= 30 -> ! ; fail)), L),
   L = [N], integer(N), N >= 30.

% --- the continuation after a nondeterministic exit is not counted --------
:- call_with_inference_limit(member(X, [1,2]), 30, R), cnt(1000), X == 1, R == true.
:- call_with_inference_limit(true, 5, _), cnt(1000).

% --- nesting: the tighter limit applies; the innermost frame reports ------
:- call_with_inference_limit(call_with_inference_limit(loop, 100000, R1), 1000, R2),
   R1 == inference_limit_exceeded, R2 == !.
:- call_with_inference_limit(call_with_inference_limit(loop, 1000, R1), 100000, R2),
   R1 == inference_limit_exceeded, R2 == !.
% outer overrun: undoes the inner frame's Result binding as well
:- call_with_inference_limit((call_with_inference_limit(cnt(10), 1000, R1), loop), 100000, R2),
   var(R1), R2 == inference_limit_exceeded.
% the inner frames' consumption counts against the outer limit; the overrun is
% reported by the innermost active frame
:- call_with_inference_limit((call_with_inference_limit(cnt(10), 1000, A),
                              call_with_inference_limit(loop, 1000, B)), 200, R),
   A == !, B == inference_limit_exceeded, R == !.
:- call_with_inference_limit((call_with_inference_limit(cnt(10), 1000, A), loop), 200, R),
   var(A), R == inference_limit_exceeded.

% --- interaction with cut, catch/3, exceptions --------------------------------
:- call_with_inference_limit(member(X, [1,2,3]), 100, R), X == 2, !, R == true.
:- catch(call_with_inference_limit(throw(e), 100, _), E, true), E == e.
% the overrun is the exception inference_limit_exceeded: a catch/3 inside Goal
% with a matching catcher intercepts it (as in SWI); the recovery gets a grace
% of 1000 inferences, so a looping recovery is still stopped (SWI: runs forever)
:- call_with_inference_limit(catch(loop, E, true), 100, R), E == inference_limit_exceeded, R == !.
:- call_with_inference_limit(catch(loop, _, loop), 100, R), R == inference_limit_exceeded.
:- call_with_inference_limit(catch(loop, foo, true), 100, R), R == inference_limit_exceeded.
:- dynamic(cleaned/0).
:- retractall(cleaned),
   call_with_inference_limit(setup_call_cleanup(true, loop, assertz(cleaned)), 100, R),
   R == inference_limit_exceeded, retract(cleaned).    % Cleanup ran, outside the limit
:- \+ \+ call_with_inference_limit(member(_, [a,b]), 10, _), cnt(1000).

% --- errors ------------------------------------------------------------------
:- catch(call_with_inference_limit(true, _, _), error(instantiation_error, _), true).
:- catch(call_with_inference_limit(true, foo, _), error(type_error(integer, foo), _), true).
:- catch(call_with_inference_limit(true, -1, _), error(domain_error(not_less_than_zero, -1), _), true).

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% call_with_depth_limit/3

% --- depth of the proof: Goal is depth 1; inline built-ins do not nest -----
:- call_with_depth_limit(true, 10, R), R == 1.
:- call_with_depth_limit(r, 10, R), R == 1.
:- call_with_depth_limit(p, 10, R), R == 3.
:- call_with_depth_limit(X is 1+2, 10, R), X == 3, R == 1.
:- forall_(member(N-D, [0-1, 1-2, 2-3, 5-6, 10-11]),
           (call_with_depth_limit(cnt(N), 100, R), R == D)).
:- call_with_depth_limit((p, r), 10, R), R >= 3.

% --- limit: deeper calls fail; depth_limit_exceeded when Goal then fails --
:- call_with_depth_limit(p, 3, R), R == 3.
:- call_with_depth_limit(p, 2, R), R == depth_limit_exceeded.
:- call_with_depth_limit(cnt(3), 4, R), R == 4.
:- call_with_depth_limit(cnt(3), 3, R), R == depth_limit_exceeded.
:- call_with_depth_limit(loop, 50, R), R == depth_limit_exceeded.
:- call_with_depth_limit(true, 0, R), R == depth_limit_exceeded.
:- \+ call_with_depth_limit(fail, 10, _).
:- \+ call_with_depth_limit((cnt(3), fail), 100, _).   % failed, limit not hit

% --- nondeterminism: max depth is cumulative, exceeded comes last --------
:- findall(N-R, call_with_depth_limit(nat(N), 5, R), L),
   L = [0-1, 1-2, 2-3, 3-4, 4-5, V-depth_limit_exceeded], var(V).
:- call_with_depth_limit(nat(N), 5, R), N >= 2, !, N == 2, R == 3.
:- call_with_depth_limit((member(X,[1,2]), (X == 1 -> cnt(20) ; true)), 5, R),
   X == 2, R == 6.                                   % attempt beyond 5 recorded
:- call_with_depth_limit((member(X,[1,2]), (X == 1 -> fail ; cnt(20))), 5, R),
   R == depth_limit_exceeded.

% --- depth is the logical nesting: last calls do not reset it ------------
deep(0).
deep(N) :- N > 0, N1 is N-1, deep(N1).
:- call_with_depth_limit(deep(1000), 2000, R), R == 1001.
:- call_with_depth_limit(deep(1000), 500, R), R == depth_limit_exceeded.

% --- nesting: frames are independent ------------------------------------------
:- call_with_depth_limit(call_with_depth_limit(cnt(10), 100, R1), 3, R2),
   R1 == 11, integer(R2), R2 =< 3.
:- call_with_depth_limit(call_with_depth_limit(cnt(10), 5, R1), 100, R2),
   R1 == depth_limit_exceeded, integer(R2).

% --- with the inference limit --------------------------------------------------
:- call_with_depth_limit(call_with_inference_limit(cnt(10), 100, R1), 100, R2),
   R1 == !, integer(R2).
:- call_with_inference_limit(call_with_depth_limit(loop, 50, R1), 100000, R2),
   R1 == depth_limit_exceeded, R2 == !.

% --- cut, exceptions -------------------------------------------------------
:- call_with_depth_limit(member(X, [a,b,c]), 10, _), X == b, !.
:- catch(call_with_depth_limit(throw(e), 10, _), E, true), E == e.
:- call_with_depth_limit(true, 1, _), cnt(100).           % no limit after exit

% --- errors ------------------------------------------------------------------
:- catch(call_with_depth_limit(true, _, _), error(instantiation_error, _), true).
:- catch(call_with_depth_limit(true, foo, _), error(type_error(integer, foo), _), true).
:- catch(call_with_depth_limit(true, -1, _), error(domain_error(not_less_than_zero, -1), _), true).

% === the flag memory_limit (2027-01-01) ======================================
grow(L) :- grow([a,b,c,d|L]).
:- current_prolog_flag(memory_limit, M), M == 4294967296.
:- current_prolog_flag(memory_limit, M), set_prolog_flag(memory_limit, 100000000), current_prolog_flag(memory_limit, 100000000),
   catch(grow([]), error(E, _), true), E == resource_error(memory),
   catch(grow([]), error(F, _), true), F == resource_error(memory), cnt(100000),          % and again
   set_prolog_flag(memory_limit, M).
% what fits still does
:- current_prolog_flag(memory_limit, M), set_prolog_flag(memory_limit, 100000000), numlist(300000, L), length(L, N), N == 300000,
   set_prolog_flag(memory_limit, M).
:- set_prolog_flag(memory_limit, unbounded), current_prolog_flag(memory_limit, unbounded), set_prolog_flag(memory_limit, 4294967296).
:- catch(set_prolog_flag(memory_limit, 1000), error(E, _), true), E = domain_error(flag_value, _).
:- catch(set_prolog_flag(memory_limit, foo), error(E, _), true), E = domain_error(flag_value, _).
:- X is 10^30, catch(set_prolog_flag(memory_limit, X), error(E, _), true), E = domain_error(flag_value, _).
:- catch(set_prolog_flag(memory_limit, _), error(E, _), true), E == instantiation_error.
:- current_prolog_flag(memory_limit, 4294967296).
