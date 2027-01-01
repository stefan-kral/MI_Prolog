# clpz benchmarks

    sh bench/clpz/run.sh                 # both benchmarks, modes plain/user/clpz
    sh bench/clpz/run.sh examples        # only the example programs
    MODES="plain clpz" sh bench/clpz/run.sh

| File | Content |
|---|---|
| `examples_bench.pl` | Workloads built from the example programs in `testing/clpz_examples/` (triska/clpz, plus `assign.pl`). Every workload checks its answer. |
| `clpzb.pl` | Micro benchmark: queens ff N=40..80, all 352 9-queens, SEND+MORE ×200, sudoku ×5. It has its own `queens`/`puzzle`/`sudoku` and so runs in its own process. |
| `run.sh` | Runs each benchmark once per mode, each in its own process, and prints a table. |

The three modes:

* `plain` runs interpreted.
* `user` runs `mi_jit:compile_all`.
* `clpz` runs `mi_jit:compile_all` and then `mi_jit:compile_all(clpz)`.

Times are CPU milliseconds from `statistics(runtime)`. MI has no inference
counter, so only time is measured.

## Reference numbers (2026-12-11, 2-core cloud VM, noisy: ±10–20 %)

The SWI column is SWI-Prolog 9.0.4 with `library(clpfd)`. It was run with a
shim `library(clpz)` that re-exports clpfd and an empty `library(compat)`.
Measured after the occurs-check exemptions for fresh variables and
`get_mutable_arg/3` / `update_mutable_arg/3` (see below).

| examples | MI plain | MI user | MI clpz | SWI |
|---|---:|---:|---:|---:|
| factorial | 531 | 810 | 246 | 269 |
| sendmory | 154 | 148 | 65 | 75 |
| queens_ff | 1071 | 1045 | 550 | 309 |
| queens8_all | 58 | 84 | 27 | 36 |
| sudoku | 482 | 775 | 256 | 94 |
| magic_square3 | 139 | 181 | 54 | 71 |
| magic_square4 | 19 | 19 | 6 | 8 |
| magic_hexagon | 3220 | 3676 | 1259 | 1876 |
| knight6_ff | 142 | 198 | 85 | 59 |
| knight8 | 437 | 599 | 293 | 150 |
| tasks | 1844 | 2246 | 1406 | 363 |

| clpzb | MI plain | MI user | MI clpz | SWI |
|---|---:|---:|---:|---:|
| queens_ff | 1812 | 2167 | 1025 | 567 |
| queens_all | 248 | 232 | 97 | 162 |
| sendmore | 304 | 262 | 142 | 192 |
| sudoku | 1154 | 1071 | 716 | 268 |

With clpz jitted, MI is as fast as or faster than SWI on factorial,
sendmore, the magic squares, the magic hexagon and all 9-queens solutions.
The largest gaps are tasks (4×), sudoku (2.5–3×) and knight8 (2×).

