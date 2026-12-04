% -*- prolog -*-
% when/2: coroutining on nonvar/1, ground/1, ?=/2, (,)/2 and (;)/2.
%  * condition already true -> goal runs immediately;
%  * otherwise suspended, goal runs exactly once when the condition holds;
%  * ?=(X,Y): decided when identical OR no longer unifiable (incl. aliasing);
%  * condition errors; backtracking; residual goals.

:- use_module(library(lists)).

% --- immediate -------------------------------------------------------------
:- when(nonvar(a), Y = 1), Y == 1.
:- when(ground(f(a,b)), Y = 1), Y == 1.
:- when(?=(a,b), Y = 1), Y == 1.
:- when(?=(X,X), Y = 1), Y == 1.
:- when(?=(f(X),g(_)), Y = 1), Y == 1, var(X).
:- when((nonvar(a),ground(b)), Y = 1), Y == 1.
:- when((nonvar(_);ground(b)), Y = 1), Y == 1.

% --- suspension ------------------------------------------------------------
:- when(nonvar(X), Y = 1), var(Y), X = a, Y == 1.
:- when(nonvar(X), Y = 1), X = f(_), Y == 1.
:- when(ground(f(X,Z)), Y = 1), X = a, var(Y), Z = b, Y == 1.
:- when(ground(X), Y = 1), X = f(Z), var(Y), Z = c, Y == 1.
:- when((nonvar(X),nonvar(Z)), Y = 1), X = a, var(Y), Z = b, Y == 1.
:- when((nonvar(X),nonvar(Z)), Y = 1), Z = b, var(Y), X = a, Y == 1.
:- when((nonvar(X);nonvar(Z)), Y = 1), Z = b, Y == 1, var(X).
:- when((nonvar(X);nonvar(Z)), Y = 1), X = a, Y == 1, var(Z).
:- \+ (when(nonvar(X), fail), X = a).

% --- ?=/2 ------------------------------------------------------------------
:- when(?=(X,Z), Y = 1), var(Y), X = a, var(Y), Z = b, Y == 1.
:- when(?=(X,Z), Y = 1), X = a, Z = a, Y == 1.
:- when(?=(X,Z), Y = 1), X = Z, Y == 1.                 % aliasing
:- when(?=(f(X,A),f(Z,B)), Y = 1), X = Z, var(Y), A = 1, B = 2, Y == 1.
:- when(?=(f(X,a),f(Z,b)), Y = 1), Y == 1, var(X), var(Z).

% --- runs exactly once -----------------------------------------------------
:- findall(Y, (when((nonvar(X);nonvar(Z)), Y = hit), X = a, Z = b), L), L == [hit].
:- findall(K, (when(ground(f(X,Z)), K = k), X = 1, Z = 2), L), L == [k].
:- when((nonvar(X);nonvar(Z)), (var(C) -> C = once ; C = twice)), X = a, Z = b, C == once.

% --- backtracking ----------------------------------------------------------
:- findall(X-Y, (when(nonvar(X), Y = w(X)), member(X, [a,b])), L), L == [a-w(a), b-w(b)].
:- when(nonvar(X), Y = 1), (X = a, fail ; true), var(X), var(Y), X = b, Y == 1.

% --- errors ----------------------------------------------------------------
:- catch(when(_, true), error(instantiation_error, _), true).
:- catch(when(foo, true), error(domain_error(when_condition, foo), _), true).
:- catch(when((nonvar(_);foo(1)), true), error(domain_error(when_condition, (nonvar(_);foo(1))), _), true).
:- catch(when((nonvar(_),_), true), error(instantiation_error, _), true).

% --- interaction -----------------------------------------------------------
:- when(nonvar(X), Y = 1), freeze(X, Z = 2), X = a, Y == 1, Z == 2.
:- \+ (dif(X, a), when(nonvar(X), true), X = a).
:- when(nonvar(X), when(nonvar(Z), Y = 1)), X = a, var(Y), Z = b, Y == 1.

% --- residual goals ----------------------------------------------------------
:- when(nonvar(X), true), frozen(X, G), G \== true.
:- when(nonvar(X), true), X = a, frozen(X, G), G == true.
:- when((nonvar(X);nonvar(Z)), true), X = a, frozen(Z, G), G == true.  % fired -> dropped
:- when(ground(X-Z), true), copy_term(X-Z, _, Gs), Gs \== true.
