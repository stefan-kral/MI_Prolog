:- module('$builtins_extra',[]).

% Prolog-level builtins (bootstrap unit, embedded at build time):
%   with_output_to(+Sink, :Goal)   Sink: atom(A), string(S), codes(Cs),
%                                  codes(Cs,T), chars(Cs), chars(Cs,T)
%   ?A =@= ?B,  ?A \=@= ?B          variant check
% format/1,2,3, print/1,2, term_to_atom/2, atom_to_term/3 are native
% (Builtins__format.mlp).

% Goal runs once with current output redirected to a temporary file; the
% previous output is restored when it exits, fails or raises.
:- meta_predicate(with_output_toX(?,0)).
with_output_toX(Sink, Goal) :-
    prolog:'$bx_check_sink'(Sink),
    prolog:'$bx_tmp_file'(F),
    current_output(Old),
    open(F, write, S),
    (   catch(setup_call_cleanup(set_output(S), once(Goal), set_output(Old)),
              E, true)
    ->  close(S),
        (   var(E)
        ->  prolog:'$bx_finish_output'(F, Sink)
        ;   prolog:'$bx_delete_file'(F),
            throw(E)
        )
    ;   close(S),
        prolog:'$bx_delete_file'(F),
        fail
    ).

% A and B are variants: equal up to a consistent renaming of variables.
% Attributes are ignored (copy_term/3 drops them).
variantX(A, B) :-
    \+ \+ ( copy_term(A, A1, _),
            copy_term(B, B1, _),
            prolog:'$bx_numbervars'(A1, 0, N),
            prolog:'$bx_numbervars'(B1, 0, N),
            A1 == B1 ).

not_variantX(A, B) :-
    \+ variantX(A, B).

% listing/0, listing/1 (as SWI): the clauses of the predicates of Spec, as
% portray_clause/1 writes them, each predicate followed by an empty line;
% a dynamic one first gets its ':- dynamic F/A.' declaration.
%   Spec: Name (all arities), Name/Arity, Name//Arity, M:Spec, a list of
%   Specs.  listing/0 lists all predicates of module user.  Heads of
%   another module than user are written qualified (M:Head).
listingX :-
    prolog:'$bx_listing_preds'(user, PIs),
    listing_matching(PIs, user, _, _, MPIs, []),
    listing_each(MPIs).

listingX(Spec) :-
    listing_specs(Spec, user, Specs),
    listing_each(Specs).

listing_each([]).
listing_each([M-PI|Rest]) :-
    listing_pred(M, PI),
    listing_each(Rest).

% the module-predicate pairs of Spec, in order, without duplicates
listing_specs(Spec, M0, MPIs) :-
    listing_specs_(Spec, M0, MPIs0, []),
    listing_dedup(MPIs0, [], MPIs).

listing_specs_(V, _, _, _) :-
    var(V), !,
    throw(error(instantiation_error, listing/1)).
listing_specs_([], _, T, T) :- !.
listing_specs_([S|Ss], M, L, T) :- !,
    listing_specs_(S, M, L, L1),
    listing_specs_(Ss, M, L1, T).
listing_specs_(M:S, _, L, T) :- !,
    (   var(M)
    ->  throw(error(instantiation_error, listing/1))
    ;   listing_specs_(S, M, L, T)
    ).
listing_specs_(S, M, L, T) :-
    listing_name_arity(S, Name, Arity),
    (   current_module(M)
    ->  prolog:'$bx_listing_preds'(M, PIs)
    ;   PIs = []
    ),
    listing_matching(PIs, M, Name, Arity, L, T).

listing_name_arity(V, _, _) :- var(V), !.
listing_name_arity(N/A, N, A) :- !.
listing_name_arity(N//A0, N, A) :- !,
    (   integer(A0) -> A is A0 + 2 ; true ).
listing_name_arity(N, N, _) :- atom(N), !.
listing_name_arity(Head, N, A) :-
    callable(Head), !,
    functor(Head, N, A).
listing_name_arity(S, _, _) :-
    throw(error(type_error(predicate_indicator, S), listing/1)).

listing_matching([], _, _, _, T, T).
listing_matching([PI|PIs], M, Name, Arity, L, T) :-
    (   \+ PI \= Name/Arity
    ->  L = [M-PI|L1]
    ;   L = L1
    ),
    listing_matching(PIs, M, Name, Arity, L1, T).

listing_dedup([], _, []).
listing_dedup([X|Xs], Seen, Ys) :-
    (   listing_member(X, Seen)
    ->  Ys = Ys1
    ;   Ys = [X|Ys1]
    ),
    listing_dedup(Xs, [X|Seen], Ys1).

listing_member(X, [Y|Ys]) :-
    (   X == Y -> true ; listing_member(X, Ys) ).

listing_pred(M, F/A) :-
    functor(H, F, A),
    (   predicate_property(M:H, dynamic)
    ->  (   M == user
        ->  format(":- dynamic ~q.~n~n", [F/A])
        ;   format(":- dynamic ~q.~n~n", [M:F/A])
        )
    ;   true
    ),
    prolog:'$bx_listing_clauses'(M:H, Clauses),
    listing_clauses(Clauses, M),
    nl.

listing_clauses([], _).
listing_clauses([H-B|Cs], M) :-
    (   M == user -> QH = H ; QH = M:H ),
    (   B == true
    ->  prolog:'$bx_portray_clause'(QH)
    ;   prolog:'$bx_portray_clause'((QH :- B))
    ),
    listing_clauses(Cs, M).

:- prolog:transform_to_builtin_as('$builtins_extra':with_output_toX/2, with_output_to).
:- prolog:transform_to_builtin_as('$builtins_extra':variantX/2, =@=).
:- prolog:transform_to_builtin_as('$builtins_extra':listingX/0, listing).
:- prolog:transform_to_builtin_as('$builtins_extra':listingX/1, listing).
:- prolog:transform_to_builtin_as('$builtins_extra':not_variantX/2, \=@=).
