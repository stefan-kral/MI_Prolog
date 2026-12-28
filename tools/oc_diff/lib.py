# lib.py SEED COUNT: random calls of builtins and library predicates that MI and SWI have in common, with few
# variables that are there several times (select(X,[a,X,b],[X,b])) and partial lists; run/0 prints one line each
# With COR=1 in the environment some variables have goals waiting on them (dif/2, freeze/2).
import os, random, sys
r = random.Random(int(sys.argv[1])); N = int(sys.argv[2]); V = ['A','A','B','B','C']
def at(): return r.choice(['a','a','b','c','0','1','1','2','3','-1','[]','1.0','x1','ab','4611686018427387904'])
def T(d=1):
    k = r.random()
    if k < .5: return r.choice(V)
    if k < .85 or d == 0: return at()
    return r.choice(['f(%s)' % T(d-1), 'g(%s,%s)' % (T(d-1), T(d-1)), L(d-1), '%s-%s' % (T(d-1), T(d-1))])
def L(d=1):
    k = r.random()
    if k < .15: return r.choice(V)
    es = ','.join(T(d) for _ in range(r.choice([0,1,2,2,3,3,4])))
    if not es: return '[]'
    return '[%s%s]' % (es, '|'+r.choice(V) if r.random() < .15 else '')
def PL():                        # a proper list
    return '[%s]' % ','.join(T() for _ in range(r.choice([0,1,2,3,4])))
def KL(): return '[%s]' % ','.join('%s-%s' % (r.choice(['a','b','1','2',r.choice(V)]), T(0)) for _ in range(r.choice([0,1,2,3,4])))
def I(): return r.choice(V + ['0','1','2','3','1','2'])
def AT(): return r.choice(V + ['a','ab','abc','b','c','abab',"''",'x1','1','12'])
def IL(): return '[%s]' % ','.join(r.choice(['0','1','2','3','-1','2']) for _ in range(r.choice([0,1,2,3,4])))
def OL(): return '[%s]' % ','.join(sorted(set(r.choice('abcdef') for _ in range(r.choice([0,1,2,3,4])))))
G = [lambda: 'member(%s,%s)' % (T(),L()), lambda: 'member(%s,%s)' % (T(),L()), lambda: 'memberchk(%s,%s)' % (T(),L()),
 lambda: 'append(%s,%s,%s)' % (L(),L(),L()), lambda: 'append(%s,%s,%s)' % (L(),L(),L()), lambda: 'append([%s,%s],%s)' % (L(),L(),L()),
 lambda: 'select(%s,%s,%s)' % (T(),L(),L()), lambda: 'select(%s,%s,%s)' % (T(),L(),L()), lambda: 'selectchk(%s,%s,%s)' % (T(),L(),L()),
 lambda: 'nth0(%s,%s,%s)' % (I(),L(),T()), lambda: 'nth1(%s,%s,%s)' % (I(),L(),T()), lambda: 'reverse(%s,%s)' % (PL(),L()),
 lambda: 'last(%s,%s)' % (L(),T()), lambda: 'permutation(%s,%s)' % (PL(),L()), lambda: 'length(%s,%s)' % (L(),I()),
 lambda: 'same_length(%s,%s)' % (L(),L()), lambda: 'maplist(=(%s),%s)' % (T(),L()), lambda: 'maplist(=,%s,%s)' % (L(),L()),
 lambda: 'maplist(append(%s),%s,%s)' % (L(),L(),L()), lambda: 'maplist(append,%s,%s,%s)' % (PL(),PL(),PL()), lambda: 'maplist(member,%s,%s)' % (PL(),PL()),
 lambda: 'maplist(select(%s),%s,%s)' % (T(),PL(),PL()), lambda: 'maplist(nth0,%s,%s,%s)' % (PL(),PL(),PL()),
 lambda: 'foldl(select,%s,%s,%s)' % (PL(),L(),L()), lambda: 'foldl([X,S0,[X|S0]]>>true,%s,%s,%s)' % (PL(),T(),L()) if False else 'foldl(append,%s,%s,%s)' % (PL(),L(),L()),
 lambda: 'include(==(%s),%s,%s)' % (T(),PL(),L()), lambda: 'exclude(\\==(%s),%s,%s)' % (T(),PL(),L()), lambda: 'include(=(%s),%s,%s)' % (T(),PL(),L()),
 lambda: 'sum_list(%s,%s)' % (IL(),I()), lambda: 'max_member(%s,%s)' % (T(),PL()), lambda: 'min_member(%s,%s)' % (T(),PL()),
 lambda: 'numlist(%s,%s,%s)' % (r.choice('0123'),r.choice('0123'),L()), lambda: 'between(%s,%s,%s)' % (r.choice('0123'),r.choice('0123'),I()),
 lambda: 'sort(%s,%s)' % (PL(),L()), lambda: 'keysort(%s,%s)' % (KL(),L()),
 lambda: 'pairs_keys_values(%s,%s,%s)' % (r.choice([L(),KL()]),L(),L()), lambda: 'pairs_keys(%s,%s)' % (KL(),L()), lambda: 'pairs_values(%s,%s)' % (KL(),L()),
 lambda: 'functor(%s,%s,%s)' % (T(),T(0),I()), lambda: 'arg(%s,g(%s,%s),%s)' % (I(),T(),T(),T()), lambda: '%s =.. %s' % (T(),L()), lambda: 'copy_term(%s,%s)' % (T(2),T()),
 lambda: 'compare(%s,%s,%s)' % (r.choice(V+['<','=','>']),T(),T()), lambda: '%s = %s' % (T(2),T(2)), lambda: '%s \\= %s' % (T(2),T(2)), lambda: 'unify_with_occurs_check(%s,%s)' % (T(2),T(2)),
 lambda: 'subsumes_term(%s,%s)' % (T(2),T(2)), lambda: 'term_variables(%s,%s)' % (T(2),L()), lambda: 'ground(%s)' % T(2),
 lambda: 'atom_length(%s,%s)' % (AT(),I()), lambda: 'atom_concat(%s,%s,%s)' % (AT(),AT(),AT()), lambda: 'sub_atom(%s,%s,%s,%s,%s)' % (r.choice(['abc','abab','a']),I(),I(),I(),AT()),
 lambda: 'atom_chars(%s,%s)' % (AT(),r.choice([L(),'[a,%s]' % AT(),'[a,b|%s]' % r.choice(V)])), lambda: 'char_code(%s,%s)' % (r.choice(V+['a','b']),r.choice(V+['97','98'])),
 lambda: 'number_codes(%s,%s)' % (r.choice(V+['1','12']),r.choice(['[0\'1,0\'2]','[0\'1]',r.choice(V)])), lambda: 'atom_codes(%s,%s)' % (AT(),r.choice(V)),
 lambda: 'findall(%s,member(%s,%s),%s)' % (T(),T(),L(),L()),
 lambda: 'bagof(%s,member(%s,%s),%s)' % (T(),T(),PL(),L()), lambda: 'setof(%s,%s^member(%s,%s),%s)' % (T(),r.choice(V),T(),PL(),L()), lambda: 'forall(member(%s,%s),%s = %s)' % (T(),PL(),T(),T()),
 lambda: 'aggregate_all(count,member(%s,%s),%s)' % (T(),PL(),I()) if False else 'once(member(%s,%s))' % (T(),L()), lambda: 'call(member(%s),%s)' % (T(),L()),
 lambda: 'list_to_ord_set(%s,%s)' % (PL(),L()), lambda: 'ord_union(%s,%s,%s)' % (OL(),OL(),L()), lambda: 'ord_subtract(%s,%s,%s)' % (OL(),OL(),L()), lambda: 'ord_memberchk(%s,%s)' % (r.choice('abc'),OL()),
 lambda: 'ord_intersection(%s,%s,%s)' % (OL(),OL(),L()), lambda: 'ord_insert(%s,%s,%s)' % (OL(),r.choice('abc'),L()) if False else 'ord_del_element(%s,%s,%s)' % (OL(),r.choice('abc'),L()),
 lambda: 'ord_add_element(%s,%s,%s)' % (OL(),r.choice('abc'),L()), lambda: '(list_to_assoc([a-%s,b-%s],S),get_assoc(%s,S,%s))' % (T(),T(),r.choice('abc'),T()),
 lambda: '(list_to_assoc([a-%s,b-%s],S),put_assoc(%s,S,%s,S1),assoc_to_list(S1,%s))' % (T(),T(),r.choice('abc'),T(),L()), lambda: '(list_to_assoc([a-%s,b-%s,c-%s],S),gen_assoc(%s,S,%s))' % (T(),T(),T(),T(0),T()),
 lambda: '(list_to_assoc([a-%s,b-%s],S),assoc_to_keys(S,%s),assoc_to_values(S,%s))' % (T(),T(),L(),L()), lambda: '(list_to_assoc([a-%s,b-%s],S),max_assoc(S,%s,%s))' % (T(),T(),T(0),T()),
 lambda: 'dif(%s,%s)' % (T(2),T(2)), lambda: 'freeze(%s,%s=%s)' % (r.choice(V),T(),T()), lambda: '%s is %s+%s' % (I(),r.choice('123'),r.choice('123'))]
