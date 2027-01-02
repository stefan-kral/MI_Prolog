#!/bin/sh
# Run MI-Prolog's directive-based test files and summarise pass/fail.
#
# Convention: a test file consists of directives `:- Goal.` where every Goal
# must SUCCEED (and `:- \+ Goal.` for goals that must fail). A directive that
# fails, errors, or does not parse is a test failure -- MI_Pl prints
# "! goal FAILED", "... raised EXN:" or "! bad goal" for each, which this
# script counts.
#
# Two sets of files:
#   FILES       -- must all pass (any failing directive fails the suite);
#   XFAIL_FILES -- KNOWN failures (documented bugs). Each must keep failing; it
#                  is reported as "xfail" and does NOT fail the suite. If one
#                  unexpectedly passes, an "XPASS" note is printed (fix the bug
#                  and move the file into FILES).
#
# NOTE: exploratory files testing/uwn_tests.pl and testing/test.pl contain
# deliberate failures and are intentionally in neither list.
#
# Usage:   sh testing/run_tests.sh [FILE.pl ...]   (args override FILES; no xfail)
#          MI_PL=./MI_Pl.byte sh testing/run_tests.sh
# Exit status: 0 if every FILES directive passed, 1 otherwise, 2 on setup error.

set -u

BIN="${MI_PL:-./MI_Pl.opt}"

if [ ! -x "$BIN" ]; then
    echo "run_tests: binary '$BIN' not found or not executable -- run 'make' first" >&2
    exit 2
fi

FAIL_RE='! goal FAILED|raised EXN|! bad goal|camlEXN|Fatal error|! run ABORTED'

# run_file FILE  ->  echoes the binary's combined stdout+stderr for that test
# file.  A run that does not reach `halt' by itself (killed for memory, a
# timeout -- TO seconds, default 600 --, a crash) adds a line matching
# FAIL_RE: its output just stops, without any failure marker in it.
TO=${TO:-600}
run_file() {
    timeout -k 2 "$TO" "$BIN" -noinfo -nologo --goal "['${1%.pl}'], halt" </dev/null 2>&1
    rc=$?
    case $rc in
        0|1) ;;
        124) echo "! run ABORTED: timeout after ${TO}s" ;;
        137) echo "! run ABORTED: killed (memory, or no reaction to the timeout)" ;;
        *)   echo "! run ABORTED: exit status $rc" ;;
    esac
}

if [ "$#" -gt 0 ]; then
    FILES="$*"
    XFAIL_FILES=""
