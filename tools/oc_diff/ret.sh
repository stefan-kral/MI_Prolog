# sh tools/oc_diff/ret.sh FROM TO [COUNT]: random programs with outputs (ret.py): interpreted = jitted =
# jitted without return forms = interpreted without; how many calls used one (jitted)
B=${B:-./MI_Pl.opt}; D=$(mktemp -d); trap 'rm -rf "$D"' EXIT
for s in $(seq $1 $2); do python3 tools/oc_diff/ret.py $s ${3:-200} > $D/r.pl
r() { timeout -k 2 ${T:-100} $B -noinfo -nologo --goal "$1, consult('$D/r.pl'), $2, run, halt" </dev/null 2>/dev/null | grep '^[0-9]'; }
r true true > $D/i; MI_INTERP_RETURN=0 r true true > $D/n; r true "mi_jit:source_file('$D/src.ml'), mi_jit:compile_all" > $D/j; r "set_prolog_flag(jit_return,false)" mi_jit:compile_all > $D/o
cat $D/j $D/i > $D/both
echo "$s $(wc -l < $D/i) interp/jit $(diff $D/i $D/j | grep -c '^[<>]') ohne/mit $(cat $D/o $D/n | diff - $D/both | grep -c '^[<>]') forms $(grep -c 'return_call' $D/src.ml) more $(grep -c 'er(\|ex(' $D/i)"
[ -n "$KEEP" ] && cp $D/r.pl $D/i $D/j $D/o $KEEP; done
