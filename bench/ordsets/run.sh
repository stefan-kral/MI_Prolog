#!/bin/sh
# library(ordsets) across systems:
#   mi-nat   MI, native library(ordsets) (Lib__ordsets)
#   mi-pl    MI, the Prolog library (ordsets_pl.pl = Scryer's/SWI's), interpreted
#   mi-pljit MI, the Prolog library with mi_jit:compile_all
#   swi      SWI-Prolog's library(ordsets)
#   scryer   Scryer Prolog's library(ordsets)
# K repetitions per workload (default 50); minimum of R processes (default 3).
cd "$(dirname "$0")" || exit 1
HERE=$(pwd)
MI=../../MI_Pl.opt; K=${K:-50}; R=${R:-3}
WS="union union_f subtract intersection symdiff subset disjoint memberchk add_element union_all list_to_set"
SYSTEMS="mi-nat mi-pl mi-pljit swi scryer"
GOALS=""; for w in $WS; do GOALS="$GOALS ob_run($w,$K),"; done
TMP=$(mktemp -d); trap 'rm -rf "$TMP"' EXIT
for s in $SYSTEMS; do
  for r in $(seq 1 $R); do
    case $s in
      mi-nat)   timeout 600 $MI -noinfo -nologo -imports off --goal "use_module(library(ordsets)), use_module(library(between)), use_module(library(lists)), ['$HERE/ordsets_bench'], ob_check(C), write(check(C)), nl,$GOALS halt" ;;
      mi-pl)    timeout 600 $MI -noinfo -nologo -imports off --goal "use_module('$HERE/ordsets_pl.pl'), use_module(library(between)), use_module(library(lists)), ['$HERE/ordsets_bench'], ob_check(C), write(check(C)), nl,$GOALS halt" ;;
      mi-pljit) timeout 600 $MI -noinfo -nologo -imports off --goal "use_module('$HERE/ordsets_pl.pl'), use_module(library(between)), use_module(library(lists)), ['$HERE/ordsets_bench'], mi_jit:compile_all, mi_jit:compile_all(ordsets_pl), ob_check(C), write(check(C)), nl,$GOALS halt" ;;
      swi)      timeout 600 swipl -q -g "use_module(library(ordsets)), consult('$HERE/ordsets_bench'), ob_check(C), write(check(C)), nl,$GOALS halt" -t halt ;;
      scryer)   printf ':- use_module(library(ordsets)).\n:- use_module(library(between)).\n:- use_module(library(lists)).\n:- use_module(library(time)).\n:- include("%s").\n' "$HERE/ordsets_bench.pl" > "$TMP/sc.pl"
                timeout 600 scryer-prolog -g "ob_check(C), write(check(C)), nl,$GOALS halt" "$TMP/sc.pl" ;;
    esac </dev/null 2>&1 | sed 's/\x1b\[[0-9;]*m//g' > "$TMP/$s.$r"
  done
done
printf '%-13s' workload; for s in $SYSTEMS; do printf '%9s' $s; done; printf '   (ms for %s runs, min of %s)\n' $K $R
for w in $WS; do
  printf '%-13s' $w
  for s in $SYSTEMS; do
    t=$(cat "$TMP/$s".* | sed -n "s/^time($w, *\([0-9.]*\))/\1/p" | sort -g | head -1)
    if [ -n "$t" ]; then printf '%9.0f' "$t"; else printf '%9s' -; fi
  done; echo
done
for s in $SYSTEMS; do printf '%-9s %s\n' $s "$(grep -h '^check' "$TMP/$s.1" | head -1)"; done