else
    FILES="testing/iso_13211-1_tests.pl \
           testing/regr_findnsols.pl \
           testing/regr_lists_assoc_bagof.pl \
           testing/regr_clpz.pl \
           testing/regr_atts.pl \
           testing/regr_cyclic.pl \
           testing/regr_consult_recovery.pl \
           testing/regr_assoc_avl.pl \
           testing/regr_clpz_all_distinct.pl \
           testing/regr_copy_term.pl \
           testing/regr_dif.pl \
           testing/regr_when.pl \
           testing/regr_setup_call_cleanup.pl \
           testing/regr_limits.pl \
           testing/regr_jit.pl \
           testing/regr_jit_invalidate.pl \
           testing/regr_compat.pl \
           testing/regr_ite_trail.pl \
           testing/regr_clpz_fixes.pl \
           testing/regr_writeq_ops.pl \
           testing/regr_format.pl \
           testing/regr_semidet_unify.pl \
           testing/regr_jit_arith.pl testing/regr_jit_functional.pl testing/regr_read_minus_float.pl testing/regr_statistics.pl testing/regr_jit_positional.pl testing/regr_member.pl testing/regr_byte_io.pl testing/regr_jit_explain.pl testing/regr_bagof_setof.pl testing/regr_goal_expansion.pl testing/regr_goal_expansion_directives.pl testing/regr_module_at_run_time.pl testing/regr_assert_code_later.pl testing/regr_skip_list.pl testing/regr_lists_extra.pl testing/regr_jit_facts.pl testing/regr_jit_ite.pl testing/regr_attr_meta.pl testing/regr_current_op.pl testing/regr_wakeup_steps.pl testing/regr_module_mentioned.pl testing/regr_clpz_times.pl testing/regr_clpz_diff.pl testing/regr_freeze_alias.pl testing/regr_clpz_examples.pl testing/regr_clpz_stress.pl testing/regr_occurs_fresh.pl testing/regr_mutable_arg.pl testing/regr_clause_dynamic.pl testing/regr_mutable_copy.pl testing/regr_xdom_cache.pl testing/regr_jit_destructure.pl testing/regr_jit_branch_outputs.pl testing/regr_findall_orig.pl testing/regr_flags.pl testing/regr_file_systems.pl testing/regr_meta_closure.pl testing/regr_strip_module.pl testing/regr_lambda.pl testing/regr_prolog_errors.pl testing/regr_det_builtins.pl testing/regr_ordsets.pl testing/regr_clpz_fd_native.pl testing/regr_atts_mask.pl testing/regr_gensym.pl testing/regr_engines.pl testing/regr_clpz_parallel.pl testing/regr_listing.pl testing/regr_debug.pl testing/regr_closure_args.pl testing/regr_ints.pl testing/regr_term_expansion.pl testing/regr_jit_rename.pl testing/regr_jit_member.pl testing/regr_dyn_store.pl testing/regr_trail_commit.pl testing/regr_load_override.pl testing/regr_jit_index_bits.pl testing/regr_attvar_chain.pl testing/regr_occurs_head.pl testing/regr_iso_corr.pl testing/regr_current_predicate.pl testing/regr_int_index.pl testing/regr_clpz_not_in.pl testing/regr_abolish_refs.pl testing/regr_call_literal.pl testing/regr_import_override.pl testing/regr_jit_or_cond.pl testing/regr_jit_freeze.pl testing/regr_jit_when.pl testing/regr_dyn_index.pl testing/regr_append_fresh.pl testing/regr_member_pre.pl testing/regr_assert_quick.pl testing/regr_jit_facts_bind.pl testing/regr_oc_linear.pl testing/regr_jit_dyn_cond.pl testing/regr_clpz_prune.pl testing/regr_jit_list2.pl testing/regr_evaluables.pl testing/regr_float_write.pl testing/regr_jit_or_branch.pl testing/regr_cond_cut.pl testing/regr_catch_cut.pl testing/regr_interp_pattern.pl testing/regr_interp_cond.pl testing/regr_interp_static.pl testing/regr_interp_head.pl testing/regr_jit_return.pl testing/regr_index_occurs.pl testing/regr_interp_return.pl testing/regr_occurs_walk.pl testing/regr_undo_state.pl testing/regr_time_out.pl testing/regr_clpz_truth.pl testing/regr_first_solution.pl testing/regr_not_unifiable.pl testing/regr_load_interrupt.pl testing/regr_reload_module.pl testing/regr_reload_vanished.pl testing/regr_interp_shapes.pl testing/regr_break_points.pl testing/regr_directive_undo.pl testing/regr_blackboard.pl testing/regr_write_deep.pl testing/regr_copy_deep.pl testing/regr_long_clauses.pl testing/regr_functional_notation.pl testing/regr_format_columns.pl testing/regr_jit_long.pl testing/regr_jit_many_rules.pl testing/regr_unicode.pl testing/regr_deep_terms.pl testing/regr_directive_link.pl testing/regr_conjunctions.pl testing/regr_format_pip.pl testing/regr_portray.pl testing/regr_streams_many.pl testing/regr_static_database.pl testing/regr_multifile.pl testing/regr_findall4_functions.pl testing/regr_iso_io_errors.pl testing/regr_evaluable_property.pl testing/regr_unknown_functor.pl testing/regr_redefine.pl testing/regr_encoding.pl testing/regr_lists_sicstus.pl testing/regr_types_sicstus.pl testing/regr_decided_atom_number.pl testing/regr_guard_choicepoints.pl testing/regr_clpb.pl testing/regr_random_range.pl testing/regr_xclpb.pl testing/regr_rational.pl testing/regr_clpqr.pl testing/regr_simplex.pl testing/regr_catch_inline.pl testing/regr_unget_clausex.pl testing/regr_jit_cache.pl testing/regr_load_paths.pl testing/regr_mi_jit.pl"
    XFAIL_FILES=""
fi

total_fail=0
n_files=0

echo "running tests with $BIN"
for f in $FILES; do
    if [ ! -f "$f" ]; then printf '  SKIP  %s (not found)\n' "$f"; continue; fi
    n_files=$((n_files + 1))
    out=$(run_file "$f")
    fails=$(printf '%s\n' "$out" | grep -cE "$FAIL_RE" || true)
    if [ "$fails" -eq 0 ]; then
        printf '  ok    %s\n' "$f"
    else
        printf '  FAIL  %s  (%s failing directive(s))\n' "$f" "$fails"
        printf '%s\n' "$out" | grep -E "$FAIL_RE" | sed 's/^/          /'
        total_fail=$((total_fail + fails))
    fi
