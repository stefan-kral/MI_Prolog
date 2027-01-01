%  (2026-12-21) Occurs check in jitted head unification (Lib__jit.mlp):
%  - occurs_quick: the allocation-free occ_walk of MI_Pl;
%  - the var branch of a compound head argument checks only the values of
%    old variables (not_in / not_in_flat), not the whole built term;
%  - head arguments that are a compound or a repeated variable sharing
%    variables with earlier arguments skip the check when the caller hands
%    the argument over as a fresh singleton (head_fresh_bits, unify_fresh).
%  Every case that CAN create a cyclic term must still raise occurs_check
%  (flag error) / fail (flag true); the exempted ones bind correctly.
%  Each case runs interpreted and jitted.

:- use_module(library(lists)).
:- use_module(library(compat)).

oc(G) :- catch((G, fail), error(occurs_check(_,_),_), true).

p(X, f(X)).                  % compound with an old var
q(X, X).                     % repeated var
r(X, Y, [X|Y]).
s(X, g(X, Y), Y).            % old and new vars in one pattern
t(X, h(X, a)).
w(X, [X|T], T).
app([], L, L).
app([H|T], L, [H|R]) :- app(T, L, R).

% --- still detected (no fresh hand-over) ------------------------------
c1 :- p(A, A).
c2 :- q(A, f(A)).
c3 :- q(f(A), A).
c4 :- r(A, B, A), B = [].
c5 :- r(A, B, B), A = a.
c6 :- s(A, A, _).
c7 :- s(A, B, C), B = g(_, C), C = f(A), A = k(C).   % body, after the head
c8 :- t(k(Z), Z).
c9 :- app([a], Z, Z).
c10 :- X = f(Y), p(X, Y).
c11 :- X = f(Y), q(X, Y).
c12 :- w(A, B, B), A = a.
c13 :- L = [x|T], app([x], L, T).      % T: not fresh (inside L)

% --- exempted: the bindings are right -----------------------------------
e1 :- p(f(Y), Z), Z == f(f(Y)).
e2 :- q(g(Y), Z), Z == g(Y).
e3 :- r(a, [b], L), L == [a,b].
e4 :- s(k(A), Z, B), Z == g(k(A), B).
e5 :- app([1,2], [3], L), L == [1,2,3].
e6 :- X = f(_), q(X, Z), Z == X.
e7 :- w(u, L, T), L = [u|T0], T0 == T.
e8 :- p(A, Z), A = b, Z == f(b).

run_all :-
    oc(c1), oc(c2), oc(c3), oc(c4), oc(c5), oc(c6), oc(c7), oc(c8),
    oc(c9), oc(c10), oc(c11), oc(c12), oc(c13),
    e1, e2, e3, e4, e5, e6, e7, e8,
    set_prolog_flag(occurs_check, true),
    \+ c1, \+ c2, \+ c3, \+ c6, \+ c8, \+ c9, \+ c10, \+ c11,
    e1, e2, e5,
    set_prolog_flag(occurs_check, false),
    e1, e2, e3, e4, e5, e6, e7, e8,
    set_prolog_flag(occurs_check, error).

% the flag takes the ISO values true, false, error
flag_vals :-
    forall(member(V, [true, false, error]),
           ( set_prolog_flag(occurs_check, V), current_prolog_flag(occurs_check, V) )),
    forall(member(V, [fail, skip, on]),
           catch(( set_prolog_flag(occurs_check, V), fail ),
                 error(domain_error(flag_value, _), _), true)),
    current_prolog_flag(occurs_check, error).

:- flag_vals.
:- run_all.
:- mi_jit:compile_all, run_all.
