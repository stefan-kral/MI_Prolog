%  (2026-12-21) ISO/Neumerkel conformance points, found with the PrologEx
%  expectations (testing/px):
%  - existence_error(procedure, F/N) without module in module user;
%  - current_predicate/1: type_error(predicate_indicator, PI);
%  - setup_call_cleanup/3 checks Goal and Cleanup after Setup;
%  - max/min of an integer and a float keep the type of the result;
%    X/0 zero_divisor, 0/0 undefined, 0 ** -1 and atan2(0,0) undefined;
%  - the bar as infix operator '|' (Cor.3, 1105) outside lists; xor op;
%  - write_term variable_names: instantiation vs. domain errors;
%  - DCG translation reports the leftmost error;
%  - nth0/nth1 extend a partial list.
:- use_module(library(lists)).

err(G, F) :- catch((G, fail), error(E, _), (subsumes_term(F, E) -> true ; (write(got(E)), nl, fail))).

:- err(no_such_pred_xyz, existence_error(procedure, no_such_pred_xyz/0)).
:- err(lists:no_such_pred_xyz, existence_error(procedure, lists:no_such_pred_xyz/0)).
:- err(current_predicate(elk/a), type_error(predicate_indicator, elk/a)).
:- err(current_predicate(1/_), type_error(predicate_indicator, 1/_)).
:- err(current_predicate(foo), type_error(predicate_indicator, foo)).
:- current_predicate(lists:append/_) -> true ; true.
:- \+ setup_call_cleanup(fail, _, _).
:- catch(setup_call_cleanup(throw(ex), _, _), ex, true).
:- catch(setup_call_cleanup(A = throw(ex), true, A), ex, true).
:- err(setup_call_cleanup(true, _, true), instantiation_error).
:- X is max(2.0, 3), X == 3.
:- X is min(2, 3.0), X == 2.
:- X is max(1, 1.0), X == 1.0.
:- X is max(2.5, 1.0), X == 2.5.
:- X is min(7, 3), X == 3.
:- err(_ is 10 / 0, evaluation_error(zero_divisor)).
:- err(_ is 10 / 0.0, evaluation_error(zero_divisor)).
:- err(_ is 0 / 0, evaluation_error(undefined)).
:- err(_ is 0 ** -1, evaluation_error(undefined)).
:- err(_ is 0.0 ** -1, evaluation_error(undefined)).
:- err(_ is atan2(0, 0), evaluation_error(undefined)).
:- X is 10 xor 12, X == 6.
:- X = (a|b), X = '|'(A, B), A == a, B == b.
:- atom_to_term('[(a|b)]', T, _), T = [('|'(a, b))].
:- atom_to_term('(a:-b|c)', T, _), T = (a :- '|'(b, c)).
:- catch(atom_to_term('[a|b|c]', _, _), error(syntax_error(_), _), true).
:- catch(atom_to_term('f(a|b)', _, _), error(syntax_error(_), _), true).
:- current_op(P, T, '|'), P == 1105, T == xfy.
:- phrase(([x] -> [y] | [z]), L), L == [x, y].
:- phrase(([] | [a]), [a]).
:- err(write_term(x, [variable_names(1)]), domain_error(write_option, variable_names(1))).
:- err(write_term(x, [variable_names([a|_])]), instantiation_error).
:- err(write_term(x, [variable_names([_, a])]), instantiation_error).
:- err(write_term(x, [variable_names([a, _])]), domain_error(write_option, _)).
:- err(write_term(x, [variable_names(['T'=_|non_list])]), domain_error(write_option, _)).
:- err(phrase((1, [a|_]), []), type_error(callable, 1)).
:- err(phrase(([a|_], 1), []), instantiation_error).
:- err(phrase((1, (2, [_|_], 3), 4), []), type_error(callable, 1)).
:- nth0(2, L, E), L = [_, _, E0|T], E0 == E, var(T).
:- L = [a|_], nth1(3, L, z), L = [a, _, z|_].
:- \+ nth0(1, [a], _).
:- \+ nth1(0, _, _).
% grammar rules are not goals; max_arity 255; copies keep the variable order
:- err((_ --> _), existence_error(procedure, (-->)/2)).
:- err(clause((a --> b), _), permission_error(access, private_procedure, (-->)/2)).
:- current_prolog_flag(max_arity, 255).
:- functor(T, f, 255), functor(T, f, 255).
:- err(functor(_, f, 256), representation_error(max_arity)).
:- err((functor(F, f, 255), call(F, a)), representation_error(max_arity)).
:- err((length(L, 256), _ =.. [f|L]), representation_error(max_arity)).
:- sort([f(X),X,X,f(Y),f(X),Y], L), L == [X,Y,f(X),f(Y)].
:- findall(A-B, true, [P-Q]), compare(<, P, Q).
:- copy_term(f(A,B,g(C)), f(A1,B1,g(C1))), compare(<, A1, B1), compare(<, B1, C1).
:- G = s([f(X),X,f(Y),Y]), findall(G, true, [s([f(X1),_,_,Y1])]), compare(<, X1, Y1).
% length/2 whose open end is the length itself: a plain variable is a
% resource error (Scryer), an attributed one fails (Scryer, SWI)
:- err(length(L, L), resource_error(finite_memory)).
:- \+ ( freeze(L, L = []), length(L, L) ).
:- \+ ( freeze(L, true), length([a|L], L) ).
% succ/2: a built-in (was library(ints)); functional forms fn__succ_2_io/oi
:- succ(0, X), X == 1.
:- succ(X, 1), X == 0.
:- \+ succ(_, 0).
:- B is 2^100, succ(B, S), S =:= B + 1, succ(P, B), P =:= B - 1.
:- err(succ(_, _), instantiation_error).
:- err(succ(X, X), instantiation_error).
:- err(succ(1, 1+1), type_error(integer, 1+1)).
:- err(succ(-1, _), domain_error(not_less_than_zero, -1)).
:- err(succ(_, -1), domain_error(not_less_than_zero, -1)).
:- err(succ(a, _), type_error(integer, a)).
:- err(succ(1.0, _), type_error(integer, 1.0)).
% ==/2 and \==/2 in jitted code (Jit.identical: integers without deref
% first, else plIdenticalTo) -- the same answers as interpreted
ji(A, B, R) :- ( A == B -> R = eq ; R = ne ).
jn(A, B, R) :- ( A \== B -> R = ne ; R = eq ).
ji_all :-
    B1 is 2^100, B2 is 2^100, B3 is 2^100 + 1, X = 7, T = f(Y), Y = 7,
    findall(R-S, ( member(A-B, [7-7, 7-8, B1-B2, B1-B3, 7-B1, 1-1.0, a-a, X-7, Y-7, 7-Y, Z-Z, _-_,
                                f(a)-f(a), f(1)-f(1.0)]),
                   ji(A, B, R), jn(A, B, S) ), L),
    L == [eq-eq, ne-ne, eq-eq, ne-ne, ne-ne, ne-ne, eq-eq, eq-eq, eq-eq, eq-eq, eq-eq, ne-ne,
          eq-eq, ne-ne], T == f(7).
:- ji_all.
:- mi_jit:compile_all, ji_all.

% number_codes/2, number_chars/2 (8.16.7, 8.16.8): "-", "0x" and the like are no numbers (they gave 0)
no_num(A) :- atom_codes(A, Cs), catch((number_codes(_, Cs), fail), error(syntax_error(_), _), true),
             atom_chars(A, Ch), catch((number_chars(_, Ch), fail), error(syntax_error(_), _), true).
:- no_num(-), no_num('0x'), no_num('0b'), no_num('0o'), no_num('-0x'), no_num('-+'), no_num('--1'), no_num('1_'), no_num('0X1'), no_num(' ').
num(A, N) :- atom_codes(A, Cs), number_codes(M, Cs), M == N, atom_chars(A, Ch), number_chars(K, Ch), K == N.
:- num('0', 0), num('007', 7), num('-12', -12), num(' 12', 12), num('0x1F', 31), num('-0b101', -5), num('0\'a', 97), num('-1.5', -1.5),
   num('99999999999999999999', 99999999999999999999), num('-99999999999999999999', -99999999999999999999).
