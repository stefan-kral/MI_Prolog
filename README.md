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
- Arbitrary-precision integers (zarith) and floats.
- Attributed variables (`library(atts)`), `freeze/2`, and a bundled
  **CLP(ℤ)** library (`library/clpz.pl`).
- A substantial standard library split across `Lib__*.mlp` modules
  (lists, assoc, pairs, atoms, random, terms, time, I/O, …).
- Multiple build targets: native (`MI_Pl.opt`), bytecode (`MI_Pl.byte`),
  and JavaScript.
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
```

Individual targets are also available (`make MI_Pl.opt`, `make MI_Pl.byte`,
`make clean`).

> **Note on the runtime library path.** At runtime the engine loads its Prolog
> library (e.g. `library(lists)`, `library(clpz)`) from
> `/tmp/MI_Prolog/runtime/<build-timestamp>/library/`. The `make all` target
> copies `library/` there and points the `./MI_Pl` symlink at the freshly built
> binary. This hard-coded `/tmp` location is a known rough edge
> (see [Limitations](#limitations)); run `make all` after each build so the
> library and symlink stay in sync.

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
| `library/` | Prolog-level libraries loaded at runtime (currently `clpz.pl`). |
| `some_prolog_code/` | Example Prolog programs (tak, zebra, sendmore, boyer, …). |
| `bench/` | Benchmark suite. |
| `testing/` | ISO conformance and syntax tests. |
| `subsumption_trees/` | Standalone experiment on subsumption trees. |
| `Makefile` | Build rules. |

`attic/` holds archived experiments and old build dumps and is intentionally
excluded from version control.

## Limitations

- **Hard-coded `/tmp` runtime path.** The library is loaded from
  `/tmp/MI_Prolog/runtime/<build-timestamp>/`; there is no install prefix yet.
- **Native stack under non-tail built-ins.** `catch/3` and `time_out/3` must keep
  an OCaml `try` frame alive while their goal runs, so sufficiently deep recursion
  *inside* such a built-in can hit the native stack limit. The deterministic case
  is already optimized (see the `DetSuccess` handling in `pl__catch_3`), and an
  overflow is caught and surfaced as a recoverable
  `resource_error(runtime_stack)` rather than a crash.
- See `TODO` for open issues (e.g. a reported `library(member)` interaction with
  mutables).

## License

Released under the [MIT License](LICENSE).
