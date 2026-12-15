%  strip_module/3 (builtin since 2026-12-15; SICStus, SWI)

:- strip_module(a:b:foo(X), M, P), M == b, P == foo(X).
:- strip_module(foo, M, P), M == user, P == foo.
:- strip_module(X, M, P), M == user, P == X.
:- strip_module(M0:foo, M, P), M == user, P == M0:foo.     % unbound module: no prefix
:- strip_module(a:foo, a, foo).
:- \+ strip_module(a:foo, b, _).
:- lists:strip_module(x, M, P), M == lists, P == x.        % context module
% in a meta predicate the meta argument carries the caller's module
:- use_module('testing/regr_strip_module_mod.pl').
:- rsm_strip(bar, M, P), M == user, P == bar.
:- rsm_strip(q:bar, M, P), M == q, P == bar.
