#!/bin/sh
# sh tools/clpz_diff/truth.sh SEED COUNT [MIX] [GOAL]: COUNT random cases (gen.py, MIX v1 to v8; default v6) solved by
# MI (after GOAL, e.g. "mi_jit:compile_all, mi_jit:compile_all(clpz)") and judged by brute force (truth.pl, needs swipl but no solver).
# Prints the cases judged WRONG and the counts.
D=$(cd "$(dirname "$0")" && pwd); W=${TMPDIR:-/tmp}/clpz_truth_${3:-v6}_$1; mkdir -p "$W"
python3 "$D/gen.py" "$1" "$2" "$W/cases.pl" ${3:-v6}
printf ':- use_module(library(clpz)).\n:- use_module(library(lists)).\n:- consult(%s).\n:- consult(%s).\n' "'$W/cases.pl'" "'$D/run.pl'" > "$W/mi.pl"
timeout ${TMO:-600} ${B:-./MI_Pl.opt} -noinfo -nologo --goal "consult('$W/mi.pl'), ${4:-true}, run_all, halt" < /dev/null > "$W/mi.out" 2> "$W/mi.err"
grep -aE '^[0-9]+: ' "$W/mi.out" > "$W/mi.res"
echo "${3:-v6} $1: $(wc -l < "$W/mi.res") of $2 cases; $(timeout ${TMO:-600} swipl "$D/truth.pl" -- "$W" 2>&1 | cut -c1-${CUT:-300})"
