% -*- prolog -*-

:- use_module(library(lists)).
:- use_module(library(lambda)).
:- use_module(library(debug)).
:- use_module(library(clpz)).
:- [closure].
%:- ['border_with.europe'].

prep(max_path_len = L, start = Start, with_neighbors = WithNeighbors) :-
    setof(Country, Path^Rest^( length_bound(Path,L),
			       Path = [Start|Rest],
			       path_to_(Path,Country,border_with,[Start]) ), Countries),

    maplist(\ Country^(Country-Neibs)^
	     findall(Neib, ( border_with(Country,Neib), member(Neib,Countries) ), Neibs),
	    Countries,
	    WithNeighbors).

maybe_neq(WithColor,Color,Country,Neib) :-
    (  Neib @=< Country
    -> true
    ;  member(t(Neib,NeibColor,_), WithColor),
       Color #\= NeibColor
    ).


pair_triple_color(Country-Neibs, t(Country,Color,Neibs), Color).

coloring_(WithNeighbors, AllColors) :-
    maplist(pair_triple_color, WithNeighbors, WithColor, AllColors),
    maplist(WithColor+\ t(Country,Color,Neibs)^
		      maplist(maybe_neq(WithColor,Color,Country), Neibs),
	    WithColor).

%%%

doit_seq(Start,L,N) :-
    prep(max_path_len = L, start=Start, with_neighbors=List),
    maplist(\ (V-Ns)^(D-(V-Ns))^(length(Ns,D0),D is -D0),List,AugList0),
    keysort(AugList0,Sorted0),
    maplist(\ (_-(V-Ns))^(V-Ns)^true,Sorted0, Normal0),

    coloring_(Normal0,AllColors0),
    AllColors0 ins 1..4,
    value_precedence(AllColors0),
    time(countall(labeling([enum],AllColors0),N)).

:- use_module(library(clpz_parallel)).
doit_par(Start,L,Labeling_options,N) :-
    prep(max_path_len = L, start=Start, with_neighbors=List),
    maplist(\ (V-Ns)^(D-(V-Ns))^(length(Ns,D0),D is -D0),List,AugList0),
    keysort(AugList0,Sorted0),
    maplist(\ (_-(V-Ns))^(V-Ns)^true,Sorted0, Normal0),

    M = (coloring_(Normal0,AllColors0),
	 AllColors0 ins 1..4,
	 value_precedence(AllColors0)),
    time(countall_split(M,AllColors0,Labeling_options,1024,N)).


%%%

value_precedence(Vs) :- vp(Vs, 0).

vp([], _).
vp([V|Vs], Max0) :-
    V #=< Max0 + 1,
    Max #= max(Max0, V),
    vp(Vs, Max).

%%%
