# guard.py SEED N: random predicates whose clauses start with a type test on a head variable that is there
# twice, p(V,..,V) :- atomic(V), !, .. (jitted: Jit.same_atomic), or with type tests and comparisons of head
# variables that are there once (guard clauses, clause_guard), random queries; run/0 prints one line each
import random, sys
r = random.Random(int(sys.argv[1])); N = int(sys.argv[2])
VS = ['X','Y','Z','W']
def term(vs, d=2):
    k = r.random()
    if k < .3: return r.choice(vs)
    if k < .6 or d == 0: return r.choice(['a','b','1','2','2.5','[]','100000000000000000000'])
    f = r.choice(['f','f','g','h','l'])
    if f == 'l': return '[%s|%s]' % (term(vs,d-1), term(vs,d-1))
    return '%s(%s)' % (f, ','.join(term(vs,d-1) for _ in range({'f':1,'g':2,'h':3}[f])))
TESTS = ['atomic']*4 + ['atom','number','integer','float','var','nonvar','compound','callable']
def cmp_(vs): return '%s %s %s' % (r.choice(vs), r.choice(['<','>','=<','>=','=:=','=\\=']), r.choice(vs + ['1','2','100000000000000000000','2.5']))
def goal(vs, q, a):
    k = r.random()
    if k < .35: return '%s = %s' % (r.choice(vs), term(vs))
    if k < .5:  return 'w(%s)' % r.choice(vs)
    if k < .6:  return '%s(%s)' % (r.choice(TESTS), r.choice(vs))
    if k < .7: return cmp_(vs)
    if k < .8:  return r.choice(['fail','!','true'])
    return '%s == %s' % (r.choice(vs), r.choice(vs))
print(":- use_module(library(lists)).\n:- dynamic(seen/1).\n:- dynamic(q/4).\nw(X) :- copy_term(X, Y), assertz(seen(Y)).")
preds = []
for p in range(N):
    a = r.choice([2,2,3,4]); preds.append((p,a))
    for c in range(r.choice([1,2,2,3,4])):
        head = [VS[i] for i in range(a)]
        k = r.random()
        if k < .35:
            i, j = sorted(r.sample(range(a), 2)); head[j] = head[i]
            body = ['%s(%s)' % (r.choice(TESTS), head[i] if r.random() < .9 else r.choice(VS))]
            if r.random() < .75: body.append('!')
        elif k < .75:
            body = [('integer(%s)' % r.choice(head)) if r.random() < .3 else
                    cmp_(head) if r.random() < .3 else '%s(%s)' % (r.choice(TESTS), r.choice(head)) for _ in range(r.choice([1,1,2,3]))]
            if r.random() < .7: body.append('!')
            if r.random() < .5:                          # atomic constants in the head, too
                for i in r.sample(range(a), r.choice([1,1,2])): head[i] = r.choice(['a','b','1','2','[]','100000000000000000000'])
        elif k < .87:                                    # X = Pattern as the first goal, or after a test
            body = ['%s(%s)' % (r.choice(TESTS), r.choice(head))] if r.random() < .3 else []
            t, v = term(VS[:a], 1), r.choice(head)
            body.append('%s = %s' % ((v, t) if r.random() < .8 else (t, v)))
            if r.random() < .4: body.append('!')
            if r.random() < .5: head[r.randrange(a)] = r.choice(['a','b','1','2','[]'])
        else:
            i = r.randrange(a)
            if r.random() < .6: head[i] = term(VS[:a], 1)
            body = []
        body += [goal(VS[:a], None, a) for _ in range(r.choice([0,1,1,2]))]
        print('p%d(%s) :- %s.' % (p, ','.join(head), ', '.join(body) if body else 'true'))
i = 0
for (p,a) in preds:
    for _ in range(8):
        pre = r.choice(['true','true','true','freeze(A, w(A))','freeze(B, w(f(A,B)))','A = B','A = f(B)','(freeze(A, fail), B = g(A,_))'])
        print('q(%d, %s, p%d(%s), [A,B,C]).' % (i, pre, p, ','.join(r.choice(['A','A','B']) if r.random() < .3 else term(['A','B','C']) for _ in range(a)))); i += 1
print(r'''run(F) :- set_prolog_flag(occurs_check, F), q(I, P, G, Vs), retractall(seen(_)),
    catch(findall(Vs-G, (P, G, acyclic_term(Vs-G)), L), error(E,_), L = err(E)), findall(S, seen(S), Ss),
    copy_term(L-Ss, R, _), write(F-I), write(' '), write_canonical(R), nl, fail.
run(_).
run :- run(error), run(true).''')
