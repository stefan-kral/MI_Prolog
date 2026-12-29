import random,sys
r=random.Random(int(sys.argv[1])); N=int(sys.argv[2])
P=[('d',1),('e',2),('f',2)]
def at(): return r.choice(['a','b','c','1','2','1.0','[]','f(1)','f(a)','[1,2]',"g(X)",'X','Y','Y','X'])
def H(v=True):
    n,a=r.choice(P); return '%s(%s)'%(n,','.join(r.choice(['a','b','1','2','f(1)','X','Y','Z']) if r.random()<.9 else at() for _ in range(a)))
def C():
    k=r.random()
    if k<.7: return H()
    if k<.85: return '(%s :- %s)'%(H(),r.choice(['l('+H()+')','eq(Y,1)','X == Y','true','l('+H()+'),l('+H()+')','!','(l(%s);%s)'%(H(),'eq(a,a)')]))
    return H()
def G(d):
    k=r.random()
    if k<.18: return 'assertz(%s)'%C()
    if k<.28: return 'asserta(%s)'%C()
    if k<.42: return 'retract(%s)'%C()
    if k<.48: return 'retractall(%s)'%H()
    if k<.62: return 'l(%s)'%H()
    if k<.68: return 'clause(%s,B)'%H()
    if k<.72: return 'once(l(%s))'%H()
    if d>0:
        if k<.80: return '(%s,fail;%s)'%(S(d-1),G(d-1))
        if k<.86: return '(%s->%s;%s)'%(G(d-1),S(d-1),G(d-1))
        if k<.90: return '\\+ (%s)'%S(d-1)
        if k<.93: return 'findall(X-Y,(%s),L%d)'%(S(d-1),r.randint(0,9999))
        if k<.95: return 'abolish_(%s)'%r.choice('def')
    return r.choice(['X=Y','X=a','Y=1','true','l(d(X))','l(e(X,Y))'])
def S(d): return ','.join(G(d) for _ in range(r.choice([1,2,2,3])))
print(':- dynamic(d/1). :- dynamic(e/2). :- dynamic(f/2). :- dynamic(cnt/1).')
print('t(-1).')
for k in range(N): print('q(%d,[X,Y,Z],(%s)).'%(k,S(2)))
print(r'''
eq(X,X).
abolish_(d) :- retractall(d(_)). abolish_(e) :- retractall(e(_,_)). abolish_(f) :- retractall(f(_,_)).
l(G) :- retract(cnt(N)), N1 is N-1, assertz(cnt(N1)), ( N1 < 0 -> throw(limit) ; call(G) ).
nvs([],_).
nvs(['$v'(N)|Vs],N) :- N1 is N+1, nvs(Vs,N1).
show(T) :- copy_term(T,C), term_variables(C,Vs), nvs(Vs,0), writeq(C).
db(L) :- findall(H-B, ( member_(H,[d(_),e(_,_),f(_,_)]), clause(H,B) ), L).
member_(X,[X|_]). member_(X,[_|L]) :- member_(X,L).
err(error(E,_),E) :- !.
err(E,E).
:- dynamic(sol/1).
one(K,T,G) :- retractall(cnt(_)), assertz(cnt(60)), retractall(sol(_)), catch((lim(G,T), E = none), E0, err(E0,E)), findall(S,sol(S),L),
    write(K), write(' '), show(E), write(' '), show(L), write(' '), db(D), ( len(D,N), N > 40 -> show(N), clean ; show(D) ), nl, flush_output.
lim(G,T) :- call(G), assertz(sol(T)), l(true), fail.
lim(_,_).
len([],0). len([_|T],N) :- len(T,M), N is M+1.
clean :- retractall(d(_)), retractall(e(_,_)), retractall(f(_,_)), assertz(d(a)), assertz(d(1)), assertz(d(b)), assertz(e(1,2)), assertz(e(X,X)), assertz(f(a,b)).
run :- clean, q(K,T,G), ( K mod 7 =:= 0 -> clean ; true ), \+ \+ one(K,T,G), fail.
run.''')
