% -*- prolog -*-
% Differential-test driver for the bench/ suite (see diff_check.sh).
%
% Load this alongside one (sanitized) bench program, then call `run`: it executes
% that program's benchmark/2 on data/1 and prints exactly one line
%
%     RESULT:<canonical term>
%
% which diff_check.sh captures and compares across engines (MI-Prolog, SWI,
% Scryer). The term is canonicalised so unbound variables print identically in
% every engine (v0,v1,... in first-occurrence order) -- we roll our own instead
% of numbervars/3, which Scryer does not provide as a builtin.
%
% Deliberately minimal: it imports no libraries, because several of the old
% Van-Roy programs define their own member/append/... and a global import would
% clash. diff_check.sh instead injects library(lists) / a name/2 shim per file,
% only where that file defines none of its own.

:- set_prolog_flag(double_quotes, codes).

run :-
    ( catch((data(D), ( benchmark(D, Out) -> R0 = Out ; R0 = '$failed' )),
            E, R0 = '$error'(E))
    -> true
    ;  R0 = '$nosol' ),
    copy_term(R0, R),
    canon(R, 0, _),
    write('RESULT:'), writeq(R), nl.

canon(T, N0, N) :-
    ( var(T)      -> number_codes(N0, Ds), atom_codes(A, [0'v|Ds]), T = A, N is N0+1
    ; compound(T) -> T =.. [_|Args], canon_list(Args, N0, N)
    ;                N = N0 ).
canon_list([], N, N).
canon_list([X|Xs], N0, N) :- canon(X, N0, N1), canon_list(Xs, N1, N).

% Timed mode (see bench_time.sh): run benchmark/2 N times failure-driven, then
% print DONE. N=0 loads everything and returns immediately (the load baseline).
runN(N) :- loopN(N), write('DONE'), nl.
loopN(N) :- ( N =< 0 -> true
            ; ( data(D), benchmark(D, _) -> true ; true ), N1 is N - 1, loopN(N1) ).
