# MI-Prolog

An ISO-oriented **Prolog system implemented in OCaml**. The engine is a
continuation-passing-style (CPS) machine with an explicit choice-point chain and
a binding trail — the classic, complete model for Prolog backtracking, logically
equivalent to the WAM's and/or stacks. Arbitrary-precision integers are provided
by [zarith](https://github.com/ocaml/Zarith).

> Status: research / hobby implementation. It builds cleanly and runs real
> programs (see `some_prolog_code/` and `bench/`), but it is not a finished
> product — see [Limitations](#limitations).

## Features

- CPS execution engine: deep backtracking, cut, if-then-else, soft-cut (`*->`),
  negation-as-failure, `repeat/0`.
- Deterministic deep recursion runs in **constant native stack** (forward
  execution is tail-call optimized).
- Arbitrary-precision integers and rational numbers (zarith; `1r3`, `X is 1 rdiv 3`,
  `X is round(2r3, 10)`, flag `prefer_rationals`),
  and floats.
- Attributed variables (`library(atts)`), `freeze/2`, and a bundled
  **CLP(ℤ)** library (`library/clpz.pl`).
- Linear equations and inequalities over rational numbers and floats:
  `library(clpq)`, `library(clpr)`; linear programs as terms: `library(simplex)`.
- A substantial standard library split across `Lib__*.mlp` modules
  (lists, assoc, pairs, atoms, random, terms, time, I/O, …).
- Multiple build targets: native (`MI_Pl.opt`), bytecode (`MI_Pl.byte`).
- An ISO conformance test set under `testing/`.

## Requirements

- OCaml (native compiler `ocamlopt`) with `ocamlfind`
- [`zarith`](https://opam.ocaml.org/packages/zarith/)
- [`cppo`](https://opam.ocaml.org/packages/cppo/) (preprocessor)
- a C compiler (for `caml_lowlevel_aux_funs.c`)
- GNU `make`

With opam:

```sh
opam install zarith cppo
```

## Building

```sh
make all        # builds MI_Pl.opt (native) and MI_Pl.byte (bytecode),
                # installs the runtime library, and creates the ./MI_Pl symlink
make jit-libs   # optional, once: compiles the libraries written in Prolog (about
                # a minute); see below
```

Individual targets are also available (`make MI_Pl.opt`, `make MI_Pl.byte`,
`make clean`). `make all` also drops a `./MI_Pl` convenience symlink pointing at
the freshly built `MI_Pl.opt`.

### How libraries are loaded

Most libraries (`lists`, `assoc`, `between`, `clpz`'s helpers, …) are **compiled
into the executable** and made visible on demand:

```prolog
?- use_module(library(lists)).
```

The one Prolog-source library, `library(clpz)`, is loaded at runtime from a
`library/` directory **next to the executable** — so a checkout works as-is, with
no install step. Keep `MI_Pl.opt` (or the `./MI_Pl` symlink) and `library/` in
the same directory, as they are in this repository.

`make jit-libs` compiles the libraries that are written in Prolog (`lists`, `clpz`,
`clpb`, `clpq`, `simplex`, …) in advance with the JIT, into `jit_libs/` next to the
executable (33 MB).  From then on `use_module(library(clpz))` loads them with their
compiled code; nothing else changes, and MI never starts to compile by itself.  The
code belongs to this one build: after another `make` the libraries are interpreted
until `make jit-libs` has run again.  `MI_JIT_LIBS=0` in the environment (or
`set_prolog_flag(jit_libraries, false)`) leaves the compiled code aside.

## Running

```sh
./MI_Pl                      # interactive top level
echo 'X is 1+2, write(X), nl, halt.' | ./MI_Pl
```

The top level greets you with `Welcome to MI-Prolog` and a `?-` prompt.

## Repository layout

| Path | Contents |
|------|----------|
| `MI_Pl.mlp` | The engine: reader, term representation, CPS solver, built-ins (~10.5k lines, preprocessed with `cppo`). |
| `Lib__*.mlp` | OCaml library modules linked into the engine. |
| `caml_lowlevel_aux_funs.c` | Low-level C helpers (incl. CRC32C for x86-64 / ARM64). |
| `library/` | Prolog-level libraries loaded at runtime (`clpz.pl`, `clpb.pl`, …). |
| `some_prolog_code/` | Example Prolog programs (tak, zebra, sendmore, boyer, …). |
| `bench/` | Benchmark suite. |
| `testing/` | ISO conformance and syntax tests. |
| `subsumption_trees/` | Standalone experiment on subsumption trees. |
| `Makefile` | Build rules. |

`attic/` holds archived experiments and old build dumps and is intentionally
excluded from version control.

## Limitations

- **Native stack under non-tail built-ins.** `catch/3` and `time_out/3` must keep
  an OCaml `try` frame alive while their goal runs, so sufficiently deep recursion
  *inside* such a built-in can hit the native stack limit. The deterministic case
  is already optimized (see the `DetSuccess` handling in `pl__catch_3`), and an
  overflow is caught and surfaced as a recoverable
  `resource_error(runtime_stack)` rather than a crash.
- See [`TODO.md`](TODO.md) for open issues.

## License

Released under the [MIT License](LICENSE).

Files that carry their own copyright and license notice (for example
`library/clpz.pl`, `library/clpb.pl`, `library/lambda.pl` and some of the benchmark programs) are
covered by that notice, not by the MIT license of this repository.
`simple_analyzer.pl` and `unify.pl` are for non-commercial use only.
