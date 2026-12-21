%  (2026-12-21) Floats are written with the fewest digits (15, 16 or 17;
%  fewer for subnormals) that read back as the same float -- before: 12
%  (string_of_float), so e was written 2.71828182846 and read back as
%  another number.  Exponents without leading zeros, as SWI.
:- use_module(library(lists)).
:- use_module(library(compat)).   % forall/2

w(X, A) :- with_output_to(atom(A), writeq(X)).
rt(X) :- w(X, A), atom_to_term(A, Y, _), Y == X.

:- X is e, w(X, A), A == '2.718281828459045'.
:- X is 0.1 + 0.2, w(X, A), A == '0.30000000000000004'.
:- X is 1/3, w(X, A), A == '0.3333333333333333'.
:- w(1.0, A), A == '1.0'.
:- w(-0.0, A), A == '-0.0'.
:- w(0.1, A), A == '0.1'.
:- w(100.0, A), A == '100.0'.
:- w(1.0e20, A), A == '1.0e+20'.
:- w(1.5e-7, A), A == '1.5e-7'.
:- X is 2.0 ** -1074, w(X, A), A == '5.0e-324'.
:- X is pi, w(X, A), A == '3.141592653589793'.
:- forall(member(G, [e, pi, 1/3, 2/3, 0.1+0.2, 2**0.5, 1.0e300*10, 2.0** -1074,
                     123456789012345678.0, -1.0e-300, 1.7976931348623157e308]),
          ( X is G, rt(X) )).
