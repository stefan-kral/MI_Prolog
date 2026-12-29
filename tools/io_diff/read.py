import random,sys
r=random.Random(int(sys.argv[1])); N=int(sys.argv[2])
TK=['a','foo','X','Y','_','0','1','12','007','1.5','1.0e10','1e10','1.5e-3','1.e','1 .','0x1F','0xg','0b101','0o17',"0'a","0'''","0'\\\\n","0' ",'"ab"','""',"'a b'","''","'a''b'","'\\\\x41\\\\'","'\\\\n'",'[',']','(',')','{','}',',','|','[]','{}','+','-','- ','-1','- 1','*','**','^','=','=..','is ','mod ',':-','-->',':- ','\\\\+ ','\\\\','@<','->',';','!',' ',' ','  ','/* c */','.','..','(a,b)','[a|b]','{a}','f(','g(','f(x)','1-1','a:b','_1','A1','$','&','?-','dynamic ']
print(':- dynamic(t/2).')
def esc(s): return s.replace("'", "\\'")
def go():
    k=r.random()
    if k<.5: s=''.join(r.choice(TK) for _ in range(r.randint(1,5)))
    else:
        s=E(r.choice([1,2,3]))
        if r.random()<.35 and s:
            i=r.randrange(len(s)); s=s[:i]+r.choice(['',' ','(',')',',','a','1','-','.',"'",'|'])+s[i+(r.random()<.5):]
    return s
def sp(): return r.choice(['','',' '])
def E(d):
    k=r.random()
    if d==0 or k<.2: return r.choice(['a','X','1','1.5','-1','- 1','"s"',"'q r'",'[]','{}','-','+','(-)','\\\\','(:-)','- (1)','-a','Y','foo','_','!'])
    if k<.55: return E(d-1)+sp()+r.choice(['+','-','*','/','=','**','^',':-','->',';',',','-->','@<',':','|',' is ',' mod ','=..','<','>=','//','<<'])+sp()+E(d-1)
    if k<.67: return r.choice(['-','+','\\\\','\\\\+','?-',':-','dynamic '])+sp()+E(d-1)
    if k<.75: return '('+E(d-1)+')'
    if k<.85: return '['+','.join(E(d-1) for _ in range(r.randint(1,3)))+r.choice(['','','|'+E(0)])+']'
    if k<.9: return '{'+E(d-1)+'}'
    return r.choice(['f','foo','-','+',"'A'",'[]','=','\\\\+'])+'('+','.join(E(d-1) for _ in range(r.randint(1,3)))+')'
for k in range(N): print("t(%d,'%s')."%(k,esc(go())))
print(r'''
nvs([],_).
nvs(['$v'(N)|Vs],N) :- N1 is N+1, nvs(Vs,N1).
run :- t(K,A), catch((rd(A,T),term_variables(T,Vs),nvs(Vs,0),cv(T,T2),R=ok(T2)),error(E,_),(E=..[F|_],R=F)), write(K), write(' '), write_term(R,[quoted(true),ignore_ops(true)]), nl, fail.
run.
cv(V,V) :- atomic(V), \+ number(V), !.
cv(N,neg(M)) :- number(N), N < 0, !, M is -N.
cv(N,N) :- number(N), !.
cv([H|T],l(A,B)) :- !, cv(H,A), cv(T,B).
cv({X},cu(A)) :- !, cv(X,A).
cv(-(N),neg(N)) :- number(N), N >= 0, !.
cv(T,U) :- T =.. [F|As], cvs(As,Bs), U =.. [F|Bs].
cvs([],[]).
cvs([A|As],[B|Bs]) :- cv(A,B), cvs(As,Bs).''')
