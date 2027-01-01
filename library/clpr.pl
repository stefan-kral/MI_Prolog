/* Linear constraints over the floats: CLP(R).

      {C}   C: constraints, separated by commas

           A = B   A =:= B   A =\= B   A < B   A =< B   A > B   A >= B

   A and B are linear: numbers (0.5), variables, +, -, and
   products and quotients with a number.  Other functions of is/2 are allowed
   where their arguments are numbers.  {X = Y*Z} with unknown Y and Z is an error
   (it does not wait for a value).

      ?- {2*X+3*Y = 12, X-Y = 1}.
      ?- {X >= 2, Y >= 3, X+Y =< 5}.

      sup(E, S), inf(E, I)        S: the least upper bound of the expression E,
                                  I: the greatest lower bound.  They fail if
                                  there is none.
      maximize(E), minimize(E)    E gets that value.  They fail if there is none,
                                  or if E only comes close to it ({X > 1}).

      ?- {2*X+Y =< 16, X+2*Y =< 11, X+3*Y =< 15, Z = 30*X+50*Y}, maximize(Z).

   All of the system is solved at once: {C} fails if there is no solution, and a
   variable with only one possible value gets it.

   What is closer to 0 than 1.0e-10 counts as 0.  library(clpq) is exact.  The solver is Lib__xclpqr.mlp. */

:- module(clpr, [{}/1,
                 sup/2,
                 inf/2,
                 maximize/1,
                 minimize/1
                ]).

:- use_module(library(atts)).
:- use_module(library(lists)).
:- use_module(library(xclpqr)).

:- attribute clpr/1.

{}(C) :- var(C), !, throw(error(instantiation_error,{C})).
{}((A,B)) :- !, {}(A), {}(B).
{}((A;B)) :- !, ( {}(A) ; {}(B) ).
{}(A=B)   :- !, clpr_constraint(=, A, B).
{}(A=:=B) :- !, clpr_constraint(=, A, B).
{}(A=\=B) :- !, clpr_constraint(=\=, A, B).
{}(A<B)   :- !, clpr_constraint(<, A, B).
{}(A=<B)  :- !, clpr_constraint(=<, A, B).
{}(A>B)   :- !, clpr_constraint(>, A, B).
{}(A>=B)  :- !, clpr_constraint(>=, A, B).
{}(C)     :- throw(error(type_error(constraint,C),{C})).

sup(E, S) :- clpr_optimum(max, E, S).
inf(E, I) :- clpr_optimum(min, E, I).

maximize(E) :- clpr_optimize(max, E).
minimize(E) :- clpr_optimize(min, E).

verify_attributes(Var, Other, Goals) :-
        (   get_atts(Var, clpr(S)) -> clpr_bound(S, Other, Goals)
        ;   Goals = []
        ).

project_attributes(QueryVars, AttrVars) :- clpr_project(QueryVars, AttrVars).

% All constraints of the system go to the first variable.
attribute_goal(Var, Goal) :-
        get_atts(Var, clpr(S)),
        clpr_residue(S, Cs, Vs),
        no_attributes(Vs),
        Cs = [C|Cs1],
        conjunction(Cs1, C, Conj),
        Goal = {Conj}.

no_attributes([]).
no_attributes([V|Vs]) :-
        ( var(V) -> put_atts(V, -clpr(_)) ; true ),
        no_attributes(Vs).

conjunction([], C, C).
conjunction([C|Cs], C0, (C0,Conj)) :- conjunction(Cs, C, Conj).
