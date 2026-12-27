# mix.py SEED COUNT: random programs that mix what the other generators test one by one: recursion over counters
# and lists, cuts, if-then-else, \+, catch/throw, call_cleanup, findall/bagof/forall, call/N, freeze/dif/when,
# assert/retract while a goal runs, big integers, strings of side effects.  Every clause of the recursive
# predicates counts down a budget in the database and throws at its end, so the programs stop, at the same step
# in every mode.  run/0 prints one line per query: solutions, exception, the log, the dynamic facts left.
import random, sys
r = random.Random(int(sys.argv[1])); N = int(sys.argv[2]); NP = 14
V = ['X','Y','Z','W']; nlog = [0]
def lg(v=None): nlog[0] += 1; return 'lg(%d,%s)' % (nlog[0], v or r.choice(V))
def lc(): nlog[0] += 1; return 'lc(%d)' % nlog[0]     # in cleanups: what they see and when they run depends on the choicepoints left
def atomic(): return r.choice(['a','b','c','0','1','2','3','-1','[]','2.5','4611686018427387903','4611686018427387904','-4611686018427387904','100000000000000000000'])
def term(d=2, vs=V):
    k = r.random()
    if k < .4: return r.choice(vs)
    if k < .7 or d == 0: return atomic()
    f = r.choice(['f','f','g','h','l','l','q'])
    if f == 'l': return '[%s|%s]' % (term(d-1,vs), r.choice(['[]', r.choice(vs), term(d-1,vs)]))
    if f == 'q': return '[%s]' % ','.join(term(d-1,vs) for _ in range(r.choice([1,2,3])))
    return '%s(%s)' % (f, ','.join(term(d-1,vs) for _ in range({'f':1,'g':2,'h':3}[f])))
def expr(d=1):
    if d == 0 or r.random() < .4: return r.choice(V + ['1','2','3','4611686018427387903'])
    return '(%s %s %s)' % (expr(d-1), r.choice(['+','-','*','+','-','//','mod','/\\','\\/','>>','rem']), expr(d-1))
def test():
    v = r.choice(V)
    return r.choice(['var(%s)','nonvar(%s)','atom(%s)','atomic(%s)','integer(%s)','number(%s)','compound(%s)','callable(%s)','is_list(%s)','ground(%s)']) % v if r.random() < .5 else \
           r.choice(['%s == %s' % (v, term(1)), '%s \\== %s' % (v, term(1)), 'lss(%s,%s)' % (v, term(1)), '%s \\= %s' % (v, term(1)),
                     '%s %s %s' % (expr(), r.choice(['<','>','=<','>=','=:=','=\\=']), expr())])
def callp(i):
    if i == 0: return leaf(0)
    j = r.randrange(max(0, i-4), i); a = AR[j]
    if a[0] == 'n': first = r.choice(['0','1','2','3','4'])
    elif a[0] == 'l': first = r.choice(['[a,b]','[1,2,3]','[X,Y]','[f(X),b|[]]','[Z]','[]'])
    else: first = term(1)
    args = [first] + [r.choice(V) if r.random() < .7 else term(1) for _ in range(a[1]-1)]
    if r.random() < .15: return 'call(p%d(%s),%s)' % (j, ','.join(args[:-1]), args[-1])
    return 'p%d(%s)' % (j, ','.join(args))
def leaf(i):
    v, w, k = r.choice(V), r.choice(V), r.random()
    if k < .22: return '%s = %s' % (v, term())
    if k < .40: return test()
    if k < .47: return '%s is %s' % (v, expr(2))
    if k < .52: return lg(v)
    if k < .60: return r.choice(['freeze(%s,%s)' % (v, lg(w)), 'freeze(%s,%s = %s)' % (v, w, term(1)), 'freeze(%s,%s)' % (v, test()),
                                 'dif(%s,%s)' % (v, term(1)), 'when((nonvar(%s);nonvar(%s)),%s)' % (v, w, lg(v)), 'when(ground(%s),%s)' % (term(1), lg(w)), 'freeze(%s,throw(fz))' % v])
    if k < .70: return r.choice(['db(%s,%s)' % (v, w), 'db(1,%s)' % w, 'db(%s,b)' % v, 'assertz(db(%s,%s))' % (term(1), term(1)), 'asserta(db(1,%s))' % term(1),
                                 'retract(db(%s,%s))' % (v, w), 'retract(db(1,%s))' % w, 'once((retract(db(%s,_)),assertz(db(%s,z))))' % (v, v), 'retractall(db(%s,_))' % atomic(), 'clause(db(%s,%s),true)' % (v, w)])
    if k < .78: return r.choice(['member(%s,[a,%s,f(%s)])' % (v, term(1), w), 'append(%s,%s,[1,%s,3])' % (v, w, term(1)), 'length(%s,2)' % v, 'functor(%s,%s,2)' % (v, r.choice(['f','g',w])),
                                 'arg(%s,%s,%s)' % (r.choice(['1','2']), term(2), v), '%s =.. %s' % (v, r.choice(['[f,a]','[g,X,Y]',w])), 'copy_term(%s,%s)' % (term(), v),
                                 'btw(1,3,%s)' % v, 'srt([%s,%s,1],%s)' % (term(1), term(1), v), 'select(%s,[a,b,%s],%s)' % (v, term(1), w)])
    if k < .90: return callp(i)
    return r.choice(['!','!','true','fail','throw(%s)' % r.choice(['b1','b2(%s)' % v])])
