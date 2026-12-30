#!/bin/sh
# testing/lgt/run.sh [-u] [-v] [FILTER]
# Logtalks Konformitätstests (tests/) in MI, je Testdatei ein Prozess.
# FILTER: Teil des Pfads unter tests/, z. B. predicates/retract_1 oder syntax.
# baseline.txt hält die Tests, die MI derzeit verfehlt ("DATEI TEST");
# gemeldet werden nur Abweichungen davon: NEU (Regression) und BEHOBEN.
# -v: die verfehlten Tests mit Grund.  -u: baseline.txt neu schreiben.
# Exit 1 bei einer Regression.
HERE=$(cd "$(dirname "$0")" && pwd)
MI=${MI:-$HERE/../../MI_Pl.opt}
# was die Tests ohne Import voraussetzen und MI in Bibliotheken hat
LIBS=true
for l in lists terms between compat answer_sequences; do LIBS="$LIBS, use_module(library($l))"; done
update=0; verbose=0; filter=
for a in "$@"; do case $a in -u) update=1;; -v) verbose=1;; *) filter=$a;; esac; done
LC_ALL=C; export LC_ALL
TMP=$(mktemp -d); trap 'rm -rf "$TMP"' EXIT
(cd "$HERE/tests" && find . -name 'tests*.lgt' | sed 's|^\./||' | sort) | grep -F -- "$filter" > "$TMP/files"
: > "$TMP/now"; : > "$TMP/why"; : > "$TMP/sum"
while read -r f; do
  d=$(dirname "$f"); b=$(basename "$f"); n=${f%.lgt}; n=${n%/tests}
  rm -rf "$TMP/w"; cp -R "$HERE/tests/$d" "$TMP/w"            # manche Tests schreiben in ihren Ordner
  (cd "$TMP/w" && "$MI" -noinfo -nologo --goal \
     "$LIBS, consult('$HERE/lgtunit.pl'), lgt:run('$TMP/w/', '$b'), halt" </dev/null 2>&1) |
    LC_ALL=C sed -n 's/^.*@@//p' > "$TMP/out"
  total=$(sed -n 's/^total //p' "$TMP/out"); 
  ok=$(grep -c '^passed ' "$TMP/out"); sk=$(grep -c '^skipped ' "$TMP/out")
  bad=$(grep -c '^FAIL ' "$TMP/out"); un=$(grep -c '^UNREADABLE ' "$TMP/out")
  sed -n "s|^FAIL ||p" "$TMP/out" | while IFS='	' read -r t why; do
    printf '%s %s\n' "$n" "$t" >> "$TMP/now"; printf '%s %s\t%s\n' "$n" "$t" "$why" >> "$TMP/why"; done
  sed -n "s|^UNREADABLE |$n UNREADABLE	|p" "$TMP/out" >> "$TMP/why"
  [ "$un" -gt 0 ] && echo "$n UNREADABLE $un" >> "$TMP/now"
  if [ -z "$total" ] || [ $((ok + sk + bad)) -ne "$total" ]; then
    echo "$n ABORTED" >> "$TMP/now"; echo "$n ABORTED after $((ok + sk + bad)) of ${total:-?} tests" >> "$TMP/why"
  fi
  echo "${n%%/*} $ok $bad $sk" >> "$TMP/sum"
done < "$TMP/files"
sel() { grep -F -- "$filter" "$HERE/baseline.txt" | grep '^[^#]' | sort; }
sort -o "$TMP/now" "$TMP/now"
[ $verbose = 1 ] && cat "$TMP/why"
awk '{o[$1]+=$2; b[$1]+=$3; s[$1]+=$4} END {for (k in o) printf "%-26s %5d bestanden %5d verfehlt %5d übersprungen\n", k, o[k], b[k], s[k]}' "$TMP/sum" | sort
if [ $update = 1 ]; then
  if [ -n "$filter" ]; then grep -vF -- "$filter" "$HERE/baseline.txt" > "$TMP/b"; cat "$TMP/now" >> "$TMP/b"; sort "$TMP/b" > "$HERE/baseline.txt"
  else cp "$TMP/now" "$HERE/baseline.txt"; fi
  echo "baseline.txt neu geschrieben"; exit 0
fi
sel > "$TMP/base"
new=$(comm -13 "$TMP/base" "$TMP/now"); fixed=$(comm -23 "$TMP/base" "$TMP/now")
awk '{o+=$2; b+=$3} END {printf "lgt: %d von %d Tests bestanden\n", o, o+b}' "$TMP/sum"
[ -n "$fixed" ] && { echo "BEHOBEN (baseline.txt mit -u nachziehen):"; printf '%s\n' "$fixed" | sed 's/^/  /'; }
if [ -n "$new" ]; then echo "NEU verfehlt:"; printf '%s\n' "$new" | sed 's/^/  /'; exit 1; fi
echo "PASS: keine Regression gegenüber baseline.txt"
