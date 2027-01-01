/* Linear constraints over the rational numbers: CLP(Q).

      {C}   C: constraints, separated by commas

           A = B   A =:= B   A =\= B   A < B   A =< B   A > B   A >= B

   A and B are expressions: numbers (1r3, 0.5 (taken as 1r2)), variables, and
   the functions of is/2.  The solver knows all about what is linear.  A
   product of two variables, X/Y, X^N, sin(X) and so on wait until so much is
   known that they are linear, or have a value; X = Y*Z with Z = 2 is X = 2*Y.
   Also, X^N = C, abs(X) = C and X/Y = C are solved for X if there is one
   solution.  As there is no rational number with X*X = 2, {X*X = 2} fails.
   What has no value, like 1/0, makes a constraint fail (but 0*E is 0 and E^0
   is 1, whatever E is).

      ?- {2*X+3*Y = 12, X-Y = 1}.
      ?- {X >= 2, Y >= 3, X+Y =< 5}.

      sup(E, S), inf(E, I)        S: the least upper bound of the expression E,
                                  I: the greatest lower bound.  They fail if
                                  there is none.
                                  E may have squares and products in it, as long
                                  as it is convex (sup: concave), like a sum of
                                  squares.  Of what else waits only this is taken
                                  into account: abs(X) >= X, abs(X) >= -X,
                                  max(X,Y) >= X, ..., X^2 >= 0, sqrt(X) >= 0.
      maximize(E), minimize(E)    E gets that value.  They fail if there is none,
                                  or if E only comes close to it ({X > 1}).

      ?- {2*X+Y =< 16, X+2*Y =< 11, X+3*Y =< 15, Z = 30*X+50*Y}, maximize(Z).

      ?- {X+Y = 3, Z = X^2+2*Y^2}, minimize(Z).

      sup(E, S, Xs, Vs), inf(E, I, Xs, Vs)
                                  Vs: values of Xs where E has that bound.
      bb_inf(Xs, E, I), bb_inf(Xs, E, I, Vs)
                                  I: the infimum of E if the variables Xs are to be
                                  integers, Vs: their values then.  This takes
                                  into account all constraints on Xs, and finds
                                  the least sum of squares, too.  If Xs have no
                                  bounds there are rare cases where it does not
                                  end.
      bb_inf(Xs, E, I, Vs, Eps)   Numbers so close to an integer are tried as
                                  integers first: a hint (0 in bb_inf/[3,4]).

      ?- {X >= 1r2, Y >= X, 2*X+3*Y >= 11}, bb_inf([X,Y], X+Y, I, Vs).

      entailed(C)                 C holds in all solutions.  The system does not
                                  change.

      ?- {X >= 2, Y = X+1}, entailed(Y > 2).

   All of the system is solved at once: {C} fails if there is no solution, and a
   variable with only one possible value gets it.

   library(clpr) is the same with floats.  The solver is Lib__xclpqr.mlp. */

:- module(clpq, [{}/1,
                 sup/2,
                 sup/4,
                 inf/2,
                 inf/4,
                 bb_inf/3,
                 bb_inf/4,
                 bb_inf/5,
                 maximize/1,
                 minimize/1,
                 entailed/1
                ]).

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

sup(E, S) :- clpq_optimum(max, E, S).
inf(E, I) :- clpq_optimum(min, E, I).

sup(E, S, Xs, Vs) :- clpq_vertex(max-Xs, E, S, Vs).
inf(E, I, Xs, Vs) :- clpq_vertex(min-Xs, E, I, Vs).

bb_inf(Xs, E, I)          :- clpq_bb_inf(Xs, E, I-_, default).
bb_inf(Xs, E, I, Vs)      :- clpq_bb_inf(Xs, E, I-Vs, default).
bb_inf(Xs, E, I, Vs, Eps) :- clpq_bb_inf(Xs, E, I-Vs, Eps).

maximize(E) :- clpq_optimize(max, E).
minimize(E) :- clpq_optimize(min, E).

% C has to be possible, too: with 1/0 in it, neither C nor its opposite is.
entailed(C) :-
        opposite(C, D),
        \+ {D},
        \+ \+ {C}.

opposite(C, _) :- var(C), !, throw(error(instantiation_error,entailed(C))).
opposite((A,B), (C;D)) :- !, opposite(A, C), opposite(B, D).
opposite((A;B), (C,D)) :- !, opposite(A, C), opposite(B, D).
opposite(A=B,   A=\=B) :- !.
opposite(A=:=B, A=\=B) :- !.
opposite(A=\=B, A=B)   :- !.
opposite(A<B,   A>=B)  :- !.
opposite(A=<B,  A>B)   :- !.
opposite(A>B,   A=<B)  :- !.
opposite(A>=B,  A<B)   :- !.
opposite(C, _) :- throw(error(type_error(constraint,C),entailed(C))).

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
