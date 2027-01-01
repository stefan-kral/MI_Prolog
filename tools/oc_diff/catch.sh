# sh tools/oc_diff/catch.sh FROM TO [plain]: catch/3 in clause bodies, 300 random clauses per seed, against SWI, interpreted and jitted
# without plain some lines differ: which error is/2 reports, and a frozen catcher wakes before the recovery runs (SWI: after);
# SWI compares ball and catcher before it undoes the goal: catch((X=1,throw(2)),X,true) is an error there, here X = 2 (ISO)
B=${B:-./MI_Pl.opt}; D=$(mktemp -d)
for s in $(seq $1 $2); do python3 tools/oc_diff/catch.py $s 300 $3 > $D/c.pl
swipl -q -g "set_prolog_flag(optimise_unify,false),set_prolog_flag(occurs_check,error),style_check(-singleton),style_check(-discontiguous),consult('$D/c.pl'),run,halt" </dev/null 2>$D/err | grep '^[0-9]' > $D/swi
for m in true mi_jit:compile_all; do timeout 120 $B -noinfo -nologo --goal "consult('$D/c.pl'), $m, run, halt" </dev/null 2>/dev/null | grep '^[0-9]' > $D/$m; echo "$s $m $(wc -l < $D/swi) $(diff $D/swi $D/$m | grep -c '^[<>]')"; done
[ -n "$KEEP" ] && cp $D/* $KEEP; done | awk '{n[$2]+=$3; d[$2]+=$4; if($4) print} END{for(m in n) print m,n[m],"Zeilen",d[m],"Abw."}'
