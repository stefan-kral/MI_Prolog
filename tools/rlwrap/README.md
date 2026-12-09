# rlwrap toplevel for MI-Prolog

A comfortable interactive toplevel via [`rlwrap`](https://github.com/hanslub42/rlwrap):
line editing, history (↑/↓, Ctrl-R) and **context-aware TAB completion**.

```sh
./tools/rlwrap/start_mi            # start the toplevel
./tools/rlwrap/start_mi myfile.pl  # args pass straight through to MI_Pl
```

No `rlwrap`? `start_mi` still runs `MI_Pl`, just without the comfort. The
context-aware completion additionally needs `rlwrap`'s python filter library
(`/usr/share/rlwrap/filters/rlwrapfilter.py`) and `python3`; without them you
get plain word completion from `.rlwrap_completions`.

## What TAB knows (via `.rlwrap_filter.py`)

Beyond a flat word list, completion depends on *where* you are:

| you type | you get |
|---|---|
| `use_module(` | `library(lists)`, `library(clpz)`, … |
| `set_prolog_flag(occurs_check,` | `error)`, `fail)`, `skip)` |
| `current_op(700,` | the operator types at that priority |
| `X is ma`⇥ | `max(` (arithmetic functions) |
| `X #= ab`⇥ | `abs(` (clpz functions) |
| `=:`⇥ | `=:=` (symbolic tokens stay whole words) |
| `jit_verbose(` | `true)`, `false)` (first-argument values from `.rlwrap_args`) |
| `set_prolog_flag(jit_comments,` | `true)`, `false)` |

## Files

**Curated by hand** (yours to edit; `gen_data.sh` never touches them):
- `.rlwrap_completions` — the words that are offered at all (a deliberate
  subset — not every library predicate).
- `.rlwrap_libraries` — library names for `use_module(` / `library(`.
- `.rlwrap_args` — values offered for a predicate's first argument, one
  predicate per line: `name value1 value2 ...` (e.g. `jit_verbose true false`).
- `.rlwrap_evaluables` — arithmetic functions (`is/2`) with arities. MI-Prolog
  has no `evaluable_property/2`, so these are maintained here, not introspected.

**Auto-generated from the current `MI_Pl`** — run after changing builtins/ops/flags:
```sh
sh tools/rlwrap/gen_data.sh
```
- `.rlwrap_ops` — operators (from `current_op/3`).
- `.rlwrap_predicates` — built-in name→arities (from `predicate_property/2`,
  `built_in`). This is only an *arity lookup* so the filter knows to append
  `(`; it does **not** add completion words.
- `.rlwrap_flags` — flag names (from `current_prolog_flag/2`) plus a small fixed
  table of writable values.

**Inherited from the PrologEx original, review when needed:** `.rlwrap_clpz`,
`.rlwrap_char_types`, `.rlwrap_statistics` (used only in their own syntactic
contexts; harmless if a feature is absent).

## Known rough edges (first cut)

- Library predicates in `.rlwrap_completions` (append, maplist, …) complete
  *without* the opening `(`, because `.rlwrap_predicates` holds only built-in
  arities. A curated arity supplement for the common ones would fix the polish.
- `gen_data.sh` defensively strips a `PROFILING DATA` block from the binary's
  output. The engine used to dump it to stdout at exit; that is now commented
  out, so the strip is just a safety net for older binaries.
