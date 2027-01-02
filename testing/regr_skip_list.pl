% -*- prolog -*-
% '$skip_list'/3 and '$skip_max_list'/4 are built-ins (2027-01-02; they were
% in module prolog, where they can still be called).

err(G, E) :- catch((G, fail), error(E1, _), true), E1 == E.

sk_test :-
    '$skip_list'(N1, [a,b|T], R1), N1 == 2, R1 == T,
    '$skip_list'(N2, [a,b], R2), N2 == 2, R2 == [],
    '$skip_list'(N3, foo, R3), N3 == 0, R3 == foo,
    '$skip_list'(N4, V, R4), N4 == 0, R4 == V,
    '$skip_list'(N5, "abc", R5), N5 == 3, R5 == [],
    '$skip_max_list'(M1, 2, [a,b,c], S1), M1 == 2, S1 == [c],
    '$skip_max_list'(M2, 0, [a], S2), M2 == 0, S2 == [a],
    '$skip_max_list'(M3, 9, [a|U], S3), M3 == 1, S3 == U,
    err('$skip_list'(1, [a], _), uninstantiation_error(1)),
    err('$skip_list'(_, [a], []), uninstantiation_error([])),
    err('$skip_max_list'(_, _, [], _), instantiation_error),
    err('$skip_max_list'(_, a, [], _), type_error(integer, a)).

:- sk_test.
:- prolog:'$skip_list'(N, [a|T], R), N == 1, R == T.
:- predicate_property('$skip_list'(_,_,_), built_in), predicate_property('$skip_max_list'(_,_,_,_), built_in).
% no choicepoint
:- call_cleanup('$skip_list'(_, [a], _), Det = true), Det == true.
:- mi_jit:compile_all.
:- sk_test.
