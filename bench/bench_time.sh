#!/bin/sh
# Cross-engine RUNTIME comparison over the bench suite (companion to diff_check.sh,
# which checks correctness). For each program we run its benchmark/2 Count times
# (Count from main.pl, scalable with SCALE=) under MI-Prolog, SWI, Scryer, Trealla and
# PrologEx (`prolog-ex`, PROLOG_EX= overrides; with its JIT and --no-jit), and
# report wall-clock seconds with the load/startup baseline (a Count=0 run)
# subtracted, so the figure approximates compute only.  MI runs twice:
# interpreted, and after mi_jit:compile_all (one untimed run fills the JIT's cache
# first, so the compile is a cache hit in every timed run).
#
# Timing is wall-clock and external -- fine for order-of-magnitude comparison, not
# a microbenchmark. We take the min of a few repeats to damp noise. Only programs
# that actually run on an engine are timed (others show "--").
#
# Usage:  sh bench/bench_time.sh [name ...]
#         sh bench/bench_time.sh crypt=20000 tak=1000   # explicit counts
#         SCALE=0.2 sh bench/bench_time.sh      # 1/5th of the main.pl counts
#         REPS=5 TIMEOUT=300 sh bench/bench_time.sh
#         ENGINES="mi mijit" sh bench/bench_time.sh   # only these (default: all)
set -u
HERE=$(CDPATH= cd -- "$(dirname -- "$0")" && pwd)
ROOT=$(dirname -- "$HERE")
MI="${MI_PL:-$ROOT/MI_Pl.opt}"
DRV="$HERE/diff_driver.pl"
TO="${TIMEOUT:-300}"; REPS="${REPS:-3}"; SCALE="${SCALE:-1}"
[ -x "$MI" ] || { echo "bench_time: MI binary '$MI' not found -- run 'make'" >&2; exit 2; }
have_swi=0;    command -v swipl         >/dev/null 2>&1 && have_swi=1
have_scryer=0; command -v scryer-prolog >/dev/null 2>&1 && have_scryer=1
have_tpl=0;    command -v tpl           >/dev/null 2>&1 && have_tpl=1      # Trealla Prolog
PX="${PROLOG_EX:-prolog-ex}"
have_px=0;     command -v "$PX"         >/dev/null 2>&1 && have_px=1
command -v /usr/bin/time >/dev/null 2>&1 || { echo "bench_time: needs /usr/bin/time" >&2; exit 2; }

TMP=$(mktemp -d); trap 'rm -rf "$TMP"' EXIT
LP='member|append|length|select|reverse|last|nth0|nth1|memberchk|permutation|same_length|sum_list|sumlist|max_list|min_list|msort|maplist|foldl'
LPDEF='member|append|length|select|reverse|last|nth0|nth1|memberchk|permutation|same_length'
build_src() { o="$TMP/$1.pl"; : > "$o"
  grep -qE "\bname\(" "$2" && ! grep -qE "^name\(" "$2" && \
    printf '%s\n' ":- ( catch(name(1,_),_,fail) -> true ; assertz((name(Xx,Cs):-(number(Xx)->number_codes(Xx,Cs);atom(Xx)->atom_codes(Xx,Cs);catch(number_codes(Xx,Cs),_,fail)->true;atom_codes(Xx,Cs)))) )." >> "$o"
  grep -qE "\b($LP)\(" "$2" && ! grep -qE "^($LPDEF)\(" "$2" && \
    printf '%s\n' ":- use_module(library(lists))." >> "$o"
  # ':- dynamic p/3.': dynamic is no prefix operator in Scryer -> ':- dynamic((p/3)).'
  sed -e '/:-[[:space:]]*ensure_loaded(/d' \
      -e 's/^:-[[:space:]]*dynamic[[:space:]][[:space:]]*\(.*[^[:space:]]\)[[:space:]]*\.[[:space:]]*$/:- dynamic((\1))./' "$2" >> "$o"; }

# wall seconds for one invocation, or 9999 on timeout/error -- a run that
# does not print the driver's DONE failed (an error exits fast: not a time)
walltime() { t=$(/usr/bin/time -f '%e' timeout "$TO" sh -c "$1" >"$TMP/o" 2>"$TMP/t"; tail -1 "$TMP/t");
  grep -q '^DONE' "$TMP/o" && printf '%s\n' "$t" | grep -qE '^[0-9.]+$' && printf '%s' "$t" || printf '9999'; }
# min wall over REPS
mintime() { m=9999; i=0; while [ "$i" -lt "$REPS" ]; do v=$(walltime "$1");
  awk -v a="$v" -v b="$m" 'BEGIN{exit !(a<b)}' && m=$v; i=$((i+1)); done; printf '%s' "$m"; }

