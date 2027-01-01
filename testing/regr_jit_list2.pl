% -*- prolog -*-
% Heads with two known variables next to each other in a list ([X,Y|_]:
% Jit.list2, both tested before anything is bound) and X = Pattern in a body
% taken apart like a head argument: same answers, occurs_check errors and
% woken goals interpreted and jitted.  (Random programs:
% tools/oc_diff/gen.py SEED COUNT lists.)

:- use_module(library(lists)).

jl_nt(A, B, [A,B|_]).
jl_nt(A, B, [B,A|_]).
jl_nt(A, B, [_|T]) :- jl_nt(A, B, T).
jl_tr(A, B, C, [A,B,C|T], T).
jl_tr(A, B, C, [C,B,A,D|T], [D|T]).
jl_in(A, B, f([A,B|T]), T).
jl_end(A, B, [A,B]).

jl_p1(X, R)    :- X = [_,_,h(_,Y,b,_),_,Z], R = Y-Z.
jl_p2(X, R)    :- X = h(a,[Y|Ys],f(Z),1), R = r(Y,Ys,Z).
jl_p3(X, A)    :- [a,B,g(C,[])|_] = X, A = B-C.
jl_p4(X, Y)    :- X = Y, X = f(g(A,b)), Y = f(g(c,B)), atom(A), atom(B).
jl_p5(X, L)    :- X = f([_|T]), ( T = [a,g(U,1)] -> L = U ; L = no ).
jl_p6(X, R)    :- ( X = g(a,h(Y,b,_,_)), R = Y ; X = g(_,f([Z])), R = Z ).
jl_p7(X)       :- X = g(a,[]).
jl_p8(X, Y)    :- X = -(1,Y-b).
jl_mem(X, L)   :- member(X, L).
jl_chk(X, L)   :- memberchk(X, L).

