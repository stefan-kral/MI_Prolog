# sh tools/oc_diff/idx.sh FROM TO [COUNT]: random predicates, with an index (static, dynamic) and without
# (idx.py), interpreted and jitted: differences, queries that end with an error
B=${B:-./MI_Pl.opt}; D=$(mktemp -d); trap 'rm -rf "$D"' EXIT; C=${3:-1000}
for s in $(seq $1 $2); do python3 tools/oc_diff/idx.py $s $C > $D/r.pl
for m in true mi_jit:compile_all; do timeout -k 2 100 $B -noinfo -nologo --goal "consult('$D/r.pl'), $m, run, halt" </dev/null 2>/dev/null | grep '^diff\|^summe' > $D/$m
[ -n "$SHOW" ] && head -$SHOW $D/$m; echo "$m $(tail -1 $D/$m | sed 's/summe(\(.*\),\(.*\))/\1 \2/')"; done; done | awk -v c=$C '/^diff/{print;next}{n[$1]+=c;d[$1]+=$2;e[$1]+=$3; if(NF<3) x[$1]++} END{for(m in n) print m, n[m], "Anfragen", d[m], "Abw.", e[m]/2, "mit Fehler", x[m]+0, "Laeufe abgebrochen"}'
