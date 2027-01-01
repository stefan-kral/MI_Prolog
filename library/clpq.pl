/* Linear constraints over the rational numbers: CLP(Q).

      {C}   C: constraints, separated by commas

           A = B   A =:= B   A =\= B   A < B   A =< B   A > B   A >= B

   A and B are linear: numbers (1r3, 0.5 (taken as 1r2)), variables, +, -, and
   products and quotients with a number.  Other functions of is/2 are allowed
   where their arguments are numbers.  {X = Y*Z} with unknown Y and Z is an error
   (it does not wait for a value).

      ?- {2*X+3*Y = 12, X-Y = 1}.
      ?- {X >= 2, Y >= 3, X+Y =< 5}.

   All of the system is solved at once: {C} fails if there is no solution, and a
   variable with only one possible value gets it.

   library(clpr) is the same with floats.  The solver is Lib__xclpqr.mlp. */

:- module(clpq, [{}/1]).

:- use_module(library(atts)).
:- use_module(library(lists)).
:- use_module(library(xclpqr)).

:- attribute clpq/1.

{}(C) :- var(C), !, throw(error(instantiation_error,{C})).
{}((A,B)) :- !, {}(A), {}(B).
{}((A;B)) :- !, ( {}(A) ; {}(B) ).
{}(A=B)   :- !, clpq_constraint(=, A, B).
{}(A=:=B) :- !, clpq_constraint(=, A, B).
{}(A=\=B) :- !, clpq_constraint(=\=, A, B).
{}(A<B)   :- !, clpq_constraint(<, A, B).
{}(A=<B)  :- !, clpq_constraint(=<, A, B).
{}(A>B)   :- !, clpq_constraint(>, A, B).
{}(A>=B)  :- !, clpq_constraint(>=, A, B).
{}(C)     :- throw(error(type_error(constraint,C),{C})).

verify_attributes(Var, Other, Goals) :-
        (   get_atts(Var, clpq(S)) -> clpq_bound(S, Other, Goals)
        ;   Goals = []
        ).

project_attributes(QueryVars, AttrVars) :- clpq_project(QueryVars, AttrVars).

% All constraints of the system go to the first variable.
attribute_goal(Var, Goal) :-
        get_atts(Var, clpq(S)),
        clpq_residue(S, Cs, Vs),
        no_attributes(Vs),
        Cs = [C|Cs1],
        conjunction(Cs1, C, Conj),
        Goal = {Conj}.

no_attributes([]).
no_attributes([V|Vs]) :-
        ( var(V) -> put_atts(V, -clpq(_)) ; true ),
        no_attributes(Vs).

conjunction([], C, C).
conjunction([C|Cs], C0, (C0,Conj)) :- conjunction(Cs, C, Conj).
