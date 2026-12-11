%  clpz stress test 1: many small constraint problems; t/0 prints one line
%  "Name-Count-FirstSolution" per problem.  Run interpreted and jitted by
%  testing/regr_clpz_stress.pl.  SWI-Prolog clpfd gives the same output
%  except as noted there.

:- module(clpz_stress1, []).
:- use_module(library(clpz)).
:- use_module(library(lists)).
:- use_module(library(compat)).
queens(N, Qs, Opts) :- length(Qs, N), Qs ins 1..N, safe(Qs), labeling(Opts, Qs).
safe([]).
safe([Q|Qs]) :- no_attack(Q, Qs, 1), safe(Qs).
no_attack(_, [], _).
no_attack(Q, [Q1|Qs], D) :- Q #\= Q1, abs(Q - Q1) #\= D, D1 is D + 1, no_attack(Q, Qs, D1).
sols(G, T, N, First) :- findall(T, G, L), length(L, N), (L = [F|_] -> First = F ; First = none).
r(Name, G, T) :- catch((sols(G, T, N, F), writeq(Name-N-F)), E, writeq(Name-ex(E))), nl.
t :-
  forall(member(O, [[], [ff], [ffc], [min], [max], [down], [step], [enum], [bisect], [ff,down], [ff,bisect], [max,down]]),
         ( r(q6(O), queens(6,Q,O), Q), r(q8(O), queens(8,Q,O), Q) )),
  r(sum, ([A,B,C] ins 0..5, sum([A,B,C], #=, 7), label([A,B,C])), [A,B,C]),
  r(scal, ([A,B] ins -3..3, scalar_product([2,3],[A,B],#=,1), label([A,B])), [A,B]),
  r(reif, ([A,B] ins 0..3, (A #< B) #<==> R, label([A,B,R])), [A,B,R]),
  r(reif2, ([A,B] ins 0..2, (A #= 1 #\/ B #= 2) #==> R, label([A,B,R])), [A,B,R]),
  r(elem, (X in 1..4, element(X, [3,1,4,1], V), label([X,V])), X-V),
  r(gcc, (length(Vs,4), Vs ins 1..3, global_cardinality(Vs, [1-2,2-1,3-1]), label(Vs)), Vs),
  r(tuples, (tuples_in([[X,Y]], [[1,2],[2,3],[3,1],[2,2]]), label([X,Y])), X-Y),
  r(circuit, (length(Cs,4), circuit(Cs), label(Cs)), Cs),
  r(alldiff, (length(Ds,4), Ds ins 1..4, all_different(Ds), label(Ds)), Ds),
  r(alldist, (length(Ds,4), Ds ins 1..4, all_distinct(Ds), Ds = [_,2|_], label(Ds)), Ds),
  r(neg, (X in -5..5, X*X #= 9, label([X])), X),
  r(divmod, ([X,Y] ins 0..10, X // 3 #= 2, X mod 4 #= Y, label([X,Y])), X-Y),
  r(minmax, ([X,Y] ins 0..5, X + Y #= 5, labeling([max(X*Y)], [X,Y])), X-Y),
  r(minexp, ([X,Y] ins 0..5, X + Y #>= 4, labeling([min(X+2*Y)], [X,Y])), X-Y),
  r(holes, (X in 1..3 \/ 7..9 \/ 12..12, X #\= 8, label([X])), X),
  r(holesdown, (X in 1..3 \/ 7..9 \/ 12..12, X #\= 2, labeling([down],[X])), X),
  r(holesstep, (X in 1..2 \/ 5..5 \/ 9..10, labeling([step],[X])), X),
  r(holesbis, (X in 1..2 \/ 5..5 \/ 9..10, labeling([bisect],[X])), X),
  r(infsup, (X #> 3, X #< 7, label([X])), X),
  r(fdsize, (X in 1..10, X #\= 5, fd_size(X, S), fd_dom(X, D)), S-D),
  r(zcmp, (zcompare(O, 3, X), X in 1..5, label([X])), O-X),
  r(lex, (length(L1,2), length(L2,2), append(L1,L2,LL), LL ins 0..1, lex_chain([L1,L2]), label(LL)), LL),
  r(sendmore, ([S,E,N,D,M,O,R,Y] ins 0..9, all_different([S,E,N,D,M,O,R,Y]),
      S*1000+E*100+N*10+D + M*1000+O*100+R*10+E #= M*10000+O*1000+N*100+E*10+Y, M #\= 0, S #\= 0,
      label([S,E,N,D,M,O,R,Y])), [S,E,N,D,M,O,R,Y]).
