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
        After Model, the search is split into N parts (default:
        recommended_engines/1); one engine searches each part with
        labeling(Options, Vars).  The first solution found wins -- not
        necessarily the first in labeling order.

    findall_split(+Template, +Model, +Vars, +Options, -Solutions)
    findall_split(+Template, +Model, +Vars, +Options, +N, -Solutions)
        All solutions, as findall(Template, (Model, labeling(Options,
        Vars)), Solutions), with the search split into N parts (default:
        4 per engine), searched by a pool of recommended_engines/1 engines.
        Solutions are the parts' solutions one part after the other: the
        same order as sequentially if the variables are labeled from the
        left and upwards (leftmost, up).

    countall_split(+Model, +Vars, +Options, -Count)
    countall_split(+Model, +Vars, +Options, +N, -Count)
    countall_split(+Model, +Vars, +Options, +N, -Count, +SplitOptions)
        The number of solutions, as countall((Model, labeling(Options,
        Vars)), Count).  The search is cut into at least N pieces (default:
        32 per engine): the values of the first variable, or the value
        combinations of the first K variables (see Splitting).  Each of
        recommended_engines/1 engines posts Model once, then takes the
        next piece not yet taken (a shared counter, library(engines)),
        counts its solutions, and takes the next, until none is left.  So
        the work spreads by itself however uneven the pieces are, and the
        model is built once per engine, not once per piece.  After each
        piece, the engine adds its count to a shared sum (one atomic add
        per piece).  SplitOptions: progress(Seconds) (progress(true): 1 s)
        prints the count so far and the pieces done to user_error every
        Seconds while the engines run.

    Splitting: after Model (propagated), the values of the first variable
    are cut into N runs of consecutive values.  If it has fewer than N
    values, the first K variables (K = 2, 3, ...: the smallest K that gives
    at least N) are labeled instead, from the left and upwards, and their
    consistent value combinations are cut into N runs; each part tries its
    combinations one after the other.  So 12-queens with N = 40 is split by
    the first two queens (about 110 combinations), not into 12 parts.
*/

:- module(clpz_parallel, [labeling_portfolio/3,
                          labeling_split/3, labeling_split/4,
                          findall_split/5, findall_split/6,
                          countall_split/4, countall_split/5, countall_split/6]).

:- use_module(library(clpz)).
:- use_module(library(engines)).
:- use_module(library(lists)).
:- use_module(library(answer_sequences)).   % countall/2

:- meta_predicate(labeling_portfolio(0, ?, +)).
:- meta_predicate(labeling_split(0, ?, +)).
:- meta_predicate(labeling_split(0, ?, +, +)).
:- meta_predicate(findall_split(?, 0, ?, +, -)).
:- meta_predicate(findall_split(?, 0, ?, +, +, -)).
:- meta_predicate(countall_split(0, ?, +, -)).
:- meta_predicate(countall_split(0, ?, +, +, -)).
:- meta_predicate(countall_split(0, ?, +, +, -, +)).

labeling_portfolio(Model, Vars, OptionLists) :-
    maplist(portfolio_goal(Model, Vars), OptionLists, Goals),
    first_solution(Vars, Goals, []).

portfolio_goal(Model, Vars, Options, (Model, labeling(Options, Vars))).

labeling_split(Model, Vars, Options) :-
    recommended_engines(N),
    labeling_split(Model, Vars, Options, N).

labeling_split(Model, Vars, Options, N) :-
    split_parts(Model, Vars, N, Parts),
    maplist(part_goal(Model, Vars, Options), Parts, Goals),
    first_solution(Vars, Goals, []).

part_goal(Model, Vars, Options, Part, (Model, Restrict, labeling(Options, Vars))) :-
    part_restriction(Part, Vars, Restrict).

%   part_restriction(+Part, +Vars, -Goal): Goal restricts Vars to the part
part_restriction(range(Lo, Hi), [V|_], V in Lo..Hi).
part_restriction(prefixes(Ps), Vars, (member(P, Ps), append(P, _, Vars))).

findall_split(Template, Model, Vars, Options, Solutions) :-
    recommended_engines(E),
    N is 4*E,
    findall_split(Template, Model, Vars, Options, N, Solutions).

