% -*- prolog -*-
% Intentionally broken input for testing/regr_consult_recovery.pl: the loader
% must report each problem and keep loading everything else, and conditional
% compilation must pick the right branch. (Only errors that surface as
% "! load error ..." are used here -- a `:- Goal' that throws would print
% "raised EXN", which the shell test runner treats as a failure marker.)
ra(1).
:- endif.                    % unbalanced -> reported, recover
rb(2).
foo( oops .                  % syntax error -> reported, recover
rc(3).
:- if(fail).
cond(should_not_be_here).
:- else.
cond(ok).
:- endif.
rd(4).
