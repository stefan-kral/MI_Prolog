# python3 catch.py SEED COUNT: random clauses with catch/3 written out in the body, variables shared
# between goal, catcher, recovery and the rest of the clause.  run/0 prints all solutions of each.
import random,sys
r=random.Random(int(sys.argv[1])); n=int(sys.argv[2])
plain='plain' in sys.argv      # no freeze, no is/2, no variable of the goal in the catcher: the same as SWI to the letter
V=['X','Y','Z','U','W']
def v(): return r.choice(V)
def t(d=2):
    k=r.random()
    if k<.5 or d==0: return v() if r.random()<.6 else r.choice(['a','b','1','2'])
    return r.choice([f'f({t(d-1)})',f'g({t(d-1)},{t(d-1)})',f'[{t(d-1)}|{t(d-1)}]'])
def simple():
    s=simple_()
    return simple() if plain and ('freeze' in s or ' is ' in s) else s
def simple_():
    return r.choice([lambda:f'{v()} = {t()}',lambda:f'{v()} = {t()}',lambda:f'm({v()})',lambda:f'm({v()})',
      lambda:f'd({v()},{t()})',lambda:f'{v()} == {t(1)}',lambda:f'var({v()})',lambda:f'nonvar({v()})',lambda:f'atom({v()})',
      lambda:f'throw({t()})',lambda:f'throw({t()})',lambda:f'th({t()})',lambda:f'{v()} is {r.choice(V+["1"])}+1',lambda:'fail',lambda:'true',
      lambda:f'freeze({v()},{r.choice(["m("+v()+")","throw("+t(1)+")",v()+"="+t(1)])})',lambda:f'call({r.choice(["m","th"])},{v()})'])()
nc=0
def c(d):
    global nc; nc+=1
    return r.choice(['_',f'C{nc}',f'f(C{nc})',f'g(C{nc},{r.choice("ab")})',f'[C{nc}|_]','a','b','f(1)',f'g(C{nc},C{nc})']) if plain else c_(d)
def c_(d): return r.choice([v(),v(),t(1),t(2),'_',f'E{r.randrange(3)}'])
def g(d):
    if d==0: return simple()
    k=r.random()
    if k<.32:
        a,b=g(d-1),c(d); n=nc
        return f'catch({a},{b},{g(d-1)})' if not plain else f'catch({a},{b},({v()} = C{n}, {g(d-1)}))'
    if k<.62: return f'({g(d-1)},{g(d-1)})'
    if k<.70: return f'({g(d-1)};{g(d-1)})'
    if k<.78: return f'({g(d-1)}-> {g(d-1)};{g(d-1)})'
    if k<.82: return f'({g(d-1)}*-> {g(d-1)};{g(d-1)})'
    if k<.86: return f'\\+ ({g(d-1)})'
    if k<.90: return f'once({g(d-1)})'
    return simple()
print(':- dynamic dummy/0.\nm(a). m(b). m(f(_)).\nd(X,X). d(_,c).\nth(a) :- throw(a). th(X) :- m(X), throw(g(X,_)). th(_).')
for i in range(n):
    cut=r.choice(['','','!,'])
    head=','.join(r.sample(V,3)) if r.random()<.5 else ','.join(r.choice([v(),t(1)]) for _ in range(3))
    print(f't{i}({head}) :- {g(r.choice([2,3]))}, {cut} {g(r.choice([1,2,3]))}.')
    print(f't{i}(z,z,z).')
print('''
len(true,0) :- !.
len([],0) :- !.
len((_,T),N) :- !, len(T,M), N is M+1.
len([_|T],N) :- !, len(T,M), N is M+1.
len(_,1).
norm(E,F) :- ( nonvar(E), E=error(G0,_) -> functor(G0,G,_), F=error(G) ; F=E ).
one(I,A,B,C) :- number_codes(I,Cs), atom_codes(IA,Cs), atom_concat(t,IA,P), G=..[P,A,B,C],
   catch(( call(G), copy_term(s(A,B,C),S,Gs0), len(Gs0,L), show(I,r(S,L)), fail ; true ), E, (norm(E,F), show(I,ex(F)))).
show(I,T0) :- \\+ \\+ ( copy_term(T0,T,_), term_variables(T,Vs), names(Vs,['A','B','C','D','E','F','G','H','I','J','K','L','M','N','O','P','Q','R','S','T','U','V','W']), write(I), write(' '), print_(T), nl ).
names([],_).
names(['$N'(N)|Vs],[N|Ns]) :- names(Vs,Ns).
print_(T) :- writeq(T).''')
print(f'''upto(I,_,I).
upto(I,N,J) :- I < N, I1 is I+1, upto(I1,N,J).
run :- upto(0,{n-1},I), one(I,_,_,_), one(I,Q,Q,_), one(I,a,_,f(_)), {"" if plain else "freeze(F,m(F)), "}one(I,_,F,1), fail.
run.''')
