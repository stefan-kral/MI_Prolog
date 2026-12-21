#!/bin/sh
# clpz benchmarks across systems: MI interpreted, MI with clpz jitted,
# SWI-Prolog (library(clpfd) via a shim library(clpz)), Scryer Prolog (its
# own library(clpz)), Trealla (`tpl`, its library(clpz)) and PrologEx (Scryer's library(clpz); with its JIT and
# with --no-jit; `prolog-ex` in PATH, PROLOG_EX= overrides).  Each cell: the minimum over REPS processes of the
# workload's CPU milliseconds (statistics(runtime)); "--": not available or
# failed.  Run from anywhere; needs ./MI_Pl.opt (make), swipl and
# scryer-prolog in PATH (SCRYER=/path overrides).
#
# Usage:  sh bench/clpz/compare.sh [examples|clpzb ...]      (default: both)
#         REPS=5 TIMEOUT=600 sh bench/clpz/compare.sh
set -u
HERE=$(CDPATH= cd -- "$(dirname -- "$0")" && pwd)
ROOT=$(dirname -- "$(dirname -- "$HERE")")
cd "$ROOT" || exit 2
MI="$ROOT/MI_Pl.opt"; REPS="${REPS:-3}"; TO="${TIMEOUT:-600}"
SCRYER="${SCRYER:-$(command -v scryer-prolog || true)}"
SWI="$(command -v swipl || true)"
TPL="$(command -v tpl || true)"            # Trealla Prolog (its library(clpz))
PX="$(command -v "${PROLOG_EX:-prolog-ex}" || true)"
BENCHES="${*:-examples clpzb}"
TMP=$(mktemp -d); trap 'rm -rf "$TMP"' EXIT
SYSTEMS="${SYSTEMS:-mi mijit swi scryer tpl px pxn}"

# a copy of bench file $1 for system $2: absolute paths, the system's shims
prepare() {
  case $1 in examples) base=examples_bench ;; *) base=$1 ;; esac
  src="$HERE/$base.pl"; dst="$TMP/$1_$2.pl"
  # relative paths are the repository's: PrologEx resolves them against the
  # loading file (in $TMP), not the current directory
  sed "s#ensure_loaded('\([^/]\)#ensure_loaded('$ROOT/\1#" "$src" > "$dst"
  case $2 in
    tpl)    sed -i "s#use_module(library(compat))#use_module('$HERE/shims/scryer/compat')#" "$dst" ;;
    px|pxn) # no library(compat); findnsols/4 fails there (calls findnsols/5)
            sed -i "s#use_module(library(compat))#use_module('$HERE/shims/scryer/compat')#" "$dst" ;;
    scryer) sed -i -e "s#use_module(library(compat))#use_module('$HERE/shims/scryer/compat')#" \
                   -e 's#^:- ensure_loaded(#:- include(#' "$dst"     # Scryer: no ensure_loaded/1 directive
            # import clpz before the first include: re-importing it from a later
            # included file broke clauses compiled before (Scryer 0.10.0)
            sed -i '1i :- use_module(library(clpz)).' "$dst" ;;
  esac
  printf '%s' "$dst"; }

run_one() {   # system bench -> lines "mode workload ms"
  f=$(prepare "$2" "$1")
  case $1 in
    mi)     [ -x "$MI" ] && timeout "$TO" "$MI" -noinfo -nologo --goal "['$f'], run(plain), halt" ;;
    mijit)  [ -x "$MI" ] && timeout "$TO" "$MI" -noinfo -nologo --goal "['$f'], run(clpz), halt" ;;
    swi)    [ -n "$SWI" ] && timeout "$TO" "$SWI" -q -g "asserta(user:file_search_path(library,'$HERE/shims/swi')), consult('$f'), run(plain), halt" -t halt ;;
    scryer) [ -n "$SCRYER" ] && timeout "$TO" "$SCRYER" -g "run(plain), halt" "$f" ;;
    tpl)    [ -n "$TPL" ] && timeout "$TO" "$TPL" -q -g "run(plain), halt" "$f" ;;
    px)     [ -n "$PX" ] && timeout "$TO" "$PX" "$f" -g "run(plain)" -q ;;
    pxn)    [ -n "$PX" ] && timeout "$TO" "$PX" "$f" -g "run(plain)" -q --no-jit ;;
  esac </dev/null 2>/dev/null | grep -E "^[a-z]+ [a-z0-9_]+ ([0-9.]+|FAILED)\$"; }

for b in $BENCHES; do
  for s in $SYSTEMS; do
    : > "$TMP/$b.$s"
    i=0; while [ "$i" -lt "$REPS" ]; do run_one "$s" "$b" >> "$TMP/$b.$s"; i=$((i+1)); done
  done
  echo "== $b   (ms, min of $REPS)"
  printf '%-15s' workload; for s in $SYSTEMS; do printf '%10s' "$s"; done; echo
  awk '{print $2}' "$TMP/$b".* | awk '$0 != "compile" && !s[$0]++' | while read -r w; do
    printf '%-15s' "$w"
    for s in $SYSTEMS; do
      v=$(awk -v w="$w" '$2==w && $3 != "FAILED" {print $3}' "$TMP/$b.$s" | sort -n | head -1)
      if [ -n "$v" ]; then printf '%10.0f' "$v"; else printf '%10s' --; fi
    done; echo
  done
done
