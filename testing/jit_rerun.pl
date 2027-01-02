% Differential JIT testing: consult a test file normally (its directives run
% once, output ignored by the caller), then -- optionally after mi_jit:compile_all --
% re-run every non-declaration directive and report each one's outcome.
% testing/jit_diff.sh compares the re-run without and with the JIT.

jit_rerun(File, Jit) :- jit_rerun(File, Jit, []).

% Libs: library modules to jit as well (with Jit == true), e.g. [clpz]
jit_rerun(File, Jit, Libs) :-
    consult(File),
    write('=== RERUN ==='), nl,
    (   Jit == true -> mi_jit:compile_all, jit_rerun_libs(Libs)
    ;   Jit == auto -> mi_jit:auto(2)       % compile while the directives run
    ;   true
    ),
    open(File, read, S),
    jit_rerun_loop(S),
    close(S).

jit_rerun_libs([]).
jit_rerun_libs([M|Ms]) :-
    (   catch(call(M:current_predicate(_/_)), _, fail)   % loaded by the file?
    ->  mi_jit:compile_all(M)
    ;   true
    ),
    jit_rerun_libs(Ms).

jit_rerun_loop(S) :-
    read_term(S, T, []),
    (   T == end_of_file -> true
    ;   (   T = (:- G), \+ jit_rerun_decl(G)
        ->  jit_rerun_directive(G)
        ;   true
        ),
        jit_rerun_loop(S)
    ).

jit_rerun_decl(G) :- var(G), !, fail.
jit_rerun_decl(use_module(_)).
jit_rerun_decl(use_module(_,_)).
jit_rerun_decl(ensure_loaded(_)).
jit_rerun_decl(dynamic(_)).
jit_rerun_decl(discontiguous(_)).
jit_rerun_decl(op(_,_,_)).
jit_rerun_decl(module(_,_)).
jit_rerun_decl(set_prolog_flag(_,_)).
jit_rerun_decl(initialization(_)).
jit_rerun_decl(meta_predicate(_)).

jit_rerun_directive(G) :-
    (   catch((expand_goal(G, G1), G1), E, (write('EXCEPTION: '), writeq(E), nl, fail))
    ->  write(ok), nl
    ;   write('FAILED: '), writeq(G), nl
    ).
