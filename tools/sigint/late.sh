# sh tools/sigint/late.sh [NAME ...]: how long does it take until time_out/3 gets hold of a built-in in one long step?
# (late.pl; each case in a process of its own.)  Prints the cases where the handler has looked in vain more than MAX
# times (default 3; every 20 ms), with the lines of MI_Pl.ml (if MI was built with -g) or C code where that was.
B=${B:-./MI_Pl.opt}; M=${MAX:-3}; D=$(mktemp -d); trap 'rm -rf "$D"' EXIT; P=tools/sigint/late_clpz.pl
[ $# -gt 0 ] || set -- $($B -noinfo -nologo --goal "consult('$P'), names, halt" </dev/null 2>/dev/null | grep '^[a-z0-9_]*$')
for n in "$@"; do
  case $n in z_*) P=tools/sigint/late_clpz.pl;; *) P=tools/sigint/late.pl;; esac
  MI_BREAK_LOG=1 timeout -k 2 ${T:-120} $B -noinfo -nologo --goal "consult('$P'), one($n), halt" </dev/null > $D/o 2> $D/e
  k=$(grep -c '^late' $D/e); r=$(grep "^$n \|^setup" $D/o || echo "$n ??? $(tail -c 200 $D/o | tr '\n' ' ')")
  if [ "$k" -gt $M ] || [ -n "$V" ]; then echo "$r  late: $k"; grep '^late' $D/e | cut -d' ' -f6- | sort | uniq -c | sort -rn | head -${H:-3}; else echo "$r"; fi
done
