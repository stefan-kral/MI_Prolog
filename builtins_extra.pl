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

:- prolog:transform_to_builtin_as('$builtins_extra':with_output_toX/2, with_output_to).
:- prolog:transform_to_builtin_as('$builtins_extra':variantX/2, =@=).
:- prolog:transform_to_builtin_as('$builtins_extra':not_variantX/2, \=@=).
