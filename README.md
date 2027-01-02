# MI-Prolog

An ISO-oriented **Prolog system written in OCaml**, with constraint solvers over
integers, Booleans, rational numbers and floats, and a JIT compiler that turns
Prolog into native code.

The engine is a continuation-passing-style (CPS) machine with an explicit chain of
choice points and a binding trail.

> Status: a research / hobby implementation under active development. It runs real
> programs and is tested extensively (see [Testing](#testing)), but interfaces
> still change.

```prolog
?- use_module(library(clpz)).
?- X #> 3, X #< 6.
   X in 4..5.

?- use_module(library(clpq)).
?- {2*X + Y =< 16, X + 2*Y =< 11, X + 3*Y =< 15, Z = 30*X + 50*Y}, maximize(Z).
   X = 7, Y = 2, Z = 310.

?- X is 1r3 + 1.
   X = 4r3.
```

## Contents

[Building](#building) ·
[Running](#running) ·
[Libraries](#libraries) ·
[Native code (JIT)](#native-code-jit) ·
[Flags](#flags) ·
[Coming from SWI-Prolog or SICStus](#coming-from-swi-prolog-or-sicstus) ·
[Speed](#speed) ·
[Testing](#testing) ·
[Repository layout](#repository-layout) ·
[Limitations](#limitations) ·
[License](#license)

## Features

- **No limit by depth:** deep recursion, and terms nested millions deep, are limited
  by memory only. A memory limit (4 GB, flag `memory_limit`) turns a runaway
  program into an ordinary `resource_error(memory)`.
- **Sound unification by default:** `X = f(X)` is reported as an error (flag
  `occurs_check`).
- **Numbers:** integers of any size, rational numbers (`1r3`, `X is 1 rdiv 3`),
  floats.
- **Attributed variables** in the style of SICStus (`library(atts)`), `dif/2`,
  `freeze/2`, `when/2`.
- **Constraints:** `clpz`, `clpb`, `clpq`, `clpr`, `simplex`.
- **Several cores:** independent engines, `concurrent_maplist/3`, parallel search
  for `clpz`.
- **Unicode** in names and text (UTF-8).
- **Ctrl-C** and `time_out/3` interrupt long built-in steps, too.

## Building

You need

- OCaml 5.0 or newer, with the native compiler (`ocamlopt`) and `ocamlfind`
- [`zarith`](https://opam.ocaml.org/packages/zarith/) and
  [`cppo`](https://opam.ocaml.org/packages/cppo/): `opam install zarith cppo`
- a C compiler and GNU `make`

MI-Prolog is used on macOS and Linux.

```sh
make MI_Pl.opt  # the executable, and the symlink ./MI_Pl
make jit-libs   # optional: compile the libraries written in Prolog in advance
                # (about a minute, 33 MB)
```

`make all` does a `make clean` first. There is no install step: the executable finds
`library/` (and `jit_libs/`) **in its own directory**, so keep them together.

After `make jit-libs`, `use_module(library(clpz))` loads the library with its native
code; no compiler is needed for that. The code belongs to one build: after another
`make`, the libraries are interpreted until `make jit-libs` has run again.

## Running

```sh
./MI_Pl                           # interactive toplevel
./MI_Pl -l file.pl                # load a file first
./MI_Pl --goal "G, halt"          # call a goal
./MI_Pl --help                    # all options
./tools/rlwrap/start_mi           # toplevel with line editing, history and TAB
                                  # completion (needs rlwrap)
```

In the toplevel, `[file].` loads `file.pl`. The file `~/.miplrc` is loaded at
startup, unless `-f` is given.

## Libraries

Load a library with `use_module(library(Name))`. There is no autoloading: even
`member/2` needs `library(lists)`.

| Library | Contents |
|---|---|
| **Constraints** | |
| `clpz` | Integers, by Markus Triska: arithmetic, `all_distinct/1`, `cumulative/2`, `automaton/3`, `labeling/2`, … |
| `clpz_parallel` | Search for `clpz` on several cores |
| `clpb` | Booleans, by Markus Triska: `sat/1`, `taut/2`, `labeling/1`, `sat_count/2`, `weighted_maximum/3` |
| `clpq`, `clpr` | Linear constraints over rational numbers and floats: `{}/1`, `maximize/1`, `minimize/1`, `sup/2`, `inf/2`, `bb_inf/3`, `entailed/1` |
| `simplex` | Linear programs as terms: `constraint/3`, `maximize/3`, `transportation/4`, `assignment/2` |
| `atts` | Attributed variables, as in SICStus |
| **Data** | |
| `lists` | More than 100 predicates, names and behavior as in SICStus |
| `assoc`, `pairs`, `ordsets`, `samsort` | AVL trees, `K-V` pairs, ordered sets, sorting with a predicate |
| `terms`, `atoms` | `term_size/2`, `numbervars/3`, `sub_term/2`, …; prefixes, suffixes, splitting |
| `between`, `ints`, `floats`, `random` | `between/3`, `numlist/3`; gcd, factorial, bits, …; float constants; random numbers, lists and permutations |
| `mutable`, `blackboard`, `gensym` | Mutable terms, global variables (`bb_put/2`, `bb_get/2`), new atoms |
| `types`, `si` | `must_be/4`; type tests that raise an error instead of failing too early (`atom_si/1`, …) |
| **Control** | |
| `answer_sequences` | `limit/2`, `offset/2`, `call_nth/2`, `countall/2` |
| `lambda` | Lambda expressions, `\X^Y^Goal`, by Ulrich Neumerkel |
| `debug` | Declarative debugging: `*Goal` (ignore), `$Goal` (trace), `$-Goal` (only errors) |
| `engines` | Independent engines on several cores: `engine_create/3`, `concurrent/3`, `concurrent_maplist/3`, `first_solution/3` |
| `timeout`, `time` | `time_out/3`; `time/1`, `call_time/2` |
| **System** | |
| `termio` | Reading and writing terms from and to atoms, chars and codes |
| `file_systems`, `system` | Files and directories; `environ/2`, `now/1`, `sleep/1`, … |
| `compat` | From other systems: `forall/2`, `plus/3`, `atomic_list_concat/3`, `atom_number/2`, `unget_char/1`; also `print_prolog_flags/0` |
| `gc` | Garbage collection: control and statistics |
| `mi_jit` | The JIT compiler, see below |

## Native code (JIT)

Programs are interpreted unless you ask for native code:

```prolog
?- mi_jit:compile_all.               % all static predicates of the module user
?- mi_jit:compile_all([user,clpz]).  % ... of these modules
?- mi_jit:compile_preds(app/3).      % only this one
?- mi_jit:auto(1000).                % by itself, what has been called 1000 times
?- mi_jit:status.
?- mi_jit:explain(app/3).            % what was decided for its code, and why
```

`:- mi_jit:compile_all.` at the end of a file compiles that file. The library is always
loaded and exports nothing, hence the prefix `mi_jit:`.

The JIT writes OCaml and compiles it with `ocamlopt`. It therefore needs the compiler
and, next to the executable, the files `MI_Pl.cmi` and `MI_Pl.cmx` from the build. The
result is kept in `$TMPDIR/mi_prolog_jit_<uid>/`, so the next run does not compile the
same program again. [`jit_examples/`](jit_examples/) shows programs next to their
generated code.

## Flags

`print_prolog_flags/0` from `library(compat)` shows all of them. These are worth knowing:

| Flag | Default | |
|---|---|---|
| `occurs_check` | `error` | `true`: `X = f(X)` fails; `false`: experimental, see [Limitations](#limitations) |
| `double_quotes` | `chars` | also `codes`, `atom` |
| `prefer_rationals` | `false` | `true`: `X is 1/3` gives `1r3` |
| `memory_limit` | 4 GB | bytes, or `unbounded` |
| `cpu_count` | found at startup | how many engines the parallel predicates use |
| `jit_options` | | options of the JIT; `libraries(false)`: leave `jit_libs/` aside |

`MI_JIT_LIBS=0` in the environment leaves `jit_libs/` aside from the start.

## Coming from SWI-Prolog or SICStus

| | MI-Prolog |
|---|---|
| Text in double quotes | A list of characters, as in Scryer and Trealla. There is no string type. |
| `X = f(X)` | Raises an error. SWI and SICStus build a cyclic term. |
| Libraries | Nothing is autoloaded. |
| `X is 4/2`, `X is 2**3` | `2.0` and `8.0`, as in ISO from 1995. For integers: `//`, `^`. |
| `copy_term/3` | The third argument is a goal, as in SICStus. SWI gives a list. |
| `goal_expansion` | `goal_expansion/5`, as in SICStus; not applied to directives. |
| `library(lists)` | As in SICStus: `sumlist/2`, not `sum_list/2`. |
| `yall` (`[X]>>Goal`) | `library(lambda)` instead: `\X^Goal`. |
| Clause references | None (`assertz/2`, `erase/1`), on purpose. |
| Threads | Engines. They share no terms, and run without side effects. |

[`testing/lgt/README.md`](testing/lgt/README.md) (in German) lists finer points where MI
deliberately differs from Logtalk's conformance tests.

## Speed

Geometric mean of the run times, SWI-Prolog 9.0.4 = 1, lower is better, with the number
of programs in parentheses. Measured on 2027-01-01 on a cloud machine with two cores:

| System | General | `clpz` / `clpfd` |
|---|---:|---:|
| MI-Prolog, JIT (without compile time) | 0.33 (31) | 0.11 (29) |
| MI-Prolog, interpreted | 0.71 (31) | 0.14 (29) |
| Scryer 0.10 | 2.4 (28) | 6.1 (26) |
| Trealla 4.2.1 | 3.1 (29) | 8.4 (26) |

Single programs differ widely: interpreted, MI is slower than SWI on 15 of the 31
general programs. To repeat it: `sh bench/bench_time.sh`, and for `clpz` see
[`bench/clpz/README.md`](bench/clpz/README.md).

## Testing

```sh
make test       # the regression suite (about 160 files)
make test-px    # expectations taken over from PrologEx
make test-lgt   # Logtalk's conformance tests (about 4200 run)
make test-jit   # every file of the suite again, interpreted and with the JIT
```

`test-px` and `test-lgt` compare with a stored list of known failures and report only
what differs from it. `tools/` holds differential tests, mostly against SWI-Prolog:
random programs, `clpz` problems, and file input and output.

## Repository layout

| Path | Contents |
|------|----------|
| `MI_Pl.mlp` | The engine: reader, terms, solver, interpreter, built-ins, toplevel (preprocessed with `cppo`) |
| `Lib__*.mlp`, `Lib__*.preds.mlh` | Libraries written in OCaml, and the lists of their predicates |
| `Lib__jit.mlp` | The JIT compiler |
| `Lib__xclpz.mlp`, `Lib__xclpb.mlp`, `Lib__xclpqr.mlp` | Native parts of the constraint solvers |
| `Builtins__format.mlp` | `format/2` and `format/3` |
| `bagof_setof.pl`, `builtins_extra.pl` | Built-ins written in Prolog, embedded in the executable |
| `caml_lowlevel_aux_funs.c` | Helpers in C |
| `library/` | Libraries written in Prolog, loaded at run time |
| `bench/`, `jit_examples/` | Benchmarks; programs with the code that the JIT generates |
| `testing/`, `tools/` | Tests; differential tests, `rlwrap` toplevel |
| `demos/`, `some_prolog_code/` | Example programs |
| `subsumption_trees/` | A separate experiment |

## Limitations

- **Cyclic terms:** with `occurs_check=false` they can be built, but comparing or
  unifying two of them does not terminate.
- **Not there:** a tracer with ports (`trace/0`, `spy/1`), tabling, strings, threads with
  shared data, sockets, and calls of other programs (`shell/1`).
- **Native code only:** the bytecode targets of the `Makefile` do not build at present.

[`TODO.md`](TODO.md) lists open points.

## License

Released under the [MIT License](LICENSE).

Files that carry their own copyright and license notice (for example
`library/clpz.pl`, `library/clpb.pl`, `library/lambda.pl` and some of the benchmark
programs) are covered by that notice, not by the MIT license of this repository.
`simple_analyzer.pl` and `unify.pl` are for non-commercial use only.
