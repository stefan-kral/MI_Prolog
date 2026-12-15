%  library(lambda) in Prolog, after Ulrich Neumerkel's library(lambda):
%  the reference for the native Lib__lambda (bench/lambda/run.sh compares
%  the two, interpreted and with the JIT).  Same predicates, same semantics.
:- module(lambda_pl, [(^)/3, (^)/4, (^)/5, (^)/6, (^)/7, (^)/8,
                      (\)/1, (\)/2, (\)/3, (\)/4, (\)/5, (\)/6, (\)/7,
                      (+\)/2, (+\)/3, (+\)/4, (+\)/5, (+\)/6, (+\)/7, (+\)/8]).
:- op(201, xfx, +\).

:- meta_predicate
     no_hat_call(0),
     ^(?,0,?), ^(?,1,?,?), ^(?,2,?,?,?), ^(?,3,?,?,?,?), ^(?,4,?,?,?,?,?),
     ^(?,5,?,?,?,?,?,?),
     \(0), \(1,?), \(2,?,?), \(3,?,?,?), \(4,?,?,?,?), \(5,?,?,?,?,?),
     \(6,?,?,?,?,?,?),
     +\(?,0), +\(?,1,?), +\(?,2,?,?), +\(?,3,?,?,?), +\(?,4,?,?,?,?),
     +\(?,5,?,?,?,?,?), +\(?,6,?,?,?,?,?,?).

^(V1, Goal, V1) :- no_hat_call(Goal).
^(V1, Goal, V1, V2) :- call(Goal, V2).
^(V1, Goal, V1, V2, V3) :- call(Goal, V2, V3).
^(V1, Goal, V1, V2, V3, V4) :- call(Goal, V2, V3, V4).
^(V1, Goal, V1, V2, V3, V4, V5) :- call(Goal, V2, V3, V4, V5).
^(V1, Goal, V1, V2, V3, V4, V5, V6) :- call(Goal, V2, V3, V4, V5, V6).

\(FC) :- copy_term_nat(FC, C), no_hat_call(C).
\(FC, V1) :- copy_term_nat(FC, C), call(C, V1).
\(FC, V1, V2) :- copy_term_nat(FC, C), call(C, V1, V2).
\(FC, V1, V2, V3) :- copy_term_nat(FC, C), call(C, V1, V2, V3).
\(FC, V1, V2, V3, V4) :- copy_term_nat(FC, C), call(C, V1, V2, V3, V4).
\(FC, V1, V2, V3, V4, V5) :- copy_term_nat(FC, C), call(C, V1, V2, V3, V4, V5).
\(FC, V1, V2, V3, V4, V5, V6) :- copy_term_nat(FC, C), call(C, V1, V2, V3, V4, V5, V6).

+\(GV, FC) :- copy_term_nat(GV+FC, GV+C), no_hat_call(C).
+\(GV, FC, V1) :- copy_term_nat(GV+FC, GV+C), call(C, V1).
+\(GV, FC, V1, V2) :- copy_term_nat(GV+FC, GV+C), call(C, V1, V2).
+\(GV, FC, V1, V2, V3) :- copy_term_nat(GV+FC, GV+C), call(C, V1, V2, V3).
+\(GV, FC, V1, V2, V3, V4) :- copy_term_nat(GV+FC, GV+C), call(C, V1, V2, V3, V4).
+\(GV, FC, V1, V2, V3, V4, V5) :- copy_term_nat(GV+FC, GV+C), call(C, V1, V2, V3, V4, V5).
+\(GV, FC, V1, V2, V3, V4, V5, V6) :- copy_term_nat(GV+FC, GV+C), call(C, V1, V2, V3, V4, V5, V6).

no_hat_call(MGoal) :-
    strip_module(MGoal, _, Goal),
    (  nonvar(Goal), Goal = (_^_)
    -> throw(error(existence_error(lambda_parameter, MGoal), _))
    ;  call(MGoal)
    ).
