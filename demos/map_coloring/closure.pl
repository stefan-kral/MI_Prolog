:- use_module(library(lists)).


path_to_([X|Xs],To,R_2,Seen) :-
    (  Xs = [],
       X = To

    ;  Xs = [Y|_],
       dif(X,To),
       border_with(X,Y), %call(R_2,X,Y),
       \+ member(Y,Seen),
       path_to_(Xs,To,R_2,[Y|Seen])
    ).

