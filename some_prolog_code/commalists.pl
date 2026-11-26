
:- module(commalists,[nonvars_to_commalist/2]).

:- use_module(library(lists)).
:- use_module(library(ints)).
:- use_module(library(between)).

nonvars_to_commalist(In,Out) :-
    nonvar(Out),
    !,
    throw(error(uninstantiation_error(Out),nonvars_to_commalist/2)).
nonvars_to_commalist(Es, X) :-
    ground(Es),
    Es = [_|_],
    split_to_commalist(Es,X).

nonvars_to_commalist_2(In,Out) :-
    nonvar(Out),
    !,
    throw(error(uninstantiation_error(Out),nonvars_to_commalist_2/2)).
nonvars_to_commalist_2(Es, X) :-
    ground(Es),
    Es = [_|_],
    split_to_commalist_2(Es,X).


cons([_|_]).

split_to_commalist([E], X) :- !, E = X.
split_to_commalist([E1,E2], X) :- !, X = (E1,E2).
split_to_commalist(Es,(X,Y)) :-
    cons(Prefix),
    cons(Suffix),
%    Prefix = [_|_],
    append(Prefix,Suffix,Es),
%    Suffix = [_|_],
    split_to_commalist(Prefix,X),
    split_to_commalist(Suffix,Y).


split_to_commalist_2(List,Expr) :-
    T =.. [t|List],
    functor(T,_,L),
    items_from_to_commalist(T,1,L,Expr).
   
items_from_to_commalist(T,I0,I,X) :-
    (  'TERM_EQ'(I0,I) % I0 == I
    -> arg(I,T,X)
    ;  z_dec(I,I2), %succ(I2,I),
       X = (A,B),
       (  'TERM_EQ'(I0,I2) % I0 == I2
       -> arg(I0,T,A),
	  arg(I ,T,B)
       ;  betweenX0(I0,I2,I1),
	  z_inc(I1,I3), % succ(I1,I3),
	  items_from_to_commalist(T,I0,I1,A),
	  items_from_to_commalist(T,I3,I ,B)
       )
    ).
    
