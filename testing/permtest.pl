% -*- prolog -*-

:- use_module(library(between)).
:- use_module(library(lists)).
:- use_module(library(ints)).

:- prolog:compile_unify_head_using_dynlink([(user:myperm([],[])),
	   		   	            (user:myperm([X|Xs],[Z|Zs0]) :- sele(Z,[X|Xs],Xs0),myperm(Xs0,Zs0))]).

