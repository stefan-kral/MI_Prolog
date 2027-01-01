# sh tools/oc_diff/guard.sh FROM TO [COUNT]: random predicates with a type test on a repeated head variable
# (guard.py): interpreted = jitted, but for which of several failed occurs checks is reported; with
# OLD=/path/to/MI_Pl.opt also that other build = this one, line by line
B=${B:-./MI_Pl.opt}; D=$(mktemp -d); trap 'rm -rf "$D"' EXIT
r() { timeout -k 2 ${T:-100} $1 -noinfo -nologo --goal "consult('$D/g.pl'), $2, run, halt" </dev/null 2>/dev/null | grep '^\(error\|true\)-' | sed 's/\b_[0-9A-Z][0-9A-Z]*/_/g'; }
n() { diff $1 $2 | grep -c '^[<>]'; }
for s in $(seq $1 $2); do python3 tools/oc_diff/guard.py $s ${3:-100} > $D/g.pl
r $B true > $D/i; r $B "mi_jit:source_file('$D/src.ml'), mi_jit:compile_all" > $D/j
for m in i j; do sed 's/err(.*/err/' $D/$m > $D/$m.e; done
printf '%s' "$s: $(wc -l < $D/i) lines, $(grep -c 'err(' $D/i) errors, $(grep -c same_atomic $D/src.ml) guards, interpreted/jitted $(n $D/i.e $D/j.e)"
[ -n "$OLD" ] && { r $OLD true > $D/oi; r $OLD mi_jit:compile_all > $D/oj; printf '%s' ", old/new interpreted $(n $D/oi $D/i) jitted $(n $D/oj $D/j)"; }
echo; done
