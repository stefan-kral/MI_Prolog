% -*- prolog -*-
% Return forms in the interpreter (late_plans, ret_analysis in MI_Pl.mlp).  A
% static predicate has one only once its file is loaded, so the directives of
% regr_jit_return.pl are run again here, after it.

:- ensure_loaded('testing/regr_jit_return').
:- ensure_loaded('testing/jit_rerun').

directive(File, G) :-
    open(File, read, S), directives(S, Gs), close(S), member(G, Gs).
directives(S, Gs) :-
    read_term(S, T, []),
    ( T == end_of_file -> Gs = []
    ; T = (:- G), \+ jit_rerun_decl(G) -> Gs = [G|Gs1], directives(S, Gs1)
    ; directives(S, Gs) ).
fails(File, N, G) :- directive(File, G), N = 1, \+ catch(G, _, fail).

:- findall(G, directive('testing/regr_jit_return.pl', G), Gs), length(Gs, N), N > 25.
:- \+ fails('testing/regr_jit_return.pl', _, _).

% long lists, also with a garbage collection in between
:- rt_seq(2000, L), rt_rev(L, R), rt_rev(R, L2), L == L2, length(R, 2000).
:- rt_l(20000, N), N == 20000.