done

# --goal: an error that is none of Prolog (here: a term too deep for a very small
# stack) is reported, too, and does not end MI with `Fatal error'
if [ "$#" -eq 0 ]; then
    out=$(OCAMLRUNPARAM=l=30k timeout -k 2 "$TO" "$BIN" -noinfo -nologo \
              --goal "assertz((n(N,A,T) :- N =:= 0 -> T = A ; M is N-1, n(M,f(A,x),T))), n(1000000,a,T), n(1000000,a,U), T = U, halt" </dev/null 2>&1)
    rc=$?
    if [ "$rc" -eq 1 ] && printf '%s\n' "$out" | grep -q '^! goal .*raised EXN: error(resource_error(runtime_stack),toplevel/0)'; then
        printf '  ok    --goal, stack overflow\n'
    else
        printf '  FAIL  --goal, stack overflow (exit status %s)\n' "$rc"
        printf '%s\n' "$out" | tail -2 | cut -c1-200 | sed 's/^/          /'
        total_fail=$((total_fail + 1))
    fi

    # libraries compiled in advance (make jit-libs), here two small ones, elsewhere:
    # they are loaded with their code, whatever else is loaded before; not with the
    # flag off, nor if the plugin is damaged -- then they are interpreted, silently
    D=$(mktemp -d)
    lib() {     # lib GOAL: how many of debug's and simplex's predicates are compiled then, and a result
        MI_JIT_LIBS="$D" timeout -k 2 "$TO" "$BIN" -noinfo -nologo -imports off --goal "$1,
            findall(M, (lists:member(M:G, [debug: *(_), simplex:maximize(_,_,_)]), functor(G,F,A), mi_jit:explain(M:F/A, _)), L), write(L),
            (simplex:gen_state(S0), simplex:constraint([x,y] =< 4, S0, S1), simplex:maximize([2*x,3*y], S1, S), simplex:objective(S, O), write(O)), halt" </dev/null 2>&1
    }
    out=$(for l in debug simplex; do MI_JIT_LIBS="$D" "$BIN" -noinfo -nologo -imports off --goal "mi_jit:compile_library($l), halt" </dev/null 2>&1; done
          lib "use_module(library(debug)), use_module(library(simplex))"; echo
          lib "use_module(library(clpb)), assertz(p(1)), use_module(library(clpr)), use_module(library(simplex)), use_module(library(debug))"; echo
          lib "set_prolog_flag(jit_libraries, false), use_module(library(debug)), use_module(library(simplex))"; echo
          lib "use_module(library(debug)), use_module(library(simplex)), mi_jit:reset"; echo
          for f in "$D"/*.cmxs; do echo x > "$f"; done
          lib "use_module(library(debug)), use_module(library(simplex))")
    rm -rf "$D"
    if [ "$(printf '%s\n' "$out" | grep -v '^% jit: \([0-9]*\) of \1 pred' | tr '\n' ' ')" = "[debug,simplex]12 [debug,simplex]12 []12 []12 []12 " ]; then
        printf '  ok    libraries compiled in advance\n'
    else
        printf '  FAIL  libraries compiled in advance\n'
        printf '%s\n' "$out" | cut -c1-200 | sed 's/^/          /'
        total_fail=$((total_fail + 1))
    fi
fi

xpass=0
for f in $XFAIL_FILES; do
    [ -f "$f" ] || continue
    out=$(run_file "$f")
    fails=$(printf '%s\n' "$out" | grep -cE "$FAIL_RE" || true)
    if [ "$fails" -gt 0 ]; then
        printf '  xfail %s  (%s known failure(s))\n' "$f" "$fails"
    else
        printf '  XPASS %s  -- expected to fail but PASSED; fix is done, move it into FILES\n' "$f"
        xpass=$((xpass + 1))
    fi
done

echo "--------------------------------------------------"
if [ "$total_fail" -eq 0 ]; then
    printf 'PASS: all directives succeeded (%s file(s))' "$n_files"
    [ "$xpass" -gt 0 ] && printf '  [%s XPASS -- see above]' "$xpass"
    printf '\n'
    exit 0
else
    printf 'FAIL: %s failing directive(s) across %s file(s)\n' "$total_fail" "$n_files"
    exit 1
fi
