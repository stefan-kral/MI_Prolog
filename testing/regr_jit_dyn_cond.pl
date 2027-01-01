% -*- prolog -*-
% Conditions that call a dynamic predicate made of facts ( ( p(X) -> A ; B ),
% \+ p(X), ( p -> A ; B ) ): the JIT takes the first solution without a
% choicepoint (Jit.dyn_first).  Same answers as interpreted, also with
% duplicates, unbound arguments, attributed variables, facts with repeated
% variables, clauses changed by the branches, and rules added later.

:- use_module(library(lists)).
:- use_module(library(between)).

:- dynamic(jdc_flag/0).
:- dynamic(jdc_seen/1).
:- dynamic(jdc_e/2).
:- dynamic(jdc_big/2).
:- dynamic(jdc_same/2).
:- dynamic(jdc_log/1).

jdc_e(a, 1).  jdc_e(b, 2).  jdc_e(a, 3).  jdc_e(c, f(Z)) :- Z = Z.   % a rule
jdc_big(1, x).

% switches
jdc_sw(R)        :- ( jdc_flag -> R = on ; R = off ).
jdc_nsw(R)       :- ( \+ jdc_flag -> R = off ; R = on ).
jdc_nsw2(R)      :- ( \+ jdc_flag, R0 = off, R0 == off -> R = R0 ; R = on ).
jdc_not          :- \+ jdc_flag.
jdc_only(R)      :- ( jdc_flag -> R = on ), true.
% arguments
jdc_mem(X, R)    :- ( jdc_seen(X) -> R = yes(X) ; R = no(X) ).
jdc_new(X, R)    :- ( \+ jdc_seen(X) -> R = new(X) ; R = old(X) ).
jdc_edge(X, Y)   :- ( jdc_e(X, Y) -> true ; Y = none ).
jdc_b(K, V, R)   :- ( jdc_big(K, V) -> R = K-V ; R = no ).
jdc_b2(K, W, R)  :- ( nonvar(K), jdc_big(K, g(W, W2)) -> R = W-W2 ; R = no ).
jdc_or(X, R)     :- ( ( X == q ; jdc_seen(X) ) -> R = yes(X) ; R = no ).
jdc_sm(X, Y, R)  :- ( jdc_same(X, Y) -> R = yes(X,Y) ; R = no(X,Y) ).
% not the last goal of the condition: all solutions are needed
jdc_mid(X, L, R) :- ( jdc_seen(X), X > L -> R = X ; R = none ).
% the branches change the predicate
jdc_visit([], []).
jdc_visit([X|Xs], Ys) :-
    (  jdc_seen(X) -> Ys = Ys1
    ;  assertz(jdc_seen(X)), Ys = [X|Ys1]
    ),
    jdc_visit(Xs, Ys1).
jdc_drain(N)     :- ( jdc_seen(X) -> retract(jdc_seen(X)), jdc_drain(M), N is M + 1 ; N = 0 ).

jdc_reset :-
    retractall(jdc_flag), retractall(jdc_seen(_)), retractall(jdc_big(_, _)),
    retractall(jdc_same(_, _)), retractall(jdc_log(_)).
jdc_set(P, Xs) :- ( member(X, Xs), G =.. [P,X], assertz(G), fail ; true ).

jdc_q(sw(A,B,C), jdc_reset, ( jdc_sw(A), jdc_nsw(B), jdc_nsw2(C), jdc_not, \+ jdc_only(_) )).
jdc_q(sw(A,B,C), ( jdc_reset, assertz(jdc_flag) ),
      ( jdc_sw(A), jdc_nsw(B), jdc_nsw2(C), \+ jdc_not, jdc_only(on) )).
jdc_q(sw(A,B), ( jdc_reset, assertz(jdc_flag), assertz(jdc_flag), retract(jdc_flag) ),
      ( jdc_sw(A), jdc_nsw(B) )).
jdc_q(sw(A,B), ( jdc_reset, assertz(jdc_flag), retractall(jdc_flag) ), ( jdc_sw(A), jdc_nsw(B) )).
% the switch as a rule
jdc_q(sw(A,B,L), ( jdc_reset, assertz((jdc_flag :- assertz(jdc_log(1)), fail)),
                   assertz((jdc_flag :- assertz(jdc_log(2)))), assertz((jdc_flag :- assertz(jdc_log(3)))) ),
      ( jdc_sw(A), jdc_nsw(B), findall(X, jdc_log(X), L) )).
jdc_q(sw(A), ( jdc_reset, assertz((jdc_flag :- !, fail)), assertz(jdc_flag) ), jdc_sw(A)).
jdc_q(sw(A), ( jdc_reset, assertz((jdc_flag :- throw(ball))) ), jdc_sw(A)).
jdc_q(sw(A), ( jdc_reset, assertz((jdc_flag :- catch(throw(x), x, true))) ), jdc_sw(A)).
jdc_q(m(R), jdc_reset, jdc_mem(_, R)).
jdc_q(m(R), ( jdc_reset, jdc_set(jdc_seen, [1,2,1]) ), ( member(X, [1,2,3,_,f(_)]), jdc_mem(X, R) )).
jdc_q(m(R), ( jdc_reset, jdc_set(jdc_seen, [1,2,1]) ), ( member(X, [1,2,3,_,f(_)]), jdc_new(X, R) )).
jdc_q(m(R), ( jdc_reset, jdc_set(jdc_seen, [f(_),g(1)]) ), ( member(X, [1,f(2),g(_),_]), jdc_mem(X, R) )).
jdc_q(m(R), ( jdc_reset, jdc_set(jdc_seen, [1,5,9]) ), ( member(L, [0,4,8,9]), jdc_mid(_, L, R) )).
jdc_q(m(R), ( jdc_reset, jdc_set(jdc_seen, [1,5,9]) ), ( member(X, [q,5,6,_]), jdc_or(X, R) )).
% rules with arguments, after some facts
jdc_q(m(R), ( jdc_reset, jdc_set(jdc_seen, [1]), assertz((jdc_seen(X) :- member(X, [2,3]))), jdc_set(jdc_seen, [4]) ),
      ( member(X, [1,2,3,4,5,_]), jdc_mem(X, R) )).
