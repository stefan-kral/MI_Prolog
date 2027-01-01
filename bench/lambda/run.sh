#!/bin/sh
# Compare library(lambda) variants on the workloads of lambda_bench.pl:
#   pl      lambda_pl.pl (Prolog), interpreted
#   pl-jit  lambda_pl.pl with mi_jit:compile_all
#   native  library(lambda) (Lib__lambda, OCaml)
#   nat-jit library(lambda) with mi_jit:compile_all (only the workload code is compiled)
# K repetitions per workload (default 200); minimum of R runs (default 3).
cd "$(dirname "$0")" || exit 1
MI=../../MI_Pl.opt
K=${K:-200}; R=${R:-3}
WS="plain_pred map_arith map_pred map_partial map3 foldl_sum free_var big_body nondet hat_only"
for v in pl pl-jit native nat-jit; do
  case $v in
    pl|pl-jit) LOAD="use_module('lambda_pl.pl')" ;;
    *)         LOAD="use_module(library(lambda))" ;;
  esac
  J=""; case $v in pl-jit) J="mi_jit:compile_all, mi_jit:compile_all(lambda_pl), " ;; nat-jit) J="mi_jit:compile_all, " ;; esac
  GOALS=""
  for w in $WS; do GOALS="$GOALS lb_run($w,$K),"; done
  for r in $(seq 1 $R); do
    timeout 600 $MI -noinfo -nologo -imports off \
      --goal "$LOAD, ['lambda_bench'], ${J}lb_check(C), write(check(C)), nl,$GOALS halt" </dev/null 2>&1 \
      | sed 's/\x1b\[[0-9;]*m//g' > /tmp/lambda_bench.$v.$r
  done
done
printf '%-12s %8s %8s %8s %8s   (ms for %s runs, min of %s)\n' workload pl pl-jit native nat-jit $K $R
for w in $WS; do
  row=$(printf '%-12s' $w)
  for v in pl pl-jit native nat-jit; do
    t=$(cat /tmp/lambda_bench.$v.* | sed -n "s/^time($w,\([0-9]*\))/\1/p" | sort -n | head -1)
    row="$row $(printf '%8s' ${t:--})"
  done
  echo "$row"
done
for v in pl pl-jit native nat-jit; do
  printf '%-8s %s\n' $v "$(grep -h '^check' /tmp/lambda_bench.$v.1) $(grep -ho "jit: [0-9]* of [0-9]* predicates compiled" /tmp/lambda_bench.$v.1 | tr "\n" " ")"
done
