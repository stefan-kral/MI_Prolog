#!/bin/sh
# Differential JIT test: for each test file, consult it, then re-run its
# directives once without and once with jit_all; the two re-runs must agree.
#
# Usage:  sh testing/jit_diff.sh [file.pl ...]     (default: the regression suite)
cd "$(dirname "$0")/.." || exit 1
MI=./MI_Pl.opt
TO=${TO:-300}
if [ $# -gt 0 ]; then FILES="$*"; else
  FILES=$(sed -n '/^    FILES="testing/,/"$/p' testing/run_tests.sh | tr -d '"\\' | sed 's/FILES=//')
fi
TMP=$(mktemp -d); trap 'rm -rf "$TMP"' EXIT
n=0; bad=0
for f in $FILES; do
  n=$((n+1))
  for mode in false true; do
    timeout -k 2 "$TO" $MI -noinfo -nologo \
      --goal "['testing/jit_rerun'], jit_rerun('$f', $mode), halt" </dev/null 2>&1 \
      | sed 's/\x1b\[[0-9;]*m//g' | sed -n '/^=== RERUN ===/,$p' \
      | grep -v '^% jit: \|_[0-9][0-9]*\b' > "$TMP/out.$mode"
  done
  jitline=$(timeout -k 2 "$TO" $MI -noinfo -nologo \
      --goal "['testing/jit_rerun'], jit_rerun('$f', true), halt" </dev/null 2>&1 | grep -o '% jit: [0-9]* of [0-9]* predicates compiled' | head -1)
  oks=$(grep -c '^ok$' "$TMP/out.true")
  if cmp -s "$TMP/out.false" "$TMP/out.true"; then
    printf '  same  %-42s %4s ok   %s\n' "$f" "$oks" "$jitline"
  else
    bad=$((bad+1))
    printf '  DIFF  %-42s %s\n' "$f" "$jitline"
    diff "$TMP/out.false" "$TMP/out.true" | head -20 | sed 's/^/        /'
  fi
done
echo "--------------------------------------------------"
echo "files: $n   differing: $bad"
[ $bad -eq 0 ]
