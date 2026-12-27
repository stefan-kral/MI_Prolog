% -*- prolog -*-
% setup_call_cleanup/3, call_cleanup/2.
% Cleanup must run exactly once when Goal is finished: deterministic exit,
% failure, exception, or pruning of its choicepoints (cut, if-then-else, \+,
% once/1, exception from the continuation).  Events are logged with assertz
% (survives backtracking) and checked with taken/1.

:- use_module(library(lists)).
:- dynamic(logged/1).

log(E)   :- assertz(logged(E)).
taken(L) :- findall(E, retract(logged(E)), L).
gen(X)   :- member(X, [1,2,3]).          % leaves choicepoints

% --- deterministic exit ----------------------------------------------------
:- setup_call_cleanup(log(s), log(g), log(c)), taken([s,g,c]).
:- setup_call_cleanup(true, X = 1, Y = 2), X == 1, Y == 2.          % bindings kept
:- setup_call_cleanup(true, X = 1, (X == 1 -> log(saw) ; log(nosee))), taken([saw]).
:- setup_call_cleanup(true, true, fail).                            % failure ignored
:- catch(setup_call_cleanup(true, true, throw(c)), c, true).        % exception propagates
:- call_cleanup(log(g), log(c)), taken([g,c]).

% --- failure / exception ---------------------------------------------------
:- \+ setup_call_cleanup(true, fail, log(c)), taken([c]).
:- \+ setup_call_cleanup(true, (X = 1, fail), log(c(X))), taken([c(V)]), var(V).
:- catch(setup_call_cleanup(true, throw(g), log(c)), g, true), taken([c]).
:- catch(setup_call_cleanup(true, throw(g), throw(c)), E, true), E == g.   % Goal's wins

% --- setup -----------------------------------------------------------------
:- \+ setup_call_cleanup(fail, log(g), log(c)), taken([]).
:- catch(setup_call_cleanup(throw(s), log(g), log(c)), s, true), taken([]).
:- setup_call_cleanup(member(S, [1,2]), true, true), S == 1.         % once(Setup)
:- catch(setup_call_cleanup(true, _, true), error(instantiation_error, _), true).
:- catch(setup_call_cleanup(true, true, _), error(instantiation_error, _), true).

% --- nondeterministic Goal: cleanup after the last solution ---------------
:- findall(X, setup_call_cleanup(true, gen(X), log(c)), Xs), Xs == [1,2,3], taken([c]).
% member/2 is deterministic on its last element: cleanup runs before log(3)
:- \+ (setup_call_cleanup(true, gen(X), log(c)), log(X), fail), taken([1,2,c,3]).
:- setup_call_cleanup(true, gen(X), log(c)), X == 2, !, taken([c]).

% --- pruning ---------------------------------------------------------------
p_cut(X) :- setup_call_cleanup(true, gen(X), log(c)), !, log(after).
:- p_cut(X), X == 1, taken([c,after]).
:- ( setup_call_cleanup(true, gen(X), log(c)) -> log(then(X)) ; true ), taken([c,then(1)]).
p_ite(R) :- ( setup_call_cleanup(true, gen(X), log(c)), X >= 2 -> R = X ; R = none ).
:- p_ite(R), R == 2, taken([c]).
:- \+ \+ setup_call_cleanup(true, gen(_), log(c)), taken([c]).
:- once(setup_call_cleanup(true, gen(X), log(c))), X == 1, taken([c]).
:- catch((setup_call_cleanup(true, gen(_), log(c)), throw(after)), after, true), taken([c]).

% --- exactly once, also when Goal is re-entered by backtracking -----------
:- findall(X, (setup_call_cleanup(true, gen(X), log(c)), X >= 2), Xs), Xs == [2,3], taken([c]).
:- (setup_call_cleanup(true, gen(X), log(c)), X == 3 -> true ; true), taken([c]).

