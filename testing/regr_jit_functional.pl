% -*- prolog -*-
% Built-ins called as functions (compare/3, functor/3, arg/3, is/2): when
% an output first occurs in the goal, the JIT does not create the variable
% but let-binds the result.  jit_diff runs these interpreted and jitted; the
% results (and the errors) must be the same.

:- use_module(library(lists)).
:- use_module(library(ints)).
:- use_module(library(mutable)).
:- use_module(library(terms)).

try(G, R) :- catch((G -> R = ok(G) ; R = failed), E, (E = error(F, _) -> R = error(F) ; R = ball(E))).

% compare/3: fresh order, then used
cmp_fresh(X, Y, R) :- compare(O, X, Y), R = O.
cmp_dispatch(X, Y, R) :- compare(O, X, Y), cmp_d(O, R).
cmp_d(<, less).
cmp_d(=, same).
cmp_d(>, more).
cmp_twice(X, Y, Z, R) :- compare(O, X, Y), compare(O, Y, Z), R = O.   % second: O bound
cmp_bound(O, X, Y) :- compare(O, X, Y), true.                          % O a head variable
cmp_const(X, Y) :- compare(<, X, Y), true.
cmp_ite(X, Y, R) :- ( compare(O, X, Y), O == (<) -> R = O ; R = no ).
cmp_last(X, Y, O) :- compare(O, X, Y).                                  % tail position
cmp_in_out(X, R) :- compare(O, X, O), R = O.                            % O also an input

% functor/3
fun_dec(T, R) :- functor(T, N, A), R = N/A.
fun_dec2(T, R) :- functor(T, N, A), A > 0, R = N.
fun_bound(T, N, A) :- functor(T, N, A), true.
fun_half(T, R) :- functor(T, N, 2), R = N.                              % one output given
fun_build(N, A, R) :- functor(T, N, A), R = T.                          % construct mode

% arg/3
arg_fresh(I, T, R) :- arg(I, T, X), R = X.
arg_chain(T, R) :- arg(2, T, X), arg(2, X, Y), R = Y.
arg_bound(I, T, X) :- arg(I, T, X), true.                               % output a head variable
arg_given(T) :- arg(1, T, a), true.
arg_loop(T, I, N) :- I1 is I + 1, arg(I1, T, X), X == x, !, arg_loop(T, I1, N).
arg_loop(_, N, N).
arg_sum(T, S) :- functor(T, _, A), arg_sum(T, A, 0, S).
arg_sum(_, 0, S, S) :- !.
arg_sum(T, I, S0, S) :- arg(I, T, X), S1 is S0 + X, I1 is I - 1, arg_sum(T, I1, S1, S).

% is/2 with a fresh left side
is_fresh(X, R) :- Y is X * 2 + 1, Z is Y - X, R = Y-Z.
is_reuse(X, R) :- Y is X + 1, Y is X + 1, R = Y.
is_err(X, R) :- Y is X + 1, R = Y.

% (=..)/2, both directions
univ_dec(T, R) :- T =.. L, R = L.
univ_cons(L, R) :- T =.. L, R = T.
univ_both(T, R) :- T =.. [F|As], length(As, N), R = F/N.               % output not fresh-var
univ_round(T, R) :- T =.. L, T2 =.. L, R = T2.
univ_fresh_both(R) :- T =.. L, R = T-L.

% atom_length/2
alen(A, R) :- atom_length(A, N), R = N.
alen_bound(A, N) :- atom_length(A, N), true.

% succ/2, both directions
succ_up(X, R) :- succ(X, S), R = S.
succ_down(S, R) :- succ(X, S), R = X.
succ_chain(X, R) :- succ(X, A), succ(A, B), succ(C, B), R = C.

