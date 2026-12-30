% -*- prolog -*-
% assertz/1, asserta/1, retract/1, retractall/1, abolish/1 on static
% predicates, the user's own and the system's: permission_error(modify,
% static_procedure, Name/Arity) (ISO 8.9).  retract/1 on a predicate of the
% user failed, or removed a clause that went on being used.

:- dynamic(d/1).
d(1). d(2). d(3).
s(1). s(2).
s0.

e(G, PI) :- catch((G, fail), error(E, _), true), E == permission_error(modify, static_procedure, PI).
unchanged :- findall(X, s(X), L), L == [1,2], s0.

:- initialization((e(retract(s(1)), s/1), unchanged)).
:- initialization((e(retract((s(_) :- _)), s/1), unchanged)).
:- initialization((e(retract(s(7)), s/1), unchanged)).            % also without a match
:- initialization((e(retract(s0), s0/0), unchanged)).
:- initialization((e(retract(user:s(1)), s/1), unchanged)).
:- initialization((e(retractall(s(_)), s/1), unchanged)).
:- initialization((e(assertz(s(3)), s/1), e(asserta(s(3)), s/1), unchanged)).
:- initialization((e(abolish(s/1), s/1), unchanged)).
:- initialization((G = retract(s(_)), e(call(G), s/1), e(findall(x, G, _), s/1), unchanged)).

:- e(retract((atom(_) :- true)), atom/1).
:- e(retract(true), true/0).
:- e(retract(append(_,_,_)), append/3) -> true ; \+ retract(append(_,_,_)).   % (not imported)
:- e(retractall(atom(_)), atom/1).
:- e(retractall(repeat), repeat/0).
:- e(assertz((atom(_) :- true)), atom/1).
% ((a :- b) :- c) and (:- a) are no clauses
:- e(assertz(((a :- b) :- true)), (:-)/2).
:- e(asserta(((:- b) :- true)), (:-)/1).
:- e(assertz((:- b)), (:-)/1).
:- current_prolog_flag(max_arity, M), integer(M) ->
      M1 is M+1, catch((abolish(foo/M1), fail), error(representation_error(max_arity), _), true) ; true.

% dynamic ones as before
:- retract(d(2)), findall(X, d(X), [1,3]).
:- retract((d(X) :- true)), X == 1, !, findall(Y, d(Y), [3]).
:- \+ retract(d(7)).
:- \+ retract(unknown_pred(_)).
:- retractall(d(_)), \+ d(_), assertz(d(4)), d(4), abolish(d/1).
:- retractall(new_pred(_)).
