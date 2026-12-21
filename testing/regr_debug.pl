% library(debug), from Scryer Prolog (2026-12-18): * Goal generalizes the
% goal away, $ Goal traces the ports call/exit/redo/fail (procedure-box
% model), $- Goal portrays exceptions.  Also:
% op/3 in a module's export list (declared globally at once).
:- use_module(library(debug)).
:- use_module(library(lists)).
rd_p(X) :- * X > 5, member(X, [1, 2]), $ rd_q(X).
% (not rd_q(1). rd_q(2).: called during the load, first-argument indexing
% makes rd_q(1) deterministic -- no redo/fail ports to check)
rd_q(X) :- X = 1.
rd_q(X) :- X = 2.
rd_r(X) :- $- atom_length(X, _).
:- current_op(950, fy, *), current_op(900, fx, $), current_op(900, fx, $-).
:- with_output_to(atom(A), findall(X, rd_p(X), L)), L == [1, 2],
   A == 'call:user:rd_q(1).\nexit:user:rd_q(1).\nredo:user:rd_q(1).\nfail:user:rd_q(1).\ncall:user:rd_q(2).\nexit:user:rd_q(2).\n'.
:- with_output_to(atom(A), catch(rd_r(_), E, true)), E = error(instantiation_error, _),
   atom_concat('exception:error(instantiation_error,', _, A).
:- * fail.
:- T = (* a), T = *(a).