% --- nesting ---------------------------------------------------------------
:- findall(X-Y, setup_call_cleanup(true,
                    (gen(X), setup_call_cleanup(true, gen(Y), log(ci(X)))),
                    log(co)), L),
   length(L, 9), taken([ci(1),ci(2),ci(3),co]).
p_nest :- setup_call_cleanup(true, gen(_), log(co)),
          setup_call_cleanup(true, gen(_), log(ci)), !.
:- p_nest, taken([ci,co]).

% --- cleanup goal pruning / failing does not disturb the caller -----------
:- setup_call_cleanup(true, gen(X), (gen(_), log(c))), X == 1, !, taken([c]).
:- findall(X, setup_call_cleanup(true, gen(X), fail), Xs), Xs == [1,2,3].

% --- a directive that ends with Goal's choicepoints still open ------------
:- setup_call_cleanup(true, gen(_), log(c)).
:- taken([c]).

% --- pruned / failed Goal: Cleanup's bindings and exceptions (as SWI) -----
% pruning keeps Cleanup's bindings
p_cut_bind(Y) :- setup_call_cleanup(true, gen(_), Y = c), !.
:- p_cut_bind(Y), Y == c.
:- ( setup_call_cleanup(true, gen(_), Y = c) -> true ; true ), Y == c.
:- once(setup_call_cleanup(true, gen(_), Y = c)), Y == c.
% ... failure (and \+) undo them, as everything else
:- \+ setup_call_cleanup(true, fail, _ = c).
:- \+ \+ setup_call_cleanup(true, gen(_), Y = c), var(Y).
% Cleanup's exception propagates when Goal is pruned or fails
p_cut_throw :- setup_call_cleanup(true, gen(_), throw(oops)), !.
:- catch(p_cut_throw, E, true), E == oops.
:- catch(( setup_call_cleanup(true, gen(_), throw(oops)) -> fail ; true ), E, true), E == oops.
:- catch(once(setup_call_cleanup(true, gen(_), throw(oops))), E, true), E == oops.
:- catch(setup_call_cleanup(true, fail, throw(oops)), E, true), E == oops.
% ... but Goal's own exception wins
:- catch(setup_call_cleanup(true, throw(g), throw(c)), E, true), E == g.
% several frames pruned at once: all Cleanups run, the first exception
% (innermost frame) propagates
p_two :- setup_call_cleanup(true, gen(_), (log(outer), throw(outer))),
         setup_call_cleanup(true, gen(_), (log(inner), throw(inner))), !.
:- catch(p_two, E, true), E == inner, taken([inner,outer]).

% --- the frame leaves the stack (as SWI: inner Cleanup first) -------------
% nested frames pruned together: the inner one first
:- once(call_cleanup(call_cleanup(gen(_), log(ci)), log(co))), taken([ci,co]).
:- catch((call_cleanup(call_cleanup(gen(_), log(ci)), log(co)), throw(x)), x, true), taken([ci,co]).
% a Cleanup's own Cleanup
:- call_cleanup(true, (log(a), call_cleanup(gen(_), log(b)))), taken([a,b]).
:- catch(call_cleanup(throw(x), (log(a), call_cleanup(gen(_), log(b)))), x, true), taken([a,b]).
:- once(call_cleanup(gen(_), (log(a), call_cleanup(gen(_), log(b))))), taken([a,b]).
% the exception is caught by a catch/3 in the continuation: Goal is alive
:- findall(X, (call_cleanup(gen(X), log(c)), catch(throw(x), _, true)), Xs), Xs == [1,2,3], taken([c]).
% re-entered, then an exception of Goal
gen2(1). gen2(2). gen2(_) :- throw(g).
:- catch((call_cleanup(gen2(X), log(c(X))), log(X), fail), g, true), taken([1,2,c(V)]), var(V).
% limits are off in between, and on again when Goal is re-entered
lp(0) :- !.
lp(N) :- N1 is N-1, lp(N1).
:- call_with_inference_limit(gen(X), 100, _), lp(1000), X == 2, !.
:- catch(call_with_inference_limit(throw(x), 100, _), x, true), lp(1000).
:- call_with_depth_limit(gen(X), 10, _), X == 2, !, lp(1000).

