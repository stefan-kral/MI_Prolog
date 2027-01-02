% -*- prolog -*-
% goal_expansion/5 is applied to directives, too (2027-01-02), as to the body
% of a clause: also to an initialization goal and to the condition of an `if'.
% None of the goals ged_... below exists as a predicate.

:- use_module(library(lists)).
:- dynamic(goal_expansion/5).
:- dynamic(seen/1).

goal_expansion(ged_log(X), _, _, assertz(seen(X)), []).
goal_expansion(ged_module(M0), _, M, M0 = M, []).
goal_expansion(ged_twice(G), _, _, (G, G), []).             % expanded again
goal_expansion(ged_yes, _, _, true, []).
goal_expansion(ged_no, _, _, fail, []).

logged(Xs) :- findall(X, seen(X), Ys), retractall(seen(_)), Xs == Ys.

:- ged_log(1).
:- logged([1]).

% variables are shared with the rest of the directive
:- ged_log(f(X)), X = 2, ged_log(X), ged_module(M), ged_log(M).
:- findall(X, seen(X), [f(_),2,user]), retractall(seen(_)).

% control structures, \+, once/1, M:G
:- ( ged_no -> ged_log(a) ; ged_yes -> ged_log(b) ; ged_log(c) ), \+ ged_no, once(ged_log(d)), user:ged_log(e).
:- logged([b,d,e]).
:- \+ \+ ged_twice(ged_log(x)).
:- logged([x,x]).

% not the arguments of other predicates, as in a clause
:- catch(call(ged_yes), error(existence_error(procedure,ged_yes/0),_), true).
:- G = ged_yes, catch(G, error(existence_error(procedure,_),_), true).

% a module that is known at run time only
:- M = lists, catch(M:ged_yes, error(_,_), true).

% conditional compilation
:- if(ged_yes).
:- ged_log(if).
:- else.
:- ged_log(no).
:- endif.
:- if(ged_no).
:- ged_log(no).
:- elif((ged_no ; ged_yes)).
:- ged_log(elif).
:- endif.
:- logged([if,elif]).

% initialization/1: when the file has been loaded; the hook may come later
:- initialization(ged_later(1)).
:- initialization((logged([init(1)]) -> true ; write('! initialization FAILED'), nl)).
goal_expansion(ged_later(X), _, _, ged_log(init(X)), []).

% library(clpz) expands its constraints: the same results
:- use_module(library(clpz)).
:- X #> 3, X #< 6, findall(X, label([X]), L), L == [4,5].
:- X = 3, Y #= X*2+1, Y == 7.
:- catch(X #= a, error(domain_error(_,_),_), true), var(X).

% two errors of clpz's expansion, in clauses as well: X in L..U called between/3
% of the caller's module, which need not be there; X #= 3 bound X while it was
% expanded (a warning, and no expansion)
in_range(X) :- X in 0..5.
three(X) :- X #= 3.
:- \+ catch(between(0, 5, 3), _, fail).
:- in_range(3), \+ in_range(6), \+ in_range(-1), in_range(X), fd_inf(X, 0), fd_sup(X, 5).
:- three(X), X == 3, three(3), \+ three(4).
:- expand_goal(Y #= 3, G), var(Y), call(G), Y == 3.
:- expand_goal(2 in 0..5, G), call(G).
:- expand_goal(7 in 0..5, G), \+ call(G).
