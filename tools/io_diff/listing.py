import random,sys
r=random.Random(int(sys.argv[1])); N=int(sys.argv[2])
def tm(d=1):
    k=r.random()
    if k<.4: return r.choice(['X','Y','Z','_'])
    if k<.7 or d==0: return r.choice(['a',"'B c'",'1','-1','1.5','[]','{}','(-)','(:-)','"ab"',"'\\n'",'-0.0'])
    return r.choice(['f(%s,%s)','[%s|%s]','%s-%s','- (%s)','[%s,%s]','{%s,%s}',"'$VAR'(%s)",'(%s:-%s)','\\+ %s','(%s,%s)','(%s;%s)']) if False else mk(d)
def mk(d):
    f=r.choice(['f(%s,%s)','[%s|%s]','((%s)-(%s))','[%s,%s]','{%s,%s}',"((%s):-(%s))",'((%s),(%s))','((%s);(%s))','((%s)*(%s))','((%s)=(%s))'])
    return f%(tm(d-1),tm(d-1))
def G(d):
    k=r.random()
    if d==0 or k<.45: return r.choice(['true','!','fail','q(%s,%s)'%(tm(),tm()),'%s = %s'%('X',tm(1)),'X==Y','X is Y+1','call(X)','q(a,_)','p1','X\\=Y','write(X)','nl','Y'])
    if k<.6: return '(%s,%s)'%(G(d-1),G(d-1))
    if k<.72: return '(%s;%s)'%(G(d-1),G(d-1))
    if k<.82: return '(%s -> %s;%s)'%(G(d-1),G(d-1),G(d-1))
    if k<.86: return '(%s -> %s)'%(G(d-1),G(d-1))
    if k<.90: return '\\+ (%s)'%G(d-1)
    if k<.93: return '(%s *-> %s;%s)'%(G(d-1),G(d-1),G(d-1))
    if k<.96: return 'findall(X,(%s),Y)'%G(d-1)
    return 'catch((%s),_,(%s))'%(G(d-1),G(d-1))
print(':- dynamic(p/3).\n:- dynamic(q/2).\n:- dynamic(p1/0).\np1.')
for k in range(N):
    h='p(%d,%s,%s)'%(k,tm(2),tm(2))
    print(h+('.' if r.random()<.2 else ' :- %s.'%G(r.choice([1,2,3,4]))))