% get_mutable/2
mut(V, R) :- create_mutable(V, M), get_mutable(X, M), R = X.
mut_bound(V, W) :- create_mutable(V, M), get_mutable(W, M), true.
mut_err(R) :- get_mutable(X, notmut), R = X.
% create_mutable(+,-): never fails with a fresh output
cmut(V, R) :- create_mutable(V, M), update_mutable(f(V), M), get_mutable(X, M), R = X.
cmut_bound(V, M) :- create_mutable(V, M), true.
% maybe_get_mutable/2: fails (no error) on a non-mutable
mmut(S, R) :- maybe_get_mutable(X, S), R = X.
% library(terms): term_functors/2, term_functornames/2, term_hash/2 (+,-)
tfun(T, R) :- term_functors(T, L), R = L.
tfnames(T, R) :- term_functornames(T, L), R = L.
tfun_bound(T, L) :- term_functors(T, L), true.
thash(T, R) :- term_hash(T, H), R = H.
thash_bound(T, H) :- term_hash(T, H), true.
cmut_bt(R) :- create_mutable(a, M), ( update_mutable(b, M), fail ; get_mutable(R, M) ).

:- try(cmp_fresh(1, 2, R), T), T == ok(cmp_fresh(1,2,<)).
:- try(cmp_fresh(b, a, R), T), T == ok(cmp_fresh(b,a,>)).
:- try(cmp_fresh(f(X), f(X), R), T), T = ok(cmp_fresh(_,_,=)).
:- findall(R, (member(X-Y, [1-2, 2-2, 3-2]), cmp_dispatch(X, Y, R)), Rs), Rs == [less, same, more].
:- try(cmp_twice(1, 2, 3, R), T), T == ok(cmp_twice(1,2,3,<)).
:- try(cmp_twice(1, 2, 1, R), T), T == failed.
:- try(cmp_bound(<, 1, 2), T), T == ok(cmp_bound(<,1,2)).
:- try(cmp_bound(>, 1, 2), T), T == failed.
:- try(cmp_bound(foo, 1, 2), T), T == error(domain_error(order, foo)).
:- try(cmp_bound(1, 1, 2), T), T == error(type_error(atom, 1)).
:- try(cmp_const(1, 2), T), T == ok(cmp_const(1,2)).
:- try(cmp_ite(1, 2, R), T), T == ok(cmp_ite(1,2,<)).
:- try(cmp_ite(2, 1, R), T), T == ok(cmp_ite(2,1,no)).
:- try(cmp_last(a, a, R), T), T == ok(cmp_last(a,a,=)).
:- try(cmp_in_out(=, R), T), T == ok(cmp_in_out(=,>)).

:- try(fun_dec(foo(a, b), R), T), T == ok(fun_dec(foo(a,b),foo/2)).
:- try(fun_dec([x], R), T), T = ok(fun_dec(_,F/2)), F == '.'.
:- try(fun_dec(a-b, R), T), T == ok(fun_dec(a-b,(-)/2)).
:- try(fun_dec(abc, R), T), T == ok(fun_dec(abc,abc/0)).
:- try(fun_dec(42, R), T), T == ok(fun_dec(42,42/0)).
:- try(fun_dec(f(x), R), T), T == ok(fun_dec(f(x),f/1)).
:- try(fun_dec(g(1,2,3,4), R), T), T == ok(fun_dec(g(1,2,3,4),g/4)).
:- try(fun_dec(_, R), T), T == error(instantiation_error).
:- try(fun_dec2(abc, R), T), T == failed.
:- try(fun_dec2(h(1), R), T), T == ok(fun_dec2(h(1),h)).
:- try(fun_bound(f(a), f, 1), T), T == ok(fun_bound(f(a),f,1)).
:- try(fun_bound(f(a), g, 1), T), T == failed.
:- try(fun_bound(_, f, 2), T), T = ok(fun_bound(F,f,2)), F = f(_,_).
:- try(fun_half(f(a, b), R), T), T == ok(fun_half(f(a,b),f)).
:- try(fun_half(f(a), R), T), T == failed.
:- try(fun_build(f, 3, R), T), T = ok(fun_build(f,3,F)), F = f(_,_,_).
:- try(fun_build(f, a, R), T), T == error(type_error(integer, a)).
:- try(fun_build(foo, 0, R), T), T == ok(fun_build(foo,0,foo)).
:- try(fun_build(7, 0, R), T), T == ok(fun_build(7,0,7)).
:- try(fun_build('.', 2, R), T), T = ok(fun_build(_,2,[_|_])).
:- try(fun_build(f(x), 1, R), T), T = error(type_error(_, f(x))).
:- try(fun_build(f, -1, R), T), T = error(_).
:- try(fun_build(_, 2, R), T), T == error(instantiation_error).
:- try(fun_build(f, _, R), T), T == error(instantiation_error).
:- try(fun_build(7, 1, R), T), T = error(type_error(_, 7)).