def goal(i, d):
    if d == 0 or r.random() < .55: return leaf(i)
    a, b, c = goal(i,d-1), goal(i,d-1), goal(i,d-1); k = r.random()
    if k < .30: return '(%s -> %s ; %s)' % (a, b, c)
    if k < .40: return '(%s ; %s)' % (a, b)
    if k < .48: return '\\+ (%s)' % a
    if k < .60: return 'catch((%s,%s),%s,(%s))' % (a, b, r.choice(['b1','b2(_)','E','error(E,_)','fz']).replace('E','E%d' % r.randrange(10**6)), c)
    if k < .68: return r.choice(['call_cleanup((%s),%s)' % (a, lc()), 'setup_call_cleanup(%s,(%s),%s)' % (lg(), a, lc())])
    if k < .80: return r.choice(['findall(%s,(%s),%s)' % (r.choice(V), a, r.choice(V)), 'fora((%s),(%s))' % (a, b), 'findall(X-Y,(%s,%s),L%d)' % (a, b, r.randrange(10**6))])
    if k < .86: return 'once((%s))' % a
    if k < .92: return 'call((%s,%s))' % (a, b)
    if k < .95: return '(%s *-> %s ; %s)' % (a, b, c)
    return '(%s,%s)' % (a, b)
print(''':- use_module(library(lists)).
:- dynamic(db/2). :- dynamic(cnt/1). :- dynamic(lgd/2). :- dynamic(lcd/1). :- dynamic(q/3).
lc(K) :- assertz(lcd(K)).
lg(K,X) :- copy_term(X,Y,_), assertz(lgd(K,Y)).
tick :- retract(cnt(N)), !, N1 is N-1, assertz(cnt(N1)), ( N1 =< 0 -> throw(limit) ; true ).
tick :- throw(limit).
btw(L,H,L) :- L =< H.
btw(L,H,X) :- L < H, M is L+1, btw(M,H,X).
lss(X,Y) :- ground(X-Y), X @< Y.
srt(L,S) :- ground(L), sort(L,S).      % (the order of variables: not the same in all modes)
fora(G,H) :- \\+ (G, \\+ H).''')
AR = []
for i in range(NP):
    kind = r.choice(['n','l','x','x']); AR.append((kind, r.choice([2,3,3,4])))
for i, (kind, a) in enumerate(AR):
    hv = lambda k: ','.join((r.choice(V) if r.random() < .75 else term(1)) for _ in range(k))
    body = lambda m: ', '.join(['tick'] + [goal(i, 2) for _ in range(r.choice(m))])
    if kind == 'n':
        print('p%d(0,%s) :- %s%s.' % (i, hv(a-1), r.choice(['!, ','']), body([0,1])))
        for _ in range(r.choice([1,1,2])):
            print('p%d(N,%s) :- N > 0, %s, M is N-1, p%d(M,%s)%s.' % (i, hv(a-1), body([0,1,2]), i, ','.join(r.choice(V) if r.random() < .8 else term(1) for _ in range(a-1)), r.choice(['','',', '+goal(i,1)])))
    elif kind == 'l':
        print('p%d([],%s) :- %s.' % (i, hv(a-1), body([0,1])))
        for _ in range(r.choice([1,1,2])):
            print('p%d([%s|T],%s) :- %s, p%d(T,%s)%s.' % (i, r.choice(V+[term(1)]), hv(a-1), body([0,1,2]), i, ','.join(r.choice(V) if r.random() < .8 else term(1) for _ in range(a-1)), r.choice(['','',', '+goal(i,1)])))
    else:
        for _ in range(r.choice([1,2,3,5])): print('p%d(%s) :- %s.' % (i, hv(a), body([0,1,2,3])))
for k in range(N):
    j = r.randrange(NP); save = AR[:]
    print('q(%d,[X,Y,Z,W],(%s)).' % (k, ', '.join([goal(NP, 1) for _ in range(r.choice([0,0,1]))] + [callp(j+1)] + [goal(NP, 1) for _ in range(r.choice([0,1]))])))
print(r'''nvs([],_).
nvs(['$v'(N)|Vs],N) :- N1 is N+1, nvs(Vs,N1).
show(T) :- copy_term(T,C,_), term_variables(C,Vs), nvs(Vs,0), writeq(C).
reset :- retractall(db(_,_)), retractall(cnt(_)), retractall(lgd(_,_)), retractall(lcd(_)), assertz(cnt(300)),
    assertz(db(1,a)), assertz(db(1,b)), assertz(db(2,f(_))), assertz(db(X,X)), assertz(db(a,1)).
firsts(0,_,_,[]) :- !.
firsts(K,T,G,L) :- reset, retractall(sol(_)), assertz(left(K)),
    ( call(G), copy_term(T,C,_), assertz(sol(C)), retract(left(M)), M1 is M-1, assertz(left(M1)), M1 =:= 0 -> true ; true ),
    findall(S,sol(S),L).
:- dynamic(sol/1). :- dynamic(left/1).
err(error(E,_),error(E)) :- !.
err(E,E).
one(K) :- q(K,T,G), retractall(left(_)),
    catch(( firsts(12,T,G,_), E = none ), E0, err(E0,E)),
    findall(S,sol(S),L), findall(I-X,lgd(I,X),Lg), findall(A-B,db(A,B),Db), findall(K1-x,lcd(K1),Lc0), keysort(Lc0,Lc),
    write(K), write(' '), show(E), write(' '), show(L), write(' '), show(Lg), write(' '), show(Db), write(' '), show(Lc), nl, flush_output, fail.
one(_).
run :- q(K,_,_), one(K), fail.
run.''')
