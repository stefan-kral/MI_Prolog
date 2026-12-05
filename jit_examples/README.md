# JIT examples: Prolog next to the generated OCaml

Each directory holds one program and the code `jit_all` generates for it:

    <name>/<name>.pl       the Prolog source (copied from bench/ or testing/)
    <name>/<name>.jit.ml   the OCaml unit the JIT compiles and loads (Lib__jit.mlp)
    <name>/jit.log         which predicates were compiled, and why others were not

Regenerate after changing the engine or the generator (needs `make` first):

    sh jit_examples/make.sh

## Reading a `.jit.ml`

* The top holds hoisted constants (`k…`: ground terms, big integers),
  modules (`m…`) and the refs of called predicates that are not in the
  batch (`r…`).
* Every predicate starts with a header listing its clauses as Prolog text.
  Variable N of a clause is shown as `VN`; in OCaml it is `vN` (and `rvN`
  while the head is being unified).
* `pN` is the predicate's entry: first-argument indexing, then the candidate
  clauses in order (one `plPushAlt` choicepoint per remaining candidate).
  Guard clauses (`Test, !, Rest` with integer comparisons) appear here as a
  plain `if`, without a choicepoint.
* `pN_cJ` is clause J: the fast path unifies the head synchronously
  (status 1 = ok, 0 = fail, 2 = take the slow path), then runs the body in
  CPS (`fun alt -> …` continuations, as the engine's own clause compiler).
* `pN_cJ_slow` redoes the head with the engine's generic unification
  (`Jit.unify`); it is taken for attributed variables, pending wakeups, a
  possible occurs-check violation, or terms in an unusual representation.
* `pN_cJ_body` is the clause body, a function of the head variables, called
  by both paths.
* The code is split into one `let rec jit_groupK () = () and …` per strongly
  connected component of the predicates' direct calls, callees first.
* Calls to predicates of the same batch are direct OCaml calls (`pK …`);
  others go through the predicate's ref (`!rK [| … |]`).  Both pass a
  context with `depth + 1` and check the limits' call port first.

The generated code depends on the engine version (it is compiled against
this build's `MI_Pl.cmi`/`.cmx`), so the files here are a snapshot.
