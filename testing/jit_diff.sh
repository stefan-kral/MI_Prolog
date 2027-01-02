#!/bin/sh
# Differential JIT test: for each test file, consult it, then re-run its
# directives once without and once with mi_jit:compile_all; the two re-runs must agree.
#
# Usage:  sh testing/jit_diff.sh [file.pl ...]     (default: the regression suite)
#         JIT_MODE=auto sh testing/jit_diff.sh      (mi_jit:auto(2) instead of mi_jit:compile_all)
#         JIT_LIBS=clpz sh testing/jit_diff.sh      (also jit these library modules,
#                                                    where a test file loads them)
#         JIT_FLAGS="jit_functional=false jit_big_head=0" sh testing/jit_diff.sh
#                                                   (set these Prolog flags first:
#                                                    JIT with/without an optimization)
cd "$(dirname "$0")/.." || exit 1
MI=./MI_Pl.opt
TO=${TO:-300}
if [ $# -gt 0 ]; then FILES="$*"; else
  FILES=$(sed -n '/^    FILES="testing/,/"$/p' testing/run_tests.sh | tr -d '"\\' | sed 's/FILES=//')
fi
PRE=""
for fv in ${JIT_FLAGS:-}; do PRE="${PRE}set_prolog_flag(${fv%%=*}, ${fv#*=}), "; done
TMP=$(mktemp -d); trap 'rm -rf "$TMP"' EXIT
n=0; bad=0; ab=0
for f in $FILES; do
  n=$((n+1))
  J=${JIT_MODE:-true}
  aborted=""
  for mode in false $J; do
    side=$( [ $mode = false ] && echo false || echo true )
    # the interpreted run: the libraries, too (the other has what `make jit-libs' made)
    MI_JIT_LIBS=$( [ $mode = false ] && echo 0 || echo "${MI_JIT_LIBS:-}" ) \
    timeout -k 2 "$TO" $MI -noinfo -nologo \
      --goal "${PRE}['testing/jit_rerun'], jit_rerun('$f', $mode, [${JIT_LIBS:-}]), halt" </dev/null \
      > "$TMP/raw.$side" 2>&1
    rc=$?
    # a run that did not end by itself (timeout: 124, killed: 137, crash:
    # other signals) is a failure -- its truncated output must not count
    # as `same' when the other run broke off the same way
    case $rc in
      0|1) ;;
      124) aborted="$aborted $side:timeout(${TO}s)" ;;
      137) aborted="$aborted $side:killed" ;;
      *)   aborted="$aborted $side:exit($rc)" ;;
    esac
    # a batch that did not compile leaves its predicates interpreted: the
    # jitted run would silently compare the interpreter with itself
    if grep -q 'jit: ocamlopt failed\|jit: unavailable\|jit: internal' "$TMP/raw.$side"; then
      aborted="$aborted $side:jit_failed($(grep -o 'see [^ ]*\.log' "$TMP/raw.$side" | head -1 | sed 's/see //'))"
    fi
    sed 's/\x1b\[[0-9;]*m//g' "$TMP/raw.$side" | sed -n '/^=== RERUN ===/,$p' \
      | grep -v '^% jit: \|_[0-9][0-9]*\b\|jit_rerun(' > "$TMP/out.$side"
  done
  if [ -n "$aborted" ]; then
    ab=$((ab+1))
    printf '  ABORT %-42s%s\n' "$f" "$aborted"
    continue
  fi
  jitline=$(timeout -k 2 "$TO" $MI -noinfo -nologo \
      --goal "${PRE}['testing/jit_rerun'], jit_rerun('$f', $J, [${JIT_LIBS:-}]), mi_jit:status, halt" </dev/null 2>&1 | grep -o '% jit: [0-9]* of [0-9]* predicates compiled\|% jit: [0-9]* predicates in [0-9]* batches' | tail -1)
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
echo "files: $n   differing: $bad   aborted: $ab"
[ $bad -eq 0 ] && [ $ab -eq 0 ]
