same_len([],[]).
same_len([_|Xs],[_|Ys]) :- same_len(Xs,Ys).