:- try(arg_fresh(2, f(a, b, c), R), T), T == ok(arg_fresh(2,f(a,b,c),b)).
:- try(arg_fresh(4, f(a, b, c), R), T), T == failed.
:- try(arg_fresh(0, f(a), R), T), T == failed.
:- try(arg_fresh(1, [h|t], R), T), T == ok(arg_fresh(1,[h|t],h)).
:- try(arg_fresh(2, [h|t], R), T), T == ok(arg_fresh(2,[h|t],t)).
:- try(arg_fresh(-1, f(a), R), T), T == error(domain_error(not_less_than_zero, -1)).
:- try(arg_fresh(_, f(a), R), T), T == error(instantiation_error).
:- try(arg_fresh(1, abc, R), T), T == error(type_error(compound, abc)).
:- try(arg_fresh(a, f(a), R), T), T == error(type_error(integer, a)).
:- try(arg_chain(f(a, g(b, c)), R), T), T == ok(arg_chain(f(a,g(b,c)),c)).
:- try(arg_chain(f(a), R), T), T == failed.
:- try(arg_chain(f(a, b), R), T), T == error(type_error(compound, b)).
:- try(arg_bound(1, f(a), a), T), T == ok(arg_bound(1,f(a),a)).
:- try(arg_bound(1, f(a), b), T), T == failed.
:- try(arg_bound(1, f(Y), b), T), T == ok(arg_bound(1,f(b),b)).
:- try(arg_given(f(a)), T), T == ok(arg_given(f(a))).
:- try(arg_given(f(b)), T), T == failed.
:- try(arg_loop(f(x, x, x), 0, N), T), T == ok(arg_loop(f(x,x,x),0,3)).
:- try(arg_sum(f(1, 2, 3, 4, 5), S), T), T == ok(arg_sum(f(1,2,3,4,5),15)).

:- try(is_fresh(5, R), T), T == ok(is_fresh(5,11-6)).
:- try(is_fresh(5.0, R), T), T = ok(is_fresh(5.0,P)), P == (11.0)-(6.0).
:- try(is_fresh(2^100, R), T), T = ok(is_fresh(_,Y-Z)), Y =:= 2^101+1, Z =:= 2^100+1.
:- try(is_reuse(1, R), T), T == ok(is_reuse(1,2)).
:- try(is_err(a, R), T), T == error(type_error(evaluable, a/0)).
:- try(is_err(_, R), T), T == error(instantiation_error).