findall_split(Template, Model, Vars, Options, N, Solutions) :-
    (   split_parts(Model, Vars, N, Parts)
    ->  maplist(part_findall(Template, Model, Vars, Options), Parts, Goals, Sols),
        recommended_engines(E),
        concurrent(E, Goals, []),
        append(Sols, Solutions)
    ;   Solutions = []
    ).

part_findall(Template, Model, Vars, Options, Part,
             findall(Template, (Model, Restrict, labeling(Options, Vars)), S), S) :-
    part_restriction(Part, Vars, Restrict).

countall_split(Model, Vars, Options, Count) :-
    recommended_engines(E),
    N is 32*E,
    countall_split(Model, Vars, Options, N, Count, []).

countall_split(Model, Vars, Options, N, Count) :-
    countall_split(Model, Vars, Options, N, Count, []).

countall_split(Model, Vars, Options, N, Count, SplitOptions) :-
    (   split_pieces(Model, Vars, N, Pieces)
    ->  length(Pieces, NP),
        pieces_table(Pieces, Table),
        recommended_engines(E0),
        E is min(E0, NP),
        setup_call_cleanup(
            ( shared_counter_create(Next),
              shared_counter_create(Sum),
              shared_counter_create(Done) ),
            ( length(Goals, E),
              maplist(worker_countall(w(Model, Vars, Options, Next, NP, Table, Sum, Done)), Goals),
              progress_options(SplitOptions, Sum, Done, NP, ConcOptions),
              concurrent(E, Goals, ConcOptions),
              shared_counter_value(Sum, Count),
              progress_final(SplitOptions, Count, NP) ),
            ( shared_counter_destroy(Next),
              shared_counter_destroy(Sum),
              shared_counter_destroy(Done) ))
    ;   Count = 0
    ).

%   one engine: Model once, then piece after piece: count its solutions,
%   add them to Sum and 1 to Done (one atomic add each per piece)
%   (the arguments packed in w/8: maplist/2 takes closures of at most 7)
worker_countall(w(Model, Vars, Options, Next, NP, Table, Sum, Done),
                (M1, count_pieces(Next, NP, Table, V1, Options, Sum, Done))) :-
    copy_term(Model-Vars, M1-V1).

% pieces_table(+Pieces, -Table): the pieces for O(1) access by number
% (table_arg/3) -- in chunks of 250, as a term has at most max_arity (255)
% arguments
pieces_table(Pieces, Table) :-
    chunks(Pieces, Chunks),
    Table =.. [t|Chunks].

chunks([], []) :- !.
chunks(Xs, [C|Cs]) :-
    take(250, Xs, Ys, Rest),
    C =.. [c|Ys],
    chunks(Rest, Cs).

take(0, Xs, [], Xs) :- !.
take(_, [], [], []) :- !.
take(N, [X|Xs], [X|Ys], Rest) :- N1 is N - 1, take(N1, Xs, Ys, Rest).

table_arg(I, Table, P) :-
    I0 is I - 1,
    C is I0 // 250 + 1,
    K is I0 mod 250 + 1,
    arg(C, Table, Chunk),
    arg(K, Chunk, P).

count_pieces(Next, NP, Table, Vars, Options, Sum, Done) :-
    repeat,
    shared_counter_next(Next, I),
    (   I >= NP
    ->  !
    ;   I1 is I + 1,
        table_arg(I1, Table, P),
        countall((append(P, _, Vars), labeling(Options, Vars)), K),
        shared_counter_add(Sum, K),
        shared_counter_add(Done, 1),
        fail
    ).

%   progress(Seconds) (or progress(true): every second): the caller prints
%   the count so far and the pieces done to user_error while the engines
%   run, and the result at the end
progress_options(Opts, Sum, Done, NP, [monitor(progress_report(Sum, Done, NP, T0), S)]) :-
    progress_interval(Opts, S),
    !,
    statistics(walltime, [T0|_]).
progress_options(_, _, _, _, []).

progress_interval(Opts, S) :-
    memberchk(progress(P), Opts),
    (   P == true -> S = 1
    ;   number(P), P > 0 -> S = P
    ).

