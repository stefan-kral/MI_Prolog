% -*- prolog -*-
% Copying a term (copy_term/2, findall/3, assertz/1, exceptions, engines) and
% the walks through one (ground/1, term_variables/2, ...) keep what is still to
% be done in a list on the heap, not on the stack.

:- use_module(library(lists)).
:- use_module(library(between)).
:- use_module(library(terms)).
:- use_module(library(engines)).

:- dynamic(cd_fact/1).

cd_step(f,     X, f(a,X)).
cd_step(s,     X, s(X)).
cd_step(list1, X, [X]).
cd_step(list2, X, [a|X]).
cd_step(g3,    X, g(1,2,X)).
cd_step(g1,    X, g(X,1,2)).
cd_step(left,  X, X+a).
cd_step(pair,  X, X-X).
cd_step(vars,  X, h(_,[_,X,b],"cd",_)).
cd_step(mixed, X, h([{X},Y],"b",Y,1.5)).
cd_term(0, _, X, X) :- !.
cd_term(N, K, X0, X) :- cd_step(K, X0, X1), !, N1 is N-1, cd_term(N1, K, X1, X).

% the same but for the names of the variables, which are new ones, and as old
% as the places where they occur first
cd_variant(T, C) :-
    subsumes_term(T, C), subsumes_term(C, T),
    term_variables(T, Vs), term_variables(C, Cs),
    \+ ( member(V, Vs), member(C1, Cs), V == C1 ),
    msort(Cs, Cs1), Cs1 == Cs.

cd_depth(pair, _, 12) :- !.                       % (shared: assert makes a tree of it)
cd_depth(_,    N, N).

cd_all(N0, K) :-
    cd_depth(K, N0, N),
    cd_term(N, K, e(_,_), T),
    copy_term(T, C1),                                 C1 = _,
    findall(T, true, [C2]),
    catch(throw(cd(T)), cd(C3), true),
    retractall(cd_fact(_)), assertz(cd_fact(T)), cd_fact(C4),
    engine_create(T, true, E), engine_next(E, C5), engine_destroy(E),
    ( member(C, [C1,C2,C3,C4,C5]), \+ cd_same(N, T, C) -> fail ; true ),
    term_variables(T, Vs), length(Vs, NVs),
    ( ground(T) -> NVs == 0 ; NVs > 0 ),
    acyclic_term(T),
    term_dagsize(T, S), term_dagsize(C2, S2), S == S2.
cd_same(N, T, C) :- N =< 50 -> cd_variant(T, C) ; subsumes_term(T, C), subsumes_term(C, T).

:- cd_step(K, x, _), member(N, [0,1,2,3,30]), \+ cd_all(N, K), write(wrong(K,N)), nl -> fail ; true.
:- cd_step(K, x, _), \+ cd_all(3000, K), write(wrong(K)), nl -> fail ; true.

% written out
:- copy_term(f(X,g(Y,X,[Z,Y|T]),"ab",1-T), C), C = f(X1,g(Y1,X2,[Z1,Y2|T1]),S,1-T2),
   X1 == X2, Y1 == Y2, T1 == T2, S == "ab", X1 @< Y1, Y1 @< Z1, Z1 @< T1, \+ X == X1, \+ (Z1 = z, Z == z).
:- copy_term(X-Y, _), var(X), var(Y).
:- copy_term([[],[[]],[[],[]]|_], [[],[[]],[[],[]]|T]), var(T).

% what a term shares is shared in the copy: this one has 2^200 nodes as a tree
:- cd_term(200, pair, _, T), copy_term(T, C), term_dagsize(C, S), term_dagsize(T, S),
   findall(T, true, [D]), term_dagsize(D, S),
   catch(catch(throw(b(T)), other, true), b(E), true), term_dagsize(E, S), \+ ground(E), term_variables(E, [_]).

% cyclic terms (only without the occurs check)
cd_cyclic(X, f(a,X)).
cd_cyclic(X, f(X,_)).
cd_cyclic(X, g(1,[2,X],3)).
cd_cyclic(X, [a,b|X]).
cd_cyclic(X, s(s(X))).
:- current_prolog_flag(occurs_check, F), set_prolog_flag(occurs_check, false),
   ( \+ ( cd_cyclic(X, T), \+ ( X = T, copy_term(X, C), functor(X, N, A), functor(C, N, A), cyclic_term(C) ) )
     -> R = right ; R = wrong ),
   set_prolog_flag(occurs_check, F), R == right.

% a clause with many variables (time quadratic in their number, once)
:- length(L, 20000), retractall(cd_fact(_)), assertz(cd_fact(L)), cd_fact(M), length(M, 20000), retractall(cd_fact(_)).
:- length(L, 20000), assertz((cd_fact(L) :- member(x, L))), cd_fact([Y|_]), Y == x, retractall(cd_fact(_)).
