:- module('$bagof_setof',[]).

% https://github.com/mthom/scryer-prolog/commit/b4b72a31666bd1d49b153d861540e3ec7a41df4d

:- use_module(library(lists), [append/3,member/2]).
:- use_module(library(samsort), [samsort/2]).

can_be_list(List, PI)  :-
    prolog:'$skip_list'(_, List, Tail),
    (  nonvar(Tail), Tail \== []
    -> throw(error(type_error(list,List), PI))
    ;  true
    ).

set_difference([X|Xs], [Y|Ys], Zs)     :- X == Y, !, set_difference(Xs, [Y|Ys], Zs).
set_difference([X|Xs], [Y|Ys], [X|Zs]) :- X @< Y, !, set_difference(Xs, [Y|Ys], Zs).
set_difference([X|Xs], [Y|Ys], Zs)     :- X @> Y, !, set_difference([X|Xs], Ys, Zs).
set_difference([], _, []) :- !.
set_difference(Xs, [], Xs).

% group_by_variant and group_by_variants are modified
% in order to reduce overhead when occurs_check is enabled
group_by_variant([V-S|Pairs], V, [S|Solution], Solutions) :-
    !,
    group_by_variant(Pairs, V, Solution, Solutions).
group_by_variant(Pairs, _, [], Solutions) :-
    group_by_variants(Pairs, Solutions).

group_by_variants([], []).
group_by_variants([V-S|Pairs], [V-[S|Solution]|Solutions]) :-
    group_by_variant(Pairs, V, Solution, Solutions).

iterate_variants([V-Solution|GroupSolutions], V, Solution) :-
    (  GroupSolutions == []
    -> !            % don't leave choicepoint for last member
    ;  true
    ).
iterate_variants([_|GroupSolutions], Ws, Solution) :-
    iterate_variants(GroupSolutions, Ws, Solution).

rightmost_power(Term, FinalTerm, Xs) :-
    (  Term = X ^ Y
    -> (  var(Y) -> FinalTerm = Y, Xs = [X]
       ;  Xs = [X | Xss], rightmost_power(Y, FinalTerm, Xss)
       )
    ;  Term = M : X ^ Y
    -> (  var(Y) -> FinalTerm = M:Y, Xs = [X]
       ;  Xs = [X | Xss], rightmost_power(M:Y, FinalTerm, Xss)
       )
    ;  Xs = [], FinalTerm = Term
    ).

strip_module(Goal0,M,Goal) :-
    strip_module_(Goal0,user,M,Goal).

strip_module_(M0:Goal0, _, M, Goal) :-
    !,
    strip_module_(Goal0, M0, M, Goal).
strip_module_(Goal, M, M, Goal).

    
findall_with_existential(Template, Goal, PairedSolutions, Witnesses0, Witnesses) :-
    (  nonvar(Goal),
       strip_module(Goal, M, Goal1),
       (  Goal1 = _ ^ _  )
    -> rightmost_power(Goal1, Goal2, ExistentialVars0),
       term_variables(ExistentialVars0, ExistentialVars),
       sort(Witnesses0, Witnesses1),
       sort(ExistentialVars, ExistentialVars1),
       set_difference(Witnesses1, ExistentialVars1, Witnesses),
       % Goal2 is unqualified now: run it in M again, not in this module
       findall(Witnesses-Template, M:Goal2, PairedSolutions)
    ;  Witnesses = Witnesses0,
       findall(Witnesses-Template, Goal, PairedSolutions)
    ).

:- meta_predicate(bagofX(?,0,?)).   % Goal runs in the caller's module, as for setof
bagofX(Template, Goal, Solution) :-
    can_be_list(Solution,bagof/3),
    term_variables(Template, TemplateVars),
    term_variables(Goal, GoalVars),
    term_variables(TemplateVars+GoalVars, TGVs),
    lists:append(TemplateVars, Witnesses0, TGVs),
    findall_with_existential(Template, Goal, PairedSolutions0, Witnesses0, Witnesses),
    keysort(PairedSolutions0, PairedSolutions),
    group_by_variants(PairedSolutions, GroupedSolutions),
    iterate_variants(GroupedSolutions, Witnesses, Solution).

iterate_variants_and_sort([V-Solution0|GroupSolutions], V, Solution) :-
    sort(Solution0, Solution1),
    Solution1 = Solution,
    (  GroupSolutions == []
    -> !                      % don't leave choicepoint for last member
    ;  true
    ).
iterate_variants_and_sort([_|GroupSolutions], Ws, Solution) :-
    iterate_variants_and_sort(GroupSolutions, Ws, Solution).

:- meta_predicate(setofX(?,0,?)).
setofX(Template, Goal, Solution) :-
    can_be_list(Solution,setof/3),
    term_variables(Template, TemplateVars),
    term_variables(Goal, GoalVars),
    term_variables(TemplateVars+GoalVars, TGVs),
    lists:append(TemplateVars, Witnesses0, TGVs),
    findall_with_existential(Template, Goal, PairedSolutions0, Witnesses0, Witnesses),
    keysort(PairedSolutions0, PairedSolutions),
    group_by_variants(PairedSolutions, GroupedSolutions),
    iterate_variants_and_sort(GroupedSolutions, Witnesses, Solution).

:- prolog:transform_to_builtin_as('$bagof_setof':setofX/3, setof).
:- prolog:transform_to_builtin_as('$bagof_setof':bagofX/3, bagof).

%:- prolog:delete_module('$bagof_setof'). % this does not work here, dunnowhy!
