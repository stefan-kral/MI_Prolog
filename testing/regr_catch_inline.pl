% (2027-01-01) catch/3 written out in a clause body (I_Catch, '$caught'/1)
m(a). m(b). m(f(_)).
mem(X,[X|_]). mem(X,[_|T]) :- mem(X,T).
th(a) :- throw(g(_,a)). th(b) :- throw(b). th(_).

% variables that first occur in the goal, the catcher or the recovery
v1(X,Y) :- catch((Y=1,X=Y), _, true).
v2(X,Y) :- catch((Y=1,X=Y,throw(x)), B, X=c(B)).
v3(X) :- catch(th(b), B, (Y=B, X=Y)), Y=b.
v4(X,Z) :- catch(Z=1, _, Z=2), X=Z.
v5(X,Z) :- catch((Z=1,throw(b)), _, true), X=Z.
v6(X) :- catch((X=1,throw(2)), X, true).
:- v1(X,Y), X==1, Y==1.
:- v2(X,Y), X==c(x), var(Y).
:- v3(X), X==b.
:- v4(X,Z), X==1, Z==1.
:- v5(X,Z), var(X), X==Z.
:- v6(X), X==2.

% all solutions; backtracking into the goal, where it is guarded again
s1(Y,Z) :- catch((m(Y),m(Z)), _, true).
s2(X) :- catch((mem(X,[1,2,3]),X>=2), _, true), X<9.
s3(X) :- catch((mem(X,[1,2,3]),(X=:=3 -> throw(drei) ; true)), B, X=B).
:- findall(Y-Z, s1(Y,Z), L), L=[a-a,a-b,a-f(_),b-a,b-b,b-f(_),f(_)-a,f(_)-b,f(_)-f(_)].
:- findall(X, s2(X), [2,3]).
:- findall(X, s3(X), [1,2,drei]).

% an exception after the exit is not caught here; a cut after it
a1 :- catch(m(_), _, true), throw(aus).
a2(X) :- catch(m(X), _, true), !.
a3(X) :- catch((m(X), !, true), _, true).           % the cut is local to the goal
a3(z).
a4(X) :- ( catch(th(b), b, fail) -> X=1 ; X=2 ).
a5(X) :- \+ catch(th(b), b, fail), once(catch(m(X), _, true)).
:- catch(a1, B, true), B==aus.
:- findall(X, a2(X), [a]).
:- findall(X, a3(X), [a,z]).
:- a4(2), findall(X, a5(X), [a]).

% a catcher that does not fit: the ball goes on as it was
n1(W) :- catch(catch(throw(g(_,a)), g(a,1), true), W, true).
n2(W) :- catch(catch(catch(throw(h(_,_)), h(1,2,3), true), h(X,f(X),_), true), W, true).
n3(W,X) :- catch(catch(throw(p(Y,Y)), p(1,2), true), W, W=p(X,_)).
:- n1(g(X,Y)), var(X), Y==a.
:- n2(h(X,Y)), var(X), var(Y), X\==Y.
:- n3(p(A,B),X), A==B, X==A.
:- C = g(a,1), catch(catch(call(throw,g(_,a)), C, true), g(X,_), true), var(X).

% recovery that throws, fails, leaves choices; nested frames
r1(X) :- catch(catch(throw(1), _, throw(2)), X, true).
r2(X) :- catch(throw(1), _, mem(X,[p,q])).
r2(r).
r3(X) :- catch(catch(throw(1), 2, true), 1, X=aussen).
r4 :- catch(throw(1), _, fail).
:- r1(2), findall(X, r2(X), [p,q,r]), r3(aussen), \+ r4.

% frozen variables: woken in the goal, and by the catcher before the recovery
w1(X,B) :- freeze(X, throw(wach(X))), catch(X=1, B, true).
w2(Y) :- freeze(Y, m(Y)), catch(throw(foo), Y, throw(nie)).
w3(Y,Z) :- freeze(Y, Z=Y), catch(throw(foo), Y, Z==foo).
:- w1(X,B), B==wach(1), var(X).
:- \+ w2(_).
:- w3(Y,Z), Y==foo, Z==foo.
:- freeze(Y, m(Y)), G = throw(nie), \+ catch(throw(foo), Y, G).

% errors
e1(E) :- catch(_ is foo+1, error(E,_), true).
e2 :- catch(gibt_es_nicht, error(existence_error(procedure,P),_), true), P == gibt_es_nicht/0.
e3(E) :- catch(throw(_), error(E,_), true).
e4(X) :- catch((X=1;X=2), _, true).
:- e1(type_error(evaluable,foo/0)), e2, e3(instantiation_error), findall(X, e4(X), [1,2]).

% cleanup on the way out
:- dynamic(log/1).
c1 :- catch(call_cleanup(throw(k), assertz(log(zu))), k, assertz(log(gefangen))).
c2 :- catch((call_cleanup(m(_), assertz(log(zu2))), throw(k)), k, assertz(log(gefangen2))).
:- c1, c2, findall(X, log(X), [zu,gefangen,zu2,gefangen2]).

% loops: neither the stack nor the memory grows
l1(0) :- !.
l1(N) :- catch((X=1,true), _, true), X=1, N1 is N-1, l1(N1).
l2(0) :- !.
l2(N) :- catch(throw(a), _, true), N1 is N-1, l2(N1).
l3(0).
l3(N) :- N>0, N1 is N-1, catch(throw(b), b, l3(N1)).
l4(N) :- between1(N), catch(throw(x), x, true), fail.
l4(_).
between1(N) :- N>0.
between1(N) :- N>0, N1 is N-1, between1(N1).
:- l1(300000), l2(300000), l3(300000), l4(300000).

% the clause is shown as it was written
:- dynamic(d/1).
d(X) :- catch(m(X), _, true).
:- clause(d(X), B), B = catch(G,_,true), G == m(X), findall(Y, d(Y), [a,b,f(_)]).
