% -*- prolog -*-
% The hook user:portray/1: print/1,2, ~p of format/2,3, write_term with
% portrayed(true), print_to_atom/2 and its like.

:- use_module(library(lists)).
:- use_module(library(termio)).

p(T, X) :- with_output_to(atom(A), print(T)), same(A, X),
           format(atom(B), "~p", [T]), same(B, X),
           print_to_atom(C, T), same(C, X).
same(A, X) :- ( A == X -> true ; write(user_error, A), nl(user_error), fail ).

% not defined: as writeq
:- p(f('A', "x y", 1.5, foo), 'f(\'A\',"x y",1.5,foo)').

portray(foo) :- write(foofoo).
portray(X) :- float(X), Y is truncate(X), print(Y).
portray(secret(_)) :- write('<...>').
portray(neg(X)) :- write(-), write(X).
portray(wrap(X)) :- write('{'), print(X), write('}').
portray(noise(_)) :- write(garbage), fail.
portray(empty(_)).
portray(bind(X)) :- X = 1, write(b).
portray(two(_)) :- write(1).
portray(two(_)) :- write(2).
portray(var(X)) :- print(X).
portray(bad(_)) :- write(x), throw(oops).
portray(sink(X)) :- format(atom(A), "~p", [X]), write(s(A)).
portray(line(X)) :- format("~p~t~8+", [X]).
portray(long(N)) :- long(N).

:- p(foo, foofoo).
:- p(3.14, '3').
:- p(a(foo,b(c(foo,3.14))), 'a(foofoo,b(c(foofoo,3)))').
:- p([foo,secret(k)|foo], '[foofoo,<...>|foofoo]').
:- p({foo}, '{foofoo}').
:- p(foo+foo*foo, 'foofoo+foofoo*foofoo').
:- p("abc", '"abc"').
% a space where two tokens would become one
:- p(1-neg(2), '1- -2').
:- p(- foo, '-foofoo').
% portray/1 calls print/1 in turn; ~p inside a sink; columns
:- p(wrap(wrap(f(wrap(foo)))), '{{f({foofoo})}}').
:- p(sink(wrap(foo)), 's({foofoo})').
:- p(f(line(foo)), 'f(foofoo  )').
% output of a call that fails does not count; no output; only the first solution
:- p(noise(foo), 'noise(foofoo)').
:- p(f(empty(1),two(1)), 'f(,1)').
% bindings are undone; the names of variables are those of the whole term
:- p(f(bind(X)), 'f(b)'), var(X).
:- p(f(X,Y,var(Y),X,var(_)), 'f(_A,_B,_B,_A,_C)').
% exceptions pass; nothing is left behind
:- current_output(S), catch(print(f(foo,bad(1))), E, true), E == oops, current_output(S).
:- findall(S, current_stream(S), Ss), length(Ss, N), N =< 4.
% deep nesting, many subterms
n(0, foo) :- !.
n(N, wrap(T)) :- N1 is N-1, n(N1, T).
:- n(2000, T), format(atom(A), "~p", [T]), atom_length(A, 4006).
:- length(L, 20000), maplist(=(foo), L), format(atom(A), "~p", [L]), atom_length(A, 140001).
% a text longer than the buffers
long(0) :- !.
long(N) :- write(abcdefghij), N1 is N-1, long(N1).
:- format(atom(A), "~p", [f(long(20000),foo,long(1),long(20000))]),
   atom_length(A, N), N =:= 2+200000+1+6+1+10+1+200000+1, sub_atom(A, 200002, 20, _, S),
   same(S, ',foofoo,abcdefghij,a').
% who asks portray/1 and who does not
:- with_output_to(atom(A), (write(foo), writeq(foo), write_canonical(foo))), A == foofoofoo.
:- with_output_to(atom(A), write_term(f(foo), [])), A == 'f(foo)'.
:- with_output_to(atom(A), write_term(f(foo), [portrayed(true)])), A == 'f(foofoo)'.
:- format(atom(A), "~W", [f(foo), [portrayed(true)]]), A == 'f(foofoo)'.
:- with_output_to(atom(A), (current_output(S), print(S, foo))), A == foofoo.
:- print_to_chars(Cs, foo), atom_chars(A, Cs), A == foofoo.
:- write_term_to_atom(A, f(foo), [portrayed(true)]), A == 'f(foofoo)'.
