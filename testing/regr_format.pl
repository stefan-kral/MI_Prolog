% -*- prolog -*-
% format/1,2,3, print/1,2, with_output_to/2, term_to_atom/2, atom_to_term/3,
% =@= / \=@= (new builtins).  See also regr_format_pip.pl, regr_portray.pl.

:- use_module(library(lists)).

fa(F, Args, A) :- format(atom(A), F, Args).

% --- directives -------------------------------------------------------------
:- fa("~w and ~q", [foo('A'), 'B c'], A), A == 'foo(A) and \'B c\''.
:- fa("~a-~d-~2d-~D", [x, 42, 1234, 1234567], A), A == 'x-42-12.34-1,234,567'.
:- fa("~0d|~1d|~3d", [-5, -5, 7], A), A == '-5|-0.5|0.007'.
:- fa("~e ~4f ~g", [1.5, 2, 0.1], A), A == '1.500000e+00 2.0000 0.1'.
:- fa("~2f", [1], A), A == '1.00'.
:- fa("~8r ~16R ~16r", [255, 255, -255], A), A == '377 FF -ff'.
:- fa("~c~3c", [65, 0'x], A), A == 'Axxx'.
:- fa("~*c", [3, 0'z], A), A == zzz.
:- fa("~s and ~s", [[0'a,0'b,0'c], [d,e]], A), A == 'abc and de'.
:- fa("~p ~i~w", [p, skipped, w], A), A == 'p w'.
:- fa("~~ ~n", [], A), atom_codes(A, [0'~, 0' , 10]).
:- fa("~2n", [], A), A == '\n\n'.
:- fa("no args", [], A), A == 'no args'.
:- fa(hello, [], A), A == hello.
:- fa("~w", hello, A), A == hello.             % a non-list argument
:- fa([0'~, 0'w], [x], A), A == x.              % format as a code list
:- fa([~, w], [x], A), A == x.                  % ... as a char list
% --- columns ---------------------------------------------------------------------
:- fa("[~a~10|]", [abc], A), A == '[abc      ]'.
:- fa("[~t~a~10|]", [abc], A), A == '[      abc]'.
:- fa("[~t~a~t~11|]", [abc], A), A == '[   abc    ]'.
:- fa("~`-t~30|", [], A), atom_length(A, 30), sub_atom(A, 0, 1, _, -).
:- fa("~a~t~8+~a~t~8+~a", [ab, cd, ef], A), A == 'ab      cd      ef'.
:- fa("~t~d~6|~t~d~6+", [1, 22], A), A == '     1    22'.
:- fa("~a~n~t~a~5|", [x, y], A), A == 'x\n    y'.
% --- sinks -----------------------------------------------------------------------------
:- format(codes(C), "ab", []), C == [0'a, 0'b].
:- format(chars(C), "ab", []), C == [a, b].
:- format(codes(C, T), "ab", []), C = [0'a, 0'b|T0], T0 == T.
:- format(chars(C, [z]), "ab", []), C == [a, b, z].
% --- errors --------------------------------------------------------------------------
:- catch(fa("~a", [], _), error(domain_error(format, _), _), true).
:- catch(fa("~a", [x, y], _), error(domain_error(format, _), _), true).
:- catch(fa("~z", [x], _), error(existence_error(format_character, z), _), true).
:- catch(fa("~d", [1.0], _), error(type_error(integer, 1.0), _), true).

% --- print/1 ----------------------------------------------------------------------
:- with_output_to(atom(A), print('A b')), A == '\'A b\''.

% --- with_output_to/2 --------------------------------------------------------------
:- with_output_to(atom(A), (write(a), write(b), nl)), A == 'ab\n'.
:- with_output_to(chars(C), write(hi)), C == [h, i].
:- with_output_to(codes(C), write(hi)), C == [0'h, 0'i].
:- \+ with_output_to(atom(_), fail).
:- catch(with_output_to(atom(_), throw(oops)), oops, true).
:- with_output_to(atom(A), (member(X, [1,2,3]), write(X))), A == '1', X == 1.   % once
:- with_output_to(atom(A), (with_output_to(atom(B), write(inner)), write(outer(B)))),
   A == 'outer(inner)'.
:- catch(with_output_to(foo(_), true), error(type_error(output, foo(_)), _), true).
% the output is restored after failure / exception
:- \+ with_output_to(atom(_), fail), with_output_to(atom(A), write(x)), A == x.
:- catch(with_output_to(atom(_), throw(e)), e, true), with_output_to(atom(A), write(y)), A == y.

% --- term_to_atom/2, atom_to_term/3 --------------------------------------------------
:- term_to_atom(f(a, 'b c', [1]), A), A == 'f(a,\'b c\',[1])'.
:- term_to_atom(T, 'foo(X, Y, X)'), T = foo(A, B, C), A == C, A \== B.
:- term_to_atom(T, '- (1)'), T == -(1).
:- atom_to_term('foo(X, Y, X)', T, Bs), T = foo(A, B, A), Bs == ['X'=A, 'Y'=B].
:- catch(term_to_atom(_, _), error(instantiation_error, _), true).

% --- =@= / \=@= ---------------------------------------------------------------------
:- f(_X, _Y) =@= f(_A, _B).
:- \+ f(X, X) =@= f(_A, _B).
:- f(X, Y) =@= f(Y, X).
:- f(_X, _Y) \=@= f(A, A).
:- f(a) =@= f(a).
:- \+ f(_) =@= f(a).
:- \+ f(a) =@= f(_).
:- [X, Y, X] =@= [A, B, A], X \== A, Y \== B.          % nothing gets bound
:- g(X, f(Y), Y) =@= g(A, f(B), B), var(X), var(A).
