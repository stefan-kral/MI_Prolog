:- module(naive_reverse,[nrev/2,appe/3]). % -*- prolog -*-

appe([],Xs,Xs).
appe([X|Xs],Ys,[X|Zs]) :-
    appe(Xs,Ys,Zs).

(* nrev(As,Bs) :- write({as=As,bs=Bs}),nl,false. *)
nrev([],[]).
nrev([X|Xs],Zs) :-
    nrev(Xs,Zs0),
    appe(Zs0,[X],Zs).

:- use_module(library(lists),[append/3]).
nrevA([],[]).
nrevA([X|Xs],Zs) :-
    nrevA(Xs,Zs0),
    append(Zs0,[X],Zs).

