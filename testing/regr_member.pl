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
:- chk(b, [a, b, c|T]) -> true ; true.
:- T = f(a, b, c), T =.. [_|L], chk(b, L), chk(X, L).
:- chk(a, foo).
:- chk(a, [a|foo]).
:- chk(z, [a|foo]).

% partial lists: the open tail is extended, as by the textbook definition
:- findall(L, (member(a, L), !), Ls), Ls = [[a|_]].
:- findall(L, limit_n(3, member(a, L)), Ls), length(Ls, 3),
   Ls = [[a|_], [_, a|_], [_, _, a|_]].
:- findall(X-T, limit_n(4, member(X, [p, q|T])), Ls), length(Ls, 4),
   Ls = [p-_, q-_, X3-[X3|_], X4-[_, X4|_]].
limit_n(N, G) :- nb_setval(limit_n, 0), call(G), nb_getval(limit_n, C), C1 is C + 1, nb_setval(limit_n, C1), ( C1 >= N -> ! ; true ).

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
:- X #= Y * 2, Y in 0..10, memberchk(X, [1, 3, 4, 6]), X == 4, Y == 2.
:- findall(X, (X in 0..5, memberchk(X, [9, 8, 4, 2])), L), L == [4].

% errors: none for non-lists (as the textbook definitions)
:- \+ member(a, 7).
:- \+ member(_, []).
