# random programs of control constructs: ctl.py SEED COUNT (see ctl.sh)
import random,sys
r=random.Random(int(sys.argv[1])); n=int(sys.argv[2])
V=['X','Y','Z']
NS=25; calls=True
BI=sys.argv[3:]==['bindings']      # ... bindings: as cleanup, with the values of the variables in the log and in the terms thrown
L=BI or sys.argv[3:]==['cleanup']    # ... cleanup: as frames, and what the Cleanups log
F=L or sys.argv[3:]==['frames']     # ctl.py SEED COUNT frames: also throw/1, call_cleanup/2, the limits
nlog=0
def log():
    global nlog
    nlog+=1
    return f'lg({nlog}-X-Y-Z)' if BI else f'lg({nlog})'
S=sys.argv[3:]==['statics']    # ... statics: as conds, and calls of static predicates made of tests
C=S or sys.argv[3:]==['conds']      # ... conds: conditions of tests, dynamic facts and rules, arithmetic, freeze/2
def leaf():
    if S and calls and r.random()<.35: return f's{r.randrange(NS)}({r.choice(V)})' if r.random()<.6 else f'r{r.randrange(NS)}({r.choice(V+["1","2","a","f(X)","[Y,2]"])},{r.choice(V)})'
    v,w=r.choice(V),r.choice(V); k=r.randint(1,3)
    e=r.choice([f'{v}+1',f'{v}-{w}',f'{v}*2',f'{k}',f'{v} mod 2',f'{v}//{w}',f'-({v})',f'max({v},{w})'])
    return r.choice([f'{v}={k}',f'{v}={k}',f'{v}={w}',f'{v}=f({w})',f'{v}=f({w},{k})',f'{v}=[{w}|_]',f'{v}=[]',f'{v}=a',f'f({v},2)=f(1,{w})',f'{v}=g({w},_)',
        f'{v}=={w}',f'{v}\\=={k}',f'{v}\\={w}',f'var({v})',f'nonvar({v})',f'integer({v})',f'atom({v})',f'functor({v},f,1)',
        f'{v} is {e}',f'{v} is {e}',f'{v}>{k}',f'{v}=<{w}',f'{e}=:={w}',f'{e}=\\={k}','on','off','offr','onr',f'd({v})',f'd({k})',f'd2({v},{w})',f'd2({k},{w})',f'dr({v})',f'dr({k})',f'm({v})',f'n({v},{w})',f'c({v})',
        f'freeze({v},{v}=={k})',f'freeze({v},(m({w})))',f'freeze({v},{w}={k})','fail','true'])
def g(d):
    if L and d>0 and r.random()<.35:
        a=g(d-1)
        return r.choice([f'call_cleanup({a},{log()})',f'call_cleanup({a},{log()})',f'call_cleanup(m({r.choice(V)}),{log()})',f'setup_call_cleanup({log()},{a},{log()})',
                         f'call_cleanup({a},({log()},throw(b)))',f'call_cleanup({a},({log()},{r.choice(V)}={r.randint(1,3)}))',f'call_cleanup({a},({log()},call_cleanup(m(_),{log()})))',f'({a},{log()})'])
    if C and d==0: return leaf()
    if C and r.random()<.75:
        a,b,c=g(d-1),g(d-1),g(d-1)
        cond=r.choice([a,f'({a},{leaf()})',f'({leaf()},{leaf()},{a})',f'({a};{leaf()})',f' \\+ ({a})',f'({leaf()}, \\+ ({a}))'])
        return r.choice([f'({cond}->{b};{c})',f'({cond}->{b};{c})',f'({cond}->{b})',f' \\+ ({cond})',f'({cond},{b})',f'once({cond})'])
    if F and d>0 and r.random()<.3:
        a=g(d-1)
        return r.choice([f'catch({a},b,{g(d-1)})',f'catch({a},b(X),{g(d-1)})',f'catch({a},c,true)',f'call_cleanup({a},true)',f'call_cleanup({a},true)',
                         f'call_with_inference_limit({a},100000,_)',f'call_with_depth_limit({a},1000,_)',f'findall(X,{a},_)'])
    if BI and d==0 and r.random()<.1: return r.choice([f'throw(b({r.choice(V)}))',f'throw(b(X-Y-Z))',f'(m({r.choice(V)}),throw(b({r.choice(V)})))'])
    if F and d==0 and r.random()<.12: return r.choice(['throw(b)','throw(c)','throw(b(1))',f'(m({r.choice(V)}),throw(b))'])
    k=r.random()
    if d==0 or k<.35:
        v=r.choice(V)
        return r.choice(['!','!','true','fail',f'm({v})',f'm({v})',f'{v}={r.randint(1,3)}',f'{v}==2',f'{v}={r.choice(V)}',f'n({v},{r.choice(V)})',f'nonvar({v})',f'c({v})'])
    a,b,c=g(d-1),g(d-1),g(d-1)
    return r.choice([f'({a},{b})',f'({a},{b})',f'({a};{b})',f'({a}->{b};{c})',f'({a}->{b};{c})',f'({a}->{b})',f'({a}*->{b};{c})',f' \\+ ({a})',f'call(({a},{b}))',f'once(({a};{b}))',f'(fa({a},{b});{c})',f'(findall({r.choice(V)},{a},L{r.randrange(10**6)}),{b})',f'catch({a},_,true)'])
