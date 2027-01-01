#!/bin/sh
# Time every benchmark of bench/main.pl without and with mi_jit:compile_all, check that
# both give the same first result.  SCALE scales main.pl's iteration counts.
cd "$(dirname "$0")" || exit 1
MI=../MI_Pl.opt
SCALE=${SCALE:-0.1}
TO=${TO:-600}
printf '%-20s %10s %10s %8s  %s\n' program plain_ms jit_ms speedup jit
sed -n 's/^(:-\[\([a-z_0-9]*\)\],bench(\([0-9]*\))).*/\1 \2/p' main.pl | while read p n; do
  n=$(awk -v n="$n" -v s="$SCALE" 'BEGIN { m = int(n*s); print (m < 1 ? 1 : m) }')
  for mode in plain jit; do
    J=""; [ $mode = jit ] && J="mi_jit:compile_all, "
    timeout -k 2 "$TO" $MI -noinfo -nologo \
      --goal "['jit_drv'], ['$p'], ${J}jit_drv_run($n), halt" </dev/null 2>&1 \
      | sed 's/\x1b\[[0-9;]*m//g' > /tmp/jit_bench.$mode
  done
  tp=$(grep -o 'time_ms([0-9.]*)' /tmp/jit_bench.plain | tr -dc '0-9.')
  tj=$(grep -o 'time_ms([0-9.]*)' /tmp/jit_bench.jit | tr -dc '0-9.')
  info=$(grep -o 'jit: [0-9]* of [0-9]* predicates compiled' /tmp/jit_bench.jit | sed 's/jit: //; s/ predicates compiled//')
  rp=$(grep '^result ' /tmp/jit_bench.plain); rj=$(grep '^result ' /tmp/jit_bench.jit)
  same=""; [ "$rp" = "$rj" ] || same="  RESULT DIFFERS"
  sp=$(awk -v a="$tp" -v b="$tj" 'BEGIN { if (b > 0) printf "%.2fx", a/b; else print "-" }')
  printf '%-20s %10s %10s %8s  %s%s\n' "$p" "${tp:--}" "${tj:--}" "$sp" "$info" "$same"
done
