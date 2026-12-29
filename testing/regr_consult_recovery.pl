% -*- prolog -*-
% Source-file loading recovers per-term from unbalanced conditionals and
% clause/syntax errors and still loads everything else; the
% "! load error in <file>, line N: ..." reports are expected (not failures).
% Conditional compilation (if/else/endif) selects the correct branch.

:- ['testing/assets/recov_target'].

t_before_errors :- ra(1).            % before the first error
t_after_endif   :- rb(2).            % after an unbalanced :- endif
t_after_syntax  :- rc(3).            % after a syntax error
t_after_cond    :- rd(4).            % after an if/else/endif block
t_cond_branch   :- cond(ok), \+ cond(should_not_be_here).

:- t_before_errors.
:- t_after_endif.
:- t_after_syntax.
:- t_after_cond.
:- t_cond_branch.

% --- reload: re-consulting a file replaces its static predicates (no duplication,
% no static_procedure permission error), while a dynamic predicate's runtime
% clauses survive the reconsult.
:- ['testing/assets/reload_data'].
:- assertz(rdyn(kept)).
:- ['testing/assets/reload_data'].          % reload
t_reload_no_dup    :- findall(X, rfoo(X), L), L == [1,2].   % static: replaced, not [1,2,1,2]
t_reload_dyn_keeps :- rdyn(kept).                           % dynamic: runtime clause survives
:- t_reload_no_dup.
:- t_reload_dyn_keeps.

% --- a bad character or escape sequence in a quoted item, a missing closing quote:
% the clause is lost, the next ones are not (the closing quote used to open another
% item, up to the next quote somewhere below)
:- ['testing/assets/recov_quoted'].
t_quoted_lost_nothing :- findall(X, rq(X), L), L == [1,2,3,4,5,6,7,8,9,10,11,12,13].
t_quoted_good_ones    :- findall(X, rx(X), L), L == [abcd,'é',0'é].
:- t_quoted_lost_nothing.
:- t_quoted_good_ones.
% a delimiter alone is no term
no_term(A) :- atom_concat(A, ' .', B), catch(( read_from_atom(B, _), fail ), error(syntax_error(_), _), true).
:- use_module(library(termio)).
:- no_term('('), no_term('['), no_term('{'), no_term(','), no_term(' (').
