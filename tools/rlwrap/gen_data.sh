#!/bin/sh
# gen_data.sh -- regenerate the AUTO-DERIVABLE rlwrap completion data from the
# current MI_Pl binary:
#   .rlwrap_ops         operators         (from current_op/3)
#   .rlwrap_predicates  built-in arities  (from predicate_property/2, built_in)
#   .rlwrap_flags       prolog flags      (from current_prolog_flag/2 + a small
#                                          table of writable values)
#
# The CURATED lists are hand-maintained and NOT touched here:
#   .rlwrap_completions (which words are offered at all), .rlwrap_libraries,
#   .rlwrap_evaluables.
#
# .rlwrap_predicates only provides arity info (so the filter knows to append
# "("); it does NOT add completion words -- those come from .rlwrap_completions.
set -eu
DIR=$(cd "$(dirname "$0")" && pwd)
MI="$DIR/../../MI_Pl"
[ -x "$MI" ] || { echo "gen_data: $MI not found -- run 'make' first" >&2; exit 1; }

# Run a goal and strip two kinds of noise from the binary's stdout:
#   - the at-exit "PROFILING DATA" block (dumped whenever a counter exceeds 5
#     -- see MI_Pl.mlp at_exit handler), and
#   - any `%' comment line.  `trace_lib_imports' is brief by default and the
#     bootstrap (bagof_setof.pl) imports library(lists)/library(samsort) at
#     startup, so every run prints a `% loaded module ...' trace.  The goals
#     here only ever write/writeq bare values, never a leading `%', so dropping
#     `^%' lines is safe and also covers any other informational comment.
run() {
  "$MI" -noinfo -nologo --goal "$1" 2>/dev/null \
    | awk '/^-* *PROFILING DATA: START/ {p=1; next}
           /^-* *PROFILING DATA: END/   {p=0; next}
           /^%/                         {next}
           !p'
}

# operators: "Priority Type Name" (writeq so ',' and '|' are quoted like writeq)
run "(current_op(P,T,N), write(P), write(' '), write(T), write(' '), writeq(N), nl, fail ; true), halt" \
  | sort -n -k1,1 > "$DIR/.rlwrap_ops"

# built-in predicates: "name arity1 arity2 ..."
# and those of library(mi_jit), which is always there (mi_jit:compile_all)
{ run "(predicate_property(H, built_in), functor(H,N,A), write(N), write(' '), write(A), nl, fail ; true), halt"
  sed -n 's/^[A-Z]*(\([a-z_]*\),\([0-9]*\))$/\1 \2/p' "$DIR/../../Lib__mi_jit.preds.mlh"; } \
  | awk 'NF==2 { ar[$1] = ar[$1] " " $2 } END { for (n in ar) print n ar[n] }' \
  | sort > "$DIR/.rlwrap_predicates"

# prolog flags: "name" (read-only) or "name = v1 v2 ..." (writable values).
# The writable set is a small fixed table (MI_Pl's set_prolog_flag cases).
# The elements of jit_options are flags, too: jit_comments for comments(true).
run "((current_prolog_flag(F,_) ; current_prolog_flag(jit_options,L), lists:member(E,L), functor(E,N,1), atom_concat(jit_,N,F)), write(F), nl, fail ; true), halt" \
  | sort -u \
  | awk '
      BEGIN {
        w["double_quotes"]       = "chars codes atom";
        w["occurs_check"]        = "true false error";   # false is experimental
        w["single_var_warnings"] = "on off";
        w["toplevel_print_anon"] = "true false";
        w["trace_lib_imports"]   = "full brief off";
        w["unknown"]             = "error fail warning";
        w["jit_big_head"]        = "40 0";             # an integer >= 0
        w["jit_fact_table"]      = "32 0";             # an integer >= 0 (0: never)
        split("jit_align_labels jit_branch_outputs jit_comments jit_destructure jit_functional jit_guards jit_indexing jit_inline_arith jit_inline_tests jit_libraries jit_positional jit_return jit_sync_ite", jb, " ");
        w["jit_jobs"]            = "4 1";              # an integer >= 1
        for (i in jb) w[jb[i]] = "true false";
      }
      /^[a-z_]+$/ { print ($1 in w) ? $1 " = " w[$1] : $1 }
    ' > "$DIR/.rlwrap_flags"

printf 'gen_data: .rlwrap_ops=%s  .rlwrap_predicates=%s  .rlwrap_flags=%s\n' \
  "$(wc -l < "$DIR/.rlwrap_ops")" \
  "$(wc -l < "$DIR/.rlwrap_predicates")" \
  "$(wc -l < "$DIR/.rlwrap_flags")"
