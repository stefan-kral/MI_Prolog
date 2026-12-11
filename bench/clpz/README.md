# clpz benchmarks

    sh bench/clpz/run.sh                 # both benchmarks, modes plain/user/clpz
    sh bench/clpz/run.sh examples        # only the example programs
    MODES="plain clpz" sh bench/clpz/run.sh

| File | Content |
|---|---|
| `examples_bench.pl` | Workloads built from the triska/clpz example programs in `testing/clpz_examples/`. Every workload checks its answer. |
| `clpzb.pl` | Micro benchmark: queens ff N=40..80, all 352 9-queens, SEND+MORE ×200, sudoku ×5. It has its own `queens`/`puzzle`/`sudoku` and so runs in its own process. |
| `run.sh` | Runs each benchmark once per mode, each in its own process, and prints a table. |

The three modes:

* `plain` runs interpreted.
* `user` runs `jit_all`.
* `clpz` runs `jit_all` and then `clpz:jit_all`.

Times are CPU milliseconds from `statistics(runtime)`. MI has no inference
counter, so only time is measured.

## Reference numbers (2026-12-11, 2-core cloud VM)

The SWI column is SWI-Prolog 9.0.4 with `library(clpfd)`. It was run with a
shim `library(clpz)` that re-exports clpfd and an empty `library(compat)`.

| examples | MI plain | MI user | MI clpz | SWI |
|---|---:|---:|---:|---:|
| factorial | 562 | 532 | 273 | 269 |
| sendmory | 155 | 159 | 80 | 75 |
| queens_ff | 3297 | 3367 | 2352 | 309 |
| queens8_all | 70 | 72 | 53 | 36 |
| sudoku | 513 | 523 | 317 | 94 |
| magic_square3 | 133 | 129 | 72 | 71 |
| magic_square4 | 16 | 16 | 11 | 8 |
| magic_hexagon | 3770 | 3874 | 1872 | 1876 |
| knight6_ff | 168 | 171 | 102 | 59 |
| knight8 | 566 | 542 | 367 | 150 |
| tasks | 2966 | 2851 | 1898 | 363 |

| clpzb | MI plain | MI user | MI clpz | SWI |
|---|---:|---:|---:|---:|
| queens_ff | 5665 | 5350 | 3928 | 567 |
| queens_all | 358 | 369 | 209 | 162 |
| sendmore | 308 | 312 | 177 | 192 |
| sudoku | 1126 | 1073 | 672 | 268 |

With clpz jitted, MI is on par with SWI for factorial, sendmore, magic squares
and the magic hexagon. The largest gaps are queens_ff (7–11×), tasks (5×) and
sudoku (2.5–3.5×).

The old `/tmp/cw/clpzb.txt` (2026-12-05) showed much lower times, for example
214 ms for queens_ff. Those were not reproducible: a build of the 2026-12-05
code (01a7fcd) gives the same times as today. So there is no regression.

## Known issue

`n_tour(8, Ts), append(Ts, Vs), labeling([ff], Vs)` does not finish in MI
within 240 s. SWI takes 0.2 s. The 8×8 tour is therefore benchmarked with
plain labeling (`knight8`). The 6×6 ff tour matches SWI.
