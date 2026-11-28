% -*- prolog -*-
% copy_term/2 and exception-ball copying, with emphasis on the class of bug that
% bit us: a term whose variables are BOUND between a start point and a copy, then
% UNBOUND again on backtracking. The copy must freeze the values independently.
%
%  - copy_term/2 goes through pl_copy_term_DAG_NU (DAG, renames unbound vars);
%  - throw/catch copies the ball via pl_copy_term_and_intern_strings before the
%    trail is unwound (ISO 7.8.10), so a value thrown survives the unwinding.

:- use_module(library(lists)).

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
