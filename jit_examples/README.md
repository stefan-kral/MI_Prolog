# JIT examples: Prolog next to the generated OCaml

Each directory holds one program and the code `mi_jit:compile_all` generates for it:

    <name>/<name>.pl       the Prolog source (copied from bench/ or testing/)
    <name>/<name>.jit.ml   the OCaml unit the JIT compiles and loads (Lib__jit.mlp)
    <name>/jit.log         which predicates were compiled, and why others were not
    <name>/explain.txt     the decisions behind the code, per predicate (mi_jit:explain)

Regenerate after changing the engine or the generator (needs `make` first):

    sh jit_examples/make.sh

The examples use the default settings of the `jit_*` Prolog flags
(`jit_big_head`, `jit_fact_table`, `jit_inline_arith`, `jit_functional`, `jit_positional`,
`jit_inline_tests`, `jit_sync_ite`, `jit_guards`, `jit_indexing`, `jit_comments`).

## Reading a `.jit.ml`

* The top holds the batch's constants and references:
  - `k…`: compound ground terms (and the rare big integer), one per distinct
    term.  They are OCaml literals, laid out by ocamlopt as static data:
    nothing is built when the plugin is loaded.  Atoms and integers that fit
    an `int` stand inline in the code (`` `Atom "a" ``, `(Z.of_int 3)`).
  - `m…`: modules; `r…`: the refs of called predicates outside the batch;
    `o…`: evaluator functions of arithmetic operators; `s…`: semidet
    built-ins called through their array form.
* Every predicate starts with a header listing its clauses as Prolog text.
  Variable N of a clause is shown as `VN`; in OCaml it is `vN`.
* `(* jit: Goal => Kind -- why *)` comments mark each decision that shaped
  the code (flag `jit_comments`); `explain.txt` lists the same decisions per
  predicate (`mi_jit:explain/0,1,2`).
* `pN` is the predicate's entry: first-argument indexing, then the candidate
  clauses in order (one `plPushAlt` choicepoint per remaining candidate).
  Guard clauses (`Test, !, Rest` with integer comparisons) appear here as a
  plain `match`, without a choicepoint.
* A predicate of at least `jit_fact_table` (default 32) ground facts and
  nothing else is one table instead: a constant `Jit.fact_table [| row; … |]`
  and an entry `Jit.call_facts kN [| … |]`.  Each argument position is
  indexed (a hash table, key -> rows) the first time a call has it bound; a
  call takes the smallest candidate set, and leaves a choicepoint only while
  another row can still match.  Below that size the clause code is faster.
* `pN_cJ` is clause J: the fast path unifies the head synchronously (each
  step gives `Ok`, `Fail`, or `Slow` = take the slow path), then runs the
  body in CPS (`fun alt -> …` continuations, as the engine's own clause
  compiler).
* `pN_cJ_slow` redoes the head with the engine's generic unification
  (`Jit.unify`); it is taken for attributed variables, pending wakeups, a
  possible occurs-check violation, or terms in an unusual representation.
* `pN_cJ_body` is the clause body, a function of the head variables, called
  by both paths.
* In a body:
  - `=/2`, `is/2` and arithmetic comparisons are inline (integers on `Z.t`
    first, the evaluator's functions otherwise); a first occurrence of the
    result of `is/2` is let-bound, not created as a variable;
  - type tests and `==`, `@<`, … are inline tests (`pl_is_atom (…)`,
    `plTermCompare …`);
  - built-ins with a functional form (`fn__arg_3_iio`, …) return their
    outputs, which are let-bound when they first occur;
  - other semidet/det built-ins and library predicates are called
    positionally (`plSx__…`, `plDx__…`), not through an argument array.
* The code is split into one `let rec` per strongly connected component of
  the predicates' direct calls, callees first.
* Calls to predicates of the same batch are direct OCaml calls (`pK …`);
  others go through the predicate's ref (`!rK [| … |]`).  Both pass a
  context with `depth + 1` and check the limits' call port first.

The generated code depends on the engine version (it is compiled against
this build's `MI_Pl.cmi`/`.cmx`), so the files here are a snapshot.
