% -*- prolog -*-
% Prolog part of library(lists) (the predicates themselves are in
% Lib__lists.mlp).  Consulted INTO module lists when the library is
% registered (Loader.ensure_loaded: <rts>/library/<name>_extra.pl).
%
% goal_expansion/5 here rewrites goals of the library's CALLERS: it is
% asked for every goal whose predicate is imported from lists (after the
% caller's own hook).  A rule must not bind variables of the goal -- it
% would match goals it does not stand for (append(A, B, C) with B free);
% such a result is ignored, with a warning.  Expansions are qualified
% (lists:...): the caller may have imported only the predicate it calls.

% append(Xs, [E], Ys)  ==>  append_item(Xs, E, Ys)
goal_expansion(append(Xs, L, Ys), _, _, lists:append_item(Xs, E, Ys), _) :-
    nonvar(L), L = [E|T], T == [].
