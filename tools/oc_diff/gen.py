#!/usr/bin/env python3
"""Random programs for the occurs-check exemptions of the JIT (arguments
handed over as fresh): gen.py SEED COUNT > prog.pl

Heads with repeated variables and nested terms, calls that pass new
variables, terms of new variables, shared variables; COUNT queries q(I,Vs).
The output of `run' -- answers, occurs_check errors -- must be the same
interpreted and jitted:
  ./MI_Pl.opt -noinfo -nologo --goal \\
     "consult('prog.pl'), run, halt" | grep -E '^[0-9]+ '
(with jit_all before run: jitted).
"""
import random, sys
r = random.Random(int(sys.argv[1])); N = int(sys.argv[2])
K = 40                                   # predicates p0 .. p(K-1); pI calls smaller ones
arity = [r.randint(1, 4) for _ in range(K)]
def term(vs, d, pv=.6):
    x = r.random()
    if x < pv or d == 0: return r.choice(vs) if r.random() < .8 else r.choice(['a', 'b', '1', '[]'])
    k = r.randint(0, 5)
    t = lambda: term(vs, d-1, pv)
    return ['f(%s)' % t(), 'g(%s,%s)' % (t(), t()), '[%s|%s]' % (t(), t()),
            'h(%s,%s,%s)' % (t(), t(), t()), '%s-%s' % (t(), t()), '[%s]' % t()][k]
class Vars:
    """old variables, or new ones"""
    def __init__(s, pre): s.n = 0; s.vs = []; s.pre = pre
    def new(s): s.n += 1; v = '%s%d' % (s.pre, s.n); s.vs.append(v); return v
    def arg(s, d):
        x = r.random()
        if x < .3 or not s.vs: return s.new()                  # a new variable
        if x < .5:                                              # a term of new ones
            return r.choice(['[%s|%s]', 'g(%s,%s)', 'f([%s|%s])']) % (s.new(), s.new())
        return term(s.vs + [s.new()] if x < .75 else s.vs, d)
def call(i, V, d=2): return 'p%d(%s)' % (i, ','.join(V.arg(d) for _ in range(arity[i])))
def goal(i, V):
    x = r.random()
    if i == 0 or x < .25: return '%s=%s' % (V.arg(1), V.arg(2))
    if x < .33: return r.choice(['arg(%d,g(%s,%s),%s)' % (r.randint(1, 2), V.arg(1), V.arg(1), V.arg(1)),
                                 '%s==%s' % (V.arg(1), V.arg(1)), 'var(%s)' % V.arg(0), 'nonvar(%s)' % V.arg(0)])
    if x < .42: return '(%s->%s;%s)' % (goal(i, V), goal(i, V), goal(i, V))
    if x < .48: return '\\+ %s' % goal(i, V)
    if x < .54: return '(%s;%s)' % (goal(i, V), goal(i, V))
    if x < .60: return 'app(%s,%s,[%s,%s])' % (V.arg(1), V.arg(1), V.arg(1), V.arg(1))
    if x < .64: return 'app([%s,%s],%s,%s)' % (V.arg(1), V.arg(1), V.arg(1), V.arg(1))
    if x < .70: return 'append(%s,%s,[%s,%s])' % (V.arg(1), V.arg(1), V.arg(1), V.arg(1))
    if x < .76: return 'rep(s(s(z)),%s,%s,%s)' % (V.arg(1), V.arg(1), V.arg(1))
    return call(r.randrange(i), V)
print(":- use_module(library(lists)).\n:- dynamic(q/2).")          # q/2: not compiled, that takes long
print("app([],L,L).\napp([H|T],L,[H|R]) :- app(T,L,R).")
print("rep(z,X,Y,g(X,Y)).\nrep(s(N),X,Y,[X|R]) :- rep(N,Y,X,R).\nrep(s(N),X,[X|T],R) :- rep(N,T,X,R).")
for i in range(K):
    for _ in range(r.randint(1, 3)):
        hv = ['A', 'B', 'C', 'D', 'E'][:r.randint(2, 5)]
        head = 'p%d(%s)' % (i, ','.join(term(hv, 2, .5) for _ in range(arity[i])))
        V = Vars('N'); V.vs = [v for v in hv if v in head]
        body = [goal(i, V) for _ in range(r.randint(0, 3))]
        print(head + (' :- ' + ', '.join(body) if body else '') + '.')
for q in range(N):
    V = Vars('Q'); V.vs = ['X', 'Y', 'Z']
    print('q(%d,[X,Y,Z]) :- %s.' % (q, ', '.join(call(r.randrange(K), V) for _ in range(r.randint(1, 2)))))
print("n([],_).\nn([V|Vs],N) :- V='$v'(N), M is N+1, n(Vs,M).")
print("""sols(I,L) :- catch(findall(Vs,q(I,Vs),L), error(E,_), ( functor(E,F,_), L=F )).
run :- ( clause_no(I), sols(I,L), term_variables(L,Ws), n(Ws,0), write(I), write(' '), print(L), nl, fail ; true ).
clause_no(I) :- nums(0,L), member(I,L).
nums(%d,[]) :- !.
nums(I,[I|L]) :- J is I+1, nums(J,L).""" % N)
