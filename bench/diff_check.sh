#!/bin/sh
# Differential CORRECTNESS check over the SICStus / Van-Roy benchmark suite.
#
# For each program in main.pl, run its benchmark/2 (via diff_driver.pl) under
# MI-Prolog and whichever reference engines are installed (SWI `swipl`, Scryer
# `scryer-prolog`, Trealla `tpl`, PrologEx `prolog-ex` -- with its JIT and with --no-jit),
# capture the canonical Result, and compare.
#
# These benchmarks were written for timing, but each benchmark(Data,Result) is a
# deterministic function -- a perfect oracle for differential testing: run the
# SAME program on several engines and the Results must match.
#
# Classification per program, printed as [swi scryer tpl mi px px-nojit]:
#   R   = produced a result
#   NA  = program could not run here (e.g. a library predicate the engine does
#         not autoload) -- NOT a correctness difference
#   ERR = raised some other exception
# Verdict:
#   AGREE  : every engine that ran agrees (>=2 engines ran)
#   DIFFER : two engines that both ran disagree  <-- the signal to investigate
#   N/A    : fewer than two engines ran
#
# Portability prelude: SICStus/SWI autoload library(lists); Scryer and MI do not.
# Where a program uses a list predicate (member/append/length/...) but defines
# none of its own, we inject `:- use_module(library(lists)).`; where it uses the
# legacy name/2 and defines none, we inject a guarded shim. This exercises the
# engine's LOGIC rather than its autoload policy, without clashing with programs
# that ship their own list predicates.
#
# SWI runs with --traditional: in SWI-7 mode `[]` is a reserved non-atom
# constant, so old programs testing list ends with atom/1 / atomic/1 (e.g.
# reducer) silently fail there. Traditional mode restores ISO `[]` == '[]'.
#
# Usage:   sh bench/diff_check.sh [name ...]      (default: all of main.pl)
#          MI_PL=./MI_Pl.byte sh bench/diff_check.sh nreverse tak
set -u

HERE=$(CDPATH= cd -- "$(dirname -- "$0")" && pwd)   # .../bench
ROOT=$(dirname -- "$HERE")
MI="${MI_PL:-$ROOT/MI_Pl.opt}"
DRV="$HERE/diff_driver.pl"
TO="${TIMEOUT:-60}"

[ -x "$MI" ] || { echo "diff_check: MI binary '$MI' not found -- run 'make' first" >&2; exit 2; }
have_swi=0;    command -v swipl          >/dev/null 2>&1 && have_swi=1
have_scryer=0; command -v scryer-prolog  >/dev/null 2>&1 && have_scryer=1
have_tpl=0;    command -v tpl            >/dev/null 2>&1 && have_tpl=1   # Trealla Prolog
PX="${PROLOG_EX:-prolog-ex}"   # PrologEx (github.com/stefan-kral/prolog-ex): a wrapper
have_px=0;     command -v "$PX"          >/dev/null 2>&1 && have_px=1   # that runs its build
ENGINES="swi scryer tpl mi px pxn"
[ "$have_swi$have_scryer" = "00" ] && echo "diff_check: note -- neither swipl nor scryer-prolog found; MI runs alone" >&2

TMP=$(mktemp -d)
trap 'rm -rf "$TMP"' EXIT
LP='member|append|length|select|reverse|last|nth0|nth1|memberchk|permutation|same_length|sum_list|sumlist|max_list|min_list|msort|maplist|foldl'
LPDEF='member|append|length|select|reverse|last|nth0|nth1|memberchk|permutation|same_length'

build_src() { # nm srcfile -> $TMP/nm.pl with portability prelude, ensure_loaded stripped
  o="$TMP/$1.pl"; : > "$o"
  if grep -qE "\bname\(" "$2" && ! grep -qE "^name\(" "$2"; then
    printf '%s\n' ":- ( catch(name(1,_),_,fail) -> true ; assertz((name(Xx,Cs):-(number(Xx)->number_codes(Xx,Cs);atom(Xx)->atom_codes(Xx,Cs);catch(number_codes(Xx,Cs),_,fail)->true;atom_codes(Xx,Cs)))) )." >> "$o"
  fi
  if grep -qE "\b($LP)\(" "$2" && ! grep -qE "^($LPDEF)\(" "$2"; then
    printf '%s\n' ":- use_module(library(lists))." >> "$o"
  fi
  # ':- dynamic p/3.': dynamic is no prefix operator in Scryer -> ':- dynamic((p/3)).'
  sed -e '/:-[[:space:]]*ensure_loaded(/d' \
      -e 's/^:-[[:space:]]*dynamic[[:space:]][[:space:]]*\(.*[^[:space:]]\)[[:space:]]*\.[[:space:]]*$/:- dynamic((\1))./' "$2" >> "$o"
}

