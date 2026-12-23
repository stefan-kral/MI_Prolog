% #\ V in Drep and V in \ Drep (2026-12-22): a union of integers / integer
% intervals leaves V's domain in one pass (library(xclpz)
% domain_minus_drep/3); same result as the general way (reification /
% drep_to_domain + domain/2)
:- use_module(library(clpz)).
:- use_module(library(lists)).

rni_cases([
    (Y in 0..9) - (3\/5\/7),
    (Y in 0..9) - (0..2\/9),
    (Y in 0..9) - ({4,5,6}\/8),
    (Y in 0..9) - (10..12),
    (Y in 0..9) - (-3..20),
    (Y in inf..5\/8..sup) - (5 \/ 8 \/ -2..0),
    (Y in 0..9, _X #= Y + 1) - (3\/5),
    (Y in 0..9, Y #> Z, Z in 0..3) - (4..9),
    (Y = 4) - (1\/4),
    (Y = 4) - (1\/5),
    (Y in 1..3) - (3..1\/2)
]).
rni_doms([], []).
rni_doms([V|Vs], [D|Ds]) :- ( integer(V) -> D = V ; fd_dom(V, D) ), rni_doms(Vs, Ds).
% Mode: fast (#\), gen (reification), comp (in \)
rni(Mode, C, R) :-
    copy_term(C, S-D), term_variables(S, [Y|_]),
    findall(R0, ( call(S), rni_g(Mode, Y, D) -> term_variables(S, Vs), rni_doms(Vs, R0) ; R0 = fail ), [R]).
rni_g(fast, Y, D) :- #\ Y in D.
rni_g(gen, Y, D)  :- clpz:reify(Y in D, 0), clpz:do_queue.
rni_g(comp, Y, D) :- Y in \ D.
:- rni_cases(Cs), \+ ( member(C, Cs), rni(fast, C, A), rni(gen, C, B), rni(comp, C, Cc),
                          \+ ( A == B, A == Cc ) ).
:- Y in 0..9, #\ Y in 3\/5\/7, fd_dom(Y, D), D == 0..2\/4\/6\/8..9.
:- Y in 0..9, Y in \ (3\/5\/7), fd_dom(Y, D), D == 0..2\/4\/6\/8..9.
:- Y in 3..5, \+ #\ Y in 3..5.
:- catch((Y in 0..5, #\ Y in foo), error(domain_error(clpz_domain, foo), _), true).
:- catch((Y in 0..5, #\ Y in _), error(instantiation_error, _), true).
