% -*- prolog -*-
% JIT: the Prolog flags jit_* and mi_jit:explain/1,2.
% - every flag reads back what was set; bad values are domain errors;
% - mi_jit:explain/2 reports the decisions behind the generated code, and they
%   follow the flags;
% - with each optimization switched off the jitted predicates still give the
%   same answers.
% (needs the ocamlopt this binary was built with; see Lib__jit.mlp)

:- use_module(library(lists)).

% --- the predicates under test ------------------------------------------------
ex_len([], N, N).
ex_len([_|T], N0, N) :- N1 is N0 + 1, ex_len(T, N1, N).

ex_max(X, Y, Z) :- X >= Y, !, Z = X.
ex_max(_, Y, Y).

ex_arg(T, R) :- arg(1, T, A), atom(A), A \== z, functor(T, N, _), R = N-A.

ex_half(T, N) :- functor(T, N, 2), atom(N).         % output not a first occurrence

ex_big(f([1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,16,17,18,19,20,X]), X).

ex_dyn_user :- ex_dyn(_).
:- dynamic(ex_dyn/1).
ex_dyn(1).

ex_all(R) :-
    ex_len([a,b,c], 0, L),
    ex_max(3, 7, M),
    findall(X, ex_arg(f(x,y), X), A),
    ( ex_half(g(1,2), H) -> true ; H = none ),
    ex_big(f([1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,16,17,18,19,20,b]), B),
    R = [L, M, A, H, B].

preds([ex_len/3, ex_max/3, ex_arg/2, ex_half/2, ex_big/2, ex_dyn/1, ex_dyn_user/0]).

all(G, C) :- \+ (G, \+ C).
:- dynamic(expected/1).

has(PI, Kind) :- mi_jit:explain(PI, Ds), memberchk(decision(_, _, Kind, _), Ds).
hasnt(PI, Kind) :- mi_jit:explain(PI, Ds), \+ memberchk(decision(_, _, Kind, _), Ds).

% --- flags --------------------------------------------------------------------
flag_defaults([jit_align_labels-false, jit_big_head-40, jit_branch_outputs-true, jit_comments-true, jit_destructure-true, jit_fact_table-32,
               jit_functional-true, jit_guards-true, jit_libraries-true,
               jit_indexing-true, jit_inline_arith-true, jit_inline_tests-true,
               jit_positional-true, jit_return-true, jit_sync_ite-true]).

:- flag_defaults(Ds), all(member(F-V, Ds), current_prolog_flag(F, V)).
% (2027-01-01) all of them in jit_options, without jit_; that is the one that is enumerated
:- findall(F, (current_prolog_flag(F, _), atom_concat(jit_, _, F)), Fs), Fs == [jit_options].
:- current_prolog_flag(jit_options, L), length(L, 16), sort(L, L),
   all(member(E, L), (E =.. [N,V], atom_concat(jit_, N, F), current_prolog_flag(F, V))),
   flag_defaults(Ds), all(member(F-V, Ds), (atom_concat(jit_, N, F), E =.. [N,V], memberchk(E, L))).
:- set_prolog_flag(jit_options, [big_head(7),guards(false)]), current_prolog_flag(jit_big_head, 7), current_prolog_flag(jit_guards, false),
   current_prolog_flag(jit_options, L), memberchk(big_head(7), L), set_prolog_flag(jit_options, [guards(true),big_head(40)]),
   set_prolog_flag(jit_options, []), current_prolog_flag(jit_big_head, 40), current_prolog_flag(jit_guards, true).
% all or none
:- all(member(X, [[big_head(7),foo(1)], [big_head(7),guards(3)], [big_head(7),jobs(-1)], [big_head(7),x]]),
       catch((set_prolog_flag(jit_options, X), fail), error(domain_error(flag_value, _), _), true)), current_prolog_flag(jit_big_head, 40).
:- catch(set_prolog_flag(jit_options, [big_head(_)]), error(E, _), true), E == instantiation_error.
:- catch(set_prolog_flag(jit_big_head, foo), error(E, _), true), E = domain_error(flag_value, _).
:- set_prolog_flag(jit_functional, false), current_prolog_flag(jit_functional, false),
   set_prolog_flag(jit_functional, true).
