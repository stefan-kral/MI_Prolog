% Delta-debugging reducer for a differing case (runs under SWI-Prolog).
%   swipl tools/clpz_diff/reduce.pl -- CASES_FILE ID
% Repeatedly simplifies the goal (drops conjuncts, replaces subterms by an
% argument, a variable or a small integer) while SWI's and MI's results stay
% different in the same way (same "kind" on both sides).  MI runs as a
% subprocess on a one-case file with run.pl.

:- use_module(library(clpfd)).
:- use_module(library(process)).
:- use_module(library(readutil)).
:- initialization(main, main).

:- dynamic case/6, here/1.
:- prolog_load_context(directory, D), assertz(here(D)).

main :-
    current_prolog_flag(argv, Argv), append(_, [File, IdA], Argv),
    atom_number(IdA, Id),
    load_files(File, []),
    case(Id, All, Lab, Opt, G, Mode),
    run_pair(case(Id, All, Lab, Opt, G, Mode), RS, RM),
    kinds(RS, RM, K),
    format("start  SWI ~w~n       MI  ~w~n", [RS, RM]),
    reduce(case(Id, All, Lab, Opt, G, Mode), K, Min),
    Min = case(_, All1, Lab1, Opt1, G1, Mode1),
    run_pair(Min, RS1, RM1),
    with_output_to(string(S), print_case(case(0, All1, Lab1, Opt1, G1, Mode1))),
    format("~s~n  SWI ~w~n  MI  ~w~n", [S, RS1, RM1]).

print_case(C) :-
    \+ \+ ( term_variables(C, Vs), bind_names(Vs, 0),
            write_term(C, [quoted(true), ignore_ops(false), spacing(next_argument),
                           numbervars(true)]), write('.') ).

bind_names([], _).
bind_names(['$VAR'(N)|Vs], N) :- N1 is N + 1, bind_names(Vs, N1).

kinds(RS, RM, k(KS, KM)) :- kind(RS, KS), kind(RM, KM), KS \== KM.
kind(R, K) :-
    term_string(T, R),
    (   T = error(E) -> ( compound(E) -> functor(E, F, _), arg(1, E, A1), ( atomic(A1) -> K = e(F, A1) ; K = e(F) ) ; K = e(E) )
    ;   T = sols(L) -> length(L, N), K = sols(N)
    ;   functor(T, K0, _), K = K0
    ).

reduce(C, K, Min) :-
    (   candidate(C, C1), interesting(C1, K) -> reduce(C1, K, Min)
    ;   Min = C
    ).

interesting(C, K) :-
    catch(run_pair(C, RS, RM), _, fail),
    RS \== RM,
    catch(kinds(RS, RM, K1), _, fail), K1 == K.

% --- candidates -----------------------------------------------------------
candidate(case(I, A, L, O, G, M), case(I, A, L, O, G1, M)) :-
    conj_list(G, Gs),
    (   select(_, Gs, Gs1), Gs1 \== [], list_conj(Gs1, G1)
    ;   nth0(N, Gs, Gi), simpler(Gi, Gi1), replace_nth(N, Gs, Gi1, Gs2), list_conj(Gs2, G1)
    ).
candidate(case(I, A, L, O, G, M), case(I, A, L, [], G, M)) :- O \== [].

conj_list((A, B), Ls) :- !, conj_list(A, L1), conj_list(B, L2), append(L1, L2, Ls).
conj_list(G, [G]).
list_conj([G], G) :- !.
list_conj([G|Gs], (G, C)) :- list_conj(Gs, C).
replace_nth(0, [_|T], X, [X|T]) :- !.
replace_nth(N, [H|T], X, [H|T1]) :- N1 is N - 1, replace_nth(N1, T, X, T1).

% simpler(T, T1): one step, anywhere inside T
simpler(T, T1) :- compound(T), T =.. [F|As], \+ protected(F, As),
    (   arg_simpler(T, T1)
    ;   nth0(N, As, A), simpler(A, A1), replace_nth(N, As, A1, As1), T1 =.. [F|As1]
    ).
arg_simpler(T, A) :- arith(T), arg(_, T, A), \+ is_list(A).
arg_simpler(T, S) :- arith(T), \+ small(T), member(S, [0, 1, -1]).
arg_simpler(X in D, X in D1) :- dom_simpler(D, D1).
dom_simpler(D1 \/ _, D1).
dom_simpler(_ \/ D2, D2).
dom_simpler(L..H, L1..H) :- integer(L), integer(H), L < H, L1 is L + 1.
dom_simpler(L..H, L..H1) :- integer(L), integer(H), L < H, H1 is H - 1.

protected(in, _).
small(T) :- integer(T), T >= -1, T =< 1.
arith(T) :- compound(T), functor(T, F, N), memberchk(F/N, [(+)/2, (-)/2, (*)/2, (-)/1, abs/1, min/2, max/2,
             mod/2, rem/2, (//)/2, div/2, (^)/2]).

% --- running --------------------------------------------------------------
run_pair(case(_, A, L, O, G, M), RS, RM) :-
    tmp_file(cz, F0), atom_concat(F0, '.pl', F),
    with_output_to(string(Str), print_case(case(0, A, L, O, G, M))),
    setup_call_cleanup(open(F, write, S2), format(S2, "~s~n", [Str]), close(S2)),
    run_swi(F, RS), run_mi(F, RM), delete_file(F).

run_swi(F, R) :- run_sys('/usr/bin/swipl', ['-q', '-g', G, '-t', halt], F, swi, G, R).
run_mi(F, R)  :-
    here(D),
    atom_concat(D, '/../../MI_Pl.opt', MI),
    run_sys(MI, ['-noinfo', '-nologo', '--goal', G], F, mi, G, R).
run_sys(Exe, Args, F, Sys, G, R) :-
    here(D),
    atom_concat(D, '/run.pl', Run),
    (   Sys == swi -> Lib = clpfd, Extra = '' ; Lib = clpz, Extra = 'use_module(library(lists)), ' ),
    format(atom(G), "use_module(library(~w)), ~wconsult('~w'), consult('~w'), run_all, halt", [Lib, Extra, F, Run]),
    process_create(path(timeout), ['10', Exe|Args], [stdout(pipe(Out)), stderr(null), stdin(null), process(P)]),
    read_string(Out, _, S), close(Out), process_wait(P, _),
    (   sub_string(S, B, _, _, "0: ") -> sub_string(S, B, _, 0, S1), split_string(S1, "\n", "", [L|_]),
        sub_string(L, 3, _, 0, R)
    ;   R = "timeout"
    ).
