% -*- prolog -*-
% Interpreted clauses: conditions (->, \+) that run as tests without a
% choicepoint, arithmetic compiled to closures, and the trail after them.
% ie_1..: against expected values (SWI's); random programs against SWI and
% other builds: tools/oc_diff/ctl.sh FROM TO conds.

:- use_module(library(lists)).
:- dynamic(ie_on/0).   :- dynamic(ie_off/0).  :- dynamic(ie_rule/0).
:- dynamic(ie_d/1).    :- dynamic(ie_d/2).    :- dynamic(ie_r/1).  :- dynamic(ie_new/1).
ie_own(2).
ie_on.
ie_rule :- ie_d(3).
ie_d(1). ie_d(a). ie_d(f(_)). ie_d(3).
ie_d(1,2). ie_d(1,3). ie_d(2,1). ie_d(X,X). ie_d(3,f(1)).
ie_r(1). ie_r(X) :- ie_d(X), integer(X). ie_r(b).

% dynamic predicates: switches, facts, rules; the next solution when a later
% goal of the condition fails
ie_t(1, X)   :- ( ie_on -> X = an ; X = aus ).
ie_t(2, X)   :- ( ie_off -> X = an ; X = aus ).
ie_t(3, X)   :- ( ie_rule -> X = an ; X = aus ).
ie_t(4, X-Y) :- member(X, [1,2,a,f(b),3]), ( ie_d(X) -> Y = ja ; Y = nein ).
ie_t(5, X)   :- ( ie_d(X), X == 3 -> true ; X = nein ).
ie_t(6, X)   :- ( ie_d(1, X), X > 2 -> true ; X = nein ).
ie_t(7, X)   :- ( ie_r(X), X \== 1 -> true ; X = nein ).
ie_t(8, X-Y) :- member(X, [1,2,3,7]), ( \+ ie_d(X), \+ ie_r(X) -> Y = ja ; Y = nein ).
ie_t(9, X)   :- ( ie_d(5, X) -> true ; X = nein ).
ie_t(10, X)  :- ( \+ \+ ie_d(2, X), var(X) -> X = ungebunden ; true ).
ie_t(11, X)  :- ( ie_on, ie_d(X), \+ X = 1 -> true ; X = nein ).

% bindings: kept for Then, undone for Else, and inside a disjunction
ie_t(20, X-Y) :- ( X = 1, Y = 2, X > Y -> true ; true ), ( var(X), var(Y) -> X = frei, Y = frei ; true ).
ie_t(21, X-Y) :- ( ( X = 1, X > 1 ; Y = 2 ) -> true ; true ), ( var(X) -> X = frei ; true ).
ie_t(22, X-Y) :- ( ( X = 1 ; X = 2 ), X > 1 -> Y = ja ; Y = nein ).
ie_t(23, X-Y) :- member(X, [a,f(1),f(2),g(1,2),[1],"ab",7]), ( ( X = f(Y) ; X = g(_,Y) ; X = [Y|_] ) -> true ; Y = nein ).
ie_t(24, X)   :- ( \+ ( X = 1, X > 2 ), \+ \+ X = 5, var(X) -> X = frei ; true ).
ie_t(25, X)   :- member(X, [a,1,f(a)]), \+ X = a.
ie_t(26, X)   :- member(X, [a,1,f(a)]), \+ X = f(_), \+ a = X.

% woken goals are part of the condition, with all their solutions
ie_t(30, X)   :- freeze(X, X > 1), ( X = 1 -> true ; X = 2 ).
ie_t(31, X-Y) :- freeze(X, member(Y, [1,2,3])), ( X = 1, Y > 1 -> true ; Y = nein ).
ie_t(32, X-Y) :- freeze(X, member(Y, [1,2,3])), ( ie_d(X), Y > 2 -> true ; Y = nein ).
ie_t(33, X-Y) :- freeze(X, Y = 1), ( \+ X = 1 -> true ; var(Y), Y = 2 ), X = 3.
ie_t(34, X-Y) :- freeze(X, member(Y, [1,2])), ( ( X = 1, Y > 1 ; X = 2 ) -> true ; true ).
ie_t(35, X-Y) :- freeze(X, member(Y, [1,2])), ( X = 1, ie_own(Y) -> true ; Y = nein ).

% own predicates after tests; effects happen once
ie_t(40, X)   :- ( X = 1, ie_own(X) -> true ; X = nein ).
ie_t(41, X-L) :- assertz(ie_new(0)), ( assertz(ie_new(1)), ie_own(X), X > 5 -> true ; X = nein ),
                 findall(Y, ie_new(Y), L), retractall(ie_new(_)).
ie_t(42, L)   :- ( assertz(ie_new(1)), ie_new(X), assertz(ie_new(2)), ie_r(X), X > 5 -> true ; true ),
                 findall(Y, ie_new(Y), L), retractall(ie_new(_)).

% arithmetic: small, at the limits, big, float, errors
ie_t(50, X)   :- member(N, [5,-5]), A is N//2, B is N mod 3, C is N rem 3, D is N div 2, X = [A,B,C,D].
ie_t(51, X)   :- N = 4611686018427387903, X is N+1.
ie_t(52, X)   :- N = -4611686018427387904, member(X0, [1,2]), M is N-1, X is M*X0.
ie_t(53, X)   :- N = -4611686018427387904, X is -N.
ie_t(54, X)   :- N = 2147483648, X is N*N*N.
ie_t(55, X)   :- N = 1.5, X is N*2+1.
ie_t(56, X)   :- N = 1+2, X is N*2.
ie_t(57, X)   :- N = -7, A is N>>1, B is N/\5, C is N\/8, D is N xor 3, E is 3<<4, F is max(N,2)-min(N,2), X = [A,B,C,D,E,F].
ie_t(58, X)   :- member(N, [1,2.0,3]), ( N > 1, N =< 2 -> X = N ; N =:= 3 -> X = drei ; X = eins ).
ie_t(59, X)   :- member(N, [1,2]), ( 2 is N+1 -> X = ja ; X = nein ).
ie_t(60, X)   :- X = 3, X is 1+2.
ie_t(61, X)   :- N = 9223372036854775808, ( N > 1 -> X = N ; X = nein ).
ie_t(62, X)   :- ( X is 2+1, X > 5 -> true ; X is 1+0 -> true ; X = nein ).
ie_t(63, X)   :- X is abs(-3) - (-(4)).

ie_x(1, X)    :- ie_t(1, X).
ie_x(1, _, X) :- X is _ + 1.
ie_x(2, _, X) :- ( _ > 1 -> X = 1 ; X = 2 ).
ie_x(3, A, X) :- X is A // 0.
ie_x(4, A, X) :- X is A + a.
ie_x(5, A, X) :- ( A mod 0 =:= 1 -> true ; X = 1 ).
ie_x(6, A, X) :- ( \+ A < foo, X = 1 -> true ; X = 2 ).

ie_exp(1, [an]).            ie_exp(2, [aus]).            ie_exp(3, [an]).
ie_exp(4, [1-ja,2-nein,a-ja,f(b)-ja,3-ja]).
ie_exp(5, [3]).             ie_exp(6, [3]).              ie_exp(7, [3]).
ie_exp(8, [1-nein,2-ja,3-nein,7-ja]).
ie_exp(9, [5]).             ie_exp(10, [ungebunden]).    ie_exp(11, [a]).
ie_exp(20, [frei-frei]).    ie_exp(21, [frei-2]).        ie_exp(22, [2-ja]).
ie_exp(23, [a-nein,f(1)-1,f(2)-2,g(1,2)-2,[1]-1,"ab"-a,7-nein]).
ie_exp(24, [frei]).         ie_exp(25, [1,f(a)]).        ie_exp(26, [1]).
ie_exp(30, [2]).            ie_exp(31, [1-2]).           ie_exp(32, [1-3]).
ie_exp(33, []).             ie_exp(34, [1-2]).           ie_exp(35, [1-2]).
ie_exp(40, [nein]).         ie_exp(41, [nein-[0,1]]).    ie_exp(42, [[1,2]]).
ie_exp(50, [[2,2,2,2],[-2,1,-2,-3]]).
ie_exp(51, [4611686018427387904]).
ie_exp(52, [-4611686018427387905,-9223372036854775810]).
ie_exp(53, [4611686018427387904]).
ie_exp(54, [9903520314283042199192993792]).
ie_exp(55, [4.0]).          ie_exp(56, [6]).             ie_exp(57, [[-4,1,-7,-6,48,9]]).
ie_exp(58, [eins,2.0,drei]).
ie_exp(59, [ja,nein]).      ie_exp(60, [3]).             ie_exp(61, [9223372036854775808]).
ie_exp(62, [1]).            ie_exp(63, [7]).

ie_ok :- \+ ( ie_exp(N, L), \+ ( findall(X, ie_t(N, X), L1), L1 == L ), write(ie(N)), nl ).
ie_err(1, instantiation_error).       ie_err(2, instantiation_error).
ie_err(3, evaluation_error(zero_divisor)).
ie_err(4, type_error(evaluable,a/0)).
ie_err(5, evaluation_error(zero_divisor)).
ie_err(6, type_error(evaluable,foo/0)).
ie_errs :- \+ ( ie_err(N, E), \+ ( catch(ie_x(N, 1, _), error(E1, _), true), E1 == E ), write(ie_err(N)), nl ).

% a condition that binds something, in a deterministic loop: no trail entry
% stays (it was up to 1 GB for 3 million turns, jitted)
ie_p(0) :- !.
ie_p(N) :- X = f(N,_), ( X = f(_,B), B = g(_) -> true ; true ), ( ie_d(2,C), C < 0 -> true ; true ), N1 is N-1, ie_p(N1).

:- ie_ok.
:- ie_errs.
:- ie_p(100000).
:- mi_jit:compile_all.
:- ie_ok.
:- ie_errs.
:- ie_p(100000).