print(':- dynamic(m/1).\nm(1). m(2). m(3).\nn(1,2). n(2,3). n(X,X).\nc(X) :- X = 1, !.\nc(2).\nc(3).')
if C: print(''':- dynamic(on/0). :- dynamic(off/0). :- dynamic(onr/0). :- dynamic(offr/0). :- dynamic(d/1). :- dynamic(d2/2). :- dynamic(dr/1).
on. onr :- m(2). offr :- fail. d(1). d(a). d(f(_)). d(3). d2(1,2). d2(1,3). d2(2,1). d2(X,X). d2(3,f(1)). dr(1). dr(X) :- m(X), X > 1. dr(a).''')
if S:
    # static predicates of tests: facts, rules with cuts, ;, \\+, ->
    calls=False
    def pat(): return r.choice(['X','X','X','Y','_','1','2','a','[]','f(X)','f(_)','f(X,2)','g(_,Y)','[X|_]','[_,Y]','f(1)','7'])
    def bodyg():
        k=r.random()
        if k<.25: return '!'
        if k<.6: return leaf()
        a,b,c=leaf(),leaf(),leaf()
        return r.choice([f'({a};{b})',f' \\+ ({a},{b})',f'({a}->{b};{c})',f'({a},{b}->{c};{b})',f'(({a};{b}),{c})','!',f'({a}->{b})'])
    def clause(h): return f'{h}.' if r.random()<.35 else f'{h} :- {", ".join(bodyg() for _ in range(r.randint(1,4)))}.'
    for i in range(NS):
        for _ in range(r.choice([1,1,2,3,4,10])): print(clause(f's{i}({pat()})'))
        for _ in range(r.choice([1,2,3,5,12])): print(clause(f'r{i}({pat()},{pat()})'))
    calls=True
for i in range(n):
    for _ in range(r.randint(1,2)): print(f't({i},X,Y,Z) :- {g(r.randint(2,4))}.')
    print(f'u{i}(X,Y,Z) :- {g(3)}, {g(3)}.\nu{i}(7,7,7).')
for i in range(n): print(f'uu({i},X,Y,Z) :- u{i}(X,Y,Z).')
LG='''
:- dynamic(lgd/1).
lg(X) :- assertz(lgd(X)).
log_(L0,L0-L) :- findall(X,retract(lgd(X)),L).''' if L else ''
print(f'''
w(I,L) :- ff(X-Y-Z, t(I,X,Y,Z), L).
w(I,L) :- ff(X-Y-Z, uu(I,X,Y,Z), L).
ff(T,G,L) :- catch(findall(T,G,L),E,(E=error(F,_)->L=F;L=E)).{LG}
fa(A,B) :- \\+ (A, \\+ B).
nv([],_). nv(['V'(N)|T],N) :- N1 is N+1, nv(T,N1).
bt(I,_,I).
bt(I,N,J) :- I < N, I1 is I+1, bt(I1,N,J).
run :- bt(0,{n-1},I), {'w(I,L0), log_(L0,L)' if L else 'w(I,L)'}, term_variables(L,Vs), nv(Vs,0), write(I), write(' '), print(L), nl, fail.
run.''')
