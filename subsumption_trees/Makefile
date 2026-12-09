subsumption_tree.exe: subsumption_tree.ml
	ocamlfind ocamlopt -package zarith,unix -linkpkg subsumption_tree.ml -o subsumption_tree.exe

clean:
	rm -f subsumption_tree.cmi subsumption_tree.cmx subsumption_tree.o subsumption_tree.exe

.PHONY: clean
