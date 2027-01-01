#!/usr/bin/env python3
"""Random programs for the occurs-check exemptions of the JIT (arguments
handed over as fresh): gen.py SEED COUNT [lists|patterns] > prog.pl

Heads with repeated variables and nested terms, calls that pass new
variables, terms of new variables, shared variables; COUNT queries q(I,Vs).
The output of `run' -- answers, occurs_check errors -- must be the same
interpreted and jitted:
With `lists': also heads like nt(X,Y,[X,Y|_]), member/2 and memberchk/2 with
structures, X = Pattern in bodies, and variables with goals (freeze, dif).
With `patterns': that, and in the bodies mostly X = Pattern and X = Term with a
new X, inside branches, conditions and \\+, the variables used in other
branches and afterwards, too.
  ./MI_Pl.opt -noinfo -nologo --goal \\
     "consult('prog.pl'), run, halt" | grep -E '^[0-9]+ '
(with mi_jit:compile_all before run: jitted).
"""
import random, sys
r = random.Random(int(sys.argv[1])); N = int(sys.argv[2])
PATTERNS = sys.argv[3:] == ['patterns']
LISTS = PATTERNS or sys.argv[3:] == ['lists']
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
def struct(V, new=False):
    """h/4 with atoms and variables, now and then a deeper argument"""
    def a():
        x = r.random()
        if x < .35: return r.choice(['a', 'b', 'c', '1', '[]'])
        if x < .60 or new or not V.vs: return V.new()
        if x < .92: return r.choice(V.vs)
        return V.arg(1)
    f = r.random()
    if f < .8: return 'h(%s,%s,%s,%s)' % (a(), a(), a(), a())
    if f < .9: return '%s-%s' % (a(), a())
    return V.arg(1) if not new else 'f(%s)' % a()
def slist(V, open=False):
    """open: maybe a partial list (not for the recursive predicates: they do
    not end on one)"""
    l = [struct(V) for _ in range(r.randint(1, 5))]
    return '[%s%s]' % (','.join(l), '|' + V.arg(0) if open and r.random() < .5 else '')
def pattern(V, d=2):
    """new variables only, each once"""
    x = r.random()
    if d == 0 or x < .3: return V.new() if r.random() < .6 else r.choice(['a', 'b', '1', '[]'])
    t = lambda: pattern(V, d-1)
    return r.choice([lambda: '[%s|%s]' % (t(), t()), lambda: '[%s,%s]' % (t(), t()),
                     lambda: 'h(%s,%s,%s,%s)' % (t(), t(), t(), t()), lambda: 'g(%s,%s)' % (t(), t()),
                     lambda: 'f(%s)' % t(), lambda: '%s-%s' % (t(), t())])()
def lgoal(V):
    x = r.random()
    if x < .25: return 'nt(%s,%s,%s)' % (struct(V), struct(V), slist(V))
    if x < .35: return 'tr(%s,%s,%s,%s)' % (struct(V), struct(V), struct(V), slist(V))
    if x < .42: return 'nf(%s,%s,f(%s),%s)' % (struct(V), struct(V), slist(V, True), V.arg(0))
    if x < .55: return '%s(%s,%s)' % (r.choice(['member', 'member', 'memberchk']), struct(V), slist(V))
    if x < .65: return 'freeze(%s,%s)' % (V.arg(0), r.choice(['true', 'fail', '%s=%s' % (V.arg(0), V.arg(1)), 'nonvar(%s)' % V.arg(0)]))
    if x < .70: return 'dif(%s,%s)' % (V.arg(0), V.arg(1))
    v = r.choice(V.vs) if V.vs else V.new()
    y = r.random()
    if y < .4: return '%s=%s, %s=%s' % (v, r.choice([lambda: struct(V), lambda: slist(V, True)])(), v, pattern(V))
    return '%s=%s' % ((v, pattern(V)) if y < .8 else (pattern(V), v))
def call(i, V, d=2): return 'p%d(%s)' % (i, ','.join(V.arg(d) for _ in range(arity[i])))
def pgoal(i, V, d=2):
    """dense in X = Pattern; the control constructs share all variables"""
    x = r.random()
    v = r.choice(V.vs) if V.vs else V.new()
    if d == 0 or x < .36:
        y = r.random()
        if y < .55: return '%s=%s' % (v, pattern(V))
        if y < .65: return '%s=%s' % (pattern(V), v)
        if y < .85: t = V.arg(1); return '%s=%s' % (V.new(), t)
        return '%s=%s' % (v, V.arg(2))
    g = lambda: ', '.join(pgoal(i, V, d-1) for _ in range(r.randint(1, 2)))
    if x < .50: return '(%s->%s;%s)' % (g(), g(), g())
    if x < .60: return '(%s;%s)' % (g(), g())
    if x < .66: return '\\+ (%s)' % g()
    if x < .70: return '(%s*->%s;%s)' % (g(), g(), g())
    if x < .73: return '(%s->%s)' % (g(), g())
    if x < .82: return 'member(%s,[%s,%s,%s])' % (V.arg(0), V.arg(1), V.arg(2), V.arg(1))
    if x < .88: return r.choice(['%s==a' % v, 'nonvar(%s)' % v, 'var(%s)' % v, '%s\\==%s' % (v, V.arg(1))])
    if x < .90: return '!'
    if x < .93: return 'freeze(%s,%s)' % (v, r.choice(['true', '%s=%s' % (V.arg(0), V.arg(1)), 'nonvar(%s)' % V.arg(0)]))
    return call(r.randrange(i), V) if i else 'true'
def goal(i, V):
    if PATTERNS and r.random() < .8: return pgoal(i, V)
    if LISTS and r.random() < .5: return lgoal(V)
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
if LISTS:
    print("nt(A,B,[A,B|_]).\nnt(A,B,[B,A|_]).\nnt(A,B,[_|T]) :- nt(A,B,T).")
    print("tr(A,B,C,[A,B,C|_]).\ntr(A,B,C,[_|T]) :- tr(A,B,C,T).")
    print("nf(A,B,f([A,B|T]),T).\nnf(A,B,f([B,A,A|T]),T).")
for i in range(K):
    for _ in range(r.randint(1, 3)):
        hv = ['A', 'B', 'C', 'D', 'E'][:r.randint(2, 5)]
        head = 'p%d(%s)' % (i, ','.join(term(hv, 2, .5) for _ in range(arity[i])))
        V = Vars('N'); V.vs = [v for v in hv if v in head]
        body = [goal(i, V) for _ in range(r.randint(1, 5) if PATTERNS else r.randint(0, 3))]
        print(head + (' :- ' + ', '.join(body) if body else '') + '.')
for q in range(N):
    V = Vars('Q'); V.vs = ['X', 'Y', 'Z']
    print('q(%d,[X,Y,Z]) :- %s.' % (q, ', '.join(lgoal(V) if LISTS and r.random() < .6 else call(r.randrange(K), V) for _ in range(r.randint(1, 3 if LISTS else 2)))))
print("n([],_).\nn([V|Vs],N) :- V='$v'(N), M is N+1, n(Vs,M).")
print("""sols(I,L) :- catch(findall(Vs,q(I,Vs),L), error(E,_), ( functor(E,F,_), L=F )).
run :- ( clause_no(I), sols(I,L), term_variables(L,Ws), n(Ws,0), write(I), write(' '), print(L), nl, fail ; true ).
clause_no(I) :- nums(0,L), member(I,L).
nums(%d,[]) :- !.
nums(I,[I|L]) :- J is I+1, nums(J,L).""" % N)
