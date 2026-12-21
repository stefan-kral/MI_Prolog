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
    + first solution works.
  - ✅ FIXED: `findall/3` over all_distinct (and backtracking re-propagation, 2nd
    solution onward) raised `instantiation_error((>)/2)`. ROOT CAUSE was NOT in
    clpz (the `sup > _Var` / max_gt / bounds trail was a red herring, chased
    partly on a broken build): it was a `catch/3` ISO violation. clpz's
    `with_local_attributes` does `throw(local_attributes(Result,Vars))`; catch/3
    unwound the trail BEFORE unifying the catcher, so the thrown Result binding
    was undone and came back unbound -> the unbound Gs list drove the bad `>`.
    Fixed by copying the ball before unwinding (ISO 7.8.10) -- commit f446925.
    Now a plain passing test: testing/regr_clpz_all_distinct.pl (findall counts
    6 and 24, exact enumeration order). (`assoc_to_keys/2` still unimplemented.)
  - ✅ **(b) multi-binding unification: NOT a gap.** Verified: when one
    unification binds several attvars, the engine runs verify_attributes/3 per
    variable in order -- each hook sees earlier co-bound vars bound, later ones
    unbound (exactly the SICStus library(atts) semantics). It achieves this by
    verifying BEFORE binding during unification, which is equivalent to SICStus's
    "undo all, then per-var". No change needed.
  - get_atts/put_atts now have a runtime fallback (796c5f1), so they work in
    directives / top-level / dynamically built goals (the failwith stub is gone);
    an attribute is usable immediately after its declaration. Remaining atts
    subtleties (minor, open):
    * goal-expansion runs on clause bodies, NOT on `:- Goal` directives, so
      clpz's own goal_expansion rules (cis, ==) don't apply to directive goals.
      SWI/SICStus do expand directives -- arguably a gap. (get_atts/put_atts no
      longer affected thanks to the runtime fallback.)
    * ✅ verify_attributes/3 dispatch is now immediate too (6173a37): the module
      is registered at `:- attribute` time with a self-resolving verify ref
      (looked up + cached on first verify), so a hook fires even in the declaring
      file's own directives, with no per-binding cost. Was a silent wrong result
      (constraint not enforced). regr_atts.pl now covers the rejection path.
  - ✅ cosmetic FIXED: copy_term/3 residual no longer double-wraps the module
    prefix (`clpz:(clpz:(…))`). aux__attribute_goal_2 now qualifies the
    attribute_goal/2 result PER CONJUNCT and idempotently (keeps an already
    `M:`-qualified goal, skips `true`), so a conjunction of `clpz:Goal` items is
    not re-wrapped; as a bonus the flatten in aux__copy_term_3 can now dedup the
    shared goals. Output matches clpz.pl's own doc: `[clpz:(Y+Z#=X),clpz:(X in
    0..5)]`. Regr: t_att_resid_clean in testing/regr_copy_term.pl.
  ↔ (1),(8),(6).
- **(2) Cyclic terms.** DECISION: occurs_check stays `error` by default (sound
  `=`, no cycles, no hangs); the invariant "every term is acyclic" is documented.
  `occurs_check=false` is kept but marked EXPERIMENTAL (it allows rational trees
  but the engine doesn't fully support them -- see below).
  - ✅ `cyclic_term/1` + `acyclic_term/1` now REALLY implemented (grey/black DFS,
    reuses the mark-bit machinery; terminates on cycles, doesn't mistake a shared
    acyclic DAG for a cycle). Under the default they are the trivial true/false;
    they tell the truth under `false`. Regr: testing/regr_cyclic.pl. cyclic_term/1
    is now a global built-in (T/X/Y), parallel to acyclic_term/1; removed clpz's
    obsolete `use_module(library(prolog),[cyclic_term/1])`.
  - Still OPEN for full rational-tree support (only needed if `false` becomes
    supported): unification of two distinct cyclic terms LOOPS (hot path; needs a
    visited-pair memo -- hard/risky); `==`/`@<`/`compare` need a total order on
    rational trees (no ISO standard -- hard); `write`/`copy_term`/`depth` need
    cycle-aware traversal (medium). `term_variables` is already cycle-safe.
  - LATENT (noticed here): `use_module(library(prolog), [SomeBuiltin])` trips the
    `ensure_compatible` assertion (MI_Pl.mlp aux__export_to) -- importing a
    built-in from library(prolog) should be a harmless no-op, not a crash.
- **(9) Reload / loading-with-errors.**
  - ✅ Per-term error isolation + recovery during consult (do_compile): a
    `safe_loop` harness catches PlEXN / failwith / caml exceptions per term,
    reports `! load error in <file>, line N: <msg>`, and resumes with the NEXT
    term (read_term tokenises a whole clause up front, so the stream is already
    past the bad one); a progress fallback skips to the next clause end if the
    same term errors twice. typein_module and the include stream/pending are
    restored via Fun.protect even on an abnormal escape. Unbalanced
    if/elif/else/endif now give a clear message instead of `camlEXN(Failure ...)`.
    Regr: testing/regr_consult_recovery.pl (+ testing/assets/recov_target.pl).
  - ✅ Polished messages: syntax errors report `syntax error: <detail>` (no more
    `toplevel/0`); missing files report `file not found: <name> (tried .pl, .pro)`.
  - ✅ Reload = retract old clauses: re-consulting an already-loaded file (tracked
    in do_compile__loaded_files) retracts each of its predicates' old clauses on
    the first clause seen this consult (General, non-dynamic), so a reconsult
    UPDATES instead of appending or hitting a static_procedure permission error.
    Gated by is_reload so a FIRST load never wipes a predicate that pre-exists
    from a dependency/builtin. Dynamic predicates keep their runtime clauses.
    Regr: reload cases in testing/regr_consult_recovery.pl (+ assets/reload_data.pl).
  - Minor open: two DIFFERENT files defining the same predicate (cross-file
    redefinition) still raises a (now cleanly-recovered) static_procedure error
    rather than replacing with a warning. _↔ (3),(8)._
- **(3) Top level.** REPL robustness/UX: error recovery, cross-line operator
  parsing (wobbles non-tty), answer display. _Size M, risk low. Mostly
  standalone._
  - ✅ Comfort: `tools/rlwrap/` adds an rlwrap toplevel (`start_mi`) with line
    editing, history and context-aware TAB completion; `gen_data.sh` regenerates
    the ops/predicates/flags data from the binary. See its README.
  - ✅ Colours (gated by w_ANSI_escs; TERM<>dumb and NO_COLOR respected): errors
    non-bold red, user input BOLD blue, %-comments non-bold green, answers keep
    the terminal default foreground non-bold (black/white). Each colour constant
    self-resets (leading `0`). Helpers tl_c_err/tl_c_in/tl_c_com near main_loop;
    SGR attributes (bold 1, italic 3, underline 4, ...) combine via `;`.
  - ✅ WART fixed: `MI_Pl` used to dump a `PROFILING DATA` block to stdout at
    exit (MI_Pl.mlp at_exit, ~10792) whenever a counter exceeded 5, polluting any
    non-trivial `--goal` run. Now commented out. (`gen_data.sh` still strips it
    defensively, in case of an older binary.)

## Hygiene (rides along with everything)

- **(6) Eliminate dirty hacks.** Not a standalone task — a quality bar applied
  while touching (1),(5),(7),(8). (Debug `printf`s, commented-out blocks, the
  `catch/3` `DetSuccess` trick, …). The `/tmp` runtime path and the `mutarray`
  hack are already gone.
- **(T) Test harness.** 🟢 WORKING & GREEN. `make test` runs a shell runner
  (testing/run_tests.sh) over a curated suite and exits non-zero on any failing
  directive. Suite (5 files): iso_13211-1_tests.pl + regr_findnsols.pl,
  regr_lists_assoc_bagof.pl, regr_clpz.pl, regr_atts.pl (findnsols,
  get_assoc/put_assoc, bagof/setof, clpz arithmetic/all_distinct/
  copy_term-findall/circuit, get_atts/put_atts +/-/plain/list specs). All pass.
  CI runs `make test` on push to main. Next: add CLI exit-code checks (--goal)
  to the runner; grow coverage as bugs are fixed.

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
- library(assoc) is now an AVL tree (node `a(K,V,H,L,R)` with stored height,
  rotations on insert); stays O(log N) even for sorted inserts (a plain BST
  degenerated to depth N). assoc_height/2 is now O(1). Demo + measured before/
  after in demos/assoc_avl_bench.pl; regr in testing/regr_assoc_avl.pl.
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