:- set_prolog_flag(jit_big_head, 7), current_prolog_flag(jit_big_head, 7),
   set_prolog_flag(jit_big_head, 40).
:- catch(set_prolog_flag(jit_guards, maybe), error(domain_error(flag_value, _), _), true).
:- catch(set_prolog_flag(jit_big_head, -1), error(domain_error(flag_value, _), _), true).
:- catch(set_prolog_flag(jit_big_head, x), error(domain_error(flag_value, _), _), true).

% --- mi_jit:explain with the defaults ---------------------------------------------
:- ex_all(R0), retractall(expected(_)), assertz(expected(R0)).

:- mi_jit:reset, preds(Ps), mi_jit:compile_preds(Ps).
:- ex_all(R), expected(R).

:- has(ex_len/3, first_arg_indexing).
:- has(ex_len/3, first_arg_known).            % [] and [_|T]: variants _k
:- has(ex_len/3, inline_is(int_fast_path, let_bound)).
:- has(ex_len/3, direct_call(_)).
:- has(ex_max/3, inline_compare(int_fast_path)).
:- has(ex_arg/2, functional(fn__arg_3_iio)).
:- has(ex_arg/2, functional(fn__functor_3_ioo)).
:- has(ex_arg/2, inline_test).
:- has(ex_arg/2, inline_unify).
:- mi_jit:explain(ex_half/2, Ds),
   memberchk(decision(clause(0), functor(_, _, 2), positional(_), Why), Ds),
   sub_atom(Why, _, _, _, 'no functional form fits').
:- has(ex_big/2, unify_sync).
:- mi_jit:explain(ex_dyn/1, rejected(dynamic)).
:- has(ex_dyn_user/0, no_indexing).
:- has(ex_dyn_user/0, generic_call).
:- \+ mi_jit:explain(ex_never_defined/7, _).
% the goal is shown with its variables as 'VN' atoms (vN in the code)
:- mi_jit:explain(ex_len/3, Ds), memberchk(decision(clause(1), (V is W + 1), _, _), Ds),
   atom(V), atom(W).
:- mi_jit:explain(user:ex_len/3, Ds), Ds = [decision(entry, entry, first_arg_indexing, '')|_].

% --- every optimization off: other decisions, same answers ----------------------
:- set_prolog_flag(jit_inline_arith, false), set_prolog_flag(jit_functional, false),
   set_prolog_flag(jit_inline_tests, false), set_prolog_flag(jit_positional, false),
   set_prolog_flag(jit_indexing, false), set_prolog_flag(jit_guards, false),
   set_prolog_flag(jit_big_head, 1000), set_prolog_flag(jit_comments, false),
   set_prolog_flag(jit_sync_ite, false).
:- mi_jit:reset, preds(Ps), mi_jit:compile_preds(Ps).
:- ex_all(R), expected(R).
:- hasnt(ex_len/3, inline_is(_, _)), has(ex_len/3, no_indexing).
:- hasnt(ex_arg/2, functional(_)), hasnt(ex_arg/2, inline_test), has(ex_arg/2, semidet_array).
:- hasnt(ex_max/3, inline_compare(_)).
:- hasnt(ex_big/2, unify_sync).

% --- one at a time --------------------------------------------------------------
one_off(F) :-
    flag_defaults(Ds), all(member(G-V, Ds), set_prolog_flag(G, V)),
    ( ( F = jit_big_head ; F = jit_fact_table ) -> set_prolog_flag(F, 0)
    ; F = jit_align_labels -> set_prolog_flag(F, true)       % the default is false
    ; set_prolog_flag(F, false) ),
    mi_jit:reset, preds(Ps), mi_jit:compile_preds(Ps),
    ex_all(R), expected(R).
:- flag_defaults(Ds), all(member(F-_, Ds), one_off(F)).
:- set_prolog_flag(jit_big_head, 0), mi_jit:reset, preds(Ps), mi_jit:compile_preds(Ps), has(ex_arg/2, functional(_)).

