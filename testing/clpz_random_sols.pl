%  Random small clpz problems (#\=, #=<, all_distinct, #>, #=) on 3..6
%  variables in 1..5: prints, per problem, the domains after posting and
%  all solutions in labeling order.  For comparing two builds (e.g. before
%  and after a change to propagation), interpreted and jitted:
%    ./MI_Pl.opt --goal "['testing/clpz_random_sols'], go(1500), halt" > a.txt
%  (random/3 starts from the same seed, so the problems are the same).

:- use_module(library(clpz)).
:- use_module(library(random)).
:- use_module(library(lists)).
:- use_module(library(between)).
:- use_module(library(compat)).
rnd(L,U,X) :- U1 is U+1, random(L,U1,X).
con(Vs) :- length(Vs,N), rnd(0,5,K),
   ( K =:= 0 -> nth1(I,Vs,X), nth1(J,Vs,Y), I < J, !, rnd(-2,2,C), X #\= Y + C
   ; K =:= 1 -> rnd(1,3,A), rnd(1,3,B), nth1(I,Vs,X), nth1(J,Vs,Y), rnd(2,12,S), A*X + B*Y #=< S
   ; K =:= 2 -> findall(V, (member(V,Vs), rnd(0,1,1)), Ws), all_distinct(Ws)
   ; K =:= 3 -> nth1(I,Vs,X), nth1(J,Vs,Y), I \== J, X #> Y
   ; K =:= 4 -> nth1(I,Vs,X), nth1(J,Vs,Y), nth1(_,Vs,Z), Z #= X + Y
   ; rnd(1,N,I), nth1(I,Vs,X), rnd(1,5,C), X #\= C ).
one :- rnd(3,6,N), length(Vs,N), Vs ins 1..5, rnd(1,5,M), length(Cs,M),
   cons(Cs, Vs),
   maplist(fd_dom, Vs, Ds0), write(Ds0), write(' '),
   ( rnd(0,1,0) -> O = [ff] ; O = [] ),
   findall(Vs, labeling(O,Vs), Sols), length(Sols,L), write(L), write(' '), write(Sols), nl.
go(K) :- forall(between(1,K,_), (catch(one,E,(write(e(E)),nl)) -> true ; write(f), nl)).
cons([], _).
cons([_|Cs], Vs) :- ( con(Vs) -> true ; true ), cons(Cs, Vs).