jl_q(jl_nt(h(A,B,x), h(C,1,D), [h(1,2,y),h(2,1,x),h(A,1,x),h(3,1,E)]), [A,B,C,D,E]).
jl_q(jl_nt(h(A,A), h(B,_), [h(1,2),h(3,3),h(_,4),h(5,_)]), [A,B]).
jl_q(jl_nt(a, B, [a,b,a,c]), B).
jl_q(jl_nt(h(A,b), B, [h(1,b)|T]), t(A,B,T)) :- T = [].
jl_q(jl_nt(h(X,f(X)), h(1), [h(Y,Y),h(1)]), X-Y).                  % occurs_check
jl_q(jl_nt(h(X,f(X),a), h(1), [h(Y,Y,b),h(1)]), X-Y).              % ... before a \= b
jl_q(jl_nt(h(X,a,f(X)), h(1), [h(Y,b,Y),h(1)]), X-Y).              % ... after it: fails
jl_q(jl_nt(h(X,Y), g(X,f(Y),a), [h(Z,Z),g(1,Z,b)]), X-Y-Z).
jl_q(jl_nt(h(X,Y), g(X,f(Y),a), [h(Z,Z),g(1,Z,a)]), X-Y-Z).
jl_q(jl_nt(h(X,Y), g(X,Y), [h(A,A),g(1,2)]), A).                   % bound by the first
jl_q(jl_nt(h(X,Y), g(X,Y), [h(A,A),g(1,1)]), X-Y-A).
jl_q((freeze(X, X > 1), jl_nt(h(X,_), h(Y), [h(1,a),h(1),h(2,b),h(5)])), X-Y).
jl_q((freeze(X, throw(woken(X))), jl_nt(h(X,a), h(_), [h(1,b),h(2),h(3,a),h(4)])), X).
jl_q((dif(X, 1), jl_nt(h(X,X), h(Y,X), [h(1,1),h(2,1),h(2,2),h(7,2)])), X-Y).
jl_q(jl_tr(h(A,1), h(B), C, [h(2,D),h(3),c,e], T), [A,B,C,D,T]).
jl_q(jl_tr(h(A), h(A), h(A), [h(B),h(_),h(5),d], T), [A,B,T]).
jl_q(jl_tr(h(A), h(B), C, [h(1)|R], T), [A,B,C,R,T]).
jl_q(jl_in(h(A,b), h(c), f([h(1,X)|R]), T), [A,X,R,T]).
jl_q(jl_in(h(A,b), h(c), F, T), [A,F,T]).
jl_q(jl_in(h(A,b), X, f([h(1,b)|X]), T), [A,X,T]).                 % occurs_check
jl_q(jl_end(h(A), h(B), [h(1),h(2)]), A-B).
jl_q(jl_end(h(A), h(B), [h(1),h(2),h(3)]), A-B).
jl_q(jl_end("ab", "c", ["ab",X]), X).
jl_q(jl_end([a|T], X, ["ab",c]), T-X).
jl_q((member(X, [[1,2,h(1,2,b,4),5,6], [1,2,h(1,2,c,4),5,6], [1,2,V,5,6], [1,2,h(_,_,W,_)|_], [], a, _, "abcde"]), jl_p1(X, R)), [X,V,W,R]).
jl_q((member(X, [h(a,[1,2],f(3),1), h(a,[],f(3),1), h(A,B,C,D), h(a,"xy",E,1), h(b,_,_,_)]), jl_p2(X, R)), [X,R,A,B,C,D,E]).
jl_q((member(X, [[a,b,g(c,[]),d], [a,b,g(c,d)], [A,b,C], [a|T], _]), jl_p3(X, R)), [X,R,A,C,T]).
jl_q(jl_p4(X, Y), X-Y).
jl_q((member(X, [f([1,a,g(2,1)]), f([1|_]), f([1,a,g(2,2)]), f(_), _]), jl_p5(X, L)), X-L).
jl_q((member(X, [g(a,h(1,b,2,3)), g(a,f([4])), g(_,_), _]), jl_p6(X, R)), X-R).
jl_q((member(X, [g(a,[]), g(_,_), g(a,_), g(b,[]), _]), jl_p7(X)), X).
jl_q((member(X, [1-(2-b), 1-(2-c), _-_, _, -(1)]), jl_p8(X, Y)), X-Y).
jl_q((freeze(X, (X = g(A,B), A == a)), jl_p7(X)), X-B).
jl_q((freeze(A, A == b), jl_p7(g(A,_))), A).
jl_q((freeze(B, true), jl_p2(h(a,B,f(_),1), R)), R).
jl_q((dif(X, g(a,[])), jl_p7(X)), X).
jl_q(jl_mem(h(A,b,C), [h(1,c,2),h(X,X,X),h(3,Y,f(Y)),h(_,_,_)]), [A,C,X,Y]).
jl_q(jl_mem(h(A,A), [h(1,2),h(3,_),h(X,f(X)),h(4,4)]), A-X).       % occurs_check
jl_q(jl_chk(h(A,A), [h(1,2),h(X,f(b)),h(4,4)]), A-X).
jl_q((freeze(A, A > 2), jl_mem(h(A,_), [h(1,2),h(3,4)])), A).
jl_q((freeze(A, A > 2), jl_chk(h(A,_), [h(1,2),h(3,4),h(5,6)])), A).

jl_all(Rs) :-
    findall(R, ( jl_q(G, T),
                 catch(( findall(T, G, L), R0 = ok(L) ), E, ( jl_e(E, F), R0 = ball(F) )),
                 copy_term(R0, R, _), term_variables(R, Vs), jl_name(Vs, 0) ), Rs).
jl_e(error(T,_), F) :- !, functor(T, F, _).
jl_e(E, E).
jl_name([], _).
jl_name(['$V'(N)|Vs], N) :- N1 is N + 1, jl_name(Vs, N1).
jl_diff([], [], _).
jl_diff([A|As], [B|Bs], N) :- ( A == B -> true ; writeq(diff(N,A,B)), nl ), N1 is N + 1, jl_diff(As, Bs, N1).

:- dynamic(jl_int/1).
:- jl_all(R1), length(R1, N), N =:= 41,
   findall(x, member(ball(occurs_check), R1), Os), length(Os, NO), NO >= 3, memberchk(ball(woken(_)), R1),
   assertz(jl_int(R1)).
:- mi_jit:compile_all, jl_all(R2), jl_int(R1), jl_diff(R1, R2, 1), R1 == R2.
