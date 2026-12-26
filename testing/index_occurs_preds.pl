% -*- prolog -*-
% predicates for regr_index_occurs.pl: a file of its own, as the index of a
% static predicate is made at the end of its file

px(X, X, _, a).
px(X, f(X), _, b).
px(X, [X], [_|_], 1).
px(_, X, X, [a]).
px(X, Y, Y, g(X)).
px(_, _, _, 2).
px(X, _, X, h(_,_,_)).
px(_, h(X,X), k(_,X), b).
px(X, _, _-X, []).

po(A,B,C,D) :- A=X, B=X, C=_, D=a.
po(A,B,C,D) :- A=X, B=f(X), C=_, D=b.
po(A,B,C,D) :- A=X, B=[X], C=[_|_], D=1.
po(A,B,C,D) :- A=_, B=X, C=X, D=[a].
po(A,B,C,D) :- A=X, B=Y, C=Y, D=g(X).
po(A,B,C,D) :- A=_, B=_, C=_, D=2.
po(A,B,C,D) :- A=X, B=_, C=X, D=h(_,_,_).
po(A,B,C,D) :- A=_, B=h(X,X), C=k(_,X), D=b.
po(A,B,C,D) :- A=X, B=_, C=_-X, D=[].

% 12 clauses and more: the JIT's index on the further arguments
pj(a,_,_,1). pj(b,_,_,2). pj(c,_,_,3). pj(d,_,_,4). pj(e,_,_,5). pj(f,_,_,6).
pj(_,X,X,7). pj(_,X,f(X),8). pj(h,_,_,9). pj(i,_,_,10). pj(j,_,_,11). pj(k,X,X,12). pj(l,_,_,13).
pk(A,B,C,D) :- A=a, B=_, C=_, D=1.
pk(A,B,C,D) :- A=b, B=_, C=_, D=2.
pk(A,B,C,D) :- A=c, B=_, C=_, D=3.
pk(A,B,C,D) :- A=d, B=_, C=_, D=4.
pk(A,B,C,D) :- A=e, B=_, C=_, D=5.
pk(A,B,C,D) :- A=f, B=_, C=_, D=6.
pk(A,B,C,D) :- A=_, B=X, C=X, D=7.
pk(A,B,C,D) :- A=_, B=X, C=f(X), D=8.
pk(A,B,C,D) :- A=h, B=_, C=_, D=9.
pk(A,B,C,D) :- A=i, B=_, C=_, D=10.
pk(A,B,C,D) :- A=j, B=_, C=_, D=11.
pk(A,B,C,D) :- A=k, B=X, C=X, D=12.
pk(A,B,C,D) :- A=l, B=_, C=_, D=13.

% repeated variables before the argument that decides
pq(X, X, a).
pq(X, X, b).
pq(_, _, c).
