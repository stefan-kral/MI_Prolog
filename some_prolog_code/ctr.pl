:- module(ctr,[loop/1]).

:- use_module(library(atts)).

:- attribute ctr/1, other/1.

loop(X) :-
    get_atts(X,ctr(I)),
    (  I > 0
    -> I0 is I-1,
%       (I /\ (I-1) =:= 0 -> write({I}) ; true),
       put_atts(X,ctr(I0)),
       loop(X)
    ;  write(done),nl
    ).