jdc_q(m(R), ( jdc_reset, assertz((jdc_seen(X) :- X > 0, !, X < 5)), jdc_set(jdc_seen, [7,8]) ),
      ( member(X, [1,7,0]), jdc_mem(X, R) )).
jdc_q(m(R), ( jdc_reset, assertz((jdc_seen(X) :- X > 0)) ), jdc_mem(_, R)).
jdc_q(e(Y), true, ( member(X, [a,b,c,d,_]), jdc_edge(X, Y) )).
jdc_q(e, true, ( jdc_edge(a, Y), Y == 1, jdc_edge(_, 3), \+ jdc_edge(z, 1) )).
% many facts: indexed
jdc_q(b(R), ( jdc_reset, ( between(1, 60, I), J is I mod 7, assertz(jdc_big(I, g(J, I))), fail ; true ),
              retract(jdc_big(30, _)), assertz(jdc_big(k, V-V)) ),
      ( member(K-V1, [1-_, 60-_, 30-_, 61-_, k-(_-_), _-g(3,_), _-g(_,59), 5-g(1,_)]), jdc_b(K, V1, R) )).
jdc_q(b(R), true, ( member(K-W, [1-_, 9-2, 9-3, 61-_, _-1]), jdc_b2(K, W, R) )).
% a variable twice in a fact; occurs check
jdc_q(s(R), ( jdc_reset, assertz(jdc_same(X, X)) ), ( member(A-B, [1-1, 1-2, _-3, _-_, f(P)-f(P)]), jdc_sm(A, B, R) )).
jdc_q(s(R), ( jdc_reset, assertz(jdc_same(X, X)) ), jdc_sm(A, f(A), R)).
jdc_q(s(R), ( jdc_reset, assertz(jdc_same(X, X)), assertz(jdc_same(_, _)) ), jdc_sm(A, f(A), R)).
% goals woken by the fact's bindings: failure tries the next fact
jdc_q(w(R), ( jdc_reset, jdc_set(jdc_seen, [1,5,9]) ), ( freeze(X, X > 4), jdc_mem(X, R) )).
jdc_q(w(R), ( jdc_reset, jdc_set(jdc_seen, [1,5,9]) ), ( freeze(X, X > 9), jdc_new(X, R0), copy_term(R0, R, _) )).
jdc_q(w(R), ( jdc_reset, jdc_set(jdc_seen, [1,5,9]) ), ( dif(X, 1), dif(X, 5), jdc_mem(X, R) )).
jdc_q(w(R), ( jdc_reset, jdc_set(jdc_seen, [1]) ), ( freeze(X, fail), jdc_mem(X, R0), copy_term(R0, R, _) )).
% changes in the branches
jdc_q(v(Ys), jdc_reset, jdc_visit([a,b,a,c,b,d,a], Ys)).
jdc_q(v(N), ( jdc_reset, jdc_set(jdc_seen, [a,b,c]) ), jdc_drain(N)).
% deep recursion through a condition
jdc_q(v(N), ( jdc_reset, numlist_(1, 20000, L), jdc_set(jdc_seen, L) ), jdc_drain(N)).

numlist_(I, N, []) :- I > N, !.
numlist_(I, N, [I|Is]) :- I1 is I + 1, numlist_(I1, N, Is).

jdc_err(error(T, _), R) :- !, R = error(T).
jdc_err(E, E).
jdc_run(T, S, G, R) :-
    once(S),
    catch(( findall(T, G, L), R = answers(L) ), E, ( jdc_err(E, F), R = ball(F) )).
jdc_all(Rs) :- findall(R, ( jdc_q(T, S, G), jdc_run(T, S, G, R) ), Rs).
% comparable by ==
jdc_canon(T, S) :- copy_term(T, S, _), term_variables(S, Vs), jdc_name(Vs, 0).
jdc_name([], _).
jdc_name(['$V'(N)|Vs], N) :- N1 is N + 1, jdc_name(Vs, N1).
jdc_show([], [], _).
jdc_show([A|As], [B|Bs], N) :-
    ( A == B -> true ; writeq(diff(N, A, B)), nl ),
    N1 is N + 1, jdc_show(As, Bs, N1).

:- dynamic(jdc_int/1).
:- jdc_all(R1), jdc_canon(R1, C1), length(C1, N), N > 30,
   memberchk(answers([sw(on,on,[1,2,1,2])]), C1), memberchk(ball(ball), C1),
   assertz(jdc_int(C1)).
:- mi_jit:compile_all, jdc_all(R2), jdc_canon(R2, C2), jdc_int(C1), jdc_show(C1, C2, 1), C1 == C2.
