#!/bin/sh
# Finds code pointers that the GC sees.  sh tools/align_check.sh [TEST.pl ...]
#
# The GC takes a code pointer in an OCaml value for a block, and the bytes
# before the function for its header.  Whether that goes well depends on these
# bytes: such a bug (flushing in MI_Pl.mlp, Dec 2026) can stay unnoticed for
# long.  Here MI is built with its functions aligned to 64 bytes instead of
# 16: mostly padding before them, which reads as "not marked yet", and the GC
# crashes writing to the code.  Then the test suite runs with that build, the
# major GC working hard.  (ALIGN=16: the same build as usual.)
#
# Linux on x86-64 only (GNU as).  This build is also some 6 % faster
# interpreted (the CPU fetches code in blocks of 64 bytes).
ROOT=$(CDPATH= cd -- "$(dirname -- "$0")/.." && pwd); cd "$ROOT" || exit 2
[ "$(uname -s)-$(uname -m)" = Linux-x86_64 ] || { echo "align_check: Linux on x86-64 only"; exit 2; }
[ -f MI_Pl.ml ] && [ -f caml_lowlevel_aux_funs.o ] || { echo "align_check: run make first"; exit 2; }
D=${TMPDIR:-/tmp}/mi_align_check; mkdir -p "$D/bin" || exit 2
cat > "$D/bin/as" <<'AS'
#!/bin/sh
for a in "$@"; do case $a in *.s) src=$a;; esac; done
if [ -n "$src" ]; then
  awk -v n="${ALIGN:-64}" '/^\t\.text/ {t=1} /^\t\.(data|section)/ {t=0}
                           t && /^\t\.align\t16$/ {print "\t.align\t" n; next} {print}' "$src" > "$src.al" && mv "$src.al" "$src"
fi
PATH=$(echo "$PATH" | sed 's|[^:]*/mi_align_check/bin:||g') exec as "$@"
AS
chmod +x "$D/bin/as"
cp MI_Pl.ml starter.ml caml_lowlevel_aux_funs.o "$D/" && ln -sfn "$ROOT/library" "$D/library" || exit 2
PATH="$D/bin:$PATH"; export PATH
(cd "$D" && ocamlopt.opt -w -a -I +dynlink -I +unix ${OPTFLAGS:--Oclassic} -linkall -nodynlink -I "$(ocamlfind query zarith)" \
   zarith.cmxa unix.cmxa dynlink.cmxa caml_lowlevel_aux_funs.o MI_Pl.ml starter.ml -o MI_Pl.opt) || exit 2
OCAMLRUNPARAM="${OCAMLRUNPARAM:-o=20}" MI_PL="$D/MI_Pl.opt" sh testing/run_tests.sh "$@"
