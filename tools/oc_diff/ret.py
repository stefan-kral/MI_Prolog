#!/usr/bin/env python3
"""Random programs for the JIT's return forms (Lib__jit.mlp): predicates with
outputs, called with first occurrences, void variables, bound and partly bound
terms; self and mutual recursion, accumulators, cuts, ->, ;, \\+, waiting
goals (freeze, dif), exceptions, a log of side effects.
ret.py SEED COUNT > prog.pl; see ret.sh."""
import random, sys
r = random.Random(int(sys.argv[1])); N = int(sys.argv[2]); G = 12        # G predicates per group
def T(vs, d=2):
    x = r.random()
    if d == 0 or x < .45: return r.choice(vs) if vs and r.random() < .75 else r.choice(['a', 'b', '1', '2', '[]'])
    a = lambda: T(vs, d-1)
    return r.choice(['f(%s)', '[%s|%s]', 'g(%s,%s)', '%s-%s', 'h(%s,%s,%s)', '[%s]', '[%s,%s]']).replace('%s', '\0').replace('\0', '%s') and \
        (lambda s: s % tuple(a() for _ in range(s.count('%s'))))(r.choice(['f(%s)', '[%s|%s]', 'g(%s,%s)', '%s-%s', 'h(%s,%s,%s)', '[%s]', '[%s,%s]']))
class V:
    def __init__(s, vs, outs): s.vs = vs; s.outs = outs; s.n = 0
    def new(s): s.n += 1; v = 'N%d' % s.n; s.vs.append(v); return v
    def old(s): return r.choice(s.vs) if s.vs else 'a'
    def out(s, last):
        x = r.random()
        if last and s.outs and x < .75: return s.outs.pop(r.randrange(len(s.outs)))
        if x < .55: return s.new()
        if x < .63: return '_'
        if x < .70 and s.outs: return r.choice(s.outs)
        if x < .85: return s.old()
        return T(s.vs + [s.new()], 1)
def call(g, i, v, last, n):
    """a call of a predicate of the group: any one with a smaller counter, or a later one"""
    if n and r.random() < .6: j, c = r.randrange(G), 'M'
    elif i + 1 < G: j, c = r.randrange(i + 1, G), 'N' if n else r.choice(['0', '1'])
    else: return '%s=%s' % (v.old(), T(v.vs, 1))
    ar = A[g][j]
    outs = [None] * (ar - 1)
    k = OUT[g][j]
    args = [v.out(last) if q in k else T(v.vs, 1) if r.random() < .8 else v.new() for q in range(ar - 1)]
    return 'p%d_%d(%s)' % (g, j, ','.join([c] + args))
def goal(g, i, v, last, n, d=1):
    x = r.random()
    if x < .52: return call(g, i, v, last, n)
    if d and x < .72:
        a = lambda l: ', '.join(goal(g, i, v, l and q == 0, n, d-1) for q in range(r.choice([1, 1, 2]))[::-1])
        y = r.random()
        if y < .45: return '( %s -> %s ; %s )' % (a(False), a(last), a(last))
        if y < .75: return '( %s ; %s )' % (a(last), a(last))
        if y < .9: return '\\+ ( %s )' % a(False)
        return '( %s -> %s )' % (a(False), a(last))
    o = v.out(last)
    if x < .77: return '%s = %s' % (o, T(v.vs, 1))
    if x < .81: return '%s is %s' % (o, r.choice(['N+1', 'N*2', 'N mod 2', '3', 'N-N']))
    if x < .85: return 'app(%s, %s, %s)' % ('[' + ', '.join(T(v.vs, 1) for _ in range(r.randint(0, 3))) + ']', T(v.vs, 1), o)
    if x < .87: return 'rev([%s,%s,%s], %s)' % (v.old(), T(v.vs, 1), v.new(), o)
    if x < .89: return 'acc([%s,%s|%s], %s, %s)' % (v.old(), v.new(), r.choice(['[]', 'a']), T(v.vs, 1), o)
    if x < .91: return 'c(%s)' % o
    if x < .93: return '!'
    if x < .95: return 'freeze(%s, %s)' % (o, r.choice(['lg(w)', 'c(%s)' % v.new(), 'fail', '%s = %s' % (v.old(), T(v.vs, 1)), 'throw(b)']))
    if x < .96: return 'dif(%s, %s)' % (o, T(v.vs, 1))
    if x < .98: return 'lg(%s)' % r.choice(['x', 'y', o])
    if x < .985: return 'throw(%s)' % T(v.vs, 1)
    return r.choice(['functor(%s, %s, %s)' % (T(v.vs, 2), v.out(False), o), 'arg(1, %s, %s)' % (T(v.vs, 2), o),
                     'length(%s, %s)' % (r.choice(['[]', '[%s]' % v.old()]), o), 'catch(%s, _, true)' % call(g, i, v, False, n)])
