# sh tools/oc_diff/ret.sh FROM TO [COUNT]: random programs with outputs (ret.py): interpreted = jitted =
# jitted without return forms; how many calls used one
B=${B:-./MI_Pl.opt}; D=$(mktemp -d); trap 'rm -rf "$D"' EXIT
for s in $(seq $1 $2); do python3 tools/oc_diff/ret.py $s ${3:-200} > $D/r.pl
r() { timeout -k 2 ${T:-100} $B -noinfo -nologo --goal "$1, consult('$D/r.pl'), $2, run, halt" </dev/null 2>/dev/null | grep '^[0-9]'; }
r true true > $D/i; r true "jit_source_file('$D/src.ml'), jit_all" > $D/j; r "set_prolog_flag(jit_return,false)" jit_all > $D/o
echo "$s $(wc -l < $D/i) interp/jit $(diff $D/i $D/j | grep -c '^[<>]') ohne/mit $(diff $D/o $D/j | grep -c '^[<>]') forms $(grep -c 'return_call' $D/src.ml) more $(grep -c 'er(\|ex(' $D/i)"
[ -n "$KEEP" ] && cp $D/r.pl $D/i $D/j $D/o $KEEP; done
