% -*- prolog -*-
% copy_term/2 and exception-ball copying, with emphasis on the class of bug that
% bit us: a term whose variables are BOUND between a start point and a copy, then
% UNBOUND again on backtracking. The copy must freeze the values independently.
%
%  - copy_term/2 goes through pl_copy_term_DAG_NU (DAG, renames unbound vars);
%  - throw/catch copies the ball via pl_copy_term_and_intern_strings before the
%    trail is unwound (ISO 7.8.10), so a value thrown survives the unwinding.
%
% Two further dimensions are covered at the end:
%  - ATTRIBUTED variables: copy_term/3 captures the attribute hooks as residual
%    goals that re-impose the constraint on the copy; copy_term/2 (no residual
%    slot) drops the attribute (SICStus-style) and yields a plain fresh var. The
%    copy is always independent of the original (binding one never binds the other).
%  - CYCLIC terms (only reachable under occurs_check=false, experimental): a shared
%    *acyclic* DAG copies fine and stays acyclic, while copying a *true* cycle is
%    a documented limitation -- it raises a resource_error rather than looping (a
%    cycle-aware copy is a TODO item). See testing/regr_cyclic.pl.

:- use_module(library(lists)).
:- use_module(library(clpz)).

% Run Goal with occurs_check=false, ALWAYS restoring it to `error' afterwards
% (success, failure, or exception) -- same harness as testing/regr_cyclic.pl.
with_oc_skip(Goal) :-
    set_prolog_flag(occurs_check, false),
    (   catch(Goal, E, (set_prolog_flag(occurs_check, error), throw(E)))
    ->  set_prolog_flag(occurs_check, error)
    ;   set_prolog_flag(occurs_check, error), fail
    ).

% ---- copy_term/2: structure ---------------------------------------------------
t_cp_ground   :- copy_term(f(a, g(b), []), C), C == f(a, g(b), []).
t_cp_frozen   :- X = hello, copy_term(k(X), C), C == k(hello).
t_cp_compound :- X = f(a,b,c), copy_term(k(X), C), C == k(f(a,b,c)).
t_cp_nested   :- X = f(g(h(1))), copy_term(k(X), C), C == k(f(g(h(1)))).
t_cp_list     :- X = [1,2,3,4,5], copy_term(k(X), C), C == k([1,2,3,4,5]).

% ---- copy_term/2: variable handling ------------------------------------------
t_cp_rename   :- copy_term(X, Y), X \== Y, var(Y).            % fresh, independent var
t_cp_shared   :- copy_term(f(X,X), f(A,B)), A == B.           % shared var stays shared
t_cp_dag      :- copy_term(k(X,X,h(X)), k(A,B,h(D))), A == B, B == D.  % DAG sharing
t_cp_mixed    :- copy_term(f(X,Y,X), f(A,B,C)), A == C, A \== B.

% ---- copy_term/2: independence (bind original AFTER copy) ---------------------
t_cp_indep    :- copy_term(f(X), f(Y)), X = bound, var(Y).    % Y not affected by X=bound
t_cp_indep2   :- copy_term(p(X,Y), p(A,B)), X = 1, Y = 2, var(A), var(B).

% ---- the bug class: value BOUND then UNBOUND on backtracking, via throw -------
% the binding X=V is made between catch and throw; unwinding undoes it, but the
% caught value must equal V (frozen in the ball copy).
t_ball_ground :- catch(throw(ball(hello)), ball(Y), true), Y == hello.
t_ball_atom   :- catch((X = hello, throw(ball(X))), ball(Y), true), Y == hello.
t_ball_cmpnd  :- catch((X = f(a,b), throw(ball(X))), ball(Y), true), Y == f(a,b).
t_ball_nested :- catch((X = f(g(h(42))), throw(ball(X))), ball(Y), true), Y == f(g(h(42))).
t_ball_list   :- catch((L = [1,2,3,4,5], throw(data(L))), data(D), true), D == [1,2,3,4,5].
t_ball_shared :- catch((X = p(a), throw(ball(X,X))), ball(Y1,Y2), true), Y1 == p(a), Y2 == p(a).
t_ball_mixed  :- catch((X = 1, throw(pair(X, Z))), pair(A, W), true), A == 1, var(W).  % Z unbound -> fresh

% re-raise: inner catch does not match, outer catches -- value still preserved
t_ball_reraise :- catch( catch((X = kept, throw(outer(X))), inner(_), true),
                         outer(Y), true ), Y == kept.

% backtracking enumeration: each iteration binds, throws, catches; the binding is
% undone every time, yet the caught value must match (the exact clpz pattern).
check_each([]).
check_each([V|Vs]) :- catch((X = V, throw(b(X))), b(Y), true), Y == V, check_each(Vs).
t_ball_bt_each :- check_each([1, foo, g(x), [a,b], f(h(k))]).

% deeply/repeatedly: a list of bound vars thrown, caught, compared
t_ball_many   :- catch(( L = [a,b,c,d,e,f,g,h], throw(payload(L)) ), payload(P), true),
                 P == [a,b,c,d,e,f,g,h].

% copy_term/2 (DAG copy) result carried across a backtrack via throw: the DAG
% copy must have frozen the value, independent of the (now unwound) original.
t_cp_bt       :- catch(( X = v(1,2,3), copy_term(wrap(X), C), throw(carried(C)) ),
                        carried(R), true), R == wrap(v(1,2,3)).
% copy_term preserving sharing, carried across a backtrack
t_cp_bt_share :- catch(( X = n, copy_term(pair(X,X), C), throw(carried(C)) ),
                        carried(pair(A,B)), true), A == n, B == n.
% findall collects copies across solutions (each binding is undone between them)
t_findall_cp  :- findall(C, ( member(V, [1,2,3]), copy_term(item(V), C) ), L),
                 L == [item(1), item(2), item(3)].

% ---- ATTRIBUTED variables -----------------------------------------------------
% copy_term/3 captures the attribute as a residual goal; CALLing the residual on
% the copy re-imposes the constraint (so the copy rejects out-of-domain values).
t_att_resid_dom  :- X in 1..3, copy_term(X, Y, Gs), call(Gs),
                    \+ ( Y = 5 ), Y = 2.                 % domain 1..3 carried over
% a sum/relation constraint survives the copy via its residual
t_att_resid_sum  :- X #= Y + Z, X in 0..5, copy_term([X,Y,Z], [A,B,C], Gs),
                    call(Gs), \+ ( A = 6 ),              % A in 0..5
                    \+ ( A = 0, B = 1, C = 1 ).          % A #= B+C still enforced
% a mutual (two-variable) constraint stays linked across the copy
t_att_resid_mut  :- X #< Y, copy_term(f(X,Y), f(Cx,Cy), Gs), call(Gs),
                    \+ ( Cx = 5, Cy = 3 ), Cx = 1, Cy = 2.
% the copy is independent of the original: constrain+bind the original, copy free
t_att_indep      :- X in 1..3, copy_term(X, Y, _), X = 2, var(Y).
% copy_term/2 copies the attributes (as SWI does; since 2026-12-15): the copy
% rejects a value outside the original's domain, independently of X
t_att_ct2_copy   :- X in 1..3, copy_term(X, Y), \+ Y = 5, fd_dom(Y, D), D == 1..3,
                    Y = 2, var(X).
% copy_term_nat/2 DROPS the attribute: the copy is an ordinary fresh var
t_att_ct2_strip  :- X in 1..3, copy_term_nat(X, Y), Y = 5, Y == 5.
% sharing is preserved by copy_term/2
t_att_ct2_share  :- X in 1..3, copy_term(g(X,X), g(A,B)), A == B.
% attribute captured as a residual, carried across a backtrack via throw, then
% re-imposed on the copy after the trail has been unwound (the suite's theme).
t_att_carried_bt :- catch(( X in 1..3, copy_term(X, Y, Gs), throw(carried(Y-Gs)) ),
                          carried(Cy-CGs), true),
                    call(CGs), \+ ( Cy = 5 ).
% residual goals are cleanly qualified: each conjunct is exactly `clpz:Goal`,
% NOT double-wrapped clpz:(clpz:..) and not a re-wrapped conjunction; and the
% shared X#=Y+Z goal appears once (deduped), so Gs has exactly two conjuncts.
% (Matches clpz.pl's own documented output: [clpz:(Y+Z#=X),clpz:(X in 0..5)].)
t_att_resid_clean :- X #= Y + Z, X in 0..5, copy_term(t(X,Y,Z), _, Gs),
                     Gs = (G1, G2),
                     G1 = clpz:I1, I1 \= clpz:_, I1 \= (_,_),
                     G2 = clpz:I2, I2 \= clpz:_, I2 \= (_,_).

% ---- CYCLIC terms (occurs_check = false, experimental) -------------------------
% default (occurs_check=error): a shared acyclic DAG copies, result stays acyclic
t_cp_acyclic_res :- S = s(1,2), copy_term(t(S,S,h(S)), C), acyclic_term(C).
% under skip: a shared *acyclic* DAG still copies fine -- terminates, sharing and
% acyclicity preserved (the grey/black distinction, not mistaken for a cycle)
t_cp_dag_skip    :- with_oc_skip(( S = s(1), copy_term(pair(S,S), pair(A,B)),
                                   A == B, acyclic_term(pair(A,B)) )).
% under skip: copying a TRUE cycle is a documented limitation. It must TERMINATE
% -- currently with a resource_error (not an infinite loop). Guarded so it also
% stays correct if a cycle-aware copy ever lands (then the copy must be cyclic).
t_cp_cycle_bound :- with_oc_skip((
                        X = f(X),
                        (   catch(copy_term(X, Y), error(resource_error(_),_), fail)
                        ->  cyclic_term(Y)      % if it ever succeeds: copy is cyclic
                        ;   true ) )).          % current: resource_error -> limitation

:- t_cp_ground.
:- t_cp_frozen.
:- t_cp_compound.
:- t_cp_nested.
:- t_cp_list.
:- t_cp_rename.
:- t_cp_shared.
:- t_cp_dag.
:- t_cp_mixed.
:- t_cp_indep.
:- t_cp_indep2.
:- t_ball_ground.
:- t_ball_atom.
:- t_ball_cmpnd.
:- t_ball_nested.
:- t_ball_list.
:- t_ball_shared.
:- t_ball_mixed.
:- t_ball_reraise.
:- t_ball_bt_each.
:- t_ball_many.
:- t_cp_bt.
:- t_cp_bt_share.
:- t_findall_cp.
:- t_att_resid_dom.
:- t_att_resid_sum.
:- t_att_resid_mut.
:- t_att_indep.
:- t_att_ct2_copy.
:- t_att_ct2_strip.
:- t_att_ct2_share.
:- t_att_carried_bt.
:- t_att_resid_clean.
:- t_cp_acyclic_res.
:- t_cp_dag_skip.
:- t_cp_cycle_bound.

% copy_term(T, C), C instantiated: the goals waiting on the copy run with all their solutions
t_cp_wake_all(L) :- findall(X, ( freeze(C, (B = 1 ; B = 2)), copy_term(C-B, 1-X) ), L).
:- t_cp_wake_all(L), L == [1,2].
:- dif(C, 1), \+ copy_term(C, 1), copy_term(C, 2).
