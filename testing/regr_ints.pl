% library(ints), library(types): found by random calls (2026-12-20)
:- use_module(library(ints)).
:- use_module(library(types)).
:- use_module(library(answer_sequences)).
% aux__gen_nat started at 0 whatever ~start said: n_log2(N, X) with N
% unbound called Z.log2 0 (Invalid_argument, outside catch a crash)
:- once(n_log2(N, 3)), N == 8.
:- once(n_log2up(N, 3)), N == 5.
:- findall(N, limit(4, n_log2(N, _)), Ns), Ns == [1,2,3,4].
:- findall(K, limit(3, n0_factorial(K, _)), Ks), Ks == [0,1,2].
% illarg/3 with an argument number beyond int: Z.Overflow (there is no such
% argument: the culprit is a variable)
:- catch((illarg(type(integer), foo(a), 123456789012345678901234567890), fail),
         error(E, _), true), E == instantiation_error.
% the same for gen_nat1/1 and n/1: they began with 0
:- use_module(library(between)).
:- once(gen_nat1(X)), X == 1.
:- once(ints:n(X)), X == 1.
% flag max_integer_size (2026-12-20): one arithmetic step may not make an
% integer beyond it; GMP would end the process when its allocation fails
:- current_prolog_flag(max_integer_size, S), S == 1000000.
:- catch(set_prolog_flag(max_integer_size, 127), error(domain_error(flag_value, _), _), true).
:- current_prolog_flag(max_integer_size, S), set_prolog_flag(max_integer_size, 128), set_prolog_flag(max_integer_size, S).
rmi_sq(X, X, 0) :- !.
rmi_sq(X, Y, N) :- X1 is X*X, N1 is N-1, rmi_sq(X1, Y, N1).
:- current_prolog_flag(max_integer_size, S),
   set_prolog_flag(max_integer_size, 1000),
   catch(rmi_sq(3, _, 20), error(resource_error(memory), max_integer_size), true),
   catch(_ is 2^9000, error(resource_error(memory), max_integer_size), true),
   catch(_ is 1 << 9000, error(resource_error(memory), max_integer_size), true),
   X is 2^7000, X > 0, Y is 1 << 7000, X =:= Y,
   catch(n0_factorial(2000, _), error(resource_error(memory), max_integer_size), true),
   catch(n0_n0_binomial(100000, 50000, _), error(resource_error(memory), max_integer_size), true),
   n0_n0_binomial(100000, 99999, B), B =:= 100000,
   set_prolog_flag(max_integer_size, S).
:- current_prolog_flag(max_integer_size, S),
   set_prolog_flag(max_integer_size, unbounded),
   current_prolog_flag(max_integer_size, V), V == unbounded,
   set_prolog_flag(max_integer_size, S).
:- catch(set_prolog_flag(max_integer_size, 0), error(domain_error(flag_value, _), _), true).
:- catch(_ is 3^(10^10), error(resource_error(memory), max_integer_size), true).
:- catch(n0_factorial(1000000000, _), error(resource_error(memory), max_integer_size), true).
% + and - check their result too (2026-12-20): with 128 bytes = 1024 bits
rmi_dbl(X, N) :- X1 is X+X, N1 is N+1, rmi_dbl(X1, N1).
:- current_prolog_flag(max_integer_size, S),
   set_prolog_flag(max_integer_size, 128),
   catch(rmi_dbl(1, 0), error(resource_error(memory), max_integer_size), true),
   catch(rmi_dbl(-1, 0), error(resource_error(memory), max_integer_size), true),
   X is 2^1023, Y is 1 << 1023, X =:= Y,
   catch(_ is 2^1024, error(resource_error(memory), max_integer_size), true),
   catch(_ is 1 << 1024, error(resource_error(memory), max_integer_size), true),
   A is 2^512, B is 2^511, _ is A*B,
   catch(_ is A*A, error(resource_error(memory), max_integer_size), true),
   catch(_ is X+X, error(resource_error(memory), max_integer_size), true),
   catch(_ is -X-X, error(resource_error(memory), max_integer_size), true),
   C is X - 1 + X, C >> 1023 =:= 1, C mod 2 =:= 1,
   set_prolog_flag(max_integer_size, S).

% z_succ/2, z_pred/2: succ/2 on all integers, both directions; functional
% forms z_succ(+,-), z_succ(-,+), z_pred(+,-), z_pred(-,+) (jitted below)
zs_up(X, R)   :- z_succ(X, Y), R = Y.
zs_down(Y, R) :- z_succ(X, Y), R = X.
zp_down(X, R) :- z_pred(X, Y), R = Y.
zp_up(Y, R)   :- z_pred(X, Y), R = X.
zs_all :-
    z_succ(-1, A), A == 0, z_succ(B, -5), B == -6,
    z_pred(0, C), C == -1, z_pred(D, -5), D == -4,
    z_succ(3, 4), \+ z_succ(3, 5), z_pred(4, 3),
    E is -(2^100), z_succ(E, F), F =:= E + 1,
    catch((z_succ(_, _), fail), error(instantiation_error, _), true),
    catch((z_succ(a, _), fail), error(type_error(integer, a), _), true),
    catch((z_pred(_, 1.0), fail), error(type_error(integer, 1.0), _), true),
    zs_up(-8, G), G == -7, zs_down(-8, H), H == -9,
    zp_down(-8, I), I == -9, zp_up(-8, J), J == -7.
:- zs_all.
:- mi_jit:compile_all, zs_all.
% both bounds wrong: the error is that of the lower one
:- catch((between(a, b, _), fail), error(E, _), true), E == type_error(integer, a).
:- catch((between(_, b, _), fail), error(E, _), true), E == instantiation_error.
