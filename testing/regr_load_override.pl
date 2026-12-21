% (2026-12-21) consulting a file that defines a predicate imported from a
% library: the local definition replaces the import (SWI: "local definition
% overrides weak import"); was permission_error(modify,static_procedure).
% ensure_loaded/1 of a plain file name finds name.pl as consult/1 does.
:- use_module(library(ints)).
:- ensure_loaded('testing/load_override_src').
:- findall(X, odd(X), L), L == [1,3,5].
:- \+ odd(7).
:- ints:odd(7).
:- predicate_property(odd(_), P), P = imported_from(_) -> fail ; true.