one = sys.argv[3:] and sys.argv[3]
cor = os.environ.get('COR')
def W():
    v = r.choice('ABC')
    return r.choice(['dif(%s,%s)' % (v, at()), 'dif(%s,%s)' % (v, at()), 'dif(%s,%s)' % (v, T()), 'freeze(%s,%s\\==%s)' % (v, v, at()),
                     'freeze(%s,%s=%s)' % (v, r.choice('ABC'), T(0)), 'freeze(%s,(%s=%s;%s=%s))' % (v, w := r.choice('ABC'), at(), w, at()), 'freeze(%s,atom(%s))' % (v, v)])
print(':- dynamic(sol/1). :- dynamic(left/1).')
for k in range(N):
    while True:
        gs = [r.choice(G)() for _ in range(r.choice([1,1,1,2,2,3]))]
        if not one or any(one in g for g in gs): break
    if cor: gs = [W() for _ in range(r.choice([1,1,2]))] + gs
    print('q(%d,[A,B,C],(%s)).' % (k, ', '.join(gs)))
print(r'''nvs([],_).
nvs(['$v'(N)|Vs],N) :- N1 is N+1, nvs(Vs,N1).
show(T) :- copy_term(T,C,_), term_variables(C,Vs), nvs(Vs,0), writeq(C).
try(T,G) :- retractall(sol(_)), retractall(left(_)), assertz(left(6)),
    ( call(G), copy_term(T,C,_), assertz(sol(C)), retract(left(M)), M1 is M-1, assertz(left(M1)), M1 =:= 0 -> true ; true ).
err(error(type_error(T,_),_),type_error(T)) :- !.
err(error(E,_),error(E)) :- !.
err(E,E).
one(K,T,G) :- catch(( limited(try(T,G)), E = none ), E0, err(E0,E)), findall(S,sol(S),L),
    write(K), write(' '), show(E), write(' '), show(L), nl, flush_output.
run :- q(K,T,G), \+ \+ one(K,T,G), fail.
run.''')
