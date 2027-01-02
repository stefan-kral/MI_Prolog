# MI-Prolog: open points

What is done is in the git history and, for each topic, in the regression test
`testing/regr_*.pl`. Sizes: S, M, L.

## Errors and gaps

- **Goal expansion in directives** (S). `goal_expansion/5` is applied to clause bodies,
  but not to `:- Goal`. SWI and SICStus expand directives, too.
- **Bytecode** (S). `make bytecode` and `make MI_Pl.byte` fail: `dynlink.cma` is missing
  on the command line, and the JIT needs native code anyway. Repair or remove the targets.
- **Parallel test and `make test-jit`** (S). `regr_clpz_parallel` always shows a difference:
  a progress line that depends on the time.
- **Cyclic terms with `occurs_check=false`** (L). `=` and `==` on two different cyclic
  terms do not terminate. Experimental; the default, `error`, never builds them, and the
  engine relies on terms being acyclic.

## Constraints

- **Propagators that wake themselves** (S). `x_leq_y_plus_c` no longer does; `pgeq` and
  sums might gain in the same way. Only for finite domains: without bounds, the result
  depends on every run.
- **`clpq`** (M). Not convex problems, powers above 2, and squares as upper bounds wait
  until they become simpler. Systems with many inequalities through one point are slow.
  Exact arithmetic with very long fractions (a loan over 360 months) takes 2.5 times as
  long as in SWI.
- **`clpr`** (S). In rare cases, shown constraints are not quite exact (rounding).

## Speed

Against SWI-Prolog, measured on 2027-01-01:

- **With the JIT** (M): `catch/3` 1.3 times, `assertz/1` 1.1 times as long.
- **Interpreted** (L): `boyer` 2.5 times; `flatten`, `chat_parser2` 1.6 to 1.7; `reducer` 1.5;
  `simple_analyzer` 1.4.

## Structure of the source

- **Calling conventions** (L, risky). The predicates of a library are declared in one place
  now (`Lib__*.preds.mlh`), but the families of macros that define them (`NondetPred_N`,
  `DetPred_N`, `SemidetPred_N`, …) are still many.
- **Modules** (L, risky). Creation, scope, import, export and `:` are spread over the
  engine.
- **Left over** (S): commented-out code and old experiments, whenever one comes by.

## Missing, not decided

- a tracer with ports (`trace/0`, `spy/1`)
- tabling (`:- table`)
- calls of other programs (`shell/1`)

## Decided

- `occurs_check` is `error` by default, and no error of this kind may get lost through
  indexing or the JIT.
- No clause references (`assertz/2`, `clause/3`, `erase/1`).
- flambda is not supported: with it, code inlined from `MI_Pl.cmx` goes wrong in the JIT.
- Conformance: where MI deliberately differs from Logtalk's tests, see
  `testing/lgt/README.md`.
