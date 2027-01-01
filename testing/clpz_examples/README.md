# clpz example programs

Sample programs from Markus Triska's clpz, <https://github.com/triska/clpz>,
commit `0c8b93a` (2024-01-23). They are used by
`testing/regr_clpz_examples.pl` (regression test) and `bench/clpz/` (benchmark).

## License

Seven of the files say "Public domain code" in their header. They were copied
with that header kept. A comment at the top of each file lists our changes.

`n_factorial.pl` has no license statement upstream, so it was **not** copied.
The file here is our own textbook version of the same relation.

| File | Source | Changes for MI_Prolog |
|---|---|---|
| `sendmory.pl` | upstream | `use_module(library(clpz))` |
| `n_queens.pl` | upstream | `library(clpz)`; `library(lists)` loaded (`length/2` is not a built-in in MI) |
| `sudoku.pl` | upstream | `library(clpz)` |
| `magic_square.pl` | upstream | `library(clpz)`; local `foldl/5` removed (in `library(lists)`) |
| `magic_hexagon.pl` | upstream | `library(clpz)` |
| `knight_tour.pl` | upstream | `library(clpz)`; local `foldl/4` removed; `double_quotes` set to `codes` for the file and reset to `chars` (MI's default) at the end, so the `print_tour` DCG works |
| `tasks.pl` | upstream | `library(clpz)`; local `foldl/4` removed |
| `n_factorial.pl` | **own** | written for MI_Prolog |
| `jobshop.pl` | **own** | written for MI_Prolog (serialized/2) |
| `loadbalance.pl` | **own** | written for MI_Prolog (maximum/2) |
| `workshops.pl` | **own** | re-implemented from Stefan Kral's description of a benchmark from another session |
| `tab_queens.pl` | **own** (Stefan Kral) | comments and identifiers in English |
| `assign.pl` | **own** (Stefan Kral) | `library(clpz)` instead of `library(clpfd)`; `library(time)`; `run/0` without `forall/2`; no `encoding/1` |

## Notes

* Test files load these with `ensure_loaded/1`, not `consult/1`.
  `testing/jit_rerun.pl` re-runs every non-declaration directive after
  `mi_jit:compile_all`, and a re-run `consult` would replace the jitted code.
* All documented answers match SWI-Prolog 9.0.4 `library(clpfd)`.
* Bugs found while adding them (fixed):
  * `transpose([], T)` failed; now `T = []`.
  * `circuit([])` failed; now succeeds.
* Known issue: `n_tour(8, Ts), maplist(labeling([ff]), Ts)` does not finish
  in MI (SWI: 0.2 s). The 6×6 ff tour matches SWI.
