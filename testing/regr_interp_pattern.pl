% -*- prolog -*-
% X = Pattern in a body, interpreted: taken apart like a head argument, and
% variables that only such a goal sets are not made on entry.  Variables
% shared between branches, conditions, \+, redo, attributed variables,
% occurs_check: the same answers as =/2 called on the built pattern, and as
% jitted.  (Random programs: tools/oc_diff/gen.py SEED COUNT patterns.)

:- use_module(library(lists)).

ip_eq(X, Y) :- call(=, X, Y).            % builds the pattern: the reference

ip_1(X, A-B)   :- X = f(A,g(B,_)).
ip_1r(X, A-B)  :- ip_eq(X, f(A,g(B,_))).
ip_2(X, R)     :- ( X = f(A,_) ; X = g(A) ), R = r(A).
ip_2r(X, R)    :- ( ip_eq(X, f(A,_)) ; ip_eq(X, g(A)) ), ip_eq(R, r(A)).
ip_3(X, R)     :- ( X = f(A,B), A == B -> R = same(A) ; X = f(_,B) -> R = B ; R = no(B) ).
ip_3r(X, R)    :- ( ip_eq(X, f(A,B)), A == B -> ip_eq(R, same(A)) ; ip_eq(X, f(_,B)) -> R = B ; ip_eq(R, no(B)) ).
ip_4(X, R)     :- \+ X = f(_,a), R = A-A, ( X = [A|_] ; true ).
ip_4r(X, R)    :- \+ ip_eq(X, f(_,a)), ip_eq(R, A-A), ( ip_eq(X, [A|_]) ; true ).
ip_5(X, R)     :- member(X, [f(1,2),g(3),f(4,g(5,6)),[7]]), X = f(A,B), R = [A,B|T], T = [B].
ip_5r(X, R)    :- member(X, [f(1,2),g(3),f(4,g(5,6)),[7]]), ip_eq(X, f(A,B)), ip_eq(R, [A,B|T]), ip_eq(T, [B]).
ip_6(X, R)     :- ( X = f(A,g(B,B)) *-> true ; A = none ), R = A/B.
ip_6r(X, R)    :- ( ip_eq(X, f(A,g(B,B))) *-> true ; A = none ), ip_eq(R, A/B).
ip_7(X, R)     :- ( X = f(A,B) ; true ), ( nonvar(A) -> R = B ; R = open(A,B) ).
ip_7r(X, R)    :- ( ip_eq(X, f(A,B)) ; true ), ( nonvar(A) -> R = B ; ip_eq(R, open(A,B)) ).
ip_8(X, R)     :- X = h(A,"ab",[B,C|_],1,2.5,A), R = [A,B,C].
ip_8r(X, R)    :- ip_eq(X, h(A,"ab",[B,C|_],1,2.5,A)), ip_eq(R, [A,B,C]).
ip_9(X, R)     :- findall(A, X = f(A,_), L), ( X = f(A,_), ! ; A = z ), R = A-L.
ip_9r(X, R)    :- findall(A, ip_eq(X, f(A,_)), L), ( ip_eq(X, f(A,_)), ! ; A = z ), ip_eq(R, A-L).
ip_10(X, Y)    :- X = f(Y,g(Y,_)).                       % Y known: a real unification
ip_10r(X, Y)   :- ip_eq(X, f(Y,g(Y,_))).
ip_11(X, R)    :- Y = f(X,Z), Z = g(Y0), Y0 = X, R = Y.
ip_11r(X, R)   :- ip_eq(Y, f(X,Z)), ip_eq(Z, g(Y0)), Y0 = X, R = Y.
ip_12(X, R)    :- X = f(X1,X2), X1 = g(A,B), X2 = g(B,A), R = A+B.
ip_12r(X, R)   :- ip_eq(X, f(X1,X2)), ip_eq(X1, g(A,B)), ip_eq(X2, g(B,A)), ip_eq(R, A+B).

ip_x(f(1,2)).           ip_x(f(1,g(2,3))).      ip_x(f(1,g(2,2))).  ip_x(f(a,a)).
ip_x(f(_,a)).           ip_x(f(A,g(A,_))).      ip_x(f(A,g(_,A))).  ip_x(f(_,_)).
ip_x(g(1)).             ip_x([1,2]).            ip_x([_|_]).        ip_x(_).
ip_x(a).                ip_x(12).               ip_x("ab").         ip_x(f(1)).
ip_x(f(g(1,2),g(2,1))). ip_x(f(g(1,_),g(_,1))). ip_x(f(g(1,2),g(2,3))).
ip_x(h(_,"ab",[c,d],1,2.5,_)).  ip_x(h(1,_,"xyz",_,_,1)).  ip_x(h(1,_,"x",_,_,1)).
ip_x(h(1,"ab",[c,d|_],1,2.5,2)).
ip_x(X) :- freeze(X, X = f(1,_)).
ip_x(X) :- freeze(X, X \= f(_,_)).
ip_x(f(X,g(Y,_))) :- freeze(X, Y = 1).
ip_x(f(X,Y)) :- dif(X, Y).
ip_x(X) :- freeze(X, throw(woken)).

% the second argument: unbound, bound, or part of the first (occurs_check)
ip_arg(_, _).
ip_arg(_, 1-_).
ip_arg(_, 2).
ip_arg(X, X).
ip_arg(X, k(X)).
ip_arg(X, Y) :- nonvar(X), X = f(A,_), Y = k(A).

ip_run(P, L) :-
    findall(R, ( ip_x(X), ip_arg(X, Y), G =.. [P,X,Y],
                 catch(( findall(X-Y, G, S), R0 = S ), E, ( E = error(T,_) -> functor(T, F, _), R0 = err(F) ; R0 = E )),
                 copy_term(R0, R, _) ), L).

ip_same(L1, L2) :- length(L1, N), length(L2, N), \+ \+ ( ip_name(L1), ip_name(L2), L1 == L2 ).
ip_name(L) :- term_variables(L, Vs), ip_num(Vs, 0).
ip_num([], _).
ip_num(['$V'(N)|Vs], N) :- N1 is N + 1, ip_num(Vs, N1).

ip_pair(ip_1, ip_1r).    ip_pair(ip_2, ip_2r).    ip_pair(ip_3, ip_3r).
ip_pair(ip_4, ip_4r).    ip_pair(ip_5, ip_5r).    ip_pair(ip_6, ip_6r).
ip_pair(ip_7, ip_7r).    ip_pair(ip_8, ip_8r).    ip_pair(ip_9, ip_9r).
ip_pair(ip_10, ip_10r).  ip_pair(ip_11, ip_11r).  ip_pair(ip_12, ip_12r).

ip_ok :- \+ ( ip_pair(P, Q), ip_run(P, L1), ip_run(Q, L2), \+ ip_same(L1, L2), writeq(differ(P,Q)), nl ).
ip_errs :- findall(x, ( ip_pair(P, _), ip_run(P, L), member(R, L), R == err(occurs_check) ), Es),
           length(Es, N), N >= 20,
           ip_run(ip_1, L1), memberchk(woken, L1).

:- ip_ok.
:- ip_errs.
:- mi_jit:compile_all.
:- ip_ok.
:- ip_errs.
