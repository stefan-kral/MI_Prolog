#!/bin/sh
# Instructions per benchmark iteration, jitted, of two builds -- deterministic,
# unlike times (which scatter +-5..20 % here).  Counts with valgrind's
# cachegrind (I refs) of jit_drv_run(N) minus jit_drv_run(1): start-up,
# consult, mi_jit:compile_all and loading the plugin cancel out.
#
# Usage:  OLD=/path/to/other/checkout sh bench/jit_instr.sh [prog ...]
#         (default progs: the benchmarks of bench/main.pl; both checkouts
#          built with make; SCALE scales main.pl's counts, default 0.02)
# e.g.    git worktree add /tmp/old origin/main && (cd /tmp/old && make)
#         OLD=/tmp/old sh bench/jit_instr.sh nreverse qsort
cd "$(dirname "$0")/.." || exit 1
NEW=$(pwd)
OLD=${OLD:?set OLD to the checkout to compare with}
SCALE=${SCALE:-0.02}
PROGS=${*:-$(sed -n 's/^(:-\[\([a-z_0-9]*\)\],bench(.*/\1/p' bench/main.pl)}
command -v valgrind >/dev/null || { echo "needs valgrind"; exit 2; }

ir() {   # ir DIR PROG N -> instructions
  (cd "$1/bench" && valgrind --tool=cachegrind --cache-sim=no --cachegrind-out-file=/dev/null \
     ../MI_Pl.opt -noinfo -nologo --goal "['jit_drv'], ['$2'], mi_jit:compile_all, jit_drv_run($3), halt" \
     </dev/null 2>&1 | grep 'I *refs' | sed 's/.*refs://' | tr -dc '0-9')
}
printf '%-18s %6s %14s %14s %9s\n' program n old new change
for p in $PROGS; do
  n=$(sed -n "s/^(:-\[$p\],bench(\([0-9]*\))).*/\1/p" bench/main.pl)
  n=$(awk -v n="${n:-100}" -v s="$SCALE" 'BEGIN { m = int(n*s); print (m < 2 ? 2 : m) }')
  for v in old new; do
    d=$([ $v = old ] && echo "$OLD" || echo "$NEW")
    ir "$d" "$p" 1 >/dev/null                         # compile/cache the plugin
    a=$(ir "$d" "$p" 1); b=$(ir "$d" "$p" "$n")
    eval "$v=$(( (b - a) / (n - 1) ))"
  done
  printf '%-18s %6s %14s %14s %9s\n' "$p" "$n" "$old" "$new" \
    "$(awk -v a="$old" -v b="$new" 'BEGIN { if (a > 0) printf "%+.2f%%", (b-a)*100/a }')"
done
