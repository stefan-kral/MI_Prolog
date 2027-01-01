#!/bin/sh
# clpz benchmarks: bench/clpz/examples_bench.pl (triska/clpz example programs)
# and bench/clpz/clpzb.pl (micro benchmark), each in three modes, one process
# per mode:
#   plain -- interpreted
#   user  -- mi_jit:compile_all (user code)
#   clpz  -- mi_jit:compile_all + mi_jit:compile_all(clpz) (library clpz jitted too)
# Prints a table of CPU milliseconds (statistics(runtime)); "compile" is the
# time spent in the jit calls.  MI has no inference counter, so only time.
#
# Usage:  sh bench/clpz/run.sh [examples|clpzb ...]     (default: both)
#         MODES="plain clpz" sh bench/clpz/run.sh
#         TIMEOUT=600 sh bench/clpz/run.sh
set -u
HERE=$(CDPATH= cd -- "$(dirname -- "$0")" && pwd)
ROOT=$(dirname -- "$(dirname -- "$HERE")")
cd "$ROOT" || exit 2                      # MI finds library/ relative to the cwd
MI="${MI_PL:-./MI_Pl.opt}"
[ -x "$MI" ] || { echo "run.sh: MI binary '$MI' not found -- run 'make'" >&2; exit 2; }
MODES="${MODES:-plain user clpz}"; TO="${TIMEOUT:-300}"
BENCHES="${*:-examples clpzb}"
TMP=$(mktemp -d); trap 'rm -rf "$TMP"' EXIT

for b in $BENCHES; do
  case $b in
    examples) f=bench/clpz/examples_bench ;;
    clpzb)    f=bench/clpz/clpzb ;;
    *) echo "run.sh: unknown benchmark '$b'" >&2; exit 2 ;;
  esac
  for m in $MODES; do
    timeout "$TO" "$MI" -noinfo -nologo --goal "['$f'], run($m), halt" </dev/null 2>&1 \
      | grep -E "^$m [a-z0-9_]+ ([0-9]+|FAILED)\$" > "$TMP/$b.$m" \
      || echo "$m (no output: timeout or error)" > "$TMP/$b.$m"
  done
  echo "== $b"
  printf '%-15s' workload; for m in $MODES; do printf '%9s' "$m"; done; echo
  awk '{print $2}' "$TMP/$b".* | awk '!s[$0]++' | while read -r w; do
    printf '%-15s' "$w"
    for m in $MODES; do
      v=$(awk -v w="$w" '$2==w {print $3}' "$TMP/$b.$m"); printf '%9s' "${v:--}"
    done; echo
  done
done
