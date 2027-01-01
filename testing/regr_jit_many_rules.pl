% -*- prolog -*-
% JIT: predicates with many clauses that are not facts.  From 200 clauses on
% each function of the generated code is defined by itself (they were one
% recursive group, and ocamlopt took time quadratic in its size), and calls of
% such a predicate, also its own, go through its reference.  Same answers
% interpreted and jitted.

:- use_module(library(lists)).
:- use_module(library(between)).

mr_file('/tmp/mi_regr_jit_many_rules.pl').

% mr_c(Pred, I, Clause)
mr_c(mr_int, I, (mr_int(I,X) :- mr_q(X,I))).
mr_c(mr_rec, I, (mr_rec(I,L) :- I1 is I+1, L = [I|L1], mr_rec(I1,L1))).
mr_c(mr_fun, I, C) :- J is 0'a + I mod 26, atom_codes(F, [0'f,0'a,J]), K is I mod 7,
    ( K =:= 0 -> C = (mr_fun(F,X) :- !, X = I)
    ; K =:= 1 -> T =.. [F,Y], C = (mr_fun(T,X) :- mr_fun(Y,X))
    ; K =:= 2 -> C = (mr_fun([F|T1],X) :- mr_q(X,I), mr_fun(T1,_))
    ; K =:= 3 -> C = (mr_fun(V,X) :- V == F, X = v(I))
    ; K =:= 4 -> C = (mr_fun(F,X) :- mr_q(X,F))
    ; K =:= 5 -> T2 =.. [g,F,Y2], C = (mr_fun(T2,X) :- ( Y2 = I -> X = I ; X = Y2 ))
    ; C = mr_fun([],I) ).
mr_c(mr_guard, I, (mr_guard(X,Y) :- X < I, !, Y = I)).
mr_c(mr_zero, I, (mr_zero :- mr_q(_,I), I > 100000)).

mr_preds([mr_int,mr_rec,mr_fun,mr_guard,mr_zero]).

mr_end(mr_rec,   N, mr_rec(N,[])).
mr_end(mr_guard, _, mr_guard(_,none)).
mr_end(mr_zero,  _, (mr_zero :- mr_q(a,_))).
mr_end(mr_zero,  _, (mr_use(X,Z) :- mr_int(X,Y), Y = Z)).
mr_end(mr_zero,  _, mr_q(a,_)).
mr_end(mr_zero,  _, mr_q(b,3)).
mr_end(mr_zero,  _, mr_q(c,fae)).

mr_write(N) :-
    mr_file(F), open(F, write, S), mr_preds(Ps), N1 is N+1,
    ( member(P, Ps),
      ( between(1, N, I), mr_c(P, I, C) ; mr_end(P, N1, C) ),
      writeq(S, C), write(S, ' .\n'), fail
    ; true ),
    close(S).

mr_goal(mr_int(X,_), N) :- member(X, [1,3,N,_,a,f(_)]).
mr_goal(mr_rec(X,_), N) :- N1 is N-5, member(X, [N1,N,0,a]).
mr_goal(mr_fun(X,_), _) :- member(X, [faa,fab,fac,fad,fae,faf,fah,faz,zzz,faa(fah),fab(faa(fae)),fac(3),[faa],[fac,fah],[fad,fae,fag],[fac|b],[],g(faf,_),g(faf,5),g(_,1),3]).
mr_goal(mr_guard(X,_), N) :- member(X, [-5,0,1,7,N,1.5,a,_]).
mr_goal(mr_zero, _).
mr_goal(mr_use(X,_), N) :- member(X, [1,N,0,_]).

mr_safe(N, As) :- findall(G-L, ( mr_goal(G, N), term_variables(G, Vs),
                                 catch(findall(Vs, G, L), error(E, _), L = E) ), As).

:- dynamic(mr_seen/1).
:- mr_write(200), mr_file(F), consult(F), mr_safe(200, As), assertz(mr_seen(As)), length(As, N), N > 35,
   findall(x, ( member(_-L, As), L = [_|_] ), Bs), length(Bs, M), M > 25.
:- mi_jit:compile_preds([mr_int/2,mr_rec/2,mr_fun/2,mr_guard/2,mr_zero/0,mr_use/2,mr_q/2]).
:- mr_safe(200, As), mr_seen(Bs), subsumes_term(As, Bs), subsumes_term(Bs, As).
:- mr_rec(1, L), length(L, 200), \+ mr_rec(1, [_,b|_]).