progress_report(Sum, Done, NP, T0) :-
    shared_counter_value(Sum, K),
    shared_counter_value(Done, D),
    statistics(walltime, [T|_]),
    Secs is (T - T0) / 1000,
    format(user_error, "% countall_split: ~w solutions, ~w/~w pieces, ~1f s~n", [K, D, NP, Secs]),
    flush_output(user_error).

progress_final(Opts, Count, NP) :-
    (   progress_interval(Opts, _)
    ->  format(user_error, "% countall_split: ~w solutions, ~w/~w pieces, done~n", [Count, NP, NP]),
        flush_output(user_error)
    ;   true
    ).

%   split_pieces(+Model, +Vars, +N, -Pieces): at least N pieces if there
%   are, as prefixes (lists of values) of Vars: [X] for each value X of the
%   first variable if it has N or more, else the consistent value
%   combinations of the first K variables (prefix_combinations/6).
%   Fails if there is nothing to search.
split_pieces(Model, Vars, N, Pieces) :-
    integer(N),
    N >= 1,
    findall(Dom-NVars, (Model, Vars = [V|_], fd_dom(V, Dom), length(Vars, NVars)), [Dom-NVars]),
    findall([X], (X in Dom, label([X])), Pieces0),
    length(Pieces0, Len),
    Len > 0,
    (   ( Len >= N ; NVars =:= 1 )
    ->  Pieces = Pieces0
    ;   prefix_combinations(Model, Vars, 2, NVars, N, Pieces),
        Pieces = [_|_]
    ).

%   split_parts(+Model, +Vars, +N, -Parts): Model in a findall (no bindings,
%   no constraints stay); the values of the first variable's domain after
%   propagation, cut into at most N runs of consecutive values range(Lo,
%   Hi); if there are fewer than N values, the consistent value
%   combinations of the first K variables (the smallest K >= 2 that gives
%   N, at most all variables), cut into at most N runs prefixes(Ps).
%   Fails if there is nothing to search (Model fails, or no combination).
split_parts(Model, Vars, N, Parts) :-
    integer(N),
    N >= 1,
    findall(Dom-NVars, (Model, Vars = [V|_], fd_dom(V, Dom), length(Vars, NVars)), [Dom-NVars]),
    findall(X, (X in Dom, label([X])), Values),
    length(Values, Len),
    Len > 0,
    (   ( Len >= N ; NVars =:= 1 )
    ->  groups(Values, N, Groups),
        maplist(range_part, Groups, Parts)
    ;   prefix_combinations(Model, Vars, 2, NVars, N, Ps),
        Ps = [_|_],
        groups(Ps, N, Groups),
        maplist(prefixes_part, Groups, Parts)
    ).

range_part(Group, range(Lo, Hi)) :-
    Group = [Lo|_],
    last(Group, Hi).

prefixes_part(Ps, prefixes(Ps)).

%   the consistent value combinations of the first K variables, as lists,
%   in labeling order (leftmost, up); K grows until there are N of them
prefix_combinations(Model, Vars, K, NVars, N, Ps) :-
    findall(P, (Model, length(P, K), append(P, _, Vars), label(P)), Ps0),
    length(Ps0, L),
    (   ( L >= N ; K >= NVars ; L =:= 0 )
    ->  Ps = Ps0
    ;   K1 is K + 1,
        prefix_combinations(Model, Vars, K1, NVars, N, Ps)
    ).

%   groups(+Xs, +N, -Groups): Xs cut into min(N, |Xs|) runs, in order,
%   whose lengths differ by at most one (the longer ones first)
groups(Xs, N, Groups) :-
    length(Xs, Len),
    M is min(N, Len),
    Q is Len // M,
    R is Len mod M,
    groups_(Xs, 1, M, Q, R, Groups).

groups_([], _, _, _, _, []) :- !.
groups_(Xs, I, M, Q, R, [G|Gs]) :-
    (   I =< R -> Size is Q + 1 ; Size = Q ),
    length(G, Size),
    append(G, Rest, Xs),
    I1 is I + 1,
    groups_(Rest, I1, M, Q, R, Gs).
