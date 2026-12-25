% -*- prolog -*-
% Interpreted clauses: heads (compile_head_arg), clause selection by keys
% (int_buckets, string_buckets, clause_chain).  Each head against the same
% unification by =/2 of whole terms; attributed variables, occurs checks,
% long lists.

:- use_module(library(lists)).

ih(f(X,Y), Y, X).
ih(f(X,g(Y)), [X|Y], Y).
ih(X, X, _).
ih([X,Y|Z], Z, k(Y,X)).
ih(k(A,B,C,A), B, C).
ih("ab", _, 1.5).
ih([], 7, 100000000000000000000).
ih(A-B, B-A, _).
ih(n(X), n(n(X)), _).
ih(_, h(_,_,V,_), V).
ih(X, Y, p(X,Y,[X,Y])).
ih(s(X,X), X, _).

ih_v(_).            ih_v(a).            ih_v(1).            ih_v([]).
ih_v(f(_,_)).       ih_v(f(1,g(_))).    ih_v([1,2,3]).      ih_v([_|_]).
ih_v(k(1,_,_,1)).   ih_v(k(1,2,3)).     ih_v("ab").         ih_v("abc").
ih_v(1.5).          ih_v(1-2).          ih_v(2-1).          ih_v(n(_)).
ih_v(n(n(3))).      ih_v(h(1,2,3,4)).   ih_v(p(_,_,_)).     ih_v(s(_,b)).
ih_v(100000000000000000000).
ih_v(X) :- freeze(X, true).
ih_v(X) :- freeze(X, X = f(_,_)).
ih_v(X) :- freeze(X, fail).

% the same clauses as terms: the reference
ih_cl(ih(f(X,Y), Y, X)).
ih_cl(ih(f(X,g(Y)), [X|Y], Y)).
ih_cl(ih(X, X, _)).
ih_cl(ih([X,Y|Z], Z, k(Y,X))).
ih_cl(ih(k(A,B,C,A), B, C)).
ih_cl(ih("ab", _, 1.5)).
ih_cl(ih([], 7, 100000000000000000000)).
ih_cl(ih(A-B, B-A, _)).
ih_cl(ih(n(X), n(n(X)), _)).
ih_cl(ih(_, h(_,_,V,_), V)).
ih_cl(ih(X, Y, p(X,Y,[X,Y]))).
ih_cl(ih(s(X,X), X, _)).
ih_cl(ik(1, a)).
ih_cl(ik(2, b)).
ih_cl(ik(1, c)).
ih_cl(im(1, a)).
ih_cl(im(2, b)).
ih_cl(im(3, c)).
ih_cl(im(X, v(X))).
ih_cl(im(4, d)).
ih_cl(im(5, e)).
ih_cl(im(6, f)).
ih_cl(im(7, g)).
ih_cl(im(1, h)).
ih_cl(im(foo, i)).
ih_cl(im(100000000000000000000, j)).
ih_cl(im(1.0, k)).
ih_cl(im([], l)).
ih_cl(im([_|_], m)).
ih_cl(im(f(_), n)).
ih_cl(im(f(_,_), o)).
ih_cl(im(f(_,_,_), p)).
ih_cl(im(g(_,_,_), q)).
ih_cl(im(a-b, r)).
ih_cl(ia(a, 1)).
ih_cl(ia(b, 2)).
ih_cl(ia(X, X)).
ih_cl(ia(c, 3)).
ih_cl(ia(d, 4)).
ih_cl(ia(e, 5)).
ih_cl(ia(f, 6)).
ih_cl(ia(a, 7)).
ih_cl(iz(b, 1)).
ih_cl(iz(a, 2)).
ih_cl(iz(b, 3)).

