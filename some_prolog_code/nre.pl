:- module(nre,[nrev/2,appe/3,nrevF1/2,nrevF2/2,pairs_keys_values/3]).

pairs_keys_values([],[],[]).
pairs_keys_values([K-V|Ps],[K|Ks],[V|Vs]) :-
    pairs_keys_values(Ps,Ks,Vs).


appe([],Xs,Xs).
appe([X|Xs],Ys,[X|Zs]) :- appe(Xs,Ys,Zs).

:- public(nrev/2).
nrev([],[]).
nrev([X|Xs],Zs) :- nrev(Xs,Zs0), appe(Zs0,[X],Zs).

:- use_module(library(lists)).

nrevF1([],[]).
nrevF1([X|Xs],Zs) :- nrevF1(Xs,Zs0), append(Zs0,[X],Zs).

nrevF2([],[]).
nrevF2([X|Xs],Zs) :- nrevF2(Xs,Zs0), append_item(Zs0,X,Zs).

