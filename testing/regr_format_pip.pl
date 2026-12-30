% -*- prolog -*-
% format/2,3 as in PIP 0110 (Prolog Implementers Forum, "Formatted output"):
% arguments of the numeric directives are expressions, ~k ~W ~E ~F ~G, ~Ns,
% ~r without a radix, and the errors.

f(F, Args, X) :- format(atom(A), F, Args), ( A == X -> true ; write(user_error, A), nl(user_error), fail ).
e(F, Args, E) :- catch((format(atom(_), F, Args), fail), error(E0, _), true), E0 = E, !.

% --- terms ----------------------------------------------------------------------
:- f("~k", [(:- a)], ':-(a)').
:- f("~k", ['A'+'B'], '+(\'A\',\'B\')').
:- f("~k", ['$VAR'(1)], '\'$VAR\'(1)').
:- f("~W", [a+'B', []], 'a+B').
:- f("~W", [a+'B', [quoted(true)]], 'a+\'B\'').
:- f("~W~a", [a+'B', [quoted(true), ignore_ops(true)], x], '+(a,\'B\')x').
:- f("~W", [f(X, Y), [variable_names(['X'=X, 'Y'=Y])]], 'f(X,Y)').
:- e("~W", [a], domain_error(format, _)).
:- e("~W", [a, _], instantiation_error).
:- e("~W", [a, [foo]], domain_error(write_option, foo)).

% --- expressions, also for the numeric argument ------------------------------------
:- f("~d ~D ~2d", [1+2, 1234567*2, 10*10], '3 2,469,134 1.00').
:- f("~36r ~16R", [36*36*36-1, 0xfe+1], 'zzz FF').
:- f("~f ~2f ~e", [1+1.0, 1/4, 1+1], '2.000000 0.25 2.000000e+00').
:- f("~*c~*d", [3+5, 0'A, 2-1, 123], 'AAAAAAAA12.3').
:- f("~c", [60+5], 'A').
:- f("~a~*i~a", [a, 1+2, b, c], ac).
:- f("~*a", [1+2, abc], abc).

% --- numbers --------------------------------------------------------------------------
:- f("~r ~R", [16, 255], '20 377').
:- f("~E ~3E ~0E", [1.333333, 1.333333, 1.333333], '1.333333E+00 1.333E+00 1E+00').
:- f("~G ~2G ~G", [0.00000123, 0.39265e+3, 0.39265e+3], '1.23E-06 3.9E+02 392.65').
:- f("~F ~1F", [1.5, 2], '1.500000 2.0').
:- X is 10^30+1, f("~2f ~0f", [X, -X],
                   '1000000000000000000000000000001.00 -1000000000000000000000000000001').
:- X is 10^30, f("~2e", [X], '1.00e+30').

% --- ~Ns: exactly N characters ----------------------------------------------------------
:- f("~3s|~0s|~6s|~s", ["ABCDEF", "ABC", "ABC", abc], 'ABC||ABC   |abc').
:- f("~*s|~4s|", [2, [0'x, 0'y, 0'z], ""], 'xy|    |').
:- atom_codes(A, [0xe4, 0x20ac, 0x1f600, 0'x]), atom_codes(B, [0xe4, 0x20ac, 0x1f600]),
   format(atom(C), "~3s", [A]), C == B,
   format(atom(D), "~6s", [A]), atom_length(D, 6).

% --- a number that a directive does not need ------------------------------------------------
:- f("~3~~3w~3q~3a", [a, 'B', c], '~a\'B\'c').
:- f("x~3Ny~0n", [], 'x\ny').

% --- errors: of the arguments ----------------------------------------------------------------
:- e("~a", [_], instantiation_error).
:- e("~a", [foo(bar)], type_error(atom, foo(bar))).
:- e("~a", [[a,b]], type_error(atom, [a,b])).
:- e("~c", [_], instantiation_error).
:- e("~c", [a], type_error(evaluable, a/0)).
:- e("~c", [-1], representation_error(character_code)).
:- e("~c", [0x110000], representation_error(character_code)).
:- e("~s", [_], instantiation_error).
:- e("~s", [[0'a|_]], instantiation_error).
:- e("~s", [42], type_error(text, 42)).
:- e("~d", [_], instantiation_error).
:- e("~d", [1.0], type_error(integer, 1.0)).
:- e("~d", [a], type_error(evaluable, a/0)).
:- e("~8r", [1.0], type_error(integer, 1.0)).
:- e("~e", [_], instantiation_error).
:- e("~*c", [_, 65], instantiation_error).
:- e("~*c", [foo, 65], type_error(evaluable, foo/0)).
:- e("~*c", [1.0, 65], type_error(integer, 1.0)).
:- e("~*c", [-1, 65], domain_error(not_less_than_zero, -1)).
% ... of the list, and of the format string
:- e("~d", _, instantiation_error).
:- e("~d", [42|_], instantiation_error).
:- e("~d", [42|a], type_error(list, [42|a])).
:- e(_, [], instantiation_error).
:- e(42, [42], type_error(text, 42)).
:- e("~a ~a", [x], domain_error(format, _)).
:- e("abc", [x], domain_error(format, _)).
:- e("~*c", [2], domain_error(format, _)).
:- e("abc~", [], domain_error(format, _)).
:- e("~3", [], domain_error(format, _)).
:- e("~99999999999999999999c", [65], domain_error(format, _)).
:- e("~0r", [16], domain_error(radix, 0)).
:- e("~37R", [16], domain_error(radix, 37)).
:- e("~z", [a], existence_error(format_character, z)).
% nothing is written then
:- with_output_to(atom(A), catch(format("abc ~d", [x]), error(_, _), true)), A == ''.

% --- as before: a number for ~a, a term that is no list ----------------------------------------
:- f("~a ~a", [42, 1.5], '42 1.5').
:- f("~d", 42, '42').
