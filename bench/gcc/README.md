# gcc_bench: Benchmark fuer global_cardinality/2,3 (CLP(FD) / CLP(Z))

Vergleicht drei Formulierungen desselben Constraints:

| Variante    | Formulierung                                              |
|-------------|-----------------------------------------------------------|
| `gcc`       | `global_cardinality(Vs, Pairs)`                           |
| `gcc_value` | `global_cardinality(Vs, Pairs, [consistency(value)])`     |
| `decomp`    | `B #<==> (X #= K)` je Variable/Wert, `sum(Bs, #=, C)`     |

Probleme (jedes Ergebnis wird geprueft):

- `perm(N,K)`: alle Folgen der Laenge N ueber 1..K, jeder Wert genau N/K-mal. Soll = N!/((N/K)!^K). Misst Propagation bei voller Aufzaehlung.
- `magic(N)`: Magic Sequence, gcc mit *Zaehlvariablen*, erste Loesung.
- `pigeon(N)`: N+1 Variablen in 1..N, jeder Wert hoechstens einmal. Unloesbar; nur der flussbasierte gcc erkennt das ohne Suche.
- `matrix(N,K)`: NxN-Matrix, jede Zeile und Spalte ausbalanciert (viele interagierende gcc), erste Loesung mit `ff`.

## Aufruf

```
swipl -g main -t halt run_swi.pl                 # SWI-Prolog, library(clpfd)
scryer-prolog -g main -g halt run_scryer.pl      # Scryer Prolog, library(clpz)
sicstus -l run_sicstus.pl                        # SICStus + clpz, dann ?- main.
./MI_Pl.opt --goal "['bench/gcc/run_mi'], main, halt"                         # MI_Prolog, library(clpz)
./MI_Pl.opt --goal "['bench/gcc/run_mi'], mi_jit:compile_all, mi_jit:compile_all(clpz), main, halt"  # ... jitted
```

(`run_mi.pl` laedt `gcc_bench.pl` mit Endung: MIs `ensure_loaded/1` haengt
kein `.pl` an.  Aus dem Repository-Verzeichnis aufrufen, oder den Pfad in
`run_mi.pl` anpassen.)

`quick` (Funktionstest, Sekunden), `main` (Standard), `large` (mehrere Minuten unter SWI; unter Scryer deutlich laenger),
oder einzeln: `?- bench(magic(60), gcc).`

Der Kern `gcc_bench.pl` ist reines ASCII und ohne Dialekt-Spezifika; die Loader laden die Bibliothek und definieren `cpu_ms/1`.

## Messung (Cloud-VM, 2 Kerne, CPU-ms)

| Problem      | Variante  | SWI 9.0.4 clpfd | Scryer 0.10.0 clpz |
|--------------|-----------|----------------:|-------------------:|
| perm(12,3)   | gcc       |  4407 |  29043 |
|              | gcc_value |   706 |  14404 |
|              | decomp    |  2387 | 222870 |
| perm(14,2)   | gcc       |   455 |   3010 |
|              | gcc_value |    60 |   1642 |
|              | decomp    |   253 |  22198 |
| magic(20)    | gcc       |   144 |   1017 |
|              | gcc_value |    40 |    441 |
|              | decomp    |   152 |   3770 |
| magic(40)    | gcc       |  1564 |   8151 |
|              | gcc_value |   531 |   2152 |
|              | decomp    |  1464 |  26340 |
| pigeon(7)    | gcc       |     1 |      2 |
|              | gcc_value |   240 |   4826 |
|              | decomp    |   644 |  39181 |
| pigeon(60)   | gcc       |    50 |    276 |
| matrix(12,3) | gcc       |   137 |    335 |
|              | gcc_value |    10 |     52 |
|              | decomp    |    49 |    827 |
| matrix(20,4) | gcc       |   770 |   2671 |
|              | gcc_value |    66 |    250 |
|              | decomp    |   220 |   3211 |

SICStus wurde nicht getestet (keine Lizenz in der Testumgebung).

## Messung mit MI_Prolog (2026-12-13, Cloud-VM, 2 Kerne, CPU-ms)

`main`; SWI 9.0.4 und Scryer (Commit 47f2c4e, neuer als 0.10.0) auf
derselben Maschine.  MI-JIT: nach `mi_jit:compile_all, mi_jit:compile_all(clpz)`, mit
`global_cardinality` in OCaml (gcc_check: `gcc_vs_scan/4`, gcc_global:
`gcc_prune/3`, library(xclpz)).

| Problem      | Variante  |  SWI | Scryer | MI-JIT |
|--------------|-----------|-----:|-------:|-------:|
| perm(12,3)   | gcc       | 5195 |  23068 |    847 |
|              | gcc_value |  884 |   8224 |    556 |
|              | decomp    | 2718 |  25049 |    908 |
| perm(14,2)   | gcc       |  505 |   2359 |     82 |
|              | gcc_value |   59 |    755 |     41 |
|              | decomp    |  306 |   2499 |     94 |
| magic(20)    | gcc       |  171 |    753 |     70 |
|              | gcc_value |   45 |    162 |     50 |
|              | decomp    |  173 |    909 |    141 |
| magic(40)    | gcc       | 1579 |   7809 |    673 |
|              | gcc_value |  495 |   1703 |    557 |
|              | decomp    | 1728 |   8769 |    980 |
| pigeon(7)    | gcc       |    1 |      2 |      0 |
|              | gcc_value |  302 |   2964 |    324 |
|              | decomp    |  717 |   5852 |    239 |
| pigeon(60)   | gcc       |   49 |    289 |      7 |
| matrix(12,3) | gcc       |  138 |    378 |     16 |
|              | gcc_value |   11 |     44 |     10 |
|              | decomp    |   46 |    242 |     52 |
| matrix(20,4) | gcc       |  760 |   2969 |    119 |
|              | gcc_value |   70 |    223 |     95 |
|              | decomp    |  244 |   1169 |    308 |

Die Maschine schwankte an diesem Tag stark (derselbe Lauf bis Faktor 2).

Mit diesem Benchmark gefunden und behoben: `labeling([ff], ...)` brach
Gleichstaende am falschen Ende auf (`list_vars/2` lieferte die Variablen
verkehrt herum; matrix(20,4) dauerte Minuten), und `findall/3` lief auf
einer Kopie des Goals, in der `global_cardinality/3` mit
`consistency(value)` verloren ging.

`bench/clpz/examples_bench.pl` enthaelt fuenf Workloads daraus
(`gcc_perm14`, `gcc_magic40`, `gcc_matrix20`, `gccv_magic40`,
`gccd_perm14`; Aufruf ueber `bench/clpz/compare.sh examples`).
