COMPILATION_DATE   := $(shell date "+%Y-%m-%d.%H-%M-%S")
PATH_TO_OCAMLOPT   := $(shell which ocamlopt)
PATH_TO_LIB_ZARITH := $(shell ocamlfind query zarith)
OCAMLOPT_VERSION   := `ocamlopt --version`
# optimization flags for MI_Pl.ml.  With a flambda compiler: keep -Oclassic --
# with -O2 the interpreter passes the tests (no faster), but jitted code
# that inlines from its .cmx goes wrong (see jit_ocamlopt_flags); -O3 runs
# out of memory (> 7 GB).
OPTFLAGS          ?= -Oclassic
OCAMLOPT_FLAMBDA   := $(shell ocamlopt -config-var flambda)

ZARITH := `ocamlfind query zarith`

# Prolog sources embedded into the binary as bootstrap builtins (bagof/setof, ...)
BOOTSTRAP_PL := bagof_setof.pl builtins_extra.pl

#Lib.%.ml: Lib.%.mlp
#	cppo -n $< > $@

all:	clean MI_Pl.opt
#MI_Pl.byte

#$install_library:
#$	cp -vr library /tmp/MI_Prolog/runtime/$(COMPILATION_DATE)/

caml_lowlevel_aux_funs.o: caml_lowlevel_aux_funs.c
	gcc -O2 -c caml_lowlevel_aux_funs.c -I `ocamlc -where` -march=native

MI_Pl.pretty.ml: MI_Pl.ml
	ocamlformat --enable-outside-detected-project MI_Pl.ml > MI_Pl.pretty.ml
	ocamlopt.opt -Oclassic -w +A-4-27-70-32-39-42-48 -nodynlink -I `ocamlfind query zarith` zarith.cmxa unix.cmxa dynlink.cmxa caml_lowlevel_aux_funs.o MI_Pl.pretty.ml starter.ml -o MI_Pl.opt

pretty: MI_Pl.pretty.ml

# embed each bootstrap .pl as an OCaml quoted string ({mipl_boot|...|mipl_boot}
# needs no escaping as long as the source never contains that delimiter)
bootstrap_prolog.inc.ml: $(BOOTSTRAP_PL)
	printf 'let bootstrap_prolog_units = [\n' > $@
	for f in $(BOOTSTRAP_PL); do \
	  printf '  ("%s", {mipl_boot|' "$$f" >> $@; \
	  cat "$$f" >> $@; \
	  printf '|mipl_boot});\n' >> $@; \
	done
	printf '];;\n' >> $@

MI_Pl.ml: bootstrap_prolog.inc.ml MI_Pl.mlp $(wildcard Lib__*.mlp) $(wildcard Builtins__*.mlp) $(wildcard *.mlh)
	cppo $(CPPOFLAGS) -D 'COMPILATION_DATE   "'$(COMPILATION_DATE)'"'   \
             -D 'OCAMLOPT_VERSION   "'$(OCAMLOPT_VERSION)'"'   \
             -D 'PATH_TO_LIB_ZARITH "'$(PATH_TO_LIB_ZARITH)'"' \
             -D 'OCAMLOPT_FLAMBDA   '$(OCAMLOPT_FLAMBDA)'' \
             -D 'PATH_TO_OCAMLOPT   "'$(PATH_TO_OCAMLOPT)'"'   -n MI_Pl.mlp > MI_Pl.ml

asm:	MI_Pl.ml
	ocamlopt.opt -I +unix -Oclassic -nodynlink -S -c -I `ocamlfind query zarith` MI_Pl.ml

MI_Pl.byte:	MI_Pl.ml
	ocamlc -custom -I +dynlink -I +unix -I `ocamlfind query zarith` zarith.cma unix.cma dynlink.cma caml_lowlevel_aux_funs.o MI_Pl.ml starter.ml -o MI_Pl.byte

MI_Pl.opt:	MI_Pl.ml caml_lowlevel_aux_funs.o
# -w  +A-4-27-70-32-39-42-48 
	ocamlopt.opt  -I +dynlink -I +unix $(OPTFLAGS) -linkall -nodynlink -I `ocamlfind query zarith` zarith.cmxa unix.cmxa dynlink.cmxa caml_lowlevel_aux_funs.o MI_Pl.ml starter.ml -o MI_Pl.opt
#	ocamlopt.opt -w +a-4-27-39-42-44-53-69 -I +unix -I `ocamlfind query zarith` -i MI_Pl.ml > MI_Pl.inferred
#	`./MI_Pl` is a convenience symlink; the engine finds its runtime library
#	in `library/` next to the executable (see mi_path_to_rts in MI_Pl.mlp).
	ln -sf MI_Pl.opt ./MI_Pl

bytecode: MI_Pl.ml
	ocamlc.opt -I `ocamlfind query zarith` zarith.cma unix.cma MI_Pl.ml -o MI_Pl.bytecode
	ln -sf MI_Pl.bytecode MI_Pl

# the libraries in advance with the JIT (part of an installation; about a minute).
# They are loaded with their compiled code then, by this build of MI_Pl.opt only:
# after another `make' they are interpreted until this is done again.
# Order: what a library uses comes before it.
JIT_LIBS := lists answer_sequences debug lambda clpb clpq clpr simplex clpz clpz_parallel
jit-libs: MI_Pl.opt
	rm -rf jit_libs
	@for l in $(JIT_LIBS); do \
	  ./MI_Pl.opt -f -noinfo -nologo -imports off --goal "write('library($$l): '), mi_jit:compile_library($$l), halt" </dev/null || exit 1; \
	done
	@cd jit_libs && rm -rf *.ml *.log asbin positional_*
	@du -sh jit_libs

# run the directive-based test suite (see testing/run_tests.sh)
test:	MI_Pl.opt
	@sh testing/run_tests.sh

# the expectations taken over from PrologEx (testing/px): no regression
# against testing/px/baseline.txt
test-px:	MI_Pl.opt
	@sh testing/px/run.sh

# Logtalk's conformance tests (testing/lgt): no regression against
# testing/lgt/baseline.txt
test-lgt:	MI_Pl.opt
	@sh testing/lgt/run.sh

# differential JIT test: every test file re-run without and with mi_jit:compile_all
test-jit:	MI_Pl.opt
	@sh testing/jit_diff.sh

clean:
	rm -rf jit_libs
	rm -f *~ *.cmo *.cmx *.cmi *.o plugin.ml plugin2.ml MI_Pl.mli_generated MI_Pl.ml bootstrap_prolog.inc.ml pll__*.ml generate__pl_get_ClosureX Lib__*.ml starter.s

realclean: clean
	rm -f MI_Pl MI_Pl.opt MI_Pl.bytecode pl_get_ClosureX.ml
