/* gcc_bench.pl -- Benchmark fuer global_cardinality/2,3

   Portabler Kern fuer SWI-Prolog (clpfd), Scryer Prolog (clpz)
   und SICStus Prolog (clpz). Nicht direkt laden: stattdessen
   den passenden Loader (run_swi.pl, run_scryer.pl, run_sicstus.pl)
   verwenden. Der Loader laedt die Constraint-Bibliothek und
   definiert cpu_ms/1 (CPU-Zeit in Millisekunden).

   Varianten:
     gcc       global_cardinality/2      (Standard-Propagation)
     gcc_value global_cardinality/3      mit [consistency(value)]
     decomp    Dekomposition: B #<==> (X #= K), sum(Bs, #=, C)

   Probleme (jeweils mit Ergebnispruefung):
     perm(N,K)    N Variablen in 1..K, jeder Wert genau N/K-mal,
                  alle Loesungen zaehlen; Soll = N!/((N/K)!^K)
     magic(N)     Magic Sequence der Laenge N, gcc mit
                  Zaehlvariablen, erste Loesung
     pigeon(N)    N+1 Variablen in 1..N, jeder Wert hoechstens
                  einmal; unloesbar, Zeit bis zum Scheitern
     matrix(N,K)  NxN-Matrix ueber 1..K, jede Zeile und Spalte
                  enthaelt jeden Wert genau N/K-mal, erste Loesung

   Aufruf:  quick.    kleine Instanzen (Funktionstest)
            main.     Standard-Suite
            large.    grosse Instanzen
            bench(Problem, Variante).   einzelner Lauf
*/

variants([gcc, gcc_value, decomp]).

quick_suite([perm(8,2), magic(10), pigeon(5), matrix(6,2)]).

%% ca. 15 s unter SWI-Prolog 9.0.4, ca. 6.5 min unter Scryer 0.10.0 (Cloud-VM)
main_suite([perm(12,3), perm(14,2),
            magic(20), magic(40),
            pigeon(7), pigeon(60),
            matrix(12,3), matrix(20,4)]).

%% mehrere Minuten
large_suite([perm(12,4), perm(16,2),
             magic(80),
             pigeon(8), pigeon(200),
             matrix(30,5)]).

%% Instanzen, bei denen Dekomposition bzw. consistency(value)
%% exponentiell suchen muessen (pigeon(8): mehrere Sekunden):
skip(pigeon(N), decomp)    :- N > 8.
skip(pigeon(N), gcc_value) :- N > 8.

quick :- quick_suite(Ps), run_suite(Ps).
main  :- main_suite(Ps),  run_suite(Ps).
large :- large_suite(Ps), run_suite(Ps).

run_suite(Ps) :-
        variants(Vs),
        header,
        run_problems(Ps, Vs).

run_problems([], _).
run_problems([P|Ps], Vs) :-
        run_variants(Vs, P),
        run_problems(Ps, Vs).

run_variants([], _).
run_variants([V|Vs], P) :-
        (   skip(P, V) ->
            format("~w~t~16|~w~t~28|~s~n", [P, V, "uebersprungen"])
        ;   bench(P, V)
        ),
        run_variants(Vs, P).

header :-
        format("~s~t~16|~s~t~28|~s~t~40|~s~t~54|~s~n",
               ["Problem", "Variante", "CPU ms", "Ergebnis", "Pruefung"]),
        format("~s~n", ["------------------------------------------------------------"]).

bench(P, V) :-
        cpu_ms(T0),
        (   solve(P, V, R0) -> R = R0 ; R = no_solution ),
        cpu_ms(T1),
        T is T1 - T0,
        (   check(P, R) -> Ok = ok ; Ok = 'FEHLER' ),
        result_text(R, RT),
        format("~w~t~16|~w~t~28|~d~t~40|~w~t~54|~w~n", [P, V, T, RT, Ok]).

result_text(count(C), C) :- !.
result_text(sol(_), solution) :- !.
result_text(R, R).

%% ------------------------------------------------------------------
%% Constraint-Varianten

post(gcc, Vs, Pairs)       :- global_cardinality(Vs, Pairs).
post(gcc_value, Vs, Pairs) :- global_cardinality(Vs, Pairs, [consistency(value)]).
post(decomp, Vs, Pairs)    :- decomp(Vs, Pairs).

decomp(Vs, Pairs) :-
        pairs_keys(Pairs, Keys),
        keys_domain(Keys, Dom),
        dom_all(Vs, Dom),
        decomp_pairs(Pairs, Vs).

dom_all([], _).
dom_all([V|Vs], Dom) :- V in Dom, dom_all(Vs, Dom).

keys_domain([K], K) :- !.
keys_domain([K|Ks], K \/ D) :- keys_domain(Ks, D).

