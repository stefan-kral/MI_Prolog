#!/bin/sh
# testing/px/run.sh [-u] [NAME ...]
# Die Erwartungen aus PrologEx (test/programs, test/portable; Format und
# Prüfer: runner.pl) in MI.  Je Datei: Prüfer, Programm und Erwartungen
# hintereinander geladen, dann driver.pl.  baseline.txt hält die
# Erwartungen, die MI derzeit verfehlt ("NAME ERWARTUNG" bzw. "NAME NORESULT");
# gemeldet werden nur Abweichungen davon: NEU (Regression) und BEHOBEN.
# -u: baseline.txt neu schreiben.  Exit 1 bei einer Regression.
HERE=$(cd "$(dirname "$0")" && pwd)
MI=${MI:-$HERE/../../MI_Pl.opt}
TO=${TIMEOUT:-120}
update=0; [ "$1" = "-u" ] && { update=1; shift; }
TMP=$(mktemp -d); trap 'rm -rf "$TMP"' EXIT
all() { for d in programs portable; do (cd "$HERE/$d" && ls *.checks.pl | sed "s|^|$d/|; s|\.checks\.pl$||"); done; }
names=${*:-$(all)}
: > "$TMP/now"
tot=0; bad=0
for n in $names; do
  d=$(dirname "$n"); b=$(basename "$n")
  f="$TMP/$b.pl"
  { printf ':- use_module(library(%s)).\n' lists termio compat
    cat "$HERE/runner.pl" "$HERE/driver.pl" "$HERE/$n.pl" "$HERE/$n.checks.pl"; } > "$f"
  out=$(cd "$TMP" && timeout "$TO" "$MI" -noinfo -nologo \
          --goal "consult('$f'), px_report, halt" </dev/null 2>/dev/null)
  if printf '%s\n' "$out" | grep -q '^TOTAL '; then
    t=$(printf '%s\n' "$out" | sed -n 's/^TOTAL //p')
    printf '%s\n' "$out" | sed -n "s|^FAIL |$n |p" >> "$TMP/now"
    k=$(printf '%s\n' "$out" | grep -c '^FAIL ')
  else
    t=0; k=1; echo "$n NORESULT" >> "$TMP/now"
  fi
  tot=$((tot + t)); bad=$((bad + k))
  printf '%-40s %4d/%-4d\n' "$n" $((t - k)) "$t"
done
if [ $update = 1 ]; then
  if [ -n "$*" ]; then        # nur diese Dateien ersetzen
    for n in $names; do grep -v "^$n " "$HERE/baseline.txt" > "$TMP/b" || true; mv "$TMP/b" "$HERE/baseline.txt"; done
    cat "$TMP/now" >> "$HERE/baseline.txt"; sort -o "$HERE/baseline.txt" "$HERE/baseline.txt"
  else sort "$TMP/now" > "$HERE/baseline.txt"; fi
  echo "baseline.txt neu geschrieben"; exit 0
fi
sel() { for n in $names; do grep "^$n " "$HERE/baseline.txt"; done | sort; }
sel > "$TMP/base"; sort -o "$TMP/now" "$TMP/now"
new=$(comm -13 "$TMP/base" "$TMP/now"); fixed=$(comm -23 "$TMP/base" "$TMP/now")
[ -n "$fixed" ] && { echo "BEHOBEN (baseline.txt mit -u nachziehen):"; echo "$fixed" | sed 's/^/  /'; }
echo "px: $((tot - bad)) von $tot Erwartungen erfüllt"
if [ -n "$new" ]; then echo "NEU verfehlt:"; echo "$new" | sed 's/^/  /'; exit 1; fi
echo "PASS: keine Regression gegenüber baseline.txt"
