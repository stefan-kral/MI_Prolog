% -*- prolog -*-
% JIT: predicates compiled with jit/1 must behave exactly as before.
% (needs the ocamlopt this binary was built with; see Lib__jit.mlp)

:- use_module(library(lists)).
:- use_module(library(clpz)).

% --- the predicates under test ------------------------------------------------
app([], L, L).
app([X|L1], L2, [X|L3]) :- app(L1, L2, L3).

nrev([], []).
nrev([X|L0], L) :- nrev(L0, L1), app(L1, [X], L).

len([], 0).
len([_|T], N) :- len(T, N0), N is N0 + 1.

% first-argument indexing over atoms, integers, structures, lists
kind(a, atom_a).
kind(b, atom_b).
kind(1, one).
kind(2, two).
kind(f(_), f1).
kind(g(_,_), g2).
kind([], nil).
kind([_|_], cons).
kind(X, any(X)).

% many clauses (not all facts): with the first argument unbound, the
% candidates come from the further arguments (Jit.clause_candidates);
% clauses with a variable there are candidates for every key
ma(a1, x, 1, f(1)).
ma(a2, y, 2, f(2)).
ma(a3, x, 3, g(3)).
ma(a4, _, 4, f(4)).                % a variable: a candidate for every key
ma(a5, z, 5, [5]).
ma(a6, x, 6.0, h).
ma(a7, y, 7, f(7)).
ma(a8, 'x', 8, g(8)).
ma(a9, w, -9, f(9)).
ma(a10, x, 123456789012345678901234567890, f(10)).
ma(a11, [], 11, "s").
ma(a12, y, 12, f(12)) :- true.
ma(a13, x, 13, f(13)).
ma(X, any, 14, X).                 % a variable first
ma(a15, x, 15, f(15)).

% index over integers: small (an OCaml match), negative, big (Z.equal)
ik(0, zero).
ik(-3, minus3).
ik(4611686018427387903, max_int).
ik(-4611686018427387904, min_int).
ik(123456789012345678901234567890, big).
ik(X, any(X)).

% guard clauses (tak style) and a guard that cannot be decided on integers
max(X, Y, X) :- X >= Y, !.
max(_, Y, Y).

tak(X,Y,Z,A) :- X =< Y, !, Z = A.
tak(X,Y,Z,A) :-
    X1 is X - 1, tak(X1,Y,Z,A1),
    Y1 is Y - 1, tak(Y1,Z,X,A2),
    Z1 is Z - 1, tak(Z1,X,Y,A3),
    tak(A1,A2,A3,A).

% control constructs
ite(X, R) :- ( X > 0 -> R = pos ; X < 0 -> R = neg ; R = zero ).
it(X, R) :- ( X = a -> R = yes ), true.
neg(X) :- \+ X = a.
disj(X) :- ( X = 1 ; X = 2 ; X = 3 ).
cut_in_body(X) :- member(X, [1,2,3]), X >= 2, !.
cut_disj(X) :- ( X = 1, ! ; X = 2 ).
first(X, [X|_]) :- !.
first(X, [_|T]) :- first(X, T).
nested(X, R) :- ( member(X, [1,2,3]), X > 1 -> ( X =:= 2 -> R = two ; R = other ) ; R = none ).

% head unification corner cases
same(X, X).
pair(X-Y, Y-X).
deep(f(g(X), [X|T]), T).
bigint(123456789012345678901234567890).
flt(1.5).
str("abc").

% occurs check (flag error by default): a head that would build X = f(X)
occ(X, f(X)).

