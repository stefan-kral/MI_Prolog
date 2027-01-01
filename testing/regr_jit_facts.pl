% -*- prolog -*-
% JIT: predicates made only of ground facts become one table (Jit.call_facts,
% flag jit_fact_table: at least that many facts).  They must answer exactly
% as the interpreter: same solutions, same order.

:- set_prolog_flag(jit_fact_table, 4).

% --- the tables ---------------------------------------------------------------
co(austria,  europe,  84, 9).
co(france,   europe,  551, 68).
co(germany,  europe,  357, 84).
co(japan,    asia,    378, 125).
co(china,    asia,    9597, 1412).
co(brazil,   s_am,    8516, 214).
co(egypt,    africa,  1010, 104).
co(kenya,    africa,  580, 54).

br(austria, germany). br(austria, italy). br(france, germany).
br(france, italy).    br(germany, france). br(italy, france).

% every kind of constant: [], atoms, small, negative and big integers,
% floats, compounds, lists, strings (a list of chars)
mixed([], nil).
mixed(a, atom).
mixed(7, small).
mixed(-7, negative).
mixed(123456789012345678901234567890, big).
mixed(1.5, float).
mixed(0.0, zero_float).
mixed(f(x), f1).
mixed(f(y), f1b).
mixed(g(x, y), g2).
mixed([1,2], list).
mixed("ab", chars).
mixed('[]', quoted_nil).

one(a). one(b). one(c). one(d).

:- use_module(library(lists)).

% fewer facts than the flag, or not all ground, or a rule: clause code
small(a). small(b).
nonground(a, X, X). nonground(b, 1, 2). nonground(c, 3, 4). nonground(d, 5, 6).
withrule(a). withrule(b). withrule(c). withrule(X) :- X = d.

:- mi_jit:compile_preds([co/4, br/2, mixed/2, one/1, small/1, nonground/3, withrule/1]).

has(PI, Kind) :- mi_jit:explain(PI, Ds), memberchk(decision(_, _, Kind, _), Ds).
:- has(co/4, fact_table), has(br/2, fact_table), has(mixed/2, fact_table), has(one/1, fact_table).
:- \+ has(small/1, fact_table), \+ has(nonground/3, fact_table), \+ has(withrule/1, fact_table).

% --- solutions and their order --------------------------------------------------
:- findall(C, co(C, _, _, _), L), L == [austria, france, germany, japan, china, brazil, egypt, kenya].
:- findall(C, co(C, europe, _, _), L), L == [austria, france, germany].      % 2nd argument
:- findall(C-A, co(C, asia, A, _), L), L == [japan-378, china-9597].
:- co(japan, R, A, P), R == asia, A == 378, P == 125.                        % 1st argument
:- findall(C, co(C, _, _, 104), L), L == [egypt].                             % 4th argument
:- findall(C, co(C, africa, 580, _), L), L == [kenya].                        % two bound
:- \+ co(_, europe, 378, _).                                                 % none
:- \+ co(atlantis, _, _, _).                                                 % no bucket
:- findall(X, br(X, france), L), L == [germany, italy].
:- findall(Y, br(france, Y), L), L == [germany, italy].
:- findall(X-Y, br(X, Y), L), length(L, 6).
:- br(austria, italy), \+ br(italy, austria).
:- findall(X, (co(X, europe, _, _), br(X, france)), L), L == [germany].

% constants of every kind, looked up and enumerated
:- mixed([], K), K == nil.
:- mixed(a, K), K == atom.
:- mixed(7, K), K == small.
:- mixed(-7, K), K == negative.
:- mixed(123456789012345678901234567890, K), K == big.
:- \+ mixed(123456789012345678901234567891, _).
:- mixed(1.5, K), K == float.
:- \+ mixed(7.0, _).                                                         % 7 \= 7.0
:- findall(K, mixed(f(_), K), L), L == [f1, f1b].
:- mixed(f(y), K), K == f1b.
:- mixed(g(A, B), K), A == x, B == y, K == g2.
:- mixed([1|T], K), T == [2], K == list.
:- mixed([a, b], K), K == chars.                           % double_quotes=chars
:- findall(K, mixed('[]', K), L), L == [nil, quoted_nil].                   % '[]' == []
:- findall(X, mixed(X, _), L), length(L, 13).
:- findall(X, mixed(X, f1), L), L == [f(x)].
:- \+ mixed(h(_), _).

% the same variable in two arguments
same(X) :- co(X, X, _, _).
:- \+ same(_).
:- findall(X, (one(X), one(X)), L), L == [a, b, c, d].

% --- determinism: no choicepoint left after the last matching row ---------------
det(G) :- setup_call_cleanup(true, G, Det = true), ( Det == true -> R = det ; R = nondet ), !, R == det.
:- det(co(japan, _, _, _)).
:- det(co(_, _, _, 1412)).                  % found through the 4th argument
:- \+ det(br(_, italy)).                   % two rows: a choicepoint after the first
:- det(one(d)).

% --- attributed variables, pending wakeups ----------------------------------------
:- findall(X, (freeze(X, true), co(X, africa, _, _)), L), L == [egypt, kenya].
:- findall(X, (dif(X, france), br(X, italy)), L), L == [austria].
:- findall(X, (freeze(X, X \== china), co(X, asia, _, _)), L), L == [japan].
:- dynamic(fact_log/1).
log(X) :- assertz(fact_log(X)).
:- retractall(fact_log(_)), freeze(X, log(woke(X))),
   findall(X, co(X, africa, _, _), L), L == [egypt, kenya],
   findall(E, fact_log(E), Es), Es == [woke(egypt), woke(kenya)].
% catch/3 calls the recovery with the goals woken by the catcher pending
:- retractall(fact_log(_)), freeze(X, log(woke)),
   catch(throw(1), X, (one(Y), log(Y))), Y == a,
   findall(E, fact_log(E), Es), Es == [woke, a].

% --- the clause code below the threshold, the table above it ----------------------
:- set_prolog_flag(jit_fact_table, 0), mi_jit:reset, mi_jit:compile_preds([co/4]), \+ has(co/4, fact_table),
   findall(C, co(C, europe, _, _), L), L == [austria, france, germany],
   set_prolog_flag(jit_fact_table, 32).
