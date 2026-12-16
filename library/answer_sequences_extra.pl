% -*- prolog -*-

:- meta_predicate for_all(:,:).
forall(Cond,Action) :- \+ ( Cond, \+ Action).


%%%
:- use_module(library(ordsets), [ord_subtract/3]).

:- use_module(library(lists),[maplist/2]).
:- meta_predicate foreach(:,:).
foreach(Generator, Goal) :-
    term_variables(Generator, GenVars0), sort(GenVars0, GenVars),
    term_variables(Goal, GoalVars0),     sort(GoalVars0, GoalVars),
    ord_subtract(GoalVars, GenVars, SharedGoalVars),
    Templ =.. [v|SharedGoalVars],
    findall(Templ-Goal, Generator, List),
    prove_list(List, Templ).

prove_list([], _).
prove_list([Templ-H|T], Templ) :-
    call(H),
    prove_list(T, Templ).

%%%
