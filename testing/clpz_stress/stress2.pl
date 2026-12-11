%  clpz stress test 2: many small constraint problems; t/0 prints one line
%  "Name-Count-FirstSolution" per problem.  Run interpreted and jitted by
%  testing/regr_clpz_stress.pl.  SWI-Prolog clpfd gives the same output
%  except as noted there.

:- module(clpz_stress2, []).
:- use_module(library(clpz)).
:- use_module(library(lists)).
sols(G, T, N, First) :- findall(T, G, L), length(L, N), (L = [F|_] -> First = F ; First = none).
r(Name, G, T) :- catch((sols(G, T, N, F), writeq(Name-N-F)), E, writeq(Name-ex(E))), nl.
t :-
  r(cumul, (Ss = [S1,S2,S3], Ss ins 0..4, cumulative([task(S1,2,_,1,_),task(S2,2,_,1,_),task(S3,2,_,2,_)], [limit(2)]), label(Ss)), Ss),
  r(serial, (Ss = [S1,S2], Ss ins 0..3, serialized(Ss, [2,2]), label(Ss)), Ss),
  r(disj2, ([X1,Y1,X2,Y2] ins 0..2, disjoint2([r(X1,2,Y1,2), r(X2,2,Y2,2)]), label([X1,Y1,X2,Y2])), [X1,Y1,X2,Y2]),
  r(autom, (length(Vs,3), automaton(Vs, [source(a),sink(b)], [arc(a,0,a),arc(a,1,b),arc(b,0,b)]), label(Vs)), Vs),
  r(transp, (transpose([[1,2],[3,4]], T)), T),
  r(sumneq, ([A,B] ins 0..3, sum([A,B], #\=, 3), label([A,B])), A-B),
  r(sumlt, ([A,B,C] ins 0..3, sum([A,B,C], #<, 2), label([A,B,C])), [A,B,C]),
  r(reifchain, ([A,B,C] ins 0..1, (A #= 1) #<==> (B #= 0), (B #= 1) #==> (C #= 1), label([A,B,C])), [A,B,C]),
  r(reifcount, (Vs = [V1,V2,V3,V4], Vs ins 0..2, (V1 #= 1) #<==> R1, (V2 #= 1) #<==> R2, (V3 #= 1) #<==> R3, (V4 #= 1) #<==> R4, sum([R1,R2,R3,R4], #=, 2), label(Vs)), Vs),
  r(notreif, ([A,B] ins 0..2, #\ (A #= B), label([A,B])), A-B),
  r(xor, ([A,B] ins 0..1, (A #= 1) #\ (B #= 1), label([A,B])), A-B),
  r(maxexpr, ([X,Y] ins 0..4, X #= max(Y, 2), label([X,Y])), X-Y),
  r(minexpr, ([X,Y] ins 0..4, X #= min(Y, 2), label([X,Y])), X-Y),
  r(powr, ([X,Y] ins 0..9, X #= Y^2, label([X,Y])), X-Y),
  r(remneg, (X in -7..7, X rem 3 #= -1, label([X])), X),
  r(modneg, (X in -7..7, X mod 3 #= 2, label([X])), X),
  r(divz, (X in -7..7, X // 2 #= -2, label([X])), X),
  r(alldist_h, (Vs = [A,B,C], A in 1..2, B in 1..2, C in 1..3, all_distinct(Vs), label(Vs)), Vs),
  r(alldist_f, (Vs = [A,B,C], Vs ins 1..2, all_distinct(Vs)), Vs),
  r(elem2, (element(I, [5,6,7], 6)), I),
  r(elem3, (element(I, [5,6,7], V), V #> 5, label([I,V])), I-V),
  r(chain, ([A,B,C] ins 1..3, chain(#<, [A,B,C])), [A,B,C]),
  r(circ5, (length(Cs,5), circuit(Cs), findall(x, label(Cs), L), length(L,N)), N),
  r(labmin, ([X,Y] ins 0..9, X + Y #= 9, labeling([min(X-Y)], [X,Y])), X-Y),
  r(labmaxdown, ([X,Y] ins 0..3, X #\= Y, labeling([max(X), down], [X,Y])), X-Y),
  r(inset, (X in 1..10, X in 3..5 \/ 8..20, fd_dom(X, D)), D),
  r(fdinf, (X #> 3, fd_inf(X, I), fd_sup(X, S)), I-S),
  r(bigint, (X #= 2^70 + 1, Y #= X mod 7), X-Y),
  r(lin, ([X,Y] ins -10..10, 3*X - 2*Y #= 7, X + Y #= 4), X-Y),
  r(neg1, (X in 0..5, #\ X #= 3, fd_dom(X, D)), D).