decomp_pairs([], _).
decomp_pairs([K-C|Ps], Vs) :-
        reif_eqs(Vs, K, Bs),
        sum(Bs, #=, C),
        decomp_pairs(Ps, Vs).

reif_eqs([], _, []).
reif_eqs([V|Vs], K, [B|Bs]) :-
        B #<==> (V #= K),
        reif_eqs(Vs, K, Bs).

pairs_keys([], []).
pairs_keys([K-_|Ps], [K|Ks]) :- pairs_keys(Ps, Ks).

%% ------------------------------------------------------------------
%% Probleme

solve(perm(N,K), V, count(C)) :-
        findall(x, perm_sol(N, K, V), Xs),
        length(Xs, C).

solve(magic(N), V, sol(S)) :-
        magic(N, V, S),
        label(S), !.

solve(pigeon(N), V, sol(Xs)) :-
        N1 is N + 1,
        length(Xs, N1),
        dom_all(Xs, 1..N),
        upto(1, N, Ks),
        pigeon_pairs(Ks, Pairs),
        post(V, Xs, Pairs),
        label(Xs), !.

solve(matrix(N,K), V, sol(Rows)) :-
        matrix(N, K, V, Rows),
        append_all(Rows, Fs),
        labeling([ff], Fs), !.

perm_sol(N, K, V) :-
        length(Xs, N),
        dom_all(Xs, 1..K),
        M is N // K,
        upto(1, K, Ks),
        const_pairs(Ks, M, Pairs),
        post(V, Xs, Pairs),
        label(Xs).

magic(N, V, S) :-
        length(S, N),
        N1 is N - 1,
        dom_all(S, 0..N1),
        upto(0, N1, Is),
        zip_pairs(Is, S, Pairs),
        post(V, S, Pairs),
        sum(S, #=, N).

matrix(N, K, V, Rows) :-
        M is N // K,
        upto(1, K, Ks),
        const_pairs(Ks, M, Pairs),
        make_rows(N, N, Rows),
        append_all(Rows, Fs),
        dom_all(Fs, 1..K),
        post_all(Rows, V, Pairs),
        transpose(Rows, Cols),
        post_all(Cols, V, Pairs).

make_rows(0, _, []) :- !.
make_rows(I, N, [R|Rs]) :-
        length(R, N),
        I1 is I - 1,
        make_rows(I1, N, Rs).

post_all([], _, _).
post_all([L|Ls], V, Pairs) :-     % Paare enthalten nur Konstanten
        post(V, L, Pairs),
        post_all(Ls, V, Pairs).

const_pairs([], _, []).
const_pairs([K|Ks], M, [K-M|Ps]) :- const_pairs(Ks, M, Ps).

pigeon_pairs([], []).
pigeon_pairs([K|Ks], [K-C|Ps]) :- C in 0..1, pigeon_pairs(Ks, Ps).

zip_pairs([], [], []).
zip_pairs([I|Is], [S|Ss], [I-S|Ps]) :- zip_pairs(Is, Ss, Ps).

%% ------------------------------------------------------------------
%% Pruefungen

check(perm(N,K), count(C)) :-
        M is N // K,
        fact(N, FN), fact(M, FM),
        pow(FM, K, D),
        C =:= FN // D.
check(magic(N), sol(S)) :-
        is_magic(S, N).
check(pigeon(_), no_solution).
check(matrix(N,K), sol(Rows)) :-
        M is N // K,
        upto(1, K, Ks),
        all_balanced(Rows, Ks, M),
        transpose(Rows, Cols),
        all_balanced(Cols, Ks, M).

is_magic(S, N) :-
        length(S, N),
        N1 is N - 1,
        upto(0, N1, Is),
        magic_ok(Is, S, S).

magic_ok([], [], _).
magic_ok([I|Is], [C|Cs], S) :-
        occurrences(S, I, C),
        magic_ok(Is, Cs, S).

all_balanced([], _, _).
all_balanced([L|Ls], Ks, M) :-
        each_count(Ks, L, M),
        all_balanced(Ls, Ks, M).

each_count([], _, _).
each_count([K|Ks], L, M) :-
        occurrences(L, K, M),
        each_count(Ks, L, M).

occurrences([], _, 0).
occurrences([X|Xs], K, C) :-
        occurrences(Xs, K, C0),
        (   X =:= K -> C is C0 + 1 ; C = C0 ).

%% ------------------------------------------------------------------
%% Hilfspraedikate (bewusst selbst definiert, fuer Portabilitaet)

upto(L, H, []) :- L > H, !.
upto(L, H, [L|Ls]) :- L1 is L + 1, upto(L1, H, Ls).

fact(0, 1) :- !.
fact(N, F) :- N1 is N - 1, fact(N1, F1), F is N * F1.

pow(_, 0, 1) :- !.
pow(B, E, P) :- E1 is E - 1, pow(B, E1, P1), P is B * P1.

append_all([], []).
append_all([L|Ls], Xs) :- append(L, Ys, Xs), append_all(Ls, Ys).
