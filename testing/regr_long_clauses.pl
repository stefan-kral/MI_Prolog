% -*- prolog -*-
% Reading and compiling large terms and clauses takes linear time (and space):
% each of these took seconds, or all memory, at this size.

:- use_module(library(lists)).
:- use_module(library(between)).
:- use_module(library(timeout)).

:- dynamic(lc/1). :- dynamic(lc/2). :- dynamic(lc_n/1).

lc_size(20000).
lc_ok(G) :- time_out((G -> true ; fail), 20000, R), !, R == success.
lc_ok(G) :- write(failed(G)), nl, fail.
lc_new(C) :- retractall(lc(_)), retractall(lc(_,_)), assertz(C).

lc_conj([G], G) :- !.
lc_conj([G|Gs], (G,C)) :- lc_conj(Gs, C).
lc_disj([G], G) :- !.
lc_disj([G|Gs], (G;C)) :- lc_disj(Gs, C).
lc_f(0, T, T) :- !.
lc_f(N, T, f(a,F)) :- N1 is N-1, lc_f(N1, T, F).

% (a|a|...|a): the bar is an operator in ( ), the separator in [ ]
lc_bars(N, S) :- length(L, N), maplist(=("|a"), L), lc_app(L, [], S).
lc_app([], S, S).
lc_app([X|Xs], S0, S) :- lc_app(Xs, S0, S1), append(X, S1, S).
lc_depth(a, N, N) :- !.
lc_depth('|'(a,T), N0, N) :- N1 is N0+1, lc_depth(T, N1, N).
read_term_from_atom_chars(S, T) :-
    F = '/tmp/mi_regr_long_clauses.tmp', atom_chars(A, S),
    open(F, write, O), write(O, A), write(O, ' .\n'), close(O),
    open(F, read, I), read(I, T), close(I).
:- lc_size(N), lc_bars(N, S), append("(a", S, S1), append(S1, ")", S2),
   lc_ok(read_term_from_atom_chars(S2, T)), lc_depth(T, 0, N).
:- read_term_from_atom_chars("[(a|b),[c|d],{e|f},g([h|i],(j|k))|l]", T),
   T = [B1,[c|d],{B2},g([h|i],B3)|l], B1 =.. ['|',a,b], B2 =.. ['|',e,f], B3 =.. ['|',j,k].
:- read_term_from_atom_chars("(a|[b|c]|d)", T), T =.. ['|',a,U], U =.. ['|',[b|c],d].
lc_syntax(S) :- catch((read_term_from_atom_chars(S, _), fail), error(syntax_error(_),_), true).
:- lc_syntax("[a|b|c]"), lc_syntax("[a|b"), lc_syntax("(a|b]"), lc_syntax("[(a|b]"), lc_syntax("a)|b").

% X = a large term with variables; the term as an argument of a goal
lc_same(X, X).
:- lc_size(N), length(L, N), lc_new((lc(X) :- X = L)),
   lc_ok(lc(Y)), length(Y, N), sort(Y, Y1), length(Y1, N), Y = [a|_],
   length(Z, N), lc_ok(lc(Z)), \+ lc([a]), \+ lc(b), lc([_|_]).
:- lc_size(N), length(L, N), append(L, T, P), lc_new((lc(X) :- X = P, lc_same(T, []))),
   lc_ok(lc(Y)), length(Y, N).
:- lc_size(N), numlist(1, N, L), lc_new((lc(X) :- X = [L|_])),
   lc_ok(lc(Y)), Y = [L1|_], L1 == L, lc_ok(lc([L|b])), \+ lc([[1,2]|_]).
:- lc_size(N), lc_f(N, V, F), lc_new((lc(X,V) :- X = F)),
   lc_ok(lc(Y,W)), lc_f(N, U, Y), U == W, lc_ok(lc(F,Z)), Z == V.
:- lc_size(N), lc_f(N, V, F), lc_new((lc(V) :- lc_same(F, G), lc_f(N, W, G), W == V)), lc_ok(lc(x)), lc_ok(lc(_)).
:- lc_size(N), length(L, N), lc_new((lc(L) :- lc_same(L, M), lc_same(M, L), length(M, N))), length(Y, N), lc_ok(lc(Y)), lc_ok(lc(_)).

% many goals, many alternatives
lc_gt(X, _>I, X>I).
:- lc_size(N), findall(_>I, between(1, N, I), Gs0), maplist(lc_gt(X), Gs0, Gs), lc_conj(Gs, C), lc_new((lc(X) :- C)),
   N1 is N+1, lc_ok(lc(N1)), \+ lc(N).
lc_chain([_], []) :- !.
lc_chain([X,Y|Xs], [G|Gs]) :- lc_step(Gs, X, Y, G), lc_chain([Y|Xs], Gs).
lc_step(Gs, X, Y, G) :- var(Gs), ( retract(lc_n(K)) -> true ; K = 0 ), K1 is (K+1) mod 3, assertz(lc_n(K1)),
    ( K =:= 0 -> G = lc_same(X, Y) ; K =:= 1 -> G = (Y = X) ; G = (Y is X+1) ).
:- N = 6000, N1 is N+1, length(Xs, N1), lc_chain(Xs, Gs), lc_conj(Gs, C), Xs = [A|_], append(_, [Z], Xs),
   lc_new((lc(A,Z) :- C)), lc_ok(lc(0, 2000)), lc(5, B), B =:= 2005, \+ lc(1, 2000).
lc_alt(X, Y, I, (X = I, Y = b(I))).
lc_ite(X, Y, I, (X =:= I -> Y = b(I))).
:- lc_size(N), numlist(1, N, Is), maplist(lc_alt(X,Y), Is, As), lc_disj(As, D), lc_new((lc(X,Y) :- D)),
   lc_ok(lc(N, R)), R == b(N), lc_ok((findall(U-V, lc(U,V), L), length(L, N))), \+ lc(0, _).
:- lc_size(N), numlist(1, N, Is), maplist(lc_ite(X,Y), Is, As), lc_disj(As, D), lc_new((lc(X,Y) :- D)),
   lc_ok(lc(N, R)), R == b(N), findall(V, lc(7,V), [b(7)]), \+ lc(0, _).
:- lc_size(N), length(L, N), maplist(=(a), L), expand_term((lc --> L, [b], {true}, lc_rest), T), lc_new(T),
   append(L, [b,c], S), assertz((lc_rest([c|Q], Q))), lc_ok(lc(S, Q)), Q == [], \+ lc(L, _).
:- retractall(lc(_)), retractall(lc(_,_)).
