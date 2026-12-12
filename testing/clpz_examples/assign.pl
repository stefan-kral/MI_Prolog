%  Assignment problem with element/3 -- benchmark contributed by Stefan
%  Kral (2026-12-12).  Changes for the collection: library(clpz) instead of
%  library(clpfd) (SWI: through the shim bench/clpz/shims/swi/clpz.pl),
%  library(time) for time/1, run/0 without forall/2, no encoding/1
%  directive (MI has none; it reads UTF-8 anyway).
%
%  N persons, N tasks, a cost matrix; every person exactly one task,
%  minimize the total cost.
%
%  Standalone:
%    MI:     ./MI_Pl.opt --goal "['testing/clpz_examples/assign'], run, halt"
%    SWI:    swipl -p library=bench/clpz/shims/swi testing/clpz_examples/assign.pl
%            ?- bench(8).
%    Scryer: scryer-prolog testing/clpz_examples/assign.pl
%
%  Optimal costs: N=8: 154, N=10: 105, N=12: 133, N=14: 127 (SWI clpfd
%  agrees; with ties the assignment found may differ between systems).

:- use_module(library(clpz)).
:- use_module(library(lists)).
:- use_module(library(time)).

% deterministic cost matrix (LCG), so that runs are comparable
cost_matrix(N, Rows) :-
    length(Rows, N),
    foldl(make_row(N), Rows, 12345, _).

make_row(N, Row, S0, S) :-
    length(Row, N),
    foldl(rnd, Row, S0, S).

rnd(X, S0, S) :-
    S is (S0 * 1103515245 + 12345) mod 2147483648,
    X is 1 + (S >> 16) mod 99.

assign(Rows, Tasks, Total) :-
    length(Rows, N),
    length(Tasks, N),
    Tasks ins 1..N,
    all_different(Tasks),
    maplist(person_cost, Rows, Tasks, Costs),   % <-- element/3
    sum(Costs, #=, Total),
    labeling([ff, min(Total)], Tasks).

person_cost(Row, Task, Cost) :-
    element(Task, Row, Cost).

bench(N) :-
    cost_matrix(N, Rows),
    time(once(assign(Rows, Tasks, Total))),
    format("N=~w  assignment=~w  cost=~w~n", [N, Tasks, Total]).

run :- run_([8,10,12,14]).

run_([]).
run_([N|Ns]) :- bench(N), run_(Ns).
