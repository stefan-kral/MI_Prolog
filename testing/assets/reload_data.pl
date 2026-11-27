% -*- prolog -*-
% Loaded twice by testing/regr_consult_recovery.pl to exercise reload: the
% static rfoo/1 is replaced (not duplicated) on reconsult, while the dynamic
% rdyn/1 keeps its runtime-asserted clauses.
:- dynamic rdyn/1.
rfoo(1).
rfoo(2).
