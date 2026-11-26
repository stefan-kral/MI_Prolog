blam([]).
blam([L|L]) :- blam(L).

blam3([X,Y],X,Y).
blam3([L|L],X,Y) :- blam3(L,X,Y).

blam3b([_,_]).
blam3b([Ll|Lr]) :- blam3b(Ll),blam3b(Lr).


ptree(1).
ptree(X+X) :- ptree(X).

qtree_(1,[]).
qtree_(X+Y,[_|Ls]) :- qtree_(X,Ls),qtree_(Y,Ls).