% arithmetic: integer fast path and fallback (floats, //, errors)
arith(X, Y) :- Y is X * 2 + 1.
arith2(X, Y) :- Y is X // 2.
cmp(X, Y) :- X < Y.

% calls into other modules / built-ins / meta-calls
meta(G) :- call(G).
lst(L, N) :- length(L, N).
fz(X, Y) :- freeze(X, Y = woken).

% called with goals already woken but not yet run (catch/3 binds the catcher,
% then calls the recovery): they run after head unification, before the body
:- dynamic(wk_log/1).
wk_p :- assertz(wk_log(body)).
wk_q(a) :- assertz(wk_log(body_a)).
wk_q(b) :- assertz(wk_log(body_b)).

:- mi_jit:compile_preds([app/3, nrev/2, len/2, kind/2, max/3, tak/4, ite/2, it/2, neg/1, disj/1,
        cut_in_body/1, cut_disj/1, first/2, nested/2, same/2, pair/2, deep/2,
        bigint/1, flt/1, str/1, occ/2, arith/2, arith2/2, cmp/2, meta/1, lst/2, fz/2,
        wk_p/0, wk_q/1, ik/2, ma/4]).

% --- tests ---------------------------------------------------------------------
:- app([1,2], [3], L), L == [1,2,3].
:- findall(X-Y, app(X, Y, [a,b]), L), L == [[]-[a,b], [a]-[b], [a,b]-[]].
:- app(X, [c], [a,b,c]), X == [a,b].
:- \+ app([1], [2], [1,3]).
:- nrev([1,2,3,4,5], L), L == [5,4,3,2,1].
:- len([a,b,c], N), N == 3.
:- app("ab", "c", L), L == "abc".                       % compact strings
:- L = [1|T], T = [2], app(L, [3], R), R == [1,2,3].     % Cons via bound var

:- findall(K, kind(a, K), L), L == [atom_a, any(a)].
:- findall(K, kind(2, K), L), L == [two, any(2)].
:- findall(K, kind(f(z), K), L), L == [f1, any(f(z))].
:- findall(K, kind([], K), L), L == [nil, any([])].
:- findall(K, kind([q], K), L), L == [cons, any([q])].
:- findall(K, kind(zz, K), L), L == [any(zz)].
:- findall(X-K, kind(X, K), L), length(L, 9).
:- findall(K, ik(0, K), L), L == [zero, any(0)].
:- findall(K, ik(-3, K), L), L == [minus3, any(-3)].
:- findall(K, ik(4611686018427387903, K), L), L == [max_int, any(4611686018427387903)].
:- findall(K, ik(-4611686018427387904, K), L), L == [min_int, any(-4611686018427387904)].
:- findall(K, ik(123456789012345678901234567890, K), L), L == [big, any(123456789012345678901234567890)].
:- findall(K, ik(123456789012345678901234567891, K), L), L == [any(123456789012345678901234567891)].
:- findall(K, ik(7, K), L), L == [any(7)].
:- findall(X, ik(X, _), L), length(L, 6).
:- findall(X-K, kind(X, K), L),                        % unbound: each clause binds it
   L = [a-atom_a, b-atom_b, 1-one, 2-two, f(_)-f1, g(_,_)-g2, []-nil, [_|_]-cons, Y-any(Z)],
   Y == Z.
:- findall(X, (freeze(X, true), kind(X, _)), L), length(L, 9). % an attributed variable

:- max(3, 2, M), M == 3.
:- max(2, 3, M), M == 3.
:- max(2.5, 1, M), M == 2.5.                             % guard on floats: slow path
:- findall(M, max(5, 1, M), L), L == [5].                % committed, no 2nd answer
:- tak(18, 12, 6, A), A == 7.

:- ite(5, R), R == pos.
:- ite(-5, R), R == neg.
:- ite(0, R), R == zero.
:- it(a, R), R == yes.
:- \+ it(b, _).
:- neg(b), \+ neg(a).
:- findall(X, disj(X), L), L == [1,2,3].
:- findall(X, cut_in_body(X), L), L == [2].
:- findall(X, cut_disj(X), L), L == [1].
:- first(X, [a,b,c]), X == a.
:- findall(X, first(X, [a,b]), L), L == [a].
:- nested(_, R), R == two.

:- same(f(X), f(Y)), X == Y.
:- \+ same(a, b).
:- pair(1-2, P), P == 2-1.
:- deep(f(g(1), [1,2,3]), T), T == [2,3].
:- \+ deep(f(g(1), [2,3]), _).
:- deep(A, [z]), A = f(g(Q), [Q2|_]), Q == Q2.
:- bigint(X), X =:= 123456789012345678901234567890.
:- bigint(123456789012345678901234567890).
:- flt(X), X == 1.5.
:- \+ flt(1).
:- str(S), S == "abc".

:- catch(occ(X, X), E, true), nonvar(E), E = error(occurs_check(_,_),_).

:- arith(3, Y), Y == 7.
:- arith(1.5, Y), Y =:= 4.0.                              % float: fallback
:- arith(1000000000000000000000, Y), Y =:= 2000000000000000000001.
:- arith2(7, Y), Y == 3.
:- catch(arith(foo, _), error(type_error(evaluable, foo/0), _), true).
:- catch(arith(_, _), error(instantiation_error, _), true).
:- cmp(1, 2), \+ cmp(2, 1), cmp(1, 2.5).

:- meta(X = 1), X == 1.
:- lst(L, 2), length(L, 2).
:- fz(X, Y), var(Y), X = 1, Y == woken.

% attributed variables in head positions: woken goals, dif, clpz
:- freeze(X, Y = woken), app([1], [2], [X|_]), Y == woken.
:- dif(X, 1), \+ app([1], [], [X]).
:- X in 0..5, \+ app([7], [], [X]).
:- X in 0..5, app([3], [], [X]), X == 3.
:- freeze(X, true), kind(X, K), K == atom_a, X == a.

% limits and exceptions through jitted code
:- call_with_inference_limit(len([a,b,c], _), 1000, R), R == !.
:- length(L, 100000), call_with_inference_limit(len(L, _), 1000, R),
   R == inference_limit_exceeded.
:- call_with_depth_limit(nrev([1,2,3], _), 100, R), integer(R).
:- catch(meta(throw(x)), E, true), E == x.
:- setup_call_cleanup(true, disj(X), true), X == 1.

% deep recursion (CPS: no OCaml stack problem in the head fast path)
:- length(L, 200000), len(L, N), N == 200000.

% woken goals pending at the call: run before the body (as in the interpreter)
:- retractall(wk_log(_)), freeze(X, assertz(wk_log(woke))),
   catch(throw(1), X, wk_p), findall(E, wk_log(E), L), L == [woke, body].
:- retractall(wk_log(_)), freeze(X, assertz(wk_log(woke))),
   catch(throw(1), X, wk_q(b)), findall(E, wk_log(E), L), L == [woke, body_b].

% the index on further arguments: solutions and their order as without it
:- findall(A, ma(A, x, _, _), L), L == [a1, a3, a4, a6, a8, a10, a13, a15].
:- findall(A, ma(A, y, _, _), L), L == [a2, a4, a7, a12].
:- findall(A, ma(A, nokey, _, _), L), L == [a4].
:- findall(A, ma(A, _, 6.0, _), L), L == [a6].
:- findall(A, ma(A, _, 6, _), L), L == [].
:- findall(A, ma(A, _, 123456789012345678901234567890, _), L), L == [a10].
:- findall(A, ma(A, _, _, f(_)), L), L = [a1, a2, a4, a7, a9, a10, a12, a13, F, a15], F = f(_).  % ma(X,any,14,X) too
:- findall(A, ma(A, _, _, [_|_]), L), L = [a5, a11, [_|_]].                % a string is a list
:- findall(A, ma(A, [], _, _), L), L == [a4, a11].
:- findall(A-D, ma(A, any, 14, D), L), L = [X-Y], X == Y.
:- findall(A, ma(A, x, 13, _), L), L == [a13].
:- findall(A, ma(A, _, _, _), L), length(L, 15).
:- findall(A, (freeze(A, true), ma(A, y, _, _)), L), L == [a2, a4, a7, a12].     % attributed
:- findall(A, (dif(A, a7), ma(A, y, _, _)), L), L == [a2, a4, a12].
