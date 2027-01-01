#!/bin/sh
# Regenerate jit_examples/<name>/: the Prolog source next to the OCaml code the
# JIT generates for it (mi_jit:compile_all), for every benchmark of bench/main.pl and the
# JIT regression test, and the decisions behind it (mi_jit:explain) in
# <name>/explain.txt.  Run from anywhere after `make`.
cd "$(dirname "$0")/.." || exit 1
MI=$(pwd)/MI_Pl.opt
gen() {   # gen NAME SOURCE-FILE   (consulted from its own directory)
  name=$1; src=$2; out=jit_examples/$name
  mkdir -p "$out"
  cp "$src" "$out/$name.pl"
  ( cd "$(dirname "$src")" && timeout 300 "$MI" -noinfo -nologo --goal \
      "use_module(library(lists)), use_module(library(between)), use_module(library(compat)), \
       consult('$(basename "$src")'), \
       mi_jit:source_file('$(pwd)/../$out/$name.jit.ml'), mi_jit:verbose(true), mi_jit:compile_all, \
       write('=== EXPLAIN ==='), nl, mi_jit:explain, halt" \
      </dev/null 2>&1 ) | sed 's/\x1b\[[0-9;]*m//g' > "$out/run.tmp"
  sed '/^=== EXPLAIN ===$/,$d' "$out/run.tmp" | grep '^% jit' | grep -v '^% jit: .*ocamlopt.* -shared ' > "$out/jit.log"
  sed '1,/^=== EXPLAIN ===$/d' "$out/run.tmp" > "$out/explain.txt"
  rm -f "$out/run.tmp"
  printf '%-22s %s\n' "$name" "$(grep 'predicates compiled\|failed\|unavailable' "$out/jit.log" | sed 's/% jit: //')"
}
for p in $(sed -n 's/^(:-\[\([a-z_0-9]*\)\],bench(.*/\1/p' bench/main.pl); do
  gen "$p" "bench/$p.pl"
done
gen regr_jit testing/regr_jit.pl
