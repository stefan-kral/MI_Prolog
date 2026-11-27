#!/bin/sh
# Run MI-Prolog's directive-based test files and summarise pass/fail.
#
# Convention: a test file consists of directives `:- Goal.` where every Goal
# must SUCCEED (and `:- \+ Goal.` for goals that must fail). A directive that
# fails, errors, or does not parse is a test failure -- MI_Pl prints
# "! goal FAILED", "... raised EXN:" or "! bad goal" for each, which this
# script counts.
#
# NOTE: only files that follow this convention belong here. The exploratory
# files testing/uwn_tests.pl and testing/test.pl contain deliberate failures
# and are intentionally NOT in the default suite.
#
# Usage:   sh testing/run_tests.sh [FILE.pl ...]
#          MI_PL=./MI_Pl.byte sh testing/run_tests.sh
# Exit status: 0 if every directive passed, 1 otherwise, 2 on setup error.

set -u

BIN="${MI_PL:-./MI_Pl.opt}"

# the curated suite (override by passing files as arguments)
if [ "$#" -gt 0 ]; then
    FILES="$*"
else
    FILES="testing/iso_13211-1_tests.pl \
           testing/regr_findnsols.pl \
           testing/regr_lists_assoc_bagof.pl \
           testing/regr_clpz.pl \
           testing/regr_atts.pl"
fi

if [ ! -x "$BIN" ]; then
    echo "run_tests: binary '$BIN' not found or not executable -- run 'make' first" >&2
    exit 2
fi

FAIL_RE='! goal FAILED|raised EXN|! bad goal|camlEXN|Fatal error'
total_fail=0
n_files=0

echo "running tests with $BIN"
for f in $FILES; do
    if [ ! -f "$f" ]; then
        printf '  SKIP  %s (not found)\n' "$f"
        continue
    fi
    n_files=$((n_files + 1))
    base=${f%.pl}
    out=$("$BIN" -noinfo -nologo --goal "['$base'], halt" 2>&1)
    fails=$(printf '%s\n' "$out" | grep -cE "$FAIL_RE" || true)
    if [ "$fails" -eq 0 ]; then
        printf '  ok    %s\n' "$f"
    else
        printf '  FAIL  %s  (%s failing directive(s))\n' "$f" "$fails"
        printf '%s\n' "$out" | grep -E "$FAIL_RE" | sed 's/^/          /'
        total_fail=$((total_fail + fails))
    fi
done

echo "--------------------------------------------------"
if [ "$total_fail" -eq 0 ]; then
    printf 'PASS: all directives succeeded (%s file(s))\n' "$n_files"
    exit 0
else
    printf 'FAIL: %s failing directive(s) across %s file(s)\n' "$total_fail" "$n_files"
    exit 1
fi