% --- first argument known from the index (variants _k) --------------------------
ex_k([], nil).
ex_k([H|T], c(H, T)).
ex_k(a, atom_a).
ex_k(7, seven).
ex_k(X, any(X)).
ex_k2([X, X|_], same).                         % head and tail both further steps
ex_k2([_|T], tail(T)).
:- mi_jit:reset, flag_defaults(Ds), all(member(F-V, Ds), set_prolog_flag(F, V)),
   mi_jit:compile_preds([ex_k/2, ex_k2/2]), has(ex_k/2, first_arg_known), has(ex_k2/2, first_arg_known).
:- findall(R, ex_k([], R), L), L == [nil, any([])].
:- findall(R, ex_k([1,2], R), L), L == [c(1, [2]), any([1,2])].
:- findall(R, ex_k(a, R), L), L == [atom_a, any(a)].
:- findall(R, ex_k(7, R), L), L == [seven, any(7)].
:- findall(R, ex_k(b, R), L), L == [any(b)].
:- findall(X-R, ex_k(X, R), L), length(L, 5).
:- findall(R, ex_k2([q, q, r], R), L), L == [same, tail([q, r])].
:- findall(R, ex_k2([q, p], R), L), L == [tail([p])].
:- findall(R, ex_k2("aab", R), L), L = [same, tail(_)].       % compact string
% attributed variables inside the known list: the slow path takes over
:- freeze(X, Y = woken), ex_k2([X, q], R), Y == woken, R == same.
:- dif(X, q), \+ ex_k2([X, q], same).
:- freeze(T, W = woken), findall(R-W, ex_k([1|T], R), L), L = [c(1, _)-_, any(_)-_].

% --- constants in the head: match_nil / match_atom / match_small_int ---------------
% (second argument: the first one is the same atom in every clause, so the
% constants are head steps, not index arms)
ex_c(x, [], nil).
ex_c(x, foo, foo).
ex_c(x, '[]', atom_nil).                 % the same constant as [] in MI
ex_c(x, 3, three).
ex_c(x, -7, minus7).
ex_c(x, 0, zero).
ex_c(x, 123456789012345678901234567890, big).
ex_c(x, 1.5, float).
:- mi_jit:reset, flag_defaults(Ds), all(member(F-V, Ds), set_prolog_flag(F, V)), mi_jit:compile_preds([ex_c/3]).
:- findall(V-R, ex_c(x, V, R), L), length(L, 8).
:- findall(R, ex_c(x, [], R), L), L == [nil, atom_nil].        % '[]' == [] in MI (ISO)
:- findall(R, ex_c(x, '[]', R), L), L == [nil, atom_nil].
:- findall(R, ex_c(x, foo, R), L), L == [foo].
:- findall(R, ex_c(x, fo, R), L), L == [].
:- findall(R, ex_c(x, 3, R), L), L == [three].
:- findall(R, ex_c(x, 3.0, R), L), L == [].
:- findall(R, ex_c(x, -7, R), L), L == [minus7].
:- findall(R, ex_c(x, 0, R), L), L == [zero].
:- findall(R, ex_c(x, 123456789012345678901234567890, R), L), L == [big].
:- X is 2**70, findall(R, ex_c(x, X, R), L), L == [].
:- findall(R, ex_c(x, 1.5, R), L), L == [float].
:- findall(R, ex_c(x, "", R), L), L == [nil, atom_nil].        % "" is []
:- findall(R, ex_c(x, f(a), R), L), L == [].
:- freeze(V, W = woken), findall(R-W, ex_c(x, V, R), L), length(L, 8), L = [nil-woken|_].
:- dif(V, foo), findall(R, ex_c(x, V, R), L), \+ memberchk(foo, L), length(L, 7).

% back to the defaults for what follows
:- flag_defaults(Ds), all(member(F-V, Ds), set_prolog_flag(F, V)), mi_jit:reset.

% (2027-01-01) the number of ocamlopt at once for a big batch
:- current_prolog_flag(jit_jobs, N), integer(N), N >= 1, set_prolog_flag(jit_jobs, 1), current_prolog_flag(jit_jobs, 1), set_prolog_flag(jit_jobs, N).
