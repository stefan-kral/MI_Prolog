# MI-Prolog — Roadmap / Baustellen

Working list of larger construction sites, grouped into three layers. The
**foundation** items are cross-cutting and tend to show up coupled; the
**feature** items sit on top of them; the **hygiene** items ride along with
everything else. Sizes are rough (S/M/L), risk is about how much working code a
change can break.

> Historical note: the old one-line `TODO` (a `library(member)` + mutables bug)
> predates the list-library rework (commit 37d6497); re-verify before acting on it.

## Foundation (cross-cutting — carries the rest)

- **(1) Goal-expansion, done consistently.** `aux__expand_goal` (MI_Pl.mlp:6770)
  tangles two concerns (the user `goal_expansion/5` dispatch and the built-in
  `atts` rewrite), has a live debug `printf` (:6804), and rewrites only 6
  hard-coded `get_atts`/`put_atts` forms (arity-1, no list specs) — everything
  else falls through to the runtime stub. _Size M, risk medium. ↔ (5),(6),(8)._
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
- **(5) Attributed variables (SICStus-style).** Infra present (`a_atts`,
  `get_att1`/`put_att1`/`del_att`, `verify_attributes` design at :407,
  `a_blocked`, `pl_wakeup_delayed`). Needs (1) completed + a `verify_attributes`
  dispatch in `plUnify`'s `AV` case. Unblocks clpz / freeze / dif.
  _Size M–L, risk medium. ↔ (1),(8),(6)._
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
- **(T) Test harness.** `make test` driving `testing/iso_13211-1_tests.pl` +
  `uwn_tests.pl`. Not originally on the list, but the enabler that de-risks
  (6)/(7). _Size S–M, high leverage._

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
- Fixed `findnsols/4` (no spurious empty trailing batch) — 6ec181d
- clpz loads without errors (atts registered, susi→si, blackboard order, mutarray→arg) — 9b9d18d
- Runtime library path relative to executable (no more /tmp) — 348c0a5
- Repo hygiene: README, LICENSE, .gitignore, attic/; published private on GitHub

## Open
- **(10) …** — more to be added.