Before (same day, without the exemptions), MI clpz mode: queens_ff 2352,
magic_hexagon 1872, tasks 1898, sudoku 317, clpzb queens_ff 3928.  The
cause was the occurs check (MI's default occurs_check=error): clpz reads its
per-variable state t(LRS,Dom,Ps,Q) with patterns, and each binding walked
the variable's whole propagator list.  Fresh singleton variables of
unifying built-ins are now bound without the check (NSTO: a linear term
sharing no variables), also across calls (fresh-argument hand-over).

The old `/tmp/cw/clpzb.txt` (2026-12-05) showed much lower times, for example
214 ms for queens_ff. Those were not reproducible: a build of the 2026-12-05
code (01a7fcd) gives the same times as the code of 2026-12-11 before these
changes. So there was no regression.

## assign (element/3)

`assign10` and `assign12` (added 2026-12-12) solve the assignment problem of
`testing/clpz_examples/assign.pl` (N = 10, 12: `element/3`,
`all_different/1`, `sum/3`, `labeling([ff, min(Total)])`) and check the
optimal cost.  The program loads `library(clpz)`, `library(lists)` and
`library(time)`; SWI gets `library(clpfd)` through the shim, as the other
examples.  `compare.sh examples`, one run each (ms):

| | mi | mijit | swi | scryer |
|---|---:|---:|---:|---:|
| assign10 | 202 | 115 | 203 | 1311 |
| assign12 | 814 | 386 | 729 | 4959 |

With element/3 as one native propagator (element_prune/4 in
library(xclpz), same day; the former decomposition with
`assertz(clpz:element_decomposition)`), MI jitted, best of 5:
assign10 ~90 -> ~27 ms, assign12 ~400 -> ~108 ms.

## tab_queens (tuples_in/2)

`tab_queens8`, `tab_queens9` (added 2026-12-12) count all N-queens
solutions of `testing/clpz_examples/tab_queens.pl`, every pair of queens
constrained by a table with `tuples_in/2` (labeling ff).  The program
loads `library(between)`; SWI gets an empty shim for it.  With the
filtering native (tuples_prune/4; the former Prolog filtering with
`assertz(clpz:tuples_in_prolog)`), MI jitted, best of 3: tab_queens8
~105 -> ~46 ms, tab_queens9 ~565 -> ~218 ms.  `compare.sh examples`,
one run each, after the change (ms):

| | mi | mijit | swi | scryer |
|---|---:|---:|---:|---:|
| assign10 | 57 | 28 | 192 | 1300 |
| assign12 | 217 | 128 | 759 | 4910 |
| tab_queens8 | 96 | 59 | 139 | 551 |
| tab_queens9 | 418 | 229 | 615 | 2278 |

## global_cardinality (bench/gcc)

`bench/gcc/` is a benchmark of its own for global_cardinality/2,3
(contributed by Stefan Kral, 2026-12-13): three formulations (`gcc`,
`gcc_value`, `decomp`) on four problems, with loaders for SWI, Scryer,
SICStus and MI; results in `bench/gcc/README.md`.  `examples_bench.pl`
takes five workloads from it (`gcc_perm14`, `gcc_magic40`,
`gcc_matrix20`, `gccv_magic40`, `gccd_perm14`).

## workshops (nvalue/2)

`ws_dec30`, `ws_nv40`, `ws_nv60` (added 2026-12-13):
`testing/clpz_examples/workshops.pl`, N participants with 3 wishes each
among M workshops (LCG, seed), friends together, maximize the number of
workshops that take place: nvalue(K, Xs) + labeling([max(K)], Xs), or a
reified decomposition.  clpz's nvalue/2 counted the values already fixed
twice in its upper bound (13 workshops possible out of 12), so branch and
bound could not prove the optimum: Scryer's and MI's former nvalue/2 time
out (> 60 s) from 30/18 on.  MI's nvalue_matching/2 leaves the fixed values
out of the matching (the fix came from Stefan Kral's other session).  One
run each (ms), jitted MI:

| | nvalue MI | decomp MI | decomp SWI | decomp Scryer | nvalue Scryer |
|---|---:|---:|---:|---:|---:|
| 20/12, seed 1 (K = 12) | 2 | 12 | 12 | 68 | 12882 |
| 30/18, seed 1 (K = 18) | 8 | 36 | 29 | 191 | > 60 s |
| 40/24, seed 1 (K = 24) | 12 | 822 | 1083 | 11757 | |
| 60/36, seed 2 (K = 32) | 23 | 6122 | 15612 | | > 60 s |

SWI's clpfd has no nvalue/2 (`--` in compare.sh).

## loadbalance (maximum/2)

`lb_dec14`, `lb_max14` (added 2026-12-14): `testing/clpz_examples/
loadbalance.pl`, 14 jobs on 4 machines, minimize the makespan with
maximum/2 (SICStus-style, MI only) or a chain of `max/2` expressions.
Jitted MI ~500 / ~540 ms; the decomposition in SWI ~1700 ms.  Here the
global constraint gains little: the loads have interval domains, where the
binary max/2 chain already prunes the bounds.

## jobshop (serialized/2)

`jobshop6`, `jobshop8` (added 2026-12-14): `testing/clpz_examples/
jobshop.pl`, J jobs x 6 machines (LCG), serialized/2 per machine,
labeling([ff, min(E)]).  serialized/2 is one native propagator
(serial_prune/3: the fixpoint of clpz's pairwise rules, the same pruning
without O(n^2) propagators; the decomposition with
`assertz(clpz:serialized_decomposition)`).  8 x 6, E = 53: jitted MI
~380 ms, with the decomposition ~5.6 s; SWI ~1.3 s, Scryer ~5.5 s.

## Known issue

`n_tour(8, Ts), append(Ts, Vs), labeling([ff], Vs)` does not finish in MI
within 240 s. SWI takes 0.2 s. The 8×8 tour is therefore benchmarked with
plain labeling (`knight8`). The 6×6 ff tour matches SWI.
