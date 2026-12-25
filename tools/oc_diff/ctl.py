# random programs of control constructs: ctl.py SEED COUNT (see ctl.sh)
import random,sys
r=random.Random(int(sys.argv[1])); n=int(sys.argv[2])
V=['X','Y','Z']
F=len(sys.argv)>3         # ctl.py SEED COUNT frames: also throw/1, call_cleanup/2, the limits
def g(d):
    if F and d>0 and r.random()<.3:
        a=g(d-1)
        return r.choice([f'catch({a},b,{g(d-1)})',f'catch({a},b(X),{g(d-1)})',f'catch({a},c,true)',f'call_cleanup({a},true)',f'call_cleanup({a},true)',
                         f'call_with_inference_limit({a},100000,_)',f'call_with_depth_limit({a},1000,_)',f'findall(X,{a},_)'])
    if F and d==0 and r.random()<.12: return r.choice(['throw(b)','throw(c)','throw(b(1))',f'(m({r.choice(V)}),throw(b))'])
    k=r.random()
    if d==0 or k<.35:
        v=r.choice(V)
        return r.choice(['!','!','true','fail',f'm({v})',f'm({v})',f'{v}={r.randint(1,3)}',f'{v}==2',f'{v}={r.choice(V)}',f'n({v},{r.choice(V)})',f'nonvar({v})',f'c({v})'])
    a,b,c=g(d-1),g(d-1),g(d-1)
    return r.choice([f'({a},{b})',f'({a},{b})',f'({a};{b})',f'({a}->{b};{c})',f'({a}->{b};{c})',f'({a}->{b})',f'({a}*->{b};{c})',f' \\+ ({a})',f'call(({a},{b}))',f'once(({a};{b}))',f'(fa({a},{b});{c})',f'(findall({r.choice(V)},{a},L{r.randrange(10**6)}),{b})',f'catch({a},_,true)'])
print(':- dynamic(m/1).\nm(1). m(2). m(3).\nn(1,2). n(2,3). n(X,X).\nc(X) :- X = 1, !.\nc(2).\nc(3).')
for i in range(n):
    for _ in range(r.randint(1,2)): print(f't({i},X,Y,Z) :- {g(r.randint(2,4))}.')
    print(f'u{i}(X,Y,Z) :- {g(3)}, {g(3)}.\nu{i}(7,7,7).')
for i in range(n): print(f'uu({i},X,Y,Z) :- u{i}(X,Y,Z).')
print(f'''
w(I,L) :- ff(X-Y-Z, t(I,X,Y,Z), L).
w(I,L) :- ff(X-Y-Z, uu(I,X,Y,Z), L).
ff(T,G,L) :- catch(findall(T,G,L),E,(E=error(F,_)->L=F;L=E)).
fa(A,B) :- \\+ (A, \\+ B).
nv([],_). nv(['V'(N)|T],N) :- N1 is N+1, nv(T,N1).
bt(I,_,I).
bt(I,N,J) :- I < N, I1 is I+1, bt(I1,N,J).
run :- bt(0,{n-1},I), w(I,L), term_variables(L,Vs), nv(Vs,0), write(I), write(' '), print(L), nl, fail.
run.''')