run_engine() { # eng nm ; echoes kind on fd1 via files
  s="$TMP/$2.pl"
  case $1 in
    swi)    o=$(timeout "$TO" swipl --traditional -q -g "(run->halt;halt)" -t halt "$DRV" "$s" </dev/null 2>&1);;
    scryer) o=$(timeout "$TO" scryer-prolog -g "(run->halt;halt)" "$DRV" "$s" </dev/null 2>&1);;
    tpl)    o=$(timeout "$TO" tpl -q -g "(run->halt;halt)" "$DRV" "$s" </dev/null 2>&1);;
    mi)     o=$(timeout "$TO" "$MI" -noinfo -nologo --goal "['$DRV'],['${s%.pl}'], run, halt" </dev/null 2>&1);;
    px)     o=$(timeout "$TO" "$PX" "$DRV" "$s" -g run -q </dev/null 2>&1);;
    pxn)    o=$(timeout "$TO" "$PX" "$DRV" "$s" -g run -q --no-jit </dev/null 2>&1);;
  esac
  r=$(printf '%s\n' "$o" | sed -n 's/^RESULT://p' | tail -1)
  if   [ -z "$r" ];                                  then k=NA
  elif printf '%s' "$r" | grep -q 'existence_error'; then k=NA
  elif printf '%s' "$r" | grep -q "'\$error'";       then k=ERR
  else k=R; fi
  printf '%s' "$k" > "$TMP/$2.$1.kind"
  printf '%s' "$r" > "$TMP/$2.$1"
}

if [ "$#" -gt 0 ]; then NAMES="$*"; else NAMES=$(sed -nE 's/^\(:-\[([a-z_0-9]+)\].*/\1/p' "$HERE/main.pl"); fi

trunc() { cut -c1-46 < "$1" | tr -d '\n'; L=$(wc -c < "$1"); [ "$L" -gt 46 ] && printf '…(%sB)' "$L"; }
agree=0; differ=0; naran=0; n=0
printf '%-20s %-8s %s\n' "benchmark" "verdict" "[swi scryer tpl mi px px-nojit]   R=ran  NA=missing-lib  ERR=exception"
printf '%s\n' "----------------------------------------------------------------------------"
for nm in $NAMES; do
  src="$HERE/$nm.pl"; [ -f "$src" ] || { printf '%-20s SKIP (no %s.pl)\n' "$nm" "$nm"; continue; }
  n=$((n+1)); build_src "$nm" "$src"
  for e in $ENGINES; do
    case $e in swi) [ "$have_swi" = 1 ] || { printf -- '-' > "$TMP/$nm.$e.kind"; continue; };;
               scryer) [ "$have_scryer" = 1 ] || { printf -- '-' > "$TMP/$nm.$e.kind"; continue; };;
               tpl) [ "$have_tpl" = 1 ] || { printf -- '-' > "$TMP/$nm.$e.kind"; continue; };;
               px|pxn) [ "$have_px" = 1 ] || { printf -- '-' > "$TMP/$nm.$e.kind"; continue; };; esac
    run_engine "$e" "$nm"
  done
  ks=$(for e in $ENGINES; do cat "$TMP/$nm.$e.kind"; printf ' '; done | sed 's/ $//')
  ran=""; mism=0; ref=""
  for e in $ENGINES; do
    [ "$(cat "$TMP/$nm.$e.kind")" = R ] || continue
    v=$(cat "$TMP/$nm.$e")
    if [ -z "$ran" ]; then ref="$v"; ran="$e"; else ran="$ran,$e"; [ "$v" = "$ref" ] || mism=1; fi
  done
  nran=$(printf '%s' "$ran" | awk -F, '{print NF}'); [ -z "$ran" ] && nran=0
  if [ "$mism" = 1 ]; then
    differ=$((differ+1)); printf '%-20s %-8s [%s]\n' "$nm" "DIFFER" "$ks"
    for e in $ENGINES; do [ "$(cat "$TMP/$nm.$e.kind")" = R ] && printf '    %-7s %s\n' "$e" "$(trunc "$TMP/$nm.$e")"; done
  elif [ "$nran" -ge 2 ]; then
    agree=$((agree+1));  printf '%-20s %-8s [%s] %s {%s}\n' "$nm" "AGREE" "$ks" "$(trunc "$TMP/$nm.mi")" "$ran"
  else
    naran=$((naran+1));  printf '%-20s %-8s [%s] (only %s ran)\n' "$nm" "N/A" "$ks" "${ran:-none}"
  fi
done
printf '%s\n' "----------------------------------------------------------------------------"
printf 'total %s:  AGREE %s   DIFFER %s   N/A %s\n' "$n" "$agree" "$differ" "$naran"
[ "$differ" -eq 0 ]
