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
```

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
