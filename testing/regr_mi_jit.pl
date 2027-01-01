% (2027-01-01) library(mi_jit): there from the start, exports nothing
:- use_module(library(lists)).

err(G, E) :- catch((G, fail), error(E0, _), true), E0 = E.
app([], L, L).
app([X|Xs], L, [X|Ys]) :- app(Xs, L, Ys).
file('/tmp/mi_regr_mi_jit.pl').
:- file(F), open(F, write, S), write(S, ':- module(mj_mod, [mj_a/1]).\nmj_a(X) :- mj_b(X).\nmj_b(1).\n'),
   write(S, ':- mi_jit:explain(mj_b/1, _) -> true ; mi_jit:compile_preds(mj_b/1), mi_jit:explain(mj_mod:mj_b/1, [_|_]).\n'), close(S).

% not without the module; the names are free
:- err(compile_all, existence_error(procedure,compile_all/0)), err(reset, existence_error(procedure,reset/0)).
:- use_module(library(mi_jit)), err(compile_all, existence_error(procedure,compile_all/0)).
status(mine).
:- status(X), X == mine.
:- \+ predicate_property(mi_jit:compile_all, exported).

% an F/A without a module, and compile_all: of this file's module, not of mi_jit
:- mi_jit:compile_preds(app/3), mi_jit:explain(app/3, [_|_]), mi_jit:explain(user:app/3, [_|_]), app(X, [c], [a,b,c]), !, X == [a,b].
:- mi_jit:reset, \+ mi_jit:explain(app/3, _).
:- mi_jit:compile_all, mi_jit:explain(app/3, [_|_]), G = mi_jit:reset, call(G).
% in a module's file: of that module
:- file(F), consult(F), mi_jit:explain(mj_mod:mj_b/1, [_|_]), \+ mi_jit:explain(mj_mod:mj_a/1, _), mi_jit:reset.

% a module, a list of them
:- mi_jit:compile_all(mj_mod), mi_jit:explain(mj_mod:mj_a/1, [_|_]), \+ mi_jit:explain(app/3, _), mi_jit:reset.
:- mi_jit:compile_all([user,mj_mod]), mi_jit:explain(mj_mod:mj_a/1, [_|_]), mi_jit:explain(app/3, [_|_]), mj_mod:mj_a(1), mi_jit:reset.
:- mi_jit:compile_preds([app/3, mj_mod:[mj_a/1,mj_b/1]]), mi_jit:explain(mj_mod:mj_b/1, [_|_]), mi_jit:explain(app/3, [_|_]), mi_jit:reset.
:- err(mi_jit:compile_all(no_such_module), existence_error(module,no_such_module)), err(mi_jit:compile_all(_), instantiation_error),
   err(mi_jit:compile_all([user,3]), type_error(atom,3)), err(mi_jit:compile_preds(foo), type_error(predicate_indicator,foo)), \+ mi_jit:explain(app/3, _).
