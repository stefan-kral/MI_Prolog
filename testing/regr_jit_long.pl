% -*- prolog -*-
% JIT: long clauses.  Many cuts (the code doubled with each: 14 cuts took 40
% seconds and 2.5 GB), many variables (a batch of its own, compiled with
% another register allocation), very long ones (left to the interpreter).
% The same answers interpreted and jitted, in little time.

:- use_module(library(lists)).
:- use_module(library(between)).

jl_file('/tmp/mi_regr_jit_long.pl').

jl_conj([G], G) :- !.
jl_conj([G|Gs], (G,C)) :- jl_conj(Gs, C).
jl_disj([G], G) :- !.
jl_disj([G|Gs], (G;C)) :- jl_disj(Gs, C).
jl_rep(N, T, G, L) :- findall(T-G, between(1, N, _), L0), jl_share(L0, T, L).
jl_share([], _, []).
jl_share([T-G|L0], T, [G|L]) :- jl_share(L0, T, L).
jl_chain([_], []) :- !.
jl_chain([X,Y|Xs], [jl_s(X,Y)|Gs]) :- jl_chain([Y|Xs], Gs).
jl_pairs([], []).
jl_pairs([X-Y|L], [f(X,Y)|L1]) :- jl_pairs(L, L1).
jl_ites([], _, _, []).
jl_ites([I|Is], X, Y, [(X =:= I -> Y = b(I))|L]) :- jl_ites(Is, X, Y, L).

% clause(Name, Size, Clause)
jl_clause(jl_cut1, N, (jl_cut1(X,Y) :- C, Y = X)) :- jl_rep(N, X, (jl_q(X),!), L), jl_conj(L, C).
jl_clause(jl_cut2, N, (jl_cut2(X,Y) :- C, jl_q2(X, Y))) :- jl_rep(N, X, (jl_q(X),!), L), jl_conj(L, C).
jl_clause(jl_cut3, N, (jl_cut3(X,Y) :- C, jl_q2(X, Y))) :- jl_rep(N, X, (jl_q(X), ( X == 3 -> ! ; true )), L), jl_conj(L, C).
jl_clause(jl_cut4, N, (jl_cut4(X,Y) :- jl_q2(X, Y), C, Y \== c)) :- jl_rep(N, X, !, L), jl_conj(L, C).
jl_clause(jl_head, N, jl_head(L, L)) :- length(L, N).
jl_clause(jl_pair, N, (jl_pair(X, L) :- X = P, L = Q)) :- length(P0, N), length(Vs, N), jl_zip(P0, Vs, Ps), jl_pairs(Ps, P), Q = Vs.
jl_clause(jl_goal, N, (jl_goal(X, Y) :- jl_s(L, X), jl_s(Y, L))) :- length(L, N).
jl_clause(jl_link, N, (jl_link(X, Y) :- C)) :- N1 is N+1, length(Xs, N1), jl_chain(Xs, Gs), jl_conj(Gs, C), Xs = [X|_], append(_, [Y], Xs).
jl_clause(jl_case, N, (jl_case(X, Y) :- D)) :- numlist(1, N, Is), jl_ites(Is, X, Y, L), jl_disj(L, D).
jl_zip([], [], []).
jl_zip([X|Xs], [Y|Ys], [X-Y|L]) :- jl_zip(Xs, Ys, L).

jl_size(jl_cut1, 40). jl_size(jl_cut2, 40). jl_size(jl_cut3, 40). jl_size(jl_cut4, 40).
jl_size(jl_head, 100). jl_size(jl_pair, 60). jl_size(jl_goal, 100). jl_size(jl_link, 100). jl_size(jl_case, 60).

jl_write(K) :-
    jl_file(F), open(F, write, S),
    write(S, 'jl_q(_). jl_q(3). jl_s(X,X). jl_q2(_,a). jl_q2(1,b). jl_q2(3,c).\n'),
    ( jl_size(P, N0), N is N0*K, jl_clause(P, N, C), writeq(S, C), write(S, ' .\n'),
      ( member(P, [jl_cut1,jl_cut2,jl_cut3,jl_cut4]) -> write(S, P), write(S, '(_, last).\n') ; true ), fail
    ; true ),
    close(S).

jl_goal_(jl_cut1(X,Y), [X,Y]) :- member(X, [1,2,3,_]).
jl_goal_(jl_cut2(X,Y), [X,Y]) :- member(X, [1,2,3]).
jl_goal_(jl_cut3(X,Y), [X,Y]) :- member(X, [1,3]).
jl_goal_(jl_cut4(X,Y), [X,Y]) :- member(X, [1,2,3]).
jl_goal_(jl_head(X,Y), [X,Y]) :- member(X, [_,[a|_],[],[_,b|_],foo,"abc"]).
jl_goal_(jl_head(X,Y), [X,Y]) :- jl_size(jl_head, N), length(X, N), ( Y = X ; Y = [z|_] ; append(X, [y], Y) ).
jl_goal_(jl_pair(X,Y), [X,Y]) :- member(X, [_,[f(a,_)|_],[f(a,1),_|_],[g(1)|_],[]]).
jl_goal_(jl_goal(X,Y), [X,Y]) :- member(X, [_,[a,_,c|_],[]]).
jl_goal_(jl_link(X,Y), [X,Y]) :- member(X, [_,a,f(_)]), member(Y, [_,a,b]).
jl_goal_(jl_case(X,Y), [X,Y]) :- member(X, [1,2,59,60,61,0]).
jl_goal_(jl_case(X,_), [X]) :- member(X, [_,a]).

jl_answers(As) :-
    findall(G-L, ( jl_goal_(G, V), findall(V, jl_catch(G, V), L) ), As).
jl_catch(G, V) :- catch(G, error(E, _), V = [err(E)|_]) .

:- dynamic(jl_seen/1).
:- jl_write(1), jl_file(F), consult(F), jl_answers(As), assertz(jl_seen(As)), length(As, N), N > 40,
   findall(x, ( member(_-L, As), L == [] ), Es), length(Es, Ne), Ne < N.
:- mi_jit:compile_preds([jl_q/1, jl_s/2, jl_q2/2, jl_cut1/2, jl_cut2/2, jl_cut3/2, jl_cut4/2, jl_head/2, jl_pair/2, jl_goal/2, jl_link/2, jl_case/2]).
:- jl_answers(As), jl_seen(Bs), subsumes_term(As, Bs), subsumes_term(Bs, As).
:- statistics(runtime, [T0|_]), jl_write(20), jl_file(F), consult(F),
   mi_jit:compile_preds([jl_head/2, jl_pair/2, jl_goal/2, jl_link/2, jl_case/2]),               % too long: not compiled
   length(L, 2000), jl_head(L, M), M == L, jl_link(a, X), X == a, jl_case(1200, Y), Y == b(1200),
   jl_goal(Z, Z1), Z == Z1, statistics(runtime, [T1|_]), T1-T0 < 5000.
