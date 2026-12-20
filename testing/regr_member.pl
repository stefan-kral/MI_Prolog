% -*- prolog -*-
% member/2 and memberchk/2: candidates only (other atoms/integers, atomic vs
% compound skipped without a choicepoint), no choicepoint after the last
% candidate, semidet unification with woken goals run before the
% continuation.  Solutions and their order as the textbook definitions:
%   member(X, [X|_]).   member(X, [_|Xs]) :- member(X, Xs).
%   memberchk(X, Xs) :- member(X, Xs), !.

:- use_module(library(lists)).
:- use_module(library(clpz)).

ref_member(X, [X|_]).
ref_member(X, [_|Xs]) :- ref_member(X, Xs).

same(G, R) :- findall(G, call(G), A), copy_term(G, G2), R =.. [_|_],
    G2 =.. [_|Args], R2 =.. [ref_member|Args], findall(G2, call(R2), B),
    length(A, N), length(B, N), A =@= B.
chk(X, L) :- same(member(X, L), ref_member(X, L)).

% plain lists, ML-style lists (from =..), mixed element types
:- chk(c, [a, b, c]).
:- chk(x, [a, b, c]).
:- chk(a, [a, b, a, c, a]).
:- chk(X, [a, b, c]).
:- chk(1, [1, 2, 1.0, 1, a, f(1)]).
:- chk(1.0, [1, 1.0, 2.0, a]).
:- chk(f(X), [a, f(1), g(2), f(Y), 3, f(z)]).
:- chk(f(1), [f(1), f(1), f(2)]).
:- chk(X, [A, b, f(B), A]).
:- chk(a, [A, b, a, B]).
:- chk([], [[], '[]', a, []]).
:- chk('[]', [[], '[]', a, []]).
:- chk(9999999999999999999999, [1, 9999999999999999999999, 2]).
:- chk(abc, "abc").
:- chk(0'a, "abc").
:- findnsols(3, T, member(b, [a, b, c|T]), Ts), !,        % open tail: infinitely many
   Ts = [_, [b|_], [_, b|_]], Ts = [T0|_], var(T0).          % (a findall never ends)
:- T = f(a, b, c), T =.. [_|L], chk(b, L), chk(X, L).
:- chk(a, foo).
:- chk(a, [a|foo]).
:- chk(z, [a|foo]).

% partial lists: the open tail is extended, as by the textbook definition
:- findall(L, (member(a, L), !), Ls), Ls = [[a|_]].
:- findnsols(3, L, member(a, L), Ls), !,
   Ls = [[a|_], [_, a|_], [_, _, a|_]].
:- findnsols(4, X-T, member(X, [p, q|T]), Ls), !,
   Ls = [p-_, q-_, X3-[X3|_], X4-[_, X4|_]].

% bindings are undone between solutions
:- findall(X-Y, member(f(X, Y), [f(1, a), g(2), f(3, b), f(X, X)]), L), L = [1-a, 3-b, Z-Z2], Z == Z2.
:- findall(L, (L = [A, B], member(x, L)), Ls), Ls = [[x, _], [_, x]].

% attributed variables: dif/2, freeze/2, clpz
:- findall(X, (dif(X, b), member(X, [a, b, c])), L), L == [a, c].
:- findall(X, (freeze(X, X \== b), member(X, [a, b, c])), L), L == [a, c].
:- findall(X, (X in 2..3, member(X, [1, 2, 3, 4])), L), L == [2, 3].
:- findall(X, (X #> 2, member(X, [1, 2, 3, 4])), L), L == [3, 4].
:- findall(Y, (X #= Y + 1, X in 0..2, member(Y, [0, 1, 5])), L), L == [0, 1].
:- findall(X-Y, (dif(X, Y), member(X-Y, [a-a, a-b, b-b, c-d])), L), L == [a-b, c-d].

% memberchk/2: the first element that unifies, deterministically
:- memberchk(b, [a, b, c, b]).
:- \+ memberchk(x, [a, b, c]).
:- memberchk(f(X), [a, f(1), f(2)]), X == 1.
:- findall(X, memberchk(f(X), [a, f(1), f(2)]), L), L == [1].
:- memberchk(X, [a, b]), X == a.
:- memberchk(a, L), L = [a|_].
:- memberchk(c, [a, b|L]), L = [c|_].
:- \+ memberchk(a, foo).
:- memberchk(X-1, [a-2, b-1, c-1]), X == b.
:- dif(X, a), memberchk(X, [a, b, c]), X == b.
:- freeze(X, X \== a), memberchk(X, [a, b, c]), X == b.
:- X in 2..3, memberchk(X, [1, 2, 3]), X == 2.
:- X #> 2, memberchk(X, [1, 2, 3, 4]), X == 3.
% (X #= Y * 2 with memberchk: see testing/regr_clpz_times.pl -- a clpz bug, fixed)
:- findall(X, (X in 0..5, memberchk(X, [9, 8, 4, 2])), L), L == [4].

% errors: none for non-lists (as the textbook definitions)
:- \+ member(a, 7).
:- \+ member(_, []).
% select/3 with R an unbound variable not in L or X (2026-12-20): no occurs
% check for the prefix of R (was quadratic with occurs_check=error)
:- findall(X-R, select(X, [a,b,c], R), L), L == [a-[b,c],b-[a,c],c-[a,b]].
:- findall(X-R, select(X, [a,b|c], R), L), L == [a-[b|c],b-[a|c]].
:- select(g(Z), [f(Y),g(Y)], R), R == [f(Y)], Z == Y.
:- findall(R, selectchk(b, [a,b,c,b], R), L), L == [[a,c,b]].
:- findall(X, select(X, [a,b], [b]), L), L == [a].
:- length(L, 20000), \+ (select(X, L, _), X == foo).
% R in L or in X: still the occurs check
:- catch((select(_, [a,R], R), fail ; true), error(occurs_check(_,_),_), true).
:- catch((select(f(R), [f(a),b], R), fail ; true), error(occurs_check(_,_),_), true).