NG = max(1, N // 25)
A = [[r.randint(2, 4) for _ in range(G)] for _ in range(NG)]
OUT = [[(lambda a: {a-2} if r.random() < .6 else set(r.sample(range(a-1), r.randint(1, a-1))))(a) for a in A[g]] for g in range(NG)]
print(''':- dynamic(q/2). :- dynamic(lgd/1). :- dynamic(cnt/1). :- dynamic(steps/1).
tick :- retract(steps(N)), M is N+1, assertz(steps(M)), ( M >= 300 -> throw(steps) ; true ).
app([],L,L).
app([X|Xs],L,[X|Ys]) :- app(Xs,L,Ys).
rev([],[]).
rev([X|Xs],R) :- rev(Xs,R0), app(R0,[X],R).
acc([],A,A).
acc([X|Xs],A,R) :- acc(Xs,[X|A],R).
c(1). c(2).
lg(X) :- assertz(lgd(X)).''')
for g in range(NG):
    for i in range(G):
        ar = A[g][i]
        for _ in range(r.choice([1, 1, 2, 2, 3])):
            hv = ['A', 'B', 'C', 'D']
            args, outs, vs = [], [], ['A', 'B'][:r.randint(1, 2)]
            for q in range(ar - 1):
                if q in OUT[g][i]:
                    x = r.random()
                    if x < .6: o = 'R%d' % q; outs.append(o); args.append(o)
                    elif x < .75: args.append(r.choice(vs))
                    elif x < .9: o = 'R%d' % q; outs.append(o); args.append(r.choice(['f(%s)', '[a|%s]', 'g(%s,A)', '%s-%s'.replace('-%s', '-b')]) % o)
                    else: args.append(r.choice(['a', '[]', '1']))
                else: args.append(r.choice(vs) if r.random() < .6 else T(vs, 1))
            n = r.random() < .7
            v = V([x for x in vs if any(x in a for a in args)], outs)
            k = r.randint(0, 3)
            body = (['N > 0', 'M is N-1'] if n else []) + [goal(g, i, v, q == k - 1, n) for q in range(k)]
            if not n: body = [b.replace('N+1', '1').replace('N*2', '2').replace('N mod 2', '0').replace('N-N', '4') for b in body]
            if body: body.insert(2 if n else 0, 'tick')
            if n and r.random() < .15: body.insert(1, '!')
            hd = 'N' if n or r.random() < .3 else '0'
            print('p%d_%d(%s)%s.' % (g, i, ','.join([hd] + args), ' :- ' + ', '.join(body) if body else ''))
for q in range(N):
    g = r.randrange(NG); v = V(['X', 'Y'], [])
    f = lambda: 'p%d_%d(%s)' % ((lambda j: (g, j, ','.join([str(r.randint(0, 2))] + [r.choice(['X', 'Y', 'Z', '_', T(['X', 'Y'], 1)]) for _ in range(A[g][j]-1)])))(r.randrange(G)))
    print('q(%d,[X,Y,Z]) :- %s.' % (q, ', '.join(f() for _ in range(r.randint(1, 2)))))
print("""n([],_).
n([V|Vs],N) :- V='$v'(N), M is N+1, n(Vs,M).
lim(K) :- retract(cnt(N)), M is N+1, assertz(cnt(M)), ( M >= K -> throw(many) ; true ).
sols(I,L) :- assertz(cnt(0)), retractall(steps(_)), assertz(steps(0)), catch(findall(Vs,(q(I,Vs0),st(Vs0,Vs),lim(40)),L), E, ( E = error(F,_) -> functor(F,G,_), L = er(G) ; L = ex(E) )), retract(cnt(_)).
st(X,X).
run :- bt(0,%d,I), sols(I,L0), findall(X,retract(lgd(X)),Lg), L = L0-Lg, term_variables(L,Ws), n(Ws,0), write(I), write(' '), print(L), nl, fail.
run.
bt(I,_,I).
bt(I,N,J) :- I < N, I1 is I+1, bt(I1,N,J).""" % (N-1))