want() { case " ${ENGINES:-swi scryer tpl mi mijit px pxn} " in *" $1 "*) return 0;; esac; return 1; }

cmd() { # eng nm count -> the shell command string
  s="$TMP/$2.pl"
  case $1 in
    swi)    printf "swipl --traditional -q -g 'runN(%s),halt' -t halt '%s' '%s' </dev/null" "$3" "$DRV" "$s";;
    scryer) printf "scryer-prolog -g 'runN(%s),halt' '%s' '%s' </dev/null" "$3" "$DRV" "$s";;
    tpl)    printf "tpl -q -g 'runN(%s),halt' '%s' '%s' </dev/null" "$3" "$DRV" "$s";;
    mi)     printf "'%s' -noinfo -nologo --goal \"['%s'],['%s'], runN(%s), halt\" </dev/null" "$MI" "$DRV" "${s%.pl}" "$3";;
    mijit)  printf "'%s' -noinfo -nologo --goal \"['%s'],['%s'], mi_jit:compile_all, runN(%s), halt\" </dev/null" "$MI" "$DRV" "${s%.pl}" "$3";;
    px)     printf "'%s' '%s' '%s' -g 'runN(%s)' -q </dev/null" "$PX" "$DRV" "$s" "$3";;
    pxn)    printf "'%s' '%s' '%s' -g 'runN(%s)' -q --no-jit </dev/null" "$PX" "$DRV" "$s" "$3";;
  esac; }

net() { # eng nm count : compute = min(count) - min(0), clamped >=0, or -- if it can't run
  [ "$1" = mijit ] && walltime "$(cmd "$1" "$2" 0)" >/dev/null   # compile once: the JIT cache
  base=$(mintime "$(cmd "$1" "$2" 0)")
  full=$(mintime "$(cmd "$1" "$2" "$3")")
  awk -v f="$full" -v b="$base" 'BEGIN{ if(f>=9999||b>=9999){print"--";exit} d=f-b; if(d<0)d=0; printf "%.2f", d }'; }

if [ "$#" -gt 0 ]; then   # names; name=COUNT: that count, SCALE not applied
  ENTRIES=""; for arg in "$@"; do nm=${arg%%=*}
    case $arg in *=*) c="${arg#*=}x";;
                 *)   c=$(sed -nE "s/^\(:-\[$nm\],bench\(([0-9]+)\).*/\1/p" "$HERE/main.pl"); c=${c:-1000};; esac
    ENTRIES="$ENTRIES$nm $c
"; done
else ENTRIES=$(sed -nE 's/^\(:-\[([a-z_0-9]+)\],bench\(([0-9]+)\).*/\1 \2/p' "$HERE/main.pl"); fi

printf 'runtime (compute seconds, baseline-subtracted; min of %s; SCALE=%s)\n' "$REPS" "$SCALE"
printf '%-20s %8s  %8s %8s %8s %8s %8s %8s %8s\n' "benchmark" "count" "SWI" "Scryer" "Trealla" "MI" "MI-JIT" "PX" "PX-noJIT"
printf '%s\n' "------------------------------------------------------------------------------------------------------"
printf '%s\n' "$ENTRIES" | while read -r nm cnt; do
  [ -n "$nm" ] || continue
  src="$HERE/$nm.pl"; [ -f "$src" ] || continue
  case $cnt in *x) c=${cnt%x};;   # an explicit count
    *) c=$(awk -v c="$cnt" -v s="$SCALE" 'BEGIN{v=int(c*s); if(v<1)v=1; print v}');; esac
  build_src "$nm" "$src"
  sw="--"; sc="--"; tp="--"; mi="--"; mj="--"; px="--"; pn="--"
  want swi    && [ "$have_swi" = 1 ]    && sw=$(net swi    "$nm" "$c")
  want scryer && [ "$have_scryer" = 1 ] && sc=$(net scryer "$nm" "$c")
  want tpl    && [ "$have_tpl" = 1 ]    && tp=$(net tpl    "$nm" "$c")
  want mi     && mi=$(net mi "$nm" "$c")
  want mijit  && mj=$(net mijit "$nm" "$c")
  want px     && [ "$have_px" = 1 ] && px=$(net px "$nm" "$c")
  want pxn    && [ "$have_px" = 1 ] && pn=$(net pxn "$nm" "$c")
  printf '%-20s %8s  %8s %8s %8s %8s %8s %8s %8s\n' "$nm" "$c" "$sw" "$sc" "$tp" "$mi" "$mj" "$px" "$pn"
done
printf '%s\n' "------------------------------------------------------------------------------------------------------"
printf 'note: "--" = program did not run on that engine (see diff_check.sh);  9999-cap = timeout(%ss)\n' "$TO"
