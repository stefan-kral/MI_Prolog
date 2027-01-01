% (2026-12-31) a clause is tried without a choicepoint if all that follow
% certainly fail: type tests, integer comparisons and X = Pattern as first
% goals are looked at in advance (clause_chain of the interpreter, `choice'
% of the JIT).  Same answers, interpreted and jitted.
:- use_module(library(lists)).
:- use_module(library(between)).

:- use_module('testing/guard_choicepoints_mod').

% (looked at before the cut: that runs the cleanup, too)
det(G) :- call_cleanup(G, D = true), ( D == true -> R = yes ; R = no ), !, R == yes.
nondet(G) :- \+ det(G).
sols(X, G, L) :- findall(X, G, L0), L0 == L.

% the last call of a clause is one: no stack for the depth
count(0, _) :- !.
count(N, T) :- N1 is N-1, walk(T), count(N1, T).
walk(X) :- integer(X).
walk(X) :- X = [_|T], walk(T).
len(X, N, N)   :- X = [].
len(X, N0, N)  :- X = [_|T], N1 is N0+1, len(T, N1, N).

all :-
   forall_(member(X, [1,1.5,a,[],f(x),x-y,10000000000000000000000]), det(kind(X,_))),
   det(kind(_, var)) ,
   sols(K, kind([x],K), [list,struct]), sols(K, kind(_,K), [list,var]),
   nondet(kind([x],_)), det(kind([x],struct)),
   sols(Y, sgn(-1,Y), [neg]), sols(Y, sgn(0,Y), [zero]), sols(Y, sgn(5,Y), [pos]),
   det(sgn(-1,_)), det(sgn(0,_)), det(sgn(5,_)),
   % not integers: not decided in advance, but the same answers and errors
   sols(Y, sgn(0.5,Y), [pos]), sols(Y, sgn(1-2,Y), [neg]),
   sols(Y, sgn(-100000000000000000000,Y), [neg]),
   er(sgn(_,_), instantiation_error), er(sgn(a,_), type_error(evaluable,a/0)),
   forall_(member(X-S, [a-a, f(1)-f1, f(1,2)-f2, f(1,2,3)-f3, (1-2)-pair, 7-seven, []-nil]),
           ( sols(Y, shape(X,Y), [S]), det(shape(X,_)) )),
   sols(Y, shape(_,Y), [a,f1,f2,f3,pair,seven,nil]), sols(Y, shape(g(1),Y), []), sols(Y, shape(7.0,Y), []),
   sols(Y, mixed(3,Y), [n,three]), sols(Y, mixed(b,Y), [a,bee]), sols(Y, mixed(f(1),Y), [eff]),
   sols(Y, mixed(4,Y), [n]), sols(Y, mixed(_,Y), [three,bee,eff]),
   det(mixed(4,_)), det(mixed(c,_)), det(mixed(f(1),_)), nondet(mixed(3,_)), nondet(mixed(b,_)),
   sols(Y, open_(1,Y), [i,any]), nondet(open_(1,_)),
   % a constant of the head binds the variable that is tested later
   sols(A, two(A,A), [v,w]),
   % woken goals bind the argument between the clauses' heads and tests
   sols(Q-A, (freeze(Q, A = 1), late(A,Q)), [q-1]),
   % attributed variables: not decided in advance
   sols(A, (freeze(A, member(A,[b,a])), shape(A,a)), [a]),
   numlist(1, 300000, L), len(L, 0, N), N == 300000,
   count(200, 7).
forall_(C, A) :- \+ ( C, \+ A ).
er(G, F) :- catch((G, fail), error(E, _), true), E = F.

:- all.
:- mi_jit:compile_all, mi_jit:compile_all(guard_choicepoints_mod), all.