ih_res(G, T, S) :- catch(findall(T, G, S0), error(E,_), ( functor(E, F, _), S0 = F )), copy_term(S0, S, _).
ih_num(T) :- term_variables(T, Vs), ih_nums(Vs, 0).
ih_nums([], _).
ih_nums([v(N)|Vs], N) :- N1 is N+1, ih_nums(Vs, N1).
ih_same(A, B) :- \+ \+ ( ih_num(A), ih_num(B), A == B ).
ih_shared(X, Y, Z) :- ih_v(X), ( Y = X, Z = _ ; Y = _, Z = X ; Y = n(X), Z = _ ; Y = [X|_], Z = g(X) ; Z = Y, ih_v(Y) ).
ih_ok :- \+ ( ih_shared(X, Y, Z),
              ih_res(ih(X,Y,Z), X-Y-Z, S1),
              ih_res(( ih_cl(C), C = ih(X,Y,Z) ), X-Y-Z, S2),
              \+ ih_same(S1, S2), \+ S1 == occurs_check, \+ S2 == occurs_check, write(ih(X,Y,Z)-S1-S2), nl ).

% occurs check: at the same places as before
ih_occ(eq(X,X), 1).
ih_e1(X, X, _).
ih_e2(f(X), X).
ih_e3([X|_], X, X).
ih_oc(G) :- catch(( G -> fail ; fail ), error(E,_), functor(E, occurs_check, _)).
ih_occs :- ih_oc(ih_e1(Y, f(Y), _)), ih_oc(ih_e2(Z, Z)), ih_oc(ih_e3([W|_], g(W), _)), ih_oc(ih_e2(f(V), k(V))),
           ih_oc(ih_e1([U,1], U, _)).

% a hook sees the term as far as it has been unified, then the rest follows
ih_att(X, L) :- freeze(X, ( copy_term(X, C, _), L = C )), ih_e4(X, 5).
ih_e4(f(A,A,_), A).
ih_atts :- ih_att(_, L), L = f(5,5,V), var(V).

% selection: few and many keys, integers, atoms, functors, variables between
ik(1, a). ik(2, b). ik(1, c).
im(1, a). im(2, b). im(3, c). im(X, v(X)). im(4, d). im(5, e). im(6, f). im(7, g). im(1, h). im(foo, i).
im(100000000000000000000, j). im(1.0, k). im([], l). im([_|_], m). im(f(_), n). im(f(_,_), o). im(f(_,_,_), p). im(g(_,_,_), q). im(a-b, r).
ia(a, 1). ia(b, 2). ia(X, X). ia(c, 3). ia(d, 4). ia(e, 5). ia(f, 6). ia(a, 7).
iz(b, 1). iz(a, 2). iz(b, 3).
i_sel(P, X, S) :- G =.. [P,X,Y], findall(Y, G, S).
i_ref(P, X, S) :- H =.. [P,X,B], findall(B, ( ih_cl(C), C = H ), S).
ih_sel :- \+ ( member(P, [ik,im,ia,iz]),
               member(X, [1,2,3,4,5,6,7,8,0,-1,foo,a,b,c,d,e,f,z,[],[1],"x",1.0,2.0,100000000000000000000,f(1),f(1,2),f(1,2,3),f(1,2,3,4),g(1,2,3),a-b,h(1),h(1,2),_]),
               i_sel(P, X, S1), i_ref(P, X, S2), \+ ih_same(S1, S2), write(P-X-S1-S2), nl ).

% a long list in a head: compiling it is not quadratic, let alone worse
ih_long([1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,16,17,18,19,20,21,22,23,24,25,26,27,28,29,30,31,32,33,34,35,36,37,38,39,40|T], T).
ih_longs :- ih_long(L, []), length(L, 40), last(L, 40), ih_long(L, T), T == [], \+ ih_long([_,3|_], _).

:- ih_ok.
:- ih_occs.
:- ih_atts.
:- ih_sel.
:- ih_longs.
:- jit_all.
:- ih_ok.
:- ih_occs.
:- ih_atts.
:- ih_sel.
:- ih_longs.
