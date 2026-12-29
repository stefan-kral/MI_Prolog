import random,sys
r=random.Random(int(sys.argv[1])); N=int(sys.argv[2])
AT=['a','b','foo','[]','{}',"'A b'","'hello world'",'+','-','*','=','\\','!',';',"','","'|'","'\\n'","'it''s'",'mod','is','dynamic',':-','-->','?-','\\+','^','**','->','*->','..','.','@','#',"''","'\\\\'",'~','$','&','e','x1',"'1a'","'_x'",'rem','fy1','yf1','xfx1',"'/*'",'//','?','>=','==',':','spy','table','discontiguous','div']
OPI=['+','-','*','/','=',',',';','->',':-','-->','^','**','mod','is','rem','<<','xor','@<','==','=..',':','\\/','|','xfx1','yfx1','xfy1','a']
OPP=['-','+','\\','\\+',':-','?-','fy1','fx1','dynamic','!','a','-','-']
OPS=['yf1','xf1','a','+']
def q(a): return a
def num(): return r.choice(['0','1','-1','12','-7','1.5','-2.5','1.0e10','-1.0e-10','4611686018427387904','-4611686018427387904','1.0Inf' if False else '0.1','-0.0'])
def T(d):
    k=r.random()
    if d==0 or k<.2:
        k=r.random()
        return r.choice('XYZ') if k<.15 else num() if k<.45 else A(r.choice(AT))
    if k<.45: return F(r.choice(OPI),[T(d-1),T(d-1)])
    if k<.65: return F(r.choice(OPP),[T(d-1)])
    if k<.72: return F(r.choice(OPS),[T(d-1)])
    if k<.82: return '[%s%s]'%(','.join(T(d-1) for _ in range(r.randint(1,3))),'|'+T(d-1) if r.random()<.3 else '')
    if k<.88: return "{}(%s)"%T(d-1)
    return F(r.choice(AT),[T(d-1) for _ in range(r.randint(1,3))])
def A(a):
    if a in("[]","{}","!",";") or a[0]=="'" or a[0].isalpha(): return a if a not in OPN else '(%s)'%a
    return "('%s')"%a.replace('\\','\\\\')
OPN={'mod','is','dynamic','rem','fy1','yf1','xfx1','spy','table','discontiguous','div'}
def F(f,args):
    if f[0]!="'" and f not in("[]","{}"): f="'%s'"%f.replace('\\','\\\\')
    return '%s(%s)'%(f,','.join(args))
print(''':- op(700,xfx,xfx1). :- op(400,yfx,yfx1). :- op(600,xfy,xfy1). :- op(200,fy,fy1). :- op(300,fx,fx1). :- op(250,yf,yf1). :- op(350,xf,xf1).''')
print(':- dynamic(t/2).')
for k in range(N): print('t(%d,%s).'%(k,T(r.choice([1,2,2,3,3,4]))))
print(r'''
out(K,W,G) :- write(K), write(W), write(' '), catch(G,_,write(err)), nl.
nvs([],_).
nvs(['$VAR'(N)|Vs],N) :- N1 is N+1, nvs(Vs,N1).
run :- t(K,T), term_variables(T,Vs), nvs(Vs,0), out(K,q,write_term(T,[quoted(true),numbervars(true)])), out(K,w,write_term(T,[numbervars(true)])),
       out(K,c,write_term(T,[quoted(true),ignore_ops(true),numbervars(true)])), fail.
run.
''')
