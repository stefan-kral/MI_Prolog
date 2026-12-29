% -*- prolog -*-
% Writing keeps what is still to be written (closing brackets, arguments) in a
% list on the heap, not on the stack: terms deep on the right (constant space)
% and on the left.  A large term goes to the stream in pieces of 64 KB.

:- use_module(library(lists)).
:- use_module(library(between)).
:- use_module(library(timeout)).

wd_file('/tmp/mi_regr_write_deep.tmp').
wd_step(f,     X, f(a,X)).
wd_step(plus,  X, a+X).
wd_step(comma, X, (a,X)).
wd_step(s,     X, s(X)).
wd_step(minus, X, -X).
wd_step(curly, X, {X}).
wd_step(list1, X, [X]).
wd_step(list2, X, [a|X]).
wd_step(list3, X, [a,b|X]).
wd_step(g,     X, g(1,X,2)).
wd_step(left,  X, X+a).
wd_step(rule,  X, (a:-X)).
wd_step(mixed, X, h([{X}],"b")).
wd_step(op,    X, - ((X:-b)*c)).
wd_term(0, _, X, X) :- !.
wd_term(N, K, X0, X) :- wd_step(K, X0, X1), !, N1 is N-1, wd_term(N1, K, X1, X).

% the text for depth 3, written out
wd_text(K, A) :- wd_term(3, K, e, T), with_output_to(atom(A), writeq(T)).
:- wd_text(f, 'f(a,f(a,f(a,e)))'), wd_text(plus, 'a+(a+(a+e))'), wd_text(comma, 'a,a,a,e'), wd_text(minus, '- - -e'),
   wd_text(curly, '{{{e}}}'), wd_text(list1, '[[[e]]]'), wd_text(list2, '[a,a,a|e]'), wd_text(g, 'g(1,g(1,g(1,e,2),2),2)'),
   wd_text(left, 'e+a+a+a'), wd_text(rule, 'a:-(a:-(a:-e))'), wd_text(op, '- ((- ((- ((e:-b)*c):-b)*c):-b)*c)').

% deep: written to a file (in pieces), read back
wd_deep(K, N) :-
    wd_term(N, K, e, T), wd_file(F),
    open(F, write, S), writeq(S, T), write(S, ' .'), nl(S), close(S),
    open(F, read, R), read(R, T2), close(R), T2 == T.
:- wd_step(K, x, _), \+ wd_deep(K, 4000), write(wrong(K)), nl -> fail ; true.

% a piece may end anywhere, also right after a prefix operator: the limit is at
% each position of the first 60 characters of T here
wd_shift(I) :- N is 65534 - I, length(L, N), maplist(=(x), L), atom_chars(A, L), wd_term(12, op, e, T), wd_file(F),
    open(F, write, S), writeq(S, t(A, T)), write(S, ' .'), nl(S), close(S),
    open(F, read, R), read(R, T2), close(R), T2 == t(A, T).
:- between(0, 60, I), \+ wd_shift(I) -> fail ; true.

% interrupted in the middle; what comes later is right again
:- wd_term(50000, mixed, e, T), open('/dev/null', write, S), time_out(( repeat, writeq(S, T), fail ), 50, R), close(S), R == time_out.
:- wd_text(mixed, 'h([{h([{h([{e}],[b])}],[b])}],[b])').
