import random,sys
r=random.Random(int(sys.argv[1])); N=int(sys.argv[2])
INT=['0','1','-1','2','3','-3','7','10','63','64','255','-256','1000003','4611686018427387903','-4611686018427387904','4611686018427387904','-4611686018427387905','9223372036854775807','-9223372036854775808','9223372036854775808','100000000000000000000','-100000000000000000001','2147483648','4294967296','3037000500']
FL=['0.0','1.0','-1.0','0.5','-0.5','1.5','2.5','-2.5','3.7','1.0e10','1.0e-5','4.0e18','1.0e22','123456.789']
B=['+','-','*','+','-','*','//','mod','rem','div','/\\','\\/','xor','>>','<<','min','max','gcd','/','**','^','copysign','atan2','truncate2','cmpflags']
U=['-','+','abs','sign','\\','float','integer','truncate','round','ceiling','floor','float_integer_part','float_fractional_part','sqrt','msb','sin','cos','exp','log','atan','succ','plus1']
def leaf(fl):
    k=r.random()
    if k<.55: return r.choice('ABC')
    if fl and k<.65: return r.choice(FL)
    return r.choice(INT if r.random()<.4 else INT[:9])
def small(): return r.choice(['0','1','2','3','5','(C mod 5)','(A /\\ 7)','60','62','64','1'])
def E(d,fl):
    if d==0 or r.random()<.15: return leaf(fl)
    if r.random()<.28:
        u=r.choice(U[:12] if not fl else U[:20])
        if u in('msb',): return 'msb(abs(%s)+1)'%E(d-1,False)
        if u=='integer' and not fl: u='abs'
        if u in '-+\\': return '%s(%s)'%(u,E(d-1,fl))
        return '%s(%s)'%(u,E(d-1,fl))
    b=r.choice(B[:19] if not fl else B[:23])
    if b in('>>','<<'): return '((%s) %s %s)'%(E(d-1,False),b,small())
    if b in('**','^'): return '((%s) %s %s)'%(E(d-1,fl),b,r.choice(['0','1','2','3','-1','(C mod 4)']+(['0.5','2.0'] if fl else [])))
    if b in('min','max','gcd','copysign','atan2'): return '%s(%s,%s)'%(b,E(d-1,fl and b!='gcd'),E(d-1,fl and b!='gcd'))
    return '((%s) %s (%s))'%(E(d-1,fl),b,E(d-1,fl))
print(':- set_prolog_flag(double_quotes,codes).')
vals=[]
for k in range(N):
    fl=r.random()<.45
    if r.random()<.75: print('p(%d,A,B,C,R) :- R is %s.'%(k,E(r.choice([1,2,2,3,4]),fl)))
    else: print('p(%d,A,B,C,R) :- ( %s %s %s -> R = yes ; R = no ).'%(k,E(r.choice([0,1,2]),fl),r.choice(['=:=','=\\=','<','>','=<','>=']),E(r.choice([0,1,2]),fl)))
for i in range(12):
    def v(): return r.choice(INT) if r.random()<.75 else r.choice(FL)
    print('v(%d,%s,%s,%s).'%(i,v(),v(),v()))
print('v(12,1+1,2*3,-(4)).'); print('v(13,3,-7,2).'); print('v(14,-17,5,3).')
print(r'''
err(error(E,_),E) :- !.
err(E,E).
run :- v(I,A,B,C), p0(K), catch((p(K,A,B,C,R)->true;R=fail),E,(err(E,E1),R=E1)), write(K), write(' '), write(I), write(' '), writeq(R), nl, fail.
run.
rc :- v(I,A,B,C), p0(K), clause(p(K,A,B,C,R),G), catch((call(G)->true;R=fail),E,(err(E,E1),R=E1)), write(K), write(' '), write(I), write(' '), writeq(R), nl, fail.
rc.
p0(K) :- bt(0,%d,K).
bt(I,_,I).
bt(I,N,J) :- I < N, I1 is I+1, bt(I1,N,J).
'''%(N-1))
