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
