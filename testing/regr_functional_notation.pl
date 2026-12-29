% -*- prolog -*-
% A name directly followed by ( is functional notation, also if it is a prefix
% operator: the arguments have a priority of at most 999.  \+(a,b->c) is a
% syntax error like f(a,b->c), and not read as \+ (a,b->c).

fn_read(S, T) :-
    F = '/tmp/mi_regr_functional_notation.tmp',
    open(F, write, O), write(O, S), write(O, ' .\n'), close(O),
    open(F, read, I), catch(read(I, T), E, true), close(I),
    ( nonvar(E) -> throw(E) ; true ).
fn_syntax(S) :- catch((fn_read(S, _), fail), error(syntax_error(_),_), true).
fn_same(S1, S2) :- fn_read(S1, T1), fn_read(S2, T2), T1 == T2.
fn_all(G, L) :- \+ ( fn_member(X, L), \+ call(G, X), write(wrong(X)), nl ).
fn_member(X, [X|_]).
fn_member(X, [_|L]) :- fn_member(X, L).
fn_pair(A=B) :- fn_same(A, B).

:- fn_all(fn_syntax, [
     '\\+(a,b->c)', '\\+(a->b)', '\\+(a;b)', '\\+(a:-b)', '\\+(a;b,c)', '\\+(a|b)', '\\+(a,b->c),d',
     'x:- \\+(a;b)', 'x:-y, \\+(a,b->c), z', '[\\+(a->b)]', 'f(\\+(a->b))', '{\\+(a->b)}', '\\+ \\+(a->b)',
     'dynamic(a:-b)', 'dynamic(a,b->c)', '?-(a:-b)', '\\(a:-b)', ':-(a:-b)', ':-(a,b->c)', '-(a:-b)', '-(a,b->c)',
     'f(a->b)', 'f(a:-b)', 'f(a,b->c)', '=(a,b:-c)', '->(a,b->c)', 'x:- -(b;c)', '- =(a;b)', '''a b''(a;b)', '''\\\\+''(a;b)',
     'x= \\+(a->b)', '[a:-b]', '[a|b:-c]', 'f(a)(b)', '(a:-b)(c)', '\\+()', 'f()', 'f(a,)' ]).

% with a space, or brackets around the argument
:- fn_all(fn_pair, [
     '\\+ (a,b->c)' = '\\+((a,b->c))', '\\+ (a->b)' = '\\+((a->b))', '- (a:-b)' = '-((a:-b))',
     '\\+(a,(b->c))' = '''\\\\+''(a,(b->c))', 'dynamic (a,b)' = 'dynamic((a,b))', ':- \\+ (a;b)' = ':-(\\+((a;b)))' ]).
:- fn_read('\\+(a,b)', T), functor(T, \+, 2).
:- fn_read('dynamic(a/1,b/2)', T), functor(T, dynamic, 2).
:- fn_read('\\+(a)', T), T == (\+ a).
:- fn_read('\\+((a;b),c)', T), T =.. [\+,(a;b),c].
:- fn_read('-(1)', T), T =.. [-,1].

% an infix operator directly before ( , and brackets after anything else
:- fn_read('a:-(b;c)', T), T == (a :- (b ; c)).
:- fn_read('a:-(b:-c)', T), T == (a :- (b :- c)).
:- fn_read('f(a)-(b;c)', T), T == f(a) - (b ; c).
:- fn_read('[a]-(b;c)', T), T == [a] - (b ; c).
:- fn_read('(a)-(b;c)', T), T == a - (b ; c).
:- fn_read('a mod(b;c)', T), T == a mod (b ; c).
:- fn_read('X=(a:-b)', T), T = (_ = (a :- b)).
:- fn_read('a,(b:-c)', T), T == (a , (b :- c)).
:- fn_read('((a:-b))', T), T == (a :- b).
:- fn_read('{(a:-b)}', T), T == {a :- b}.
:- fn_read('[(a:-b),(c;d)|(e->f)]', T), T == [(a:-b), (c;d) | (e->f)].
:- fn_read('f((a:-b),(c;d))', T), T == f((a:-b), (c;d)).
:- fn_read('\\+{a;b}', T), T == (\+ {a;b}).
