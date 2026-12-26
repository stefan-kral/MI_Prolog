#!/usr/bin/env python3
"""Random predicates for clause indexing with occurs_check=error: each one also
without an index, the head unified argument by argument in the body
(o(A1,A2) :- A1=h1, A2=h2).  Same solutions, same errors?
idx.py SEED COUNT > prog.pl: `run' prints the queries that differ, and totals."""
import random, sys
r = random.Random(int(sys.argv[1])); N = int(sys.argv[2])
def T(vs, d, pv):
    if d == 0 or r.random() < pv: return r.choice(vs) if r.random() < .6 else r.choice(['a', 'b', '1', '2', '[]', '1.5'])
    f = r.choice(['f(%s)', 'g(%s)', '[%s|%s]', '%s-%s', 'k(%s,%s)', 'h(%s,%s,%s)', 'e(%s,%s,%s)'])
    return f % tuple(T(vs, d - 1, pv) for _ in range(f.count('%s')))
P = max(1, N // 20)
print(':- dynamic(bad/1). :- dynamic(err/1). :- dynamic(sol/1). :- dynamic(q/5).')
out = {'p': [], 'o': [], 'd': []}; ar = []
for i in range(P):
    a = r.randint(2, 5); ar.append(a)
    pv = r.choice([.55, .75, .9])
    print(':- dynamic(d%d/%d).' % (i, a))
    for j in range(r.choice([2, 2, 3, 4, 5, 8, 13, 16])):
        vs = ['A', 'B', 'C', 'D'][:r.randint(1, 4)]
        hs = [T(vs, 2, pv) if r.random() < .75 else r.choice(vs) for _ in range(a)]
        cut = r.random() < .1
        xs = ['X%d' % k for k in range(a)]
        b = ['!'] if cut else []
        for n in 'pd': out[n].append('%s%d(%d%s)%s.' % (n, i, 0, '', '') if 0 else '%s%d(%s)%s.' % (n, i, ','.join(hs), ' :- !' if cut else ''))
        out['o'].append('o%d(%s) :- %s.' % (i, ','.join(xs), ', '.join(['%s = %s' % (x, h) for x, h in zip(xs, hs)] + b)))
for n in 'pod': print('\n'.join(out[n]))
for q in range(N):
    i = r.randrange(P); vs = ['X', 'Y', 'Z'][:r.randint(1, 3)]
    pv = r.choice([.5, .8, .95])
    args = ','.join(r.choice(vs) if r.random() < .45 else T(vs, 2, pv) for _ in range(ar[i]))
    print('q(%d,v(X,Y,Z),p%d(%s),o%d(%s),d%d(%s)).' % (q, i, args, i, args, i, args))
print("""n([],_).
n([V|Vs],N) :- V='$v'(N), M is N+1, n(Vs,M).
s(V,G,R) :- catch((findall(V,G,L), R = L), E, (E = error(F,_) -> functor(F,A,_), R = er(A) ; R = ex(E))), term_variables(R,Ws), n(Ws,0).
% all solutions; the first ones up to an error
s1(V,G,R) :- retractall(sol(_)), catch((call(G), s(V,true,S), assertz(sol(S)), fail ; true), E, (E = error(F,_), functor(F,A,_), assertz(sol(er(A))))), findall(S,retract(sol(S)),R).
chk(I,W,V,G,O) :- s1(V,G,A), s1(V,O,B), ( A == B -> true ; assertz(bad(I)), write(diff(I,W,G,A,B)), nl ), ( append(_,[er(_)],B) -> assertz(err(I)) ; true ).
app_([],L,L).
app_([X|Xs],L,[X|Ys]) :- app_(Xs,L,Ys).
:- use_module(library(lists)).
run :- q(I,V,P,O,D), chk(I,p,V,P,O), chk(I,d,V,D,O), fail.
run :- findall(I,bad(I),Bs), length(Bs,B), findall(I,err(I),Es), length(Es,E), write(summe(B,E)), nl.""")
