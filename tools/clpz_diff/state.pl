% State of the constraint store after interrupted work, on the cases of gen.py:
%   MI_Pl.opt --goal "consult('DIR/mi.pl'), consult('tools/clpz_diff/state.pl'), state_all, halt"
% The constraints of a case are posted once; then labeling is ended early on the same variables in many ways (throw/1,
% time_out/3 after 1 ms, an inference limit, cuts, call_cleanup, failure, further constraints, ...).  After each, the
% domains and the solutions must be what they were.  engines_all: the solutions computed in two engines at a time.
:- use_module(library(clpz)).
:- use_module(library(lists)).
:- use_module(library(between)).
:- use_module(library(timeout)).
:- use_module(library(engines)).

state_all :- findall(Id, case(Id,_,_,_,_,_), Ids), length(Ids, N), st_loop(Ids, 0, B), write(state(N,cases,B,bad)), nl.
st_loop([], B, B).
st_loop([Id|Ids], B0, B) :- ( catch(st_case(Id), E, (write(bad(Id,E)), nl, fail)) -> B1 = B0 ; B1 is B0+1 ), st_loop(Ids, B1, B).

st_case(Id) :- case(Id, All, Lab, Opt0, G, Mode), Mode \== prop, !, \+ \+ st_run(Id, All, Lab, Opt0, G).
st_case(_).
st_run(Id, All, Lab, Opt0, G) :-
    ( Opt0 = [M|_], nonvar(M), functor(M, _, 1) -> Opt = [] ; Opt = Opt0 ),
    (   catch(G, _, fail) -> doms(All, D0), sols(All, Lab, Opt, S0), copy_term(All-Lab, _, R0),
        term_variables(R0, Vs0), length(Vs0, NV),
        st_ways(22, Id, All, Lab, Opt, D0, S0, NV)
    ;   true ).
sols(All, Lab, Opt, S) :- findall(All, labeling(Opt, Lab), S0), length(S0, N), ground_only(S0, S1), sort(S1, S2), S = N-S2.
ground_only([], []).
ground_only([X|Xs], Ys) :- ( ground(X) -> Ys = [X|Ys1] ; Ys = Ys1 ), ground_only(Xs, Ys1).
st_ways(0, _, _, _, _, _, _, _) :- !.
st_ways(W, Id, All, Lab, Opt, D0, S0, NV) :-
    ( catch(way(W, All, Lab, Opt), E, true), ( var(E) ; E = st(_) ) -> true ; true ),
    doms(All, D1),
    ( D1 == D0 -> true ; write(domains(Id, W, D0, D1)), nl, fail ),
    ( W mod 4 =\= 0 -> true
    ; sols(All, Lab, Opt, S1), copy_term(All-Lab, _, R1), term_variables(R1, Vs1), length(Vs1, NV1),
      ( S1 == S0 -> true ; write(solutions(Id, W)), nl, fail ), ( NV1 =:= NV -> true ; write(residue(Id, W, NV, NV1)), nl, fail ) ),
    W1 is W-1, st_ways(W1, Id, All, Lab, Opt, D0, S0, NV).

