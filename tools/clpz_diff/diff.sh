#!/bin/sh
# usage: sh tools/clpz_diff/diff.sh SEED COUNT   (run from the repo root)
# Differential test of library(clpz) (MI) against SWI-Prolog's clpfd.
#
# gen.py writes COUNT random cases (arithmetic incl. div/mod/rem/^/min/max/abs,
# reification, element, circuit, zcompare, all_different/all_distinct, sum,
# scalar_product, tuples_in, lex_chain, global_cardinality; labeling options;
# some cases near 2^62 and 2^64).  run.pl prints per case the sorted labeling
# solutions, the domains after posting (prop mode), or the error.  Results
# land in $TMPDIR/clpz_diff_SEED/: swi.res, mi.res, diff.txt; with
# scryer-prolog on the PATH the differing cases are rerun under Scryer's clpz
# and verdict.txt says who agrees with whom (mi=scryer: usually a SWI bug or
# SWI propagating more; swi=scryer / all differ: look at MI).
# show.py DIR [PATTERN] lists differing cases; reduce.pl shrinks one:
#   swipl tools/clpz_diff/reduce.pl -- $TMPDIR/clpz_diff_SEED/cases.pl ID
# Domain differences in prop mode are often only propagation strength.
# MIX selects the generator: v1 (default) as above; v2 aliasing/binding steps
# interleaved with posting, labeling([min(E)]) objective sequences, copy_term/3
# residuals re-posted; v3 cumulative/disjoint2/automaton/chain/serialized/gcc,
# freeze/2 and dif/2 on the same variables, findall/3 copies; v4 infinite and
# half-infinite domains, propagation only; v5 aliasing: the same variable
# several times in one constraint (tuples_in, serialized, cumulative,
# circuit, X*X, max(X,X), gcc counts, ...) and two variables unified after
# posting (SWI is wrong on tuples_in with a repeated variable).  MI_PRE="mi_jit:compile_all, mi_jit:compile_all(clpz)"
# runs MI's side with clpz compiled by the JIT.
set -u
D=$(cd "$(dirname "$0")" && pwd); R=$(cd "$D/../.." && pwd)
W=${TMPDIR:-/tmp}/clpz_diff_${MIX:-v1}_$1; mkdir -p "$W"
python3 "$D/gen.py" "$1" "$2" "$W/cases.pl" ${MIX:-v1}
printf ':- use_module(library(clpfd)).\n:- consult(%s).\n:- consult(%s).\n' "'$W/cases.pl'" "'$D/run.pl'" > "$W/swi.pl"
printf ':- use_module(library(clpz)).\n:- use_module(library(lists)).\n:- consult(%s).\n:- consult(%s).\n' "'$W/cases.pl'" "'$D/run.pl'" > "$W/mi.pl"
timeout ${TMO:-600} swipl -q -g "consult('$W/swi.pl'), run_all, halt" > "$W/swi.out" 2> "$W/swi.err"
( cd "$R" && timeout ${TMO:-600} ./MI_Pl.opt -noinfo -nologo --goal "consult('$W/mi.pl'), ${MI_PRE:-true}, run_all, halt" < /dev/null > "$W/mi.out" 2> "$W/mi.err" )
grep -E '^[0-9]+: ' "$W/mi.out" > "$W/mi.res"; grep -E '^[0-9]+: ' "$W/swi.out" > "$W/swi.res"
echo "cases $2  swi $(wc -l < "$W/swi.res")  mi $(wc -l < "$W/mi.res")"
diff "$W/swi.res" "$W/mi.res" > "$W/diff.txt"; echo "differing lines: $(grep -c '^<' "$W/diff.txt")"
echo "$W"
# Arbitration: run the differing cases under Scryer (library(clpz), the
# original MI's clpz derives from).  verdict.txt: per case MI / SWI / Scryer.
if command -v scryer-prolog >/dev/null 2>&1 && [ -s "$W/diff.txt" ]; then
  python3 - "$W" <<'PY'
import re, sys
w = sys.argv[1]
rs = lambda f: {l.split(':',1)[0]: l.split(':',1)[1].strip() for l in open(f) if re.match(r'\d+: ', l)}
s, m = rs(w + '/swi.res'), rs(w + '/mi.res')
ids = {k for k in s if s[k] != m.get(k)}
with open(w + '/arb.pl', 'w') as f:
    f.write(':- use_module(library(clpz)).\n:- use_module(library(lists)).\n:- use_module(library(iso_ext)).\n')
    for l in open(w + '/cases.pl'):
        mm = re.match(r'case\((\d+),', l)
        if mm and mm.group(1) in ids: f.write(l)
PY
  ( cd "$W" && timeout ${TMO:-600} scryer-prolog arb.pl "$D/run.pl" -g "run_all,halt" < /dev/null > scryer.out 2> scryer.err )
  grep -E '^[0-9]+: ' "$W/scryer.out" > "$W/scryer.res"
  python3 - "$W" <<'PY'
import re, sys
w = sys.argv[1]
rs = lambda f: {l.split(':',1)[0]: re.sub(r'\s', '', l.split(':',1)[1]) for l in open(f) if re.match(r'\d+: ', l)}
s, m, c = rs(w + '/swi.res'), rs(w + '/mi.res'), rs(w + '/scryer.res')
n = {'mi=scryer': 0, 'swi=scryer': 0, 'all differ': 0}
with open(w + '/verdict.txt', 'w') as f:
    for k in sorted(c, key=int):
        v = 'mi=scryer' if c[k] == m.get(k) else 'swi=scryer' if c[k] == s.get(k) else 'all differ'
        n[v] += 1
        f.write(f'{k}: {v}\n')
print('  verdict:', n)
PY
fi
