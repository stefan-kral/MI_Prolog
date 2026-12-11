%  clause/2 on dynamic procedures (ISO 8.8.1: only a static non-public
%  procedure raises permission_error(access, private_procedure, PI)).
%  Before: permission_error for every non-public procedure, dynamic ones too.

:- dynamic(cd/1).
cd(1).
cd(2) :- true.
cd(3) :- cd(1).

:- clause(cd(X), true), X == 1.
:- findall(X-B, clause(cd(X), B), L), L == [1-true, 2-true, 3-cd(1)].
:- assertz(cd_new(a)), clause(cd_new(A), true), A == a.
:- \+ clause(cd(4), _).
% static: still private
cs(1).
:- catch(clause(cs(_), _), error(permission_error(access, private_procedure, cs/1), _), true).
