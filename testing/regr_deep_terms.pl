% -*- prolog -*-
% term_size/2, term_depth/2, term_hash/2, term_functors/2, subsumes_term/2 and
% clauses with deep heads: against definitions in Prolog, and with terms that
% are too deep for recursion over the stack (linear time and space).

:- use_module(library(lists)).
:- use_module(library(terms)).
:- use_module(library(pairs)).
:- use_module(library(between)).

:- dynamic(dt_seed/1).
dt_seed(4711).
dt_rnd(N, R) :- retract(dt_seed(S)), S1 is (S*1103515245+12345) mod 2147483648, assertz(dt_seed(S1)), R is (S1 >> 9) mod N.
dt_term(0, Vs, T) :- !, dt_rnd(11, K), dt_leaf(K, Vs, T).
dt_term(D, Vs, T) :- dt_rnd(12, K), D1 is D-1, dt_node(K, D1, Vs, T).
dt_leaf(0, _, []). dt_leaf(1, _, a). dt_leaf(2, _, b). dt_leaf(3, _, 1). dt_leaf(4, _, 2.5). dt_leaf(5, _, "xyz"). dt_leaf(6, _, 100000000000000000000).
dt_leaf(K, Vs, V) :- K >= 7, dt_rnd(4, I), nth0(I, Vs, V).
dt_node(0, D, Vs, f(A)) :- dt_term(D, Vs, A).
dt_node(1, D, Vs, g(A,B)) :- dt_term(D, Vs, A), dt_term(D, Vs, B).
dt_node(2, D, Vs, A-B) :- dt_term(D, Vs, A), dt_term(D, Vs, B).
dt_node(3, D, Vs, h(A,B,C)) :- dt_term(D, Vs, A), dt_term(D, Vs, B), dt_term(D, Vs, C).
dt_node(4, D, Vs, [A|B]) :- dt_term(D, Vs, A), dt_term(D, Vs, B).
dt_node(5, D, Vs, [A,B]) :- dt_term(D, Vs, A), dt_term(D, Vs, B).
dt_node(6, D, Vs, s(A,[A,b|A])) :- dt_term(D, Vs, A).
dt_node(7, D, Vs, [A,B,1]) :- dt_term(D, Vs, A0), dt_term(D, Vs, B0), findall(A0-B0, true, [A-B]).
dt_node(K, _, Vs, T) :- K >= 8, dt_term(0, Vs, T).

% definitions
dt_size(T, 0) :- var(T), !.
dt_size(T, S) :- T =.. [_|As], dt_sizes(As, 1, S).
dt_sizes([], S, S).
dt_sizes([A|As], S0, S) :- dt_size(A, S1), S2 is S0+S1, dt_sizes(As, S2, S).
dt_depth(T, 0) :- ( var(T) -> true ; atomic(T) ), !.
dt_depth(T, D) :- T =.. [_|As], dt_depths(As, 0, D0), D is D0+1.
dt_depths([], D, D).
dt_depths([A|As], D0, D) :- dt_depth(A, D1), D2 is max(D0,D1), dt_depths(As, D2, D).
dt_functors(T, L0, L) :- var(T), !, L = L0.
dt_functors(T, L0, L) :- functor(T, F, N), ( memberchk(F/N, L0) -> L1 = L0 ; append(L0, [F/N], L1) ), T =.. [_|As], dt_functorss(As, L1, L).
dt_functorss([], L, L).
dt_functorss([A|As], L0, L) :- dt_functors(A, L0, L1), dt_functorss(As, L1, L).
dt_subsumes(G, S) :- \+ \+ ( term_variables(S, V1), unify_with_occurs_check(G, S), term_variables(V1, V2), V2 == V1 ).
% the same term, made in another way (lists element by element)
dt_again(X, Y) :- ( var(X) -> true ; atomic(X) ), !, Y = X.
dt_again([X|Xs], Y) :- !, dt_again(X, X1), Y = [X1|T], dt_again(Xs, T).
dt_again(X, Y) :- X =.. [F|As], dt_again(As, Bs), Y =.. [F|Bs].

dt_check :-
    Vs = [_,_,_,_], dt_rnd(5, D), dt_term(D, Vs, A), dt_term(D, Vs, B), dt_term(1, Vs, C),
    term_size(A, S), dt_size(A, S1), S =:= S1,
    term_depth(A, N), dt_depth(A, N1), N =:= N1,
    term_functors(A, F), dt_functors(A, [], F1), F == F1,
    dt_again(A, A1), A1 == A, term_hash(A, H), term_hash(A1, H1), H =:= H1,
    copy_term(A, A2), copy_term(A-Vs, A3-[C|_]),
    \+ ( member(X-Y, [A-B, A-A1, A-A2, A2-A, A-A3, A3-A, C-A, f(A,A)-f(B,A), f(A2,A2)-f(A,A), f(A2,A2)-f(A,A3)]),
         ( subsumes_term(X, Y) -> \+ dt_subsumes(X, Y) ; dt_subsumes(X, Y) ) ).
:- \+ ( between(1, 3000, _), \+ dt_check ).

% equal terms have the same hash value: these gave ["ab",z,"ab"] and two groups for "ab"
dt_key(1, [a,b]). dt_key(2, c). dt_key(3, [a|T]) :- T = [b].
:- X = [a,b], T = [b], Y = [a|T], X == Y, list_uniq([X,z,Y], L), L == [[a,b],z].
:- group_values_to_pairs(dt_key, [1,2,3], L), L == [[a,b]-[1,3],c-[2]].
:- term_hash([1,2], A), term_hash([2,1], B), A =\= B.

% shared subterms are looked at once
dt_double(0, T, T) :- !.
dt_double(N, T0, T) :- N1 is N-1, dt_double(N1, d(T0,T0), T).
:- dt_double(200, x, T), term_size(T, S), S =:= 2**201-1, term_depth(T, 200), term_hash(T, _), term_functors(T, [d/2,x/0]).

% deep
dt_deep(_, 0, X, X) :- !.                      % (from the outside: nothing to look through in an occurs check)
dt_deep(K, N, X, T) :- dt_step(K, N, T1, T), N1 is N-1, dt_deep(K, N1, X, T1).
dt_step(one,   _, T, f(T)).
dt_step(right, N, T, g(N,T)).
dt_step(left,  N, T, T-N).
dt_step(list,  _, T, [T,a]).
dt_step(three, _, T, h(a,T,b)).
:- dynamic(dt_fact/2).
dt_all(K, N) :-
    dt_deep(K, N, X, T), dt_deep(K, N, x, T1), dt_deep(K, N, y, T2),
    term_depth(T1, D), ( K == list -> D =:= N+1 ; D =:= N ), term_size(T1, S), S > N, term_hash(T1, H1), term_hash(T2, H2), H1 =\= H2,
    term_functors(T1, Fs), length(Fs, NFs), ( member(K, [right,left]) -> NFs =:= N+2 ; NFs < 6 ),
    subsumes_term(T, T1), \+ subsumes_term(T1, T), \+ subsumes_term(T1, T2), var(X),
    assertz((dt_fact(T,X) :- atom(X))), dt_fact(T1, X1), X1 == x, dt_fact(T3, z), \+ T3 = T1,
    \+ ( dt_fact(T1, y) ), retract((dt_fact(_,_) :- _)).
:- member(K, [one,right,left,list,three]), \+ dt_all(K, 30000), write(wrong(K)), nl -> fail ; true.
:- dt_deep(left, 1000000, x, T), term_depth(T, D), D =:= 1000000, term_size(T, S), S =:= 2000001, term_hash(T, _), subsumes_term(T, T).
