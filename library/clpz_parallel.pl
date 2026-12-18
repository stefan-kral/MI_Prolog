/*  library(clpz_parallel): clpz search in several engines (library(engines))

    The constraints are posted in each engine by a goal, the model: engines
    share no terms, so a constraint store of the caller cannot be handed
    over.  Model is called with the variables of Vars, so it must post its
    constraints on exactly those (plus any of its own).  Engines run
    without side effects (call_without_side_effects/1): Model must not do
    I/O or change the database.

    labeling_portfolio(+Model, +Vars, +OptionLists)
        One engine per labeling option list (e.g. [[ff], [ffc, down],
        [min], [bisect]]); the first engine to find a solution wins, the
        others are stopped.  Vars is bound to that solution.

    labeling_split(+Model, +Vars, +Options)
    labeling_split(+Model, +Vars, +Options, +N)
        After Model, the domain of the first variable of Vars is split into
        N parts of consecutive values (default: recommended_engines/1); one
        engine searches each part with labeling(Options, Vars).  The first
        solution found wins -- not necessarily the first in labeling order.

    findall_split(+Template, +Model, +Vars, +Options, -Solutions)
    findall_split(+Template, +Model, +Vars, +Options, +N, -Solutions)
        All solutions, as findall(Template, (Model, labeling(Options,
        Vars)), Solutions), with the domain of the first variable split
        into N parts (default: 4 per engine), searched by a pool of
        recommended_engines/1 engines.  Solutions are the parts' solutions
        one part after the other: the same order as sequentially if the
        first variable is labeled first and upwards (leftmost, up).
*/

:- module(clpz_parallel, [labeling_portfolio/3,
                          labeling_split/3, labeling_split/4,
                          findall_split/5, findall_split/6]).

:- use_module(library(clpz)).
:- use_module(library(engines)).
:- use_module(library(lists)).

:- meta_predicate(labeling_portfolio(0, ?, +)).
:- meta_predicate(labeling_split(0, ?, +)).
:- meta_predicate(labeling_split(0, ?, +, +)).
:- meta_predicate(findall_split(?, 0, ?, +, -)).
:- meta_predicate(findall_split(?, 0, ?, +, +, -)).

labeling_portfolio(Model, Vars, OptionLists) :-
    maplist(portfolio_goal(Model, Vars), OptionLists, Goals),
    first_solution(Vars, Goals, []).

portfolio_goal(Model, Vars, Options, (Model, labeling(Options, Vars))).

labeling_split(Model, Vars, Options) :-
    recommended_engines(N),
    labeling_split(Model, Vars, Options, N).

labeling_split(Model, Vars, Options, N) :-
    split_parts(Model, Vars, N, Parts),
    Vars = [V|_],
    maplist(part_goal(Model, Vars, V, Options), Parts, Goals),
    first_solution(Vars, Goals, []).

part_goal(Model, Vars, V, Options, Lo-Hi, (Model, V in Lo..Hi, labeling(Options, Vars))).

findall_split(Template, Model, Vars, Options, Solutions) :-
    recommended_engines(E),
    N is 4*E,
    findall_split(Template, Model, Vars, Options, N, Solutions).

findall_split(Template, Model, Vars, Options, N, Solutions) :-
    (   split_parts(Model, Vars, N, Parts)
    ->  Vars = [V|_],
        maplist(part_findall(Template, Model, Vars, V, Options), Parts, Goals, Sols),
        recommended_engines(E),
        concurrent(E, Goals, []),
        append(Sols, Solutions)
    ;   Solutions = []
    ).

part_findall(Template, Model, Vars, V, Options, Lo-Hi,
             findall(Template, (Model, V in Lo..Hi, labeling(Options, Vars)), S), S).

%   split_parts(+Model, +Vars, +N, -Parts): Model in a findall (no bindings,
%   no constraints stay), the values of the first variable's domain after
%   propagation, cut into at most N runs of consecutive values Lo-Hi.
%   Fails if Model fails.
split_parts(Model, Vars, N, Parts) :-
    integer(N),
    N >= 1,
    findall(Dom, (Model, Vars = [V|_], fd_dom(V, Dom)), [Dom]),
    findall(X, (X in Dom, label([X])), Values),
    length(Values, Len),
    Len > 0,
    Size is max(1, (Len + N - 1) // N),
    chunks(Values, Size, Parts).

chunks([], _, []).
chunks([X|Xs], Size, [X-Hi|Parts]) :-
    K is Size - 1,
    take_last(K, X, Xs, Hi, Rest),
    chunks(Rest, Size, Parts).

take_last(0, X, Xs, X, Xs) :- !.
take_last(_, X, [], X, []) :- !.
take_last(K, _, [Y|Ys], Hi, Rest) :-
    K1 is K - 1,
    take_last(K1, Y, Ys, Hi, Rest).
