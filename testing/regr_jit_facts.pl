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

% --- facts with variables (2027-01-02) --------------------------------------------
% A table, too, if they are big all in all: each row a template (Jit.call_rows).
:- set_prolog_flag(jit_fact_table, 2), mi_jit:reset.
ff(1, [X,Y], [c(X+3*Y =< 5),c(Y-X >= 2),d([X|T],T,"ab",1r3)], res(X,Y,[v,v],a)).
ff(2, [X,Y,Z], [c(X+3*Y =< 5),c(Y-Z >= 2),e(f(X),g(Y,Z),h(X,Y,Z))], res(X,Y,[v,0],b)).
ff(3, X, [c(X+3*X =< 5),c(X-X >= 2)], res(X,Y,[Y,0],b)).
ff(4, [A|B], [c(A+3*A =< 5),c(B-A >= 2),p(1.5,123456789012345678901)], res(B,A,[],c)).
ff(N, [], [n(N),m(N,N,[N,N|_])], res(x,y,[],N)).
ff(f(X), [X,f(X)], [c(X+3*X =< 5),c(X-X >= 2)], X).
ff(7, [X,Y], [c(X+3*Y =< 5),c(Y-X >= 2),d([X|T],T,"ab",1r3)], res(X,Y,[v,v],a)).
ff(8, k, k, k).
% rational numbers as keys; X twice, X in a term with X
rk(1r2, a, [x,y,z,1,2,3,4,5,6]). rk(1r3, b, [x,y,z,1,2,3,4,5,6]). rk(2r3, c, [x,y,z,1,2,3,4,5,6]).
rk(0.5, d, [x,y,z,1,2,3,4,5,6]). rk(1r3, e, [x,y,z,1,2,3,4,5,6]). rk(-1r3, f, [x,y,z,1,2,3,4,5,6]).
oc(X, f(X), a, [1,2,3,4,5,6,7,8,9,10]). oc(X, X, b, [1,2,3,4,5,6,7,8,9,10]).
oc(X, g(X,Y), Y, [1,2,3,4,5,6,7,8,9,10]). oc(_, [], c, [1,2,3,4,5,6,7,8,9,10]).

ffs([ff(_,_,_,_), ff(1,_,_,_), ff(_,[_,_],_,_), ff(_,_,_,res(_,_,_,b)), ff(_,[1,2],_,_), ff(_,[A1,A1],_,_), ff(_,_,[_|_],res(A2,A2,_,_)),
     ff(8,_,_,_), ff(9,_,_,_), ff(9,k,_,_), ff(f(_),_,_,_), ff(f(a),_,_,_), ff(_,_,_,f(_)), ff(_,_,[c(1+_ =< 5)|_],_), ff(_,_,[_,_,d(_,_,[a|_],_)],_),
     ff(_,[a|b],_,_), ff(_,_,_,res(_,_,[v,Z3],Z3)), ff(_,[_,_|W4],W4,_), ff(k,k,k,k), ff(_,_,[p(_,123456789012345678901)|_],_)]).
ff_all(L) :- ffs(Gs), findall(G-S, (member(G, Gs), oce(G, S)), L).
ff_att(L) :- retractall(fact_log(_)),
    findall(X-Y, (freeze(X, log(X)), freeze(Y, log(y)), ff(_, [X,Y|_], _, res(1,_,_,_))), L1),
    findall(X, (dif(X, 1), dif(X, 3), ff(X, _, _, _)), L2), findall(R, (freeze(R, fail), ff(1, _, _, R)), L3),
    findall(E, fact_log(E), L4), L = [L1,L2,L3,L4].
oce(G, R) :- catch((findall(G, G, L), R = L), error(E, _), (E =.. [R|_])).
oc_all(L) :- findall(O-Rs, (member(O, [error,true]), set_prolog_flag(occurs_check, O),
                 findall(R, (member(G, [oc(_,_,_,_), oc(Y,Y,_,_), oc(Y,Y,a,_), oc(Y,Y,b,_), oc(f(Y),Y,_,_), oc(Y,g(Y,_),_,_), oc([Y],[Y],_,_),
                                        oc(Y,f(Y),_,_), oc(Y,g(_,Y),Y,_), oc(g(Y,Z),Z,c,_), ff(_,[Y|Y],_,_), ff(Y,[Y,_],_,Y)]), oce(G, R)), Rs)), L),
             set_prolog_flag(occurs_check, error).
:- dynamic(soll/2).
:- ff_all(A), ff_att(B), oc_all(C), findall(X-Y-Z, rk(X,Y,Z), D), assertz(soll(1, r(A,B,C,D))).
:- soll(1, r(_,_,C,_)), C = [error-E,true-_], memberchk(occurs_check, E).
:- mi_jit:compile_preds([ff/4, rk/3, oc/4]), has(ff/4, fact_table), has(rk/3, fact_table), has(oc/4, fact_table).
:- ff_all(A), ff_att(B), oc_all(C), findall(X-Y-Z, rk(X,Y,Z), D), soll(1, S), subsumes_term(S, r(A,B,C,D)), subsumes_term(r(A,B,C,D), S).
:- rk(1r3, K, _), K == b, findall(K1, rk(1r3, K1, _), [b,e]), \+ rk(1r4, _, _), findall(K2, rk(0.5, K2, _), [d]).
:- det(rk(2r3, _, _)), det(ff(1, [_,_], _, _)), \+ det(ff(_, [_,_], _, _)), det(ff(8, k, _, _)), det(oc(a, [], c, _)).
% goals woken before the call
:- retractall(fact_log(_)), freeze(W, log(woke)), W = w, ff(8, K, _, _), K == k, fact_log(woke).
:- retractall(fact_log(_)), catch(throw([p,q]), X, (ff(1, X, _, R), log(R))), fact_log(res(P,Q,_,_)), P-Q == p-q.
:- set_prolog_flag(jit_fact_table, 32).
