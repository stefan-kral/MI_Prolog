# sh tools/oc_diff/mix.sh FROM TO [COUNT]: random mixed programs (mix.py), four runs each: interpreted, jitted, and
# both with a tiny minor heap; the four must agree but for which of several failed occurs checks is reported.
# SWI=1: also the number of lines that differ from swipl.  KEEP=DIR: programs and outputs of runs that differ.
B=${B:-./MI_Pl.opt}; D=$(mktemp -d); trap 'rm -rf "$D"' EXIT; T=${T:-200}
r() { timeout -k 2 $T $B -noinfo -nologo --goal "consult('$D/m.pl'), $1, run, halt" </dev/null 2>$2.err | grep '^[0-9][0-9]* ' > $2; }
e() { sed 's/error(occurs_check([^ ]*/error(occurs_check/' $1; }
n() { e $1 > $D/n1; e $2 > $D/n2; diff $D/n1 $D/n2 | grep -c '^[<>]'; }
for s in $(seq $1 $2); do python3 tools/oc_diff/mix.py $s ${3:-300} > $D/m.pl
r true $D/i; r mi_jit:compile_all $D/j; MI_MINOR_HEAP_WORDS=256 r true $D/it; MI_MINOR_HEAP_WORDS=256 r mi_jit:compile_all $D/jt
a=$(n $D/i $D/j); b=$(n $D/i $D/it); c=$(n $D/j $D/jt); l=$(wc -l < $D/i)
printf '%s' "$s: $l lines, interpreted/jitted $a, tiny heap $b $c"
[ -n "$SWI" ] && { timeout -k 2 $T swipl -q -g "set_prolog_flag(occurs_check,error),style_check(-singleton),style_check(-discontiguous),style_check(-no_effect),consult('$D/m.pl'),run,halt" </dev/null 2>/dev/null | grep '^[0-9][0-9]* ' > $D/s; printf '%s' ", swi $(n $D/i $D/s)"; }
[ "$a$b$c" != 000 -o $l -ne ${3:-300} ] && { printf ' <<<'; [ -n "$KEEP" ] && { mkdir -p $KEEP/$s; cp $D/m.pl $D/i $D/j $D/it $D/jt $D/*.err $KEEP/$s; }; }
[ -n "$SWI" ] && [ -n "$KEEP" ] && { mkdir -p $KEEP/swi$s; cp $D/m.pl $D/i $D/s $KEEP/swi$s; }
echo; done
