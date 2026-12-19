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
% illarg/3 with an argument number beyond int: Z.Overflow
:- catch(illarg(type(integer), foo(a), 123456789012345678901234567890),
         error(type_error(integer, foo(a)), _), true).
% the same for gen_nat1/1 and n/1: they began with 0
:- use_module(library(between)).
:- once(gen_nat1(X)), X == 1.
:- once(ints:n(X)), X == 1.
