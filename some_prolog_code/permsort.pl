
:- module(permsort,[permsortA/2,permsortB/2]).

:- use_module(library(lists)).
:- compile(myfreeze). % use_module(library(myfreeze)).

:- use_module(library(random)).
:- use_module(library(between)).

ordered_si([]).
ordered_si([X|Xs]) :-
    ordered_prev_si(Xs,X).

ordered_prev_si([],_).
ordered_prev_si([X1|Xs],X0) :-
    myfreeze:myfreeze(X0,myfreeze:myfreeze(X1,X0 @< X1)),
    ordered_prev_si(Xs,X1).

myperm([],[]).
myperm([X|Xs], Zs) :-
    myperm(Xs,Zs0),
    select(X,Zs,Zs0).

call_runtime(G,RT) :-
    statistics(runtime,_),
    call(G),
    statistics(runtime,[_,RT]).

permsortA(Es,Xs) :-
    same_length(Es,Xs),
    myperm(Es,Xs),
    ordered_si(Xs).

permsortB(Es,Xs) :-
    same_length(Es,Xs),
    ordered_si(Xs),
    myperm(Es,Xs).
