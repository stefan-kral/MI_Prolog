# MI-Prolog — Roadmap / Baustellen

Working list of larger construction sites, grouped into three layers. The
**foundation** items are cross-cutting and tend to show up coupled; the
**feature** items sit on top of them; the **hygiene** items ride along with
everything else. Sizes are rough (S/M/L), risk is about how much working code a
change can break.

> Historical note: the old one-line `TODO` (a `library(member)` + mutables bug)
> predates the list-library rework (commit 37d6497); re-verify before acting on it.

## Foundation (cross-cutting — carries the rest)

- **(1) Goal-expansion, done consistently.** ✅ DONE (cf63122). The atts rewrite
  is now a clean internal lowering pass (`aux__lower_atts_spec`) separate from the
  `goal_expansion/5` dispatch; full AccessSpec grammar (+/-/plain/lists), clear
  errors, debug prints removed.
- **(7) Straight-line builtin declarations.** One registration/calling-convention
  scheme instead of the macro zoo (`NondetPred_N`/`DetPred_N`/`SemidetPred_N`/
  `PlainNondetPred`, `R_NN_N`/`R_1x`/`R_01x`/`V_Nx`, `*V_of_*`,
  `registering_actions` deferral). _Size L, risk high (touches every builtin) —
  wants a test net first._
- **(8) Module management.** Creation/scoping/import/export, `:`-qualification,
  `typein_module`, per-module attribute/`verify_attributes` resolution (the
  brittle `let m = sm.name` in the atts expansion is a module question).
  _Size L, risk high. ↔ (1),(4),(5),(7)._

## Features (sit on the foundation)

- **(4) Prolog-level builtins, embedded cleanly.** A bootstrap/embedding path for
  builtins written in Prolog (e.g. `bagof/3`, `setof/3`; `bagof_setof.pl` in the
  root, see MI_Pl.mlp:7348). _Size M, risk medium. ↔ (8) + bootstrap._  **← START HERE**
- **(5) Attributed variables (SICStus-style).** 🟡 LARGELY WORKING. Attvar
  unification (verify_attributes dispatch + blocked-goal wakeup) is correct.
  Direct clpz use works (arithmetic/domains/labeling/`#\=`/`circuit/1`).
  copy_term/3 + findall/3 now preserve constraints across the copy (41b5b77 —
  the bug was an uncaught CutTo escaping attribute_goal/2's projection).
  Remaining:
  - ✅ all_distinct/1 fixed (9fa3562 — root cause was a reversed comparison in
    `get_assoc/3`, which broke library(assoc) and hence all_distinct). Direct use
    now works. Still open: `findall/3` over an all_distinct goal raises
    `instantiation_error((>)/2)` (pdistinct attribute_goal projection); and
    `assoc_to_keys/2` is unimplemented.
  - **(b) multi-binding unification gap**: when one unification binds several
    attvars at once, SICStus prescribes "undo all, then per-var verify/rebind";
    this engine binds sequentially (later var's verify sees earlier bound).
    Latent (clpz converges via deferred Goals); not SICStus-faithful.
  - cosmetic: copy_term residue double-wraps the module prefix (`clpz:(clpz:(…))`).
  ↔ (1),(8),(6).
- **(2) Cyclic terms.** `pl_is_cyclic_term` is a `false` stub (MI_Pl.mlp:1997);
  `==`/`@<`/`compare`/`depth`/`dagsize` loop on cycles. Needs a visited-pair memo
  in those traversals. _Size L, risk high (hot compare/hash paths) — mostly
  isolated._
- **(9) Reload / loading-with-errors.** Today a load aborts on the first bad
  directive. Want per-clause/directive error isolation + report + continue, and
  reload = retract old clauses. _Size M. ↔ (3),(8)._
- **(3) Top level.** REPL robustness/UX: error recovery, cross-line operator
  parsing (wobbles non-tty), answer display. _Size M, risk low. Mostly
  standalone._

## Hygiene (rides along with everything)

- **(6) Eliminate dirty hacks.** Not a standalone task — a quality bar applied
  while touching (1),(5),(7),(8). (Debug `printf`s, commented-out blocks, the
  `catch/3` `DetSuccess` trick, …). The `/tmp` runtime path and the `mutarray`
  hack are already gone.
- **(T) Test harness.** 🟡 STARTED (d50d19b). `make test` runs a shell runner
  (testing/run_tests.sh) over a curated suite of directive-based test files and
  exits non-zero on any failing directive. Currently runs iso_13211-1_tests.pl
  (1 known gap: findall(_,4,_) should raise type_error(callable,4)). Next:
  add regression tests for this session's fixes (findnsols, copy_term/findall,
  get_assoc/all_distinct, bagof/setof, --goal, atts); decide fix-vs-xfail for
  the ISO gap; later CI via GitHub Actions. (Also: Makefile has a duplicate
  caml_lowlevel_aux_funs.o recipe — harmless warning, worth removing.)

## Dependencies at a glance

```
(8) module mgmt ─┬─> (1) goal-expansion ──> (5) attributed vars ──> clpz / freeze / dif
                 ├─> (4) prolog builtins (bagof/setof)
                 └─> (9) reload / robust load ──> (3) top level
(7) calling conventions ── pervasive; wants (T) test harness first
(2) cyclic terms ── isolated
(6) dirty hacks + (T) test harness ── accompany all of the above
```

## Recently done
- Fixed get_assoc/3 (reversed BST comparison) → library(assoc) + clpz
  all_distinct/1 work — 9fa3562
- copy_term/3 + findall/3 preserve attributes (cut containment in the
  attribute_goal/2 projection) — 41b5b77
- (1) atts goal-expansion completed & detangled; clpz now computes (circuit/1
  works) — cf63122
- bagof/setof embedded at build time, work out of the box (4A) — 80b7cf2
- Fixed `findnsols/4` (no spurious empty trailing batch) — 6ec181d
- clpz loads without errors (atts registered, susi→si, blackboard order, mutarray→arg) — 9b9d18d
- Runtime library path relative to executable (no more /tmp) — 348c0a5
- Repo hygiene: README, LICENSE, .gitignore, attic/; published private on GitHub

## Open
- **(10) …** — more to be added.
