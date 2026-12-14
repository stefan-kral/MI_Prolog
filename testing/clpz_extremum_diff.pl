% Test of maximum/2, minimum/2 (pextremum, extremum_prune/4 in
% library(xclpz)) against brute force.  Random instances: V and the
% elements of Xs are variables (with random domains, some shared, V
% itself possibly among the Xs) or integers; sometimes a side constraint.
% All solutions must be those of the enumeration; the domains after
% posting must contain every solution's values (soundness).
%
%   ?- ['testing/clpz_extremum_diff'], extremum_diff(N).

:- use_module(library(clpz)).
:- use_module(library(random)).
:- use_module(library(lists)).
:- use_module(library(between)).
:- use_module(library(compat)).

rnd(L, U, X) :- U1 is U + 1, random(L, U1, X).

instance(i(Kind, VDs, VP, XPs, Side)) :-
    ( rnd(0, 1, 0) -> Kind = max ; Kind = min ),
    rnd(1, 4, NV), length(VDs, NV), maplist(rnd_dom, VDs),
    rnd_pos(NV, VP),
    rnd(1, 4, NX), length(XPs, NX), maplist(rnd_pos(NV), XPs),
    ( rnd(0, 3, 0), NV >= 2 -> Side = lt ; rnd(0, 4, 0) -> rnd(-1, 5, C), Side = ne(C) ; Side = none ).

rnd_dom(D) :- rnd(-2, 3, L), rnd(L, 5, U),
              ( rnd(0, 2, 0), U - L >= 2 -> H is L + 2, D = L..L \/ H..U ; D = L..U ).
rnd_pos(NV, P) :- ( rnd(0, 4, 0) -> rnd(-1, 5, K), P = c(K) ; rnd(1, NV, I), P = v(I) ).

pos(_, c(K), K).
pos(Vs, v(I), V) :- nth1(I, Vs, V).
var_in(V, D) :- V in D.

post(i(Kind, VDs, VP, XPs, Side), Vs) :-
    length(VDs, NV), length(Vs, NV), maplist(var_in, Vs, VDs),
    pos(Vs, VP, V), maplist(pos(Vs), XPs, Xs),
    ( Kind == max -> maximum(V, Xs) ; minimum(V, Xs) ),
    side(Side, Vs).

side(none, _).
side(lt, [A, B|_]) :- A #< B.
side(ne(C), [A|_]) :- A #\= C.

:- dynamic(sol/1).
run(Inst, Doms, Sols) :-
    (  post(Inst, Vs)
    -> maplist(fd_dom, Vs, Doms),
       retractall(sol(_)),
       ( label(Vs), assertz(sol(Vs)), fail ; true ),
       findall(S, retract(sol(S)), Sols0), sort(Sols0, Sols)
    ;  Doms = failed, Sols = []
    ).

brute(i(Kind, VDs, VP, XPs, Side), Sols) :-
    length(VDs, NV), length(Vs, NV),
    findall(Vs, ( maplist(dom_member, VDs, Vs),
                  pos(Vs, VP, V), maplist(pos(Vs), XPs, Xs),
                  extremum(Kind, Xs, V),
                  side_ok(Side, Vs) ),
            Sols0),
    sort(Sols0, Sols).

extremum(max, [X|Xs], M) :- foldl_max(Xs, X, M).
extremum(min, [X|Xs], M) :- foldl_min(Xs, X, M).
foldl_max([], M, M).
foldl_max([X|Xs], M0, M) :- M1 is max(M0, X), foldl_max(Xs, M1, M).
foldl_min([], M, M).
foldl_min([X|Xs], M0, M) :- M1 is min(M0, X), foldl_min(Xs, M1, M).

side_ok(none, _).
side_ok(lt, [A, B|_]) :- A < B.
side_ok(ne(C), [A|_]) :- A =\= C.

dom_member(D, X) :- Y in D, label([Y]), X = Y.

% every solution's values lie in the domains after posting
sound(failed, Sols) :- !, Sols == [].
sound(Doms, Sols) :- forall(member(S, Sols), maplist(in_dom, S, Doms)).
in_dom(X, D) :- \+ \+ ( Y in D, Y = X ).

:- dynamic(cnt/2).
bump(K) :- ( retract(cnt(K, N)) -> N1 is N + 1 ; N1 = 1 ), assertz(cnt(K, N1)).

one :-
    instance(Inst),
    run(Inst, D, S),
    brute(Inst, S0),
    ( S0 == [] -> bump(nosol) ; bump(sols) ),
    (  S == S0, sound(D, S0) -> true
    ;  bump(diff), format("DIFF ~w~n  clpz  ~w ~w~n  brute ~w~n", [Inst, D, S, S0])
    ).

extremum_diff(N) :-
    retractall(cnt(_,_)),
    forall(between(1, N, _), one),
    findall(K-C, cnt(K, C), KCs),
    format("extremum_diff: ~w cases ~w~n", [N, KCs]),
    \+ cnt(diff, _).
