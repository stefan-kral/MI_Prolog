% -*- prolog -*-
% cyclic_term/1 and acyclic_term/1: real cycle detection (grey/black DFS).
%
% INVARIANT: with the default occurs_check=error no cyclic term can be built, so
% acyclic_term is always true / cyclic_term always false. Real cycles only arise
% once occurs_check is set to `false' (experimental). These tests cover both.
%
% Helper: run Goal with the occurs-check off, ALWAYS restoring it to `error'
% afterwards (on success, failure, or exception) so later directives are unaffected.

with_oc_skip(Goal) :-
    set_prolog_flag(occurs_check, false),
    (   catch(Goal, E, (set_prolog_flag(occurs_check, error), throw(E)))
    ->  set_prolog_flag(occurs_check, error)
    ;   set_prolog_flag(occurs_check, error), fail
    ).

% --- default (occurs_check = error): everything is acyclic ---
t_acyclic_compound :- acyclic_term(f(a, g(X), [1,2,3|X])).
t_acyclic_atomic   :- acyclic_term(foo), acyclic_term(42), acyclic_term([]).
t_acyclic_var      :- acyclic_term(_).
t_not_cyclic       :- \+ cyclic_term(f(a,b)), \+ cyclic_term(_), \+ cyclic_term([1,2,3]).

% --- occurs_check = false: real cycles are detected ---
t_cyc_self     :- with_oc_skip(( X = f(X),        cyclic_term(X), \+ acyclic_term(X) )).
t_cyc_deep     :- with_oc_skip(( X = f(a, g(X)),  cyclic_term(X), \+ acyclic_term(X) )).
t_cyc_inflist  :- with_oc_skip(( X = [1|X],       cyclic_term(X), \+ acyclic_term(X) )).
% a shared but ACYCLIC dag must NOT be reported as cyclic (grey/black distinction)
t_shared_dag   :- with_oc_skip(( S = s(1), T = pair(S,S), acyclic_term(T), \+ cyclic_term(T) )).
% a cycle buried under a shared acyclic prefix
t_cyc_mixed    :- with_oc_skip(( S = s(1), Y = c(Y), T = t(S,S,Y), cyclic_term(T), \+ acyclic_term(T) )).

% the helper restored the flag: back to the default invariant
t_oc_restored  :- current_prolog_flag(occurs_check, error).

:- t_acyclic_compound.
:- t_acyclic_atomic.
:- t_acyclic_var.
:- t_not_cyclic.
:- t_cyc_self.
:- t_cyc_deep.
:- t_cyc_inflist.
:- t_shared_dag.
:- t_cyc_mixed.
:- t_oc_restored.