% loops: neither stack nor trail grows (300 bytes to 2 KB per turn before)
lc(0, _) :- !.
lc(N, K) :- lc1(K), N1 is N-1, lc(N1, K).
lc1(1) :- ( call_cleanup(gen(_), true) -> true ; true ).
lc1(2) :- call_cleanup(gen(_), true), !.
lc1(3) :- call_cleanup(gen(X), true), X > 2.
lc1(4) :- call_cleanup(true, true).
lc1(5) :- catch((call_cleanup(gen(_), true), throw(x)), _, true).
lc1(6) :- ( catch(throw(x), _, true) -> true ; true ).
lc1(7) :- call_with_inference_limit(gen(3), 1000, _).
:- member(K, [1,2,3,4,5,6,7]), lc(100000, K), K >= 7, !.
:- taken([]).

% --- what Cleanup sees after an exception: the bindings of Goal are undone (as SWI) ---
:- dynamic(saw/1).
see(X) :- assertz(saw(X)).
saw(L) :- findall(X, retract(saw(X)), L).
sees(G, L) :- catch(G, E, true), nonvar(E), saw(L).

:- sees(call_cleanup((X=1, throw(e)), see(X)), [V]), var(V).
:- sees(setup_call_cleanup(S=1, (X=1, throw(e)), see(S-X)), [1-V]), var(V).
:- sees(call_cleanup(call_cleanup((X=1, throw(e)), see(a-X)), see(b-X)), [a-V, b-W]), var(V), var(W).
% the exception comes after a nondeterministic exit
:- sees((call_cleanup(gen(X), see(X-Y)), Y=3, throw(e)), [V-W]), var(V), var(W).
:- sees((call_cleanup(gen(X), see(X)), call_cleanup(gen(Y), see(y-X-Y)), throw(e)), [y-A-V, W]),
   nonvar(A), var(V), var(W).
:- sees(call_cleanup((X=1, atom_length(_, _)), see(X)), [V]), var(V).
% a cut, an exit, a failure: as before
:- call_cleanup(gen(X), see(X)), !, saw(L), L == [X].
:- call_cleanup(X=1, see(X)), saw(L), L == [1].
:- \+ call_cleanup((X=1, fail), see(X)), saw([V]), var(V).
% the term thrown keeps its bindings, whoever undoes them
:- catch(call_cleanup((X=1, throw(f(X, Y, Y))), true), f(A, B, C), true), A == 1, var(B), B == C, var(X).
:- catch((call_cleanup(gen(X), true), Y=X, throw(f(Y))), f(A), true), nonvar(A), var(Y).
:- catch(call_cleanup(true, (X=1, throw(f(X)))), f(A), true), A == 1.
:- catch((call_cleanup(gen(_), (X=1, throw(f(X)))), !), f(A), true), A == 1.
% pruned together: the inner Cleanup throws, so the outer one runs after an
% exception; one before it, not around it, is just pruned
:- sees((call_cleanup(call_cleanup(gen(X), (see(i-X), throw(b))), see(o-X)), !), [i-A, o-V]), nonvar(A), var(V).
:- sees((call_cleanup(gen(X), see(1-X)), call_cleanup(gen(Y), (see(2-Y), throw(b))), !), [2-A, 1-B]), nonvar(A), nonvar(B).
% attributed variables, a long trail
:- sees((freeze(X, true), call_cleanup((X=1, throw(e)), see(X))), [V]), var(V).
long(0, _) :- !.
long(N, [N|T]) :- N1 is N-1, long(N1, T).
:- sees((call_cleanup((gen(_), long(3000, L)), (var(L) -> see(var) ; see(bound))), long(3000, _), throw(e)), S), S == [var].
