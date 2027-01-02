let bootstrap_prolog_units = [
  ("bagof_setof.pl", {mipl_boot|:- module('$bagof_setof',[]).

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

% ISO 8.10.2.1: the solutions whose witnesses are variants of each other make
% one group.  (Their witnesses must not just be unified: that made one group
% of the witnesses V and 1, and bagof(X,(X=Y;X=Z;Y=1),S) lost a solution.)
% Pairs is sorted by the witnesses, so variants are neighbours -- always if
% they are ground, else nearly always: f(A,b), f(B,a), f(C,b) in the order
% of the variables' age.  So neighbours first; then, if two or more of these
% groups have a witness with variables, the groups that belong together.
group_by_variants(Pairs, Groups) :-
    group_neighbours(Pairs, Groups0),
    (  two_with_variables(Groups0)
    -> number_witnesses(Groups0, 0, KeyedGroups),
       keysort(KeyedGroups, SortedGroups),
       join_groups(SortedGroups, NumberedGroups0),
       keysort(NumberedGroups0, NumberedGroups),    % as the witnesses were
       strip_keys(NumberedGroups, Groups)
    ;  Groups = Groups0
    ).

group_neighbours([], []).
group_neighbours([V-S|Pairs], [V-[S|Solution]|Groups]) :-
    rest_of_group(Pairs, V, Solution, Groups).

rest_of_group([V0-S|Pairs], V, [S|Solution], Groups) :-
    prolog:'$variant'(V0, V),
    !,
    V0 = V,
    rest_of_group(Pairs, V, Solution, Groups).
rest_of_group(Pairs, _, [], Groups) :-
    group_neighbours(Pairs, Groups).

two_with_variables([V-_|Groups]) :-
    (  ground(V)
    -> two_with_variables(Groups)
    ;  one_with_variables(Groups)
    ).

one_with_variables([V-_|Groups]) :-
    (  ground(V)
    -> one_with_variables(Groups)
    ;  true
    ).

% variants have the same key: a copy with the variables numbered.
% N: the place among the groups
number_witnesses([], _, []).
number_witnesses([V-Solution|Groups], N, [Key-(N-(V-Solution))|KeyedGroups]) :-
    copy_term_nat(V, Key),
    term_variables(Key, KeyVars),
    number_variables(KeyVars, 0),
    N1 is N+1,
    number_witnesses(Groups, N1, KeyedGroups).

number_variables([], _).
number_variables(['$bagof_var'(N)|Vars], N) :-
    N1 is N+1,
    number_variables(Vars, N1).

join_groups([], []).
join_groups([Key-(N-(V-Solution0))|KeyedGroups], [N-(V-Solution)|Groups]) :-
    join_rest(KeyedGroups, Key, V, Solutions, Groups),
    (  Solutions == []
    -> Solution = Solution0
    ;  lists:append([Solution0|Solutions], Solution)
    ).

join_rest([Key0-(_-(V0-Solution))|KeyedGroups], Key, V, [Solution|Solutions], Groups) :-
    Key0 == Key,
    !,
    V0 = V,
    join_rest(KeyedGroups, Key, V, Solutions, Groups).
join_rest(KeyedGroups, _, _, [], Groups) :-
    join_groups(KeyedGroups, Groups).

strip_keys([], []).
strip_keys([_-X|KXs], [X|Xs]) :- strip_keys(KXs, Xs).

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

% strip_module/3: a builtin (the goal is always module-qualified here:
% bagofX/3 and setofX/3 are meta predicates)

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
|mipl_boot});
  ("builtins_extra.pl", {mipl_boot|:- module('$builtins_extra',[]).

% Prolog-level builtins (bootstrap unit, embedded at build time):
%   with_output_to(+Sink, :Goal)   Sink: atom(A), string(S), codes(Cs),
%                                  codes(Cs,T), chars(Cs), chars(Cs,T)
%   ?A =@= ?B,  ?A \=@= ?B          variant check
% format/1,2,3, print/1,2, term_to_atom/2, atom_to_term/3 are native
% (Builtins__format.mlp).

% Goal runs once with current output redirected to a temporary file; the
% previous output is restored when it exits, fails or raises.
:- meta_predicate(with_output_toX(?,0)).
with_output_toX(Sink, Goal) :-
    prolog:'$bx_check_sink'(Sink),
    prolog:'$bx_tmp_file'(F),
    current_output(Old),
    open(F, write, S),
    (   catch(setup_call_cleanup(set_output(S), once(Goal), set_output(Old)),
              E, true)
    ->  close(S),
        (   var(E)
        ->  prolog:'$bx_finish_output'(F, Sink)
        ;   prolog:'$bx_delete_file'(F),
            throw(E)
        )
    ;   close(S),
        prolog:'$bx_delete_file'(F),
        fail
    ).

% A and B are variants: equal up to a consistent renaming of variables.
% Attributes are ignored (copy_term/3 drops them).
variantX(A, B) :-
    \+ \+ ( copy_term(A, A1, _),
            copy_term(B, B1, _),
            prolog:'$bx_numbervars'(A1, 0, N),
            prolog:'$bx_numbervars'(B1, 0, N),
            A1 == B1 ).

not_variantX(A, B) :-
    \+ variantX(A, B).

% listing/0, listing/1 (as SWI): the clauses of the predicates of Spec, as
% portray_clause/1 writes them, each predicate followed by an empty line;
% a dynamic one first gets its ':- dynamic F/A.' declaration.
%   Spec: Name (all arities), Name/Arity, Name//Arity, M:Spec, a list of
%   Specs.  listing/0 lists all predicates of module user.  Heads of
%   another module than user are written qualified (M:Head).
listingX :-
    prolog:'$bx_listing_preds'(user, PIs),
    listing_matching(PIs, user, _, _, MPIs, []),
    listing_each(MPIs).

listingX(Spec) :-
    listing_specs(Spec, user, Specs),
    listing_each(Specs).

listing_each([]).
listing_each([M-PI|Rest]) :-
    listing_pred(M, PI),
    listing_each(Rest).

% the module-predicate pairs of Spec, in order, without duplicates
listing_specs(Spec, M0, MPIs) :-
    listing_specs_(Spec, M0, MPIs0, []),
    listing_dedup(MPIs0, [], MPIs).

listing_specs_(V, _, _, _) :-
    var(V), !,
    throw(error(instantiation_error, listing/1)).
listing_specs_([], _, T, T) :- !.
listing_specs_([S|Ss], M, L, T) :- !,
    listing_specs_(S, M, L, L1),
    listing_specs_(Ss, M, L1, T).
listing_specs_(M:S, _, L, T) :- !,
    (   var(M)
    ->  throw(error(instantiation_error, listing/1))
    ;   listing_specs_(S, M, L, T)
    ).
listing_specs_(S, M, L, T) :-
    listing_name_arity(S, Name, Arity),
    (   current_module(M)
    ->  prolog:'$bx_listing_preds'(M, PIs)
    ;   PIs = []
    ),
    listing_matching(PIs, M, Name, Arity, L, T).

listing_name_arity(V, _, _) :- var(V), !.
listing_name_arity(N/A, N, A) :- !.
listing_name_arity(N//A0, N, A) :- !,
    (   integer(A0) -> A is A0 + 2 ; true ).
listing_name_arity(N, N, _) :- atom(N), !.
listing_name_arity(Head, N, A) :-
    callable(Head), !,
    functor(Head, N, A).
listing_name_arity(S, _, _) :-
    throw(error(type_error(predicate_indicator, S), listing/1)).

listing_matching([], _, _, _, T, T).
listing_matching([PI|PIs], M, Name, Arity, L, T) :-
    (   \+ PI \= Name/Arity
    ->  L = [M-PI|L1]
    ;   L = L1
    ),
    listing_matching(PIs, M, Name, Arity, L1, T).

listing_dedup([], _, []).
listing_dedup([X|Xs], Seen, Ys) :-
    (   listing_member(X, Seen)
    ->  Ys = Ys1
    ;   Ys = [X|Ys1]
    ),
    listing_dedup(Xs, [X|Seen], Ys1).

listing_member(X, [Y|Ys]) :-
    (   X == Y -> true ; listing_member(X, Ys) ).

listing_pred(M, F/A) :-
    functor(H, F, A),
    (   predicate_property(M:H, dynamic)
    ->  (   M == user
        ->  format(":- dynamic ~q.~n~n", [F/A])
        ;   format(":- dynamic ~q.~n~n", [M:F/A])
        )
    ;   true
    ),
    prolog:'$bx_listing_clauses'(M:H, Clauses),
    listing_clauses(Clauses, M),
    nl.

listing_clauses([], _).
listing_clauses([H-B|Cs], M) :-
    (   M == user -> QH = H ; QH = M:H ),
    (   B == true
    ->  portray_clause(QH)
    ;   portray_clause((QH :- B))
    ),
    listing_clauses(Cs, M).

:- prolog:transform_to_builtin_as('$builtins_extra':with_output_toX/2, with_output_to).
:- prolog:transform_to_builtin_as('$builtins_extra':variantX/2, =@=).
:- prolog:transform_to_builtin_as('$builtins_extra':listingX/0, listing).
:- prolog:transform_to_builtin_as('$builtins_extra':listingX/1, listing).
:- prolog:transform_to_builtin_as('$builtins_extra':not_variantX/2, \=@=).
|mipl_boot});
];;
