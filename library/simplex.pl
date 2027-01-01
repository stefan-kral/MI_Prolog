/* Linear programs: library(simplex) as it is in SWI-Prolog and Scryer Prolog.
   A linear program is a term, not a system of constraints on Prolog variables:
   its variables are atoms or compound terms without variables, such as x(1).
   They are >= 0.  All is computed with rational numbers.

      gen_state(S)                 S: a linear program without constraints
      constraint(C, S0, S)         C: L =< B, L = B, L >= B, or integral(X).
                                   L is a list that stands for its sum, its
                                   elements are Number*X or X, B is a number.
      constraint(Name, C, S0, S)   the same, with a name for C
      constraint_add(Name, L, S0, S)
                                   L is added to the left side of that one
      maximize(L, S0, S), minimize(L, S0, S)
                                   S: S0 and its solution with the largest or the
                                   smallest sum L.  They fail if there is none.
      objective(S, V)              V: the sum L then
      variable_value(S, X, V)      V: the value of X then (0 if X is not in S)
      shadow_price(S, Name, V)     V: what 1 more on the right side of that
                                   constraint would add to the sum L

      transportation(Supplies, Demands, Costs, Plan)
                                   Plan: the cheapest way to bring the Supplies to
                                   the Demands.  A row of Costs and of Plan for each
                                   supply, in it a number for each demand.  It fails
                                   if Supplies and Demands have not the same sum.
      assignment(Costs, Plan)      the same, all supplies and demands being 1

   With DCG notation the states need not be written:

      knapsack(S) :- gen_state(S0), phrase(knapsack, S0, S).

      knapsack -->
         constraint([6*x(1), 4*x(2)] =< 8),
         constraint([x(1)] =< 1),
         constraint([x(2)] =< 2),
         maximize([7*x(1), 4*x(2)]).

      ?- knapsack(S), variable_value(S, x(1), X1), variable_value(S, x(2), X2).
         X1 = 1, X2 = 1r2.

   The solver is that of library(clpq): Lib__xclpqr.mlp. */

:- module(simplex, [gen_state/1,
                    constraint/3,
                    constraint/4,
                    constraint_add/4,
                    maximize/3,
                    minimize/3,
                    objective/2,
                    variable_value/3,
                    shadow_price/3,
                    transportation/4,
                    assignment/2
                   ]).

:- use_module(library(assoc)).
:- use_module(library(lists)).
:- use_module(library(xclpqr)).

/* linear_program(Constraints, Integers, Solution), the newest one first:
   c(Name, Row), Name being name(N) or none, and Row row(Left, Op, Right).
   Solution: none, or solution(Direction-Objective, Optimum, Values, Assoc, Prices),
   Prices being a variable until the first one is wanted. */

gen_state(linear_program([], [], none)).

constraint(C, S0, S) :- add(C, none, S0, S).

constraint(Name, C, S0, S) :- add(C, name(Name), S0, S).

add(C, _, _, _) :- var(C), !, throw(error(instantiation_error,constraint(C))).
add(integral(X), _, S0, S) :- !,
        program(S0, Cs, Is),
        simplex_sum([X], [_*Y]),
        S = linear_program(Cs, [Y|Is], none).
add(C, Name, S0, S) :-
        relation(C, Op, Left0, Right0), !,
        program(S0, Cs, Is),
        simplex_sum(Left0, Left),
        Right is rationalize(Right0),
        S = linear_program([c(Name,row(Left,Op,Right))|Cs], Is, none).
add(C, _, _, _) :- throw(error(type_error(linear_constraint,C),constraint(C))).

relation(L=<R, =<, L, R).
relation(L>=R, >=, L, R).
relation(L=R,  =,  L, R).

program(S, Cs, Is) :-
        (   nonvar(S), S = linear_program(Cs, Is, _) -> true
        ;   var(S) -> throw(error(instantiation_error,linear_program(S)))
        ;   throw(error(type_error(linear_program,S),linear_program(S)))
        ).

constraint_add(Name, Left0, S0, S) :-
        program(S0, Cs0, Is),
        simplex_sum(Left0, Left),
        named(Cs0, Name, Left, Cs),
        S = linear_program(Cs, Is, none).

named([c(N,Row)|Cs0], Name, Left, Cs) :-
        (   N == name(Name) ->
            Row = row(Left0,Op,Right),
            append(Left0, Left, Left1),
            Cs = [c(N,row(Left1,Op,Right))|Cs0]
        ;   Cs = [c(N,Row)|Cs1],
            named(Cs0, Name, Left, Cs1)
        ).

maximize(Objective, S0, S) :- optimum(max, Objective, S0, S).

minimize(Objective, S0, S) :- optimum(min, Objective, S0, S).

optimum(Dir, Objective0, S0, S) :-
        program(S0, Cs, Is),
        simplex_sum(Objective0, Objective),
        rows(Cs, [], Rows),
        simplex_solve(Dir-Objective, Rows, Is, Optimum-Values),
        list_to_assoc(Values, Assoc),
        S = linear_program(Cs, Is, solution(Dir-Objective,Optimum,Values,Assoc,_)).

rows([], Rows, Rows).
rows([c(_,Row)|Cs], Rows0, Rows) :- rows(Cs, [Row|Rows0], Rows).

objective(linear_program(_,_,solution(_,Optimum,_,_,_)), Optimum).

variable_value(linear_program(_,_,solution(_,_,_,Assoc,_)), X, V) :-
        (   get_assoc(X, Assoc, V0) -> V = V0 ; V = 0 ).

shadow_price(linear_program(Cs,Is,solution(Goal,_,Values,_,Prices)), Name, V) :-
        (   nonvar(Prices) -> true
        ;   rows(Cs, [], Rows),
            simplex_prices(Goal, Rows, Is-Values, Ps),
            reverse(Ps, Prices)
        ),
        price(Cs, Prices, Name, V0), !,
        V = V0.

price([c(N,_)|Cs], [P|Ps], Name, V) :-
        (   N == name(Name) -> V = P ; price(Cs, Ps, Name, V) ).

transportation(Supplies, Demands, Costs, Plan) :-
        simplex_transportation(Supplies, Demands, Costs, Plan).

assignment(Costs, Plan) :-
        ones(Costs, Ones),
        simplex_transportation(Ones, Ones, Costs, Plan).

ones([], []).
ones([_|Xs], [1|Os]) :- ones(Xs, Os).
