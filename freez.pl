% -*- prolog -*-
% freez -- freeze/frozen reimplemented at the PROLOG level via attributed
% variables (SICStus-style verify_attributes/3), independent of the built-in
% freeze/frozen.  A proof that the engine's extensible-unification machinery
% suffices to build coroutining in user Prolog.
%
%   freez(?X, :Goal)  -- delay Goal until X is bound (run now if X already bound)
%   frozn(+X, -Conj)  -- conjunction of goals currently delayed on X (true if none)

:- module(freez, [freez/2, frozn/2]).
:- use_module(library(atts)).
:- use_module(library(lists)).

:- attribute goals/1.            % goals(ListOfDelayedGoals) -- arity must be 1

% Goal is module-sensitive: a caller's goal runs in the caller's module
% (freez(X, foo(X)) from user runs user:foo/1), not in freez.
:- meta_predicate(freez(?, 0)).

% --- public ---------------------------------------------------------------

freez(X, Goal) :-
    ( nonvar(X)
    -> call(Goal)
    ;  ( get_atts(X, goals(Gs)) -> true ; Gs = [] ),
       put_atts(X, goals([Goal|Gs])) ).

frozn(X, Conj) :-
    ( get_atts(X, goals(Gs))
    -> list_to_conj(Gs, Conj)
    ;  Conj = true ).

% --- the hook --------------------------------------------------------------
% Called just before X is bound to Value; the list we return in Goals is run
% AFTER the binding.  If X is merely aliased to another variable, carry the
% delayed goals over to it (nothing to run yet) rather than firing them.

verify_attributes(X, Value, Goals) :-
    ( get_atts(X, goals(Gs))
    -> ( var(Value)
       -> ( get_atts(Value, goals(Gs2)) -> true ; Gs2 = [] ),
            append(Gs, Gs2, Merged),
            put_atts(Value, goals(Merged)),
            Goals = []
       ;  Goals = Gs )
    ;  Goals = [] ).

% the delayed goals of X as a goal (copy_term/3, findall/3 residues)
attribute_goal(X, freez(X, Conj)) :-
    get_atts(X, goals(Gs)),
    list_to_conj(Gs, Conj).

% --- helper ----------------------------------------------------------------

list_to_conj([],     true).
list_to_conj([G],    G) :- !.
list_to_conj([G|Gs], (G,Rest)) :- list_to_conj(Gs, Rest).
