% -*- prolog -*-
% catch/3 when its goal cuts, or leaves choicepoints that are cut later: every
% solution once, and only exceptions of the goal are caught.  (After a cut in
% the called predicate the continuation ran on in the frame of catch/3, which
% took the exit or the failure of an enclosing catch/3 for its own: solutions
% came twice, others' exceptions were swallowed.)  The same for time_out/3,
% call_with_inference_limit/3.  (Random programs: tools/oc_diff/ctl.sh.)

:- use_module(library(timeout)).

kc_c(X) :- X = 1, !.
kc_c(2).
kc_f :- !, fail.
kc_f.
kc_k.
kc_kk :- !.
kc_kk.
kc_m(1). kc_m(2). kc_m(3).
kc_g(X) :- kc_m(X), !, X > 1.
kc_g(9).
kc_h(X) :- kc_m(X), X > 1, !.
kc_o(X) :- ( catch(kc_f,_,true), X = 1 ; throw(oops) ).
kc_o2(X) :- ( catch(kc_g(X),_,true) ; throw(oops) ).
kc_t(1,X) :- catch((kc_m(X),kc_kk),_,true).
kc_t(2,X) :- catch((kc_m(X),kc_kk,kc_k),_,true).
kc_t(3,X) :- catch((kc_m(X),kc_c(_)),_,true).
kc_t(4,X) :- catch((kc_m(X),kc_kk),_,true), kc_kk.
kc_t(5,X) :- catch(kc_o(X),E,X=E).
kc_t(6,X) :- catch(kc_o2(X),E,X=E).
kc_t(7,X) :- catch(kc_c(X),_,true), throw(late).
kc_t(8,X) :- catch((kc_c(X),kc_k),_,X=caught), throw(late).
kc_t(9,X) :- catch((kc_c(X),kc_kk,kc_k),_,X=caught), (X = 1 ; throw(late)).
kc_t(10,X) :- catch(findall(Y,catch(kc_c(Y),_,true),X),_,true).
kc_t(11,X-Y) :- catch((catch(kc_m(X),_,true),!),_,true), kc_m(Y).
kc_t(12,X-Y) :- catch((catch(kc_m(X),_,true),kc_h(Y)),_,true).
kc_t(13,X) :- catch((catch((kc_m(X),kc_kk),_,true),kc_kk),_,true).
kc_t(14,X) :- catch((catch((kc_m(X),kc_kk),_,true),kc_kk,X>1,throw(a(X))),a(Z),X=z(Z)).
kc_t(15,X) :- catch(((catch(kc_c(X),_,true);X=8),kc_kk),_,true).
kc_t(16,X) :- catch((catch(kc_c(X),_,X=in),throw(b)),B,X=B).
kc_t(17,X) :- catch((catch((kc_c(X),kc_k),_,X=in),throw(b)),B,X=B).
kc_t(18,X) :- catch((catch((kc_m(X),kc_kk,kc_k),_,X=in),X>1,throw(b)),B,X=B).
kc_t(19,X) :- catch(catch((kc_c(X),fail),_,true),_,true).
kc_t(20,X-Y) :- catch((catch((kc_m(X),kc_kk),_,true),catch((kc_m(Y),kc_kk),_,true)),_,true).
kc_t(21,X) :- kc_m(X), catch(kc_h(_),_,true).
kc_t(22,X) :- kc_m(X), \+ catch(kc_g(_),_,true).
kc_t(23,X) :- kc_m(X), \+ catch((kc_g(Y),Y<9),_,true).

kc_exp(1, [1,2,3]).
kc_exp(2, [1,2,3]).
kc_exp(3, [1,2,3]).
kc_exp(4, [1,2,3]).
kc_exp(5, [oops]).
kc_exp(6, [oops]).
kc_exp(7, ball(late)).
kc_exp(8, ball(late)).
kc_exp(9, ball(late)).
kc_exp(10, [[1]]).
kc_exp(11, [1-1,1-2,1-3]).
kc_exp(12, [1-2,2-2,3-2]).
kc_exp(13, [1,2,3]).
kc_exp(14, [z(2)]).
kc_exp(15, [1,8]).
kc_exp(16, [b]).
kc_exp(17, [b]).
kc_exp(18, [b]).
kc_exp(19, []).
kc_exp(20, [1-1,1-2,1-3,2-1,2-2,2-3,3-1,3-2,3-3]).
kc_exp(21, [1,2,3]).
kc_exp(22, [1,2,3]).
kc_exp(23, [1,2,3]).

kc_ok :- \+ ( kc_exp(N, L), \+ ( catch(findall(X, kc_t(N, X), L1), E, L1 = ball(E)), L1 == L ) ).

% its choicepoints cut, then failure past it: catches nothing any more
kc_a(X) :- ( catch(kc_m(X), _, true) -> fail ; true ).
kc_a(_) :- throw(oops).
kc_b(X) :- catch(kc_m(X), _, true), !, fail.
kc_b2   :- kc_b(_).
kc_b2   :- throw(oops).
kc_lim(X) :- ( call_with_inference_limit(kc_m(X), 1000, _) -> fail ; true ).
kc_lim(_) :- throw(inference_limit_exceeded).
kc_past :- catch(kc_a(_), E1, true), E1 == oops,
           catch(kc_b2, E2, true), E2 == oops,
           catch(kc_lim(X), E3, true), E3 == inference_limit_exceeded, var(X).

kc_loop(0) :- !.
kc_loop(N) :- N1 is N-1, kc_loop(N1).
kc_time :- findall(X-R, time_out(kc_c(X), 5000, R), L1), L1 == [1-success],
           time_out((kc_c(_),repeat,fail), 50, R2), R2 == time_out,
           findall(R, ( time_out(kc_m(_), 20, R) ; kc_loop(1000000), R = done ), L3),
           L3 == [success,success,success,done].     % no timer after the failure

% *-> : its else branch is dead once the condition has succeeded, also when
% the condition is itself a *-> (whose choicepoint used to keep a copy).
kc_s(X) :- ( ( kc_k *-> true ; true ) *-> X = 1 ; X = 2 ).
kc_s(X) :- ( ( kc_m(X) *-> kc_k ; true ) *-> kc_k ; X = 4 ).
kc_s(X) :- ( ( fail *-> kc_k ; kc_m(X) ) *-> kc_k ; X = 5 ).
kc_s(X) :- ( ( ( kc_m(X), X > 1 ) *-> kc_k ; true ) *-> kc_k ; X = 6 ).
kc_s(X) :- ( ! *-> X = 7 ; fail ).           % the cut is local
kc_s(X) :- ( ( kc_m(X), ! ) *-> true ).
kc_s(8).
kc_soft :- findall(X, kc_s(X), L), L == [1,1,2,3,1,2,3,2,3,7,1,8].


% time_out/3 is nondeterminate, each solution has the time; an expiry undoes
% the bindings of the goal, and catch/3 does not intercept it (SICStus)
kc_lp :- !, kc_lp.
kc_gt(1).
kc_gt(2) :- kc_loop(1000).
kc_gt(3) :- kc_lp.
kc_gt(4).
kc_time2 :- findall(X-R, time_out(kc_gt(X), 100, R), L),
            L = [1-success,2-success,V-time_out], var(V),
            time_out((X1 = 1, !, Y1 = f(X1), kc_lp), 20, R1), R1 == time_out, var(X1), var(Y1),
            time_out(catch((kc_m(X2), X2 > 2, kc_lp), _, true), 20, R2), R2 == time_out, var(X2),
            time_out(catch(kc_m(X3), _, true), 1000, success), X3 > 2, !.

% a nondeterministic exit leaves the frame: no stack growth (this took
% seconds, and all of the stack), and coming back makes a new one
kc_n(0, _) :- !.
kc_n(N, G) :- ( kc_f(G) -> true ; true ), N1 is N-1, kc_n(N1, G).
kc_f(1) :- catch(kc_m(_), _, true).
kc_f(2) :- call_with_inference_limit(kc_m(_), 1000, _).
kc_f(3) :- call_with_depth_limit(kc_m(_), 1000, _).
kc_f(4) :- catch(catch(kc_m(_), _, true), _, true).
kc_stack :- kc_m(G), kc_n(300000, G), G > 2, !, kc_n(300000, 4).
kc_ht(X) :- kc_m(X), ( X < 3 -> true ; throw(b(X)) ).
kc_back :- findall(X, catch(kc_ht(X), b(Y), X = Y), L1), L1 == [1,2,3],
           findall(X, catch(catch(kc_ht(X), c, true), b(Y), X = y(Y)), L2), L2 == [1,2,y(3)],
           findall(X, catch((catch(kc_ht(X), b(Y), X = i(Y)), X \== 2, ( X == 1 ; throw(b(o)) )), b(Z), X = Z), L3),
           L3 == [1,o],
           findall(X, catch((call_cleanup(kc_ht(X), true), X > 1), b(Y), X = y(Y)), L4), L4 == [2,y(3)],
           findall(X, catch(call_cleanup(catch(kc_ht(X), c, true), true), b(Y), X = y(Y)), L5), L5 == [1,2,y(3)],
           findall(X-R, call_with_inference_limit(catch(kc_m(X), _, true), 1000, R), L6), L6 = [1-_,2-_,3-_].

:- kc_ok.
:- kc_past.
:- kc_time.
:- kc_time2.
:- kc_stack.
:- kc_back.
:- kc_soft.
:- mi_jit:compile_all.
:- kc_ok.
:- kc_past.
:- kc_time.
:- kc_time2.
:- kc_stack.
:- kc_back.
:- kc_soft.
