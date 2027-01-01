# sh tools/oc_diff/ctl.sh FROM TO [frames|cleanup|bindings|conds|statics]: random control constructs (cuts, ->, *->, \+,
# catch/3, ...), 300 clause sets per seed, against SWI, interpreted and jitted
B=${B:-./MI_Pl.opt}; D=$(mktemp -d)
for s in $(seq $1 $2); do python3 tools/oc_diff/ctl.py $s 300 $3 > $D/ctl.pl
swipl -q -g "set_prolog_flag(occurs_check,error),style_check(-singleton),style_check(-discontiguous),consult('$D/ctl.pl'),run,halt" </dev/null 2>$D/ctl.err | grep '^[0-9]' > $D/ctl.swi
for m in true mi_jit:compile_all; do timeout 60 $B -noinfo -nologo --goal "consult('$D/ctl.pl'), $m, run, halt" </dev/null 2>/dev/null | grep '^[0-9]' > $D/ctl.$m; echo "$s $m $(wc -l < $D/ctl.swi) $(diff $D/ctl.swi $D/ctl.$m | grep -c '^[<>]')"; done; done | awk '{n[$2]+=$3; d[$2]+=$4; if($4) print} END{for(m in n) print m,n[m],"Zeilen",d[m],"Abw."}'