lb(Opt, Lab) :- labeling(Opt, Lab).
% every way leaves no binding behind
way(22, _, Lab, Opt) :- Lab = [X|_], \+ \+ ( freeze(X, ( Z in 0..2, once(labeling([max(Z)], [Z])), Z == 2 )), sum(Lab, #=, S), once(labeling([min(S)|Opt], Lab)) ).
way(21, _, Lab, _)   :- sum(Lab, #=, S), labeling([max(S),bisect], Lab), throw(st(8)).
way(20, _, Lab, Opt) :- lb(Opt, Lab), throw(st(1)).
way(19, _, Lab, Opt) :- \+ \+ time_out((repeat, lb(Opt, Lab), fail), 1, _).
way(18, _, Lab, Opt) :- \+ \+ lb(Opt, Lab).
way(17, _, Lab, _)   :- Lab = [X|_], X #> 1, throw(st(X)).
way(16, _, Lab, _)   :- \+ \+ ( call_with_inference_limit((repeat, lb([ff], Lab), fail), 3000, _) ).
way(15, All, Lab, Opt) :- findall(All, (lb(Opt, Lab), !), _).
way(14, _, Lab, Opt) :- \+ ( lb(Opt, Lab), fail ).
way(13, _, Lab, Opt) :- \+ \+ ( call_cleanup(lb(Opt, Lab), true) -> true ; true ).
way(12, _, Lab, Opt) :- \+ \+ ( call_cleanup(lb(Opt, Lab), throw(st(2))), true, ! ; true ).
way(11, _, Lab, _)   :- member(X, Lab), member(Y, Lab), \+ \+ ( X = Y ), fail.
way(10, _, Lab, _)   :- member(X, Lab), \+ \+ ( X in 1..2 ), fail.
way(9, _, Lab, Opt)  :- member(X, Lab), \+ \+ ( X #\= 1, lb(Opt, Lab) ), fail.
way(8, _, Lab, _)    :- \+ \+ ( all_different(Lab), lb([bisect], Lab) ).
way(7, All, Lab, Opt) :- copy_term(All-Lab, _-L), ( lb(Opt, L), throw(st(3)) ; true ).
way(6, _, Lab, _)    :- \+ \+ ( sum(Lab, #=, S), time_out((repeat, lb([max(S)], Lab), fail), 1, _) ).
way(5, _, Lab, Opt)  :- catch(( member(X, Lab), freeze(X, throw(st(4))), lb(Opt, Lab) ), st(_), true), throw(st(5)).
way(4, _, Lab, _)    :- \+ \+ ( Lab = [X|_], ( X = 1 ; X = 2 ; X = 0 ), throw(st(6)) ).
way(3, _, Lab, Opt)  :- \+ \+ ( once(lb(Opt, Lab)) ).
way(2, _, Lab, Opt)  :- \+ \+ time_out((between(1, 50, _), lb(Opt, Lab), fail ; true), 2, _).
way(1, _, Lab, _)    :- \+ \+ ( nb_ways(Lab) ).
nb_ways(Lab) :- member(X, Lab), fd_dom(X, _), indomain(X), throw(st(7)).

engines_all :- findall(Id, (case(Id,_,_,_,_,M), M \== prop), Ids), eng(Ids, 0, B), length(Ids, N), write(engines(N,cases,B,bad)), nl.
eng([], B, B).
eng([I], B0, B) :- !, eng([I,I], B0, B).
eng([I,J|Ids], B0, B) :-
    engines_run([eres(I,_), eres(J,_)], [R1,R2]), ( eres(I, S1), eres(J, S2) ),
    ( R1 = the(eres(_,T1)), R2 = the(eres(_,T2)), T1 == S1, T2 == S2 -> B1 = B0 ; write(engines(I,J,R1,R2)), nl, B1 is B0+1 ),
    eng(Ids, B1, B).
eres(Id, S) :- case(Id, All, Lab, Opt, G, _), catch(( findall(All, (G, labeling(Opt, Lab)), S0), ground_only(S0, S1), sort(S1, S2), length(S0, N), S = N-S2 ), error(E,_), ( ground(E) -> S = E ; S = err )).

% slow_all(Ms): the cases that take longer (the result as in run.pl, not printed)
slow_all(Ms) :- slow(Ms, Id, R), write(slow(Id, R)), nl, flush_output, fail.
slow_all(_) :- write(slow_done), nl.
slow(Ms, Id, R) :- case(Id, All, Lab, Opt, G, Mode),
    catch(( time_out(result(Mode, All, Lab, Opt, G, _), Ms, R0) -> R = R0 ; R = failed ), E, R = ball(E)),
    R \== success, \+ R = ball(error(unix_signal(_,_),_)).
% run_limited(Ms): run_all of run.pl, without the cases that take longer (mix v7)
run_limited(Ms) :- case(Id, All, Lab, Opt, G, Mode), \+ \+ time_out(run_one(Id, All, Lab, Opt, G, Mode), Ms, _), fail.
run_limited(_).