:- try(univ_dec(f(a, b), R), T), T == ok(univ_dec(f(a,b),[f,a,b])).
:- try(univ_dec(abc, R), T), T == ok(univ_dec(abc,[abc])).
:- try(univ_dec(7, R), T), T == ok(univ_dec(7,[7])).
:- try(univ_dec([x], R), T), T = ok(univ_dec(_,[F,x,[]])), F == '.'.
:- try(univ_dec(_, R), T), T == error(instantiation_error).
:- try(univ_cons([g, 1, 2], R), T), T == ok(univ_cons([g,1,2],g(1,2))).
:- try(univ_cons([abc], R), T), T == ok(univ_cons([abc],abc)).
:- try(univ_cons([3], R), T), T == ok(univ_cons([3],3)).
:- try(univ_cons([], R), T), T == error(domain_error(non_empty_list, [])).
:- try(univ_cons([f(x), 1], R), T), T == error(type_error(atom, f(x))).
:- try(univ_cons([_, 1], R), T), T == error(instantiation_error).
:- try(univ_cons(_, R), T), T == error(instantiation_error).
:- try(univ_cons([g|_], R), T), T == error(instantiation_error).
:- try(univ_both(h(1, 2, 3), R), T), T == ok(univ_both(h(1,2,3),h/3)).
:- try(univ_round(k(a, Z), R), T), T = ok(univ_round(k(a,Z1),k(a,Z2))), Z1 == Z2.
:- try(univ_fresh_both(R), T), T == error(instantiation_error).
:- try(alen(hello, R), T), T == ok(alen(hello,5)).
:- try(alen('', R), T), T == ok(alen('',0)).
:- try(alen(_, R), T), T == error(instantiation_error).
:- try(alen(f(x), R), T), T = error(type_error(_, f(x))).
:- try(alen_bound(abc, 3), T), T == ok(alen_bound(abc,3)).
:- try(alen_bound(abc, 4), T), T == failed.
:- try(alen_bound(abc, -1), T), T = error(_).
:- try(alen_bound(abc, x), T), T = error(type_error(integer, x)).
:- try(succ_up(3, R), T), T == ok(succ_up(3,4)).
:- try(succ_up(0, R), T), T == ok(succ_up(0,1)).
:- try(succ_up(4611686018427387903, R), T), T = ok(succ_up(_,S)), S =:= 4611686018427387904.
:- try(succ_up(-1, R), T), T = error(_).
:- try(succ_up(a, R), T), T = error(type_error(integer, a)).
:- try(succ_up(_, R), T), T == error(instantiation_error).
:- try(succ_down(4, R), T), T == ok(succ_down(4,3)).
:- try(succ_down(0, R), T), T == failed.
:- try(succ_down(_, R), T), T == error(instantiation_error).
:- try(succ_down(a, R), T), T = error(type_error(integer, a)).
:- try(succ_chain(5, R), T), T == ok(succ_chain(5,6)).
:- try(mut(v(1), R), T), T == ok(mut(v(1),v(1))).
:- try(mut_bound(a, a), T), T == ok(mut_bound(a,a)).
:- try(mut_bound(a, b), T), T == failed.
:- try(mut_err(R), T), T = error(_).
:- try(cmut(1, R), T), T == ok(cmut(1,f(1))).
:- try(cmut(X, R), T), T = ok(cmut(A,f(B))), A == B.
:- try(cmut_bound(1, x), T), T = error(_).
:- try((freeze(M, fail), cmut_bound(1, M)), T), T == failed.
:- try((freeze(M, mutable(M)), cmut_bound(1, M)), T), T = ok(_).
:- try(cmut_bt(R), T), T == ok(cmut_bt(a)).

% the error context (~me) of a functional form: the predicate's, jitted too
ctx(G, C) :- catch(G, error(_, C0), true), C0 == C.
:- ctx(arg_fresh(a, f(a), _), arg/3).
:- ctx(fun_dec(_, _), functor/3).
:- ctx(fun_build(f, x, _), functor/3).
:- ctx(univ_dec(_, _), (=..)/2).
:- ctx(univ_cons([], _), (=..)/2).
:- ctx(alen(_, _), atom_length/2).
:- ctx(succ_up(a, _), ints:succ/2).
:- ctx(succ_down(a, _), ints:succ/2).
:- ctx(mut_err(_), mutable:get_mutable/2).
:- create_mutable(f(a), M), try(mmut(M, R), T), T = ok(mmut(_, f(a))).
:- try(mmut(notmut, R), T), T == failed.
:- try(mmut(_, R), T), T == error(instantiation_error).
:- create_mutable(a, M), maybe_get_mutable(a, M), \+ maybe_get_mutable(b, M).
:- try(tfun(f(a, g(b)), R), T), T = ok(tfun(_, L)), sort(L, S), S == [a/0, b/0, f/2, g/1].
:- try(tfnames(f(a, g(b)), R), T), T = ok(tfnames(_, L)), sort(L, S), S == [a, b, f, g].
:- try(tfun_bound(f(a), foo), T), T = error(type_error(list, foo)).
:- try(tfun(X, R), T), T = ok(_).
:- thash(f(a, 1), H1), thash(f(a, 1), H2), integer(H1), H1 == H2.
:- thash(f(a, 1), H), thash_bound(f(a, 1), H), \+ thash_bound(f(a, 1), foo).

% callable/1 (was not registered); jitted: an inline test
ct(X) :- callable(X), true.
:- ct(foo), ct(f(x)), ct([a]), ct((a :- b)), \+ ct(3), \+ ct(1.5), \+ ct(_).
:- callable(foo), \+ callable(7).
