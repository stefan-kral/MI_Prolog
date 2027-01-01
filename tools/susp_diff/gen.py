#!/usr/bin/env python3
"""Random programs with dif/2, when/2, freeze/2, backtracking, if-then-else,
\\+, catch/3: gen.py SEED COUNT > prog.pl

Run it in two builds, or interpreted and jitted, and compare the output:
  ./MI_Pl.opt -noinfo -nologo --goal \\
     "use_module(library(lists)), consult('prog.pl'), run, halt" | grep -E '^[0-9]+ '
(with mi_jit:compile_all before run: jitted).  A line per program: the solutions with
their residual goals, and what the woken goals logged.  Finds missing trail
entries of suspensions.
"""
import random,sys
r=random.Random(int(sys.argv[1])); N=int(sys.argv[2])
V=['A','B','C','D']
def t(d=2):
    x=r.random()
    if x<.5: return r.choice(V)
    if x<.75 or d==0: return r.choice(['a','b','1','2'])
    return 'f(%s)'%t(d-1) if r.random()<.5 else 'g(%s,%s)'%(t(d-1),t(d-1))
def cond(d=2):
    x=r.random()
    if d and x<.15: return '(%s,%s)'%(cond(d-1),cond(d-1))
    if d and x<.35: return '(%s;%s)'%(cond(d-1),cond(d-1))
    if x<.6: return 'nonvar(%s)'%r.choice(V)
    if x<.8: return 'ground(%s)'%t()
    return '?=(%s,%s)'%(t(),t())
def small():
    x=r.random()
    if x<.3: return 'true'
    if x<.55: return '%s=%s'%(r.choice(V),t())
    if x<.7: return 'dif(%s,%s)'%(t(),t())
    if x<.8: return '%s\\==%s'%(t(),t())
    if x<.9: return 'c(%s)'%r.choice(V)
    return 'w(%d)'%r.randint(0,9)
def goal(d):
    x=r.random()
    if d==0 or x<.3: return '%s=%s'%(r.choice(V),t())
    if x<.42: return 'dif(%s,%s)'%(t(),t())
    if x<.55: return 'when(%s,(%s,w(%d)))'%(cond(),small(),r.randint(0,99))
    if x<.63: return 'freeze(%s,(%s,w(%d)))'%(r.choice(V),small(),r.randint(0,99))
    if x<.70: return 'c(%s)'%r.choice(V)
    if x<.78: return '(%s;%s)'%(conj(d-1),conj(d-1))
    if x<.88: return '(%s->%s;%s)'%(r.choice([cond1(),conj(d-1)]),conj(d-1),conj(d-1))
    if x<.92: return '\\+(%s)'%conj(d-1)
    if x<.95: return 'once((%s))'%conj(d-1)
    if x<.97: return 'findall(x,(%s),_)'%conj(d-1)
    return 'catch((%s,throw(z)),z,true)'%conj(d-1)
def cond1(): return '%s=%s'%(r.choice(V),t())
def conj(d): return ','.join(goal(d) for _ in range(r.randint(1,4)))
print(":- dynamic(lg/1).\nw(X):-assertz(lg(X)).\nc(a). c(1). c(f(_)). c(b).")
for i in range(N): print("q(%d,[A,B,C,D]) :- %s."%(i,','.join(goal(3) for _ in range(r.randint(3,7)))))
print("""lim([],_,[]). lim([X|Xs],N,L) :- ( N=0 -> L=[] ; L=[X|Ys], M is N-1, lim(Xs,M,Ys) ).
sol(I,S-Gs) :- q(I,Vs), copy_term(Vs,S,Gs).
run :- ( cl(I), retractall(lg(_)), catch(call_with_inference_limit(findall(S,sol(I,S),L),30000,R),error(E,_),(functor(E,F,_),L=F,R=e)),
   ( var(L) -> L=[] ; true ), ( R == inference_limit_exceeded -> K = lim, W=[] ; K = L, findall(X,lg(X),W) ), write(I), write(' '), print(K-W), nl, fail ; true ).""")
print("cl(I) :- member(I,[%s])."%','.join(map(str,range(N))))
