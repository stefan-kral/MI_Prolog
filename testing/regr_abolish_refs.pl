% abolish/1 (2026-12-23): clauses prepared before it (and jitted code) see
% the predicate gone, and the one defined after it, as call/N does
:- dynamic(ab_p/1).
:- dynamic(ab_e/1).
:- dynamic(ab_m/1).
ab_p(alt1). ab_p(alt2).
ab_e(0).
ab_m(1).
ab_q(X)  :- ab_p(X).
ab_qc(X) :- call(ab_p(X)).
ab_qn(X) :- call(ab_p, X).
ab_qi(R) :- ( ab_p(X) -> R = X ; R = nein ).
ab_qnot  :- \+ ab_p(_).
ab_qs(L) :- findall(X, ab_p(X), L).

ab_r(G, X, R) :-
    catch(findall(X, G, R), error(E, _), R = E).
ab_all(Rs) :-
    ab_r(ab_q(A), A, R1), ab_r(ab_qc(B), B, R2), ab_r(ab_qn(C), C, R3),
    ab_r(ab_qi(D), D, R4), ab_r(ab_qnot, not, R5), ab_r(ab_qs(E), E, R6),
    Rs = [R1,R2,R3,R4,R5,R6].

ab_err(existence_error(procedure, ab_p/1)).

ab_cycle(V) :-
    ab_err(Err), abolish(ab_p/1),
    \+ current_predicate(ab_p/1),
    ab_all(Rs), Rs == [Err,Err,Err,Err,Err,Err],
    assertz(ab_p(V)),
    ab_all(Ss), Ss == [[V],[V],[V],[V],[],[[V]]],
    assertz(ab_p(z)), retract(ab_p(V)),
    ab_all(Ts), Ts == [[z],[z],[z],[z],[],[[z]]].

:- ab_all(Rs), Rs == [[alt1,alt2],[alt1,alt2],[alt1,alt2],[alt1],[],[[alt1,alt2]]].
:- ab_cycle(neu1).
:- ab_cycle(neu2).                                   % again: the second cell
:- abolish(ab_p/1), assertz((ab_p(X) :- member_(X, [r1,r2]))), assertz(member_(X, [X|_])),
   assertz((member_(X, [_|T]) :- member_(X, T))),    % rules
   findall(X, ab_q(X), L), L == [r1,r2].

% a running call keeps its clauses (logical update view)
:- assertz(ab_e(1)), assertz(ab_e(2)).
ab_run(X) :- ab_e(X), ( X =:= 0 -> abolish(ab_e/1) ; true ).
:- findall(X, ab_run(X), L), L == [0,1,2].
:- catch(ab_run(_), error(existence_error(procedure, ab_e/1), _), true).

% flag unknown = fail
:- abolish(ab_p/1), set_prolog_flag(unknown, fail), \+ ab_q(_), ab_qnot,
   set_prolog_flag(unknown, error).

% jitted callers
:- assertz(ab_p(j)), mi_jit:compile_all, ab_all(Rs), Rs == [[j],[j],[j],[j],[],[[j]]].
:- ab_cycle(neu3).
:- mi_jit:compile_all, ab_cycle(neu4), mi_jit:compile_all, ab_cycle(neu5).

% abolished by a directive of the file that defines it: the rest of the file
% is completed all the same (it was not: "predicate not defined!")
:- dynamic(ab_x/1).
ab_x(1).
ab_y(X) :- ab_x(X).
:- abolish(ab_x/1).
ab_z(1).
