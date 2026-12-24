% -*- prolog -*-
% tuples_prune/4, element_prune/4 and serial_prune/3 (library(xclpz)) versus a plain Prolog
% version, on pseudo-random cases: domains within 62 consecutive integers
% (bit masks in the native code) and wider ones, negative, big and beyond
% max_int, infinite, integers instead of domains.  (Whole constraints:
% clpz_tuples_diff.pl, clpz_element_diff.pl, clpz_gcc_diff.pl,
% clpz_serialized_diff.pl.)

:- use_module(library(clpz)).
:- use_module(library(lists)).
:- use_module(library(between)).

:- dynamic(rcp_s/1).
rcp_s(20261224).
rcp_r(N, X) :-                                 % 0 =< X < N
    retract(rcp_s(S)), S1 is (S * 1103515245 + 12345) mod 2147483648,
    assertz(rcp_s(S1)), X is (S1 // 65536) mod N.
rcp_l(0, _, []) :- !.
rcp_l(N, G, [X|Xs]) :- call(G, X), N1 is N - 1, rcp_l(N1, G, Xs).

% p(Scale,Offset,M): the values Offset + Scale * 0..M-1
rcp_par(p(Sc, Off, M)) :-
    rcp_r(4, S), nth0(S, [1,1,9,1000], Sc),
    rcp_r(8, O), nth0(O, [0,0,0,-7,4611686018427387880,-4611686018427387910,100000000000000000000,-30], Off),
    rcp_r(12, M0), M is M0 + 3.
rcp_val(p(Sc,Off,M), X) :- rcp_r(M, Y), X is Off + Sc * Y.
rcp_iv(P, A..B) :- P = p(Sc,_,_), rcp_val(P, A), rcp_r(4, W), B is A + W * Sc.
% an integer, or a domain as clpz keeps it: [L-U,...]
rcp_dom(P, D) :-
    rcp_r(4, Q),
    (  Q =:= 0 -> rcp_val(P, D)
    ;  rcp_iv(P, I), rcp_iv(P, J), rcp_iv(P, A.._), rcp_r(8, T),
       (  T =:= 0 -> E = (inf..A \/ I) ; T =:= 1 -> E = (I \/ A..sup) ; E = (I \/ J) ),
       X in E, ( integer(X) -> D = X ; clpz:fd_get(X, D, _) )
    ).

rcp_in(X, D) :- integer(D), !, X =:= D.
rcp_in(X, D) :- member(L-U, D), ( L == inf -> true ; X >= L ), ( U == sup -> true ; X =< U ), !.

rcp_ivs([], []).
rcp_ivs([X|Xs], [X-U|Is]) :- rcp_run(Xs, X, U, Rest), rcp_ivs(Rest, Is).
rcp_run([Y|Ys], X, U, Rest) :- Y =:= X + 1, !, rcp_run(Ys, Y, U, Rest).
rcp_run(Ys, X, X, Ys).

% tuples_prune(Ds, Rows, Always, R)
rcp_tuples(Ds, Rows, Always, R) :-
    findall(Row, ( member(Row, Rows), rcp_fits(Row, Ds) ), Us),
    (  Us == [] -> R = fail
    ;  Us == Rows, Always == false -> R = same
    ;  rcp_columns(Ds, 0, Us, NDs), R = rows(Us, NDs)
    ).
rcp_fits([], []).
rcp_fits([X|Xs], [D|Ds]) :- rcp_in(X, D), rcp_fits(Xs, Ds).
rcp_columns([], _, _, []).
rcp_columns([D|Ds], I, Us, [ND|NDs]) :-
    (  integer(D) -> ND = D
    ;  findall(X, ( member(U, Us), nth0(I, U, X) ), Xs), sort(Xs, Ys), rcp_ivs(Ys, ND)
    ),
    I1 is I + 1, rcp_columns(Ds, I1, Us, NDs).

% element_prune(NDom, Ds, VDom, R) for finite VDom and Ds of integers
rcp_element(ND, Is, VD, R) :-
    findall(K-I, ( nth1(K, Is, I), rcp_in(K, ND), rcp_in(I, VD) ), KIs),
    (  KIs == [] -> R = fail
    ;  findall(K, member(K-_, KIs), Ks), rcp_ivs(Ks, NKs),
       findall(I, member(_-I, KIs), Vs0), sort(Vs0, Vs), rcp_ivs(Vs, NVs),
       R = NKs-NVs
    ).

% serial_prune(Ss, Ds, R): the pairwise rules until nothing changes
rcp_serial(Ss, Ds, R) :-
    ( rcp_overlap(Ss, Ds) -> R = fail ; rcp_fix(Ss, Ds, Rs) -> R = Rs ; R = fail ).
rcp_overlap(Ss, Ds) :-
    nth0(I, Ss, S), integer(S), nth0(J, Ss, T), I < J, integer(T),
    nth0(I, Ds, D), nth0(J, Ds, E), S + D > T, T + E > S.
rcp_fix(Ss, Ds, Rs) :-
    (  nth0(I, Ss, S), S = [_|_], nth0(I, Ds, D), nth0(J, Ss, T), J =\= I, nth0(J, Ds, E),
       rcp_rule(S, D, T, E, S1), S1 \== S
    -> S1 = [_|_], rcp_repl(I, Ss, S1, Ss1), rcp_fix(Ss1, Ds, Rs)
    ;  Rs = Ss
    ).
rcp_bounds(T, T, T) :- integer(T), !.
rcp_bounds([L-U|Is], L, H) :- rcp_last(Is, U, H).
rcp_last([], U, U).
rcp_last([_-U|Is], _, H) :- rcp_last(Is, U, H).
rcp_rule(S, D, T, E, S1) :-
    rcp_bounds(S, L, H), rcp_bounds(T, LT, HT), integer(LT), integer(HT),
    (  integer(L), L + D > HT, B is LT + E, rcp_ge(S, B, S1)
    ;  integer(H), LT + E > H, B is HT - D, rcp_le(S, B, S1)
    ).
rcp_ge([], _, []).
rcp_ge([L-U|Is], B, Js) :-
    (  integer(U), U < B -> rcp_ge(Is, B, Js)
    ;  L \== inf, L >= B -> Js = [L-U|Is]
    ;  Js = [B-U|Is]
    ).
rcp_le([], _, []).
rcp_le([L-U|Is], B, Js) :-
    (  integer(L), L > B -> Js = []
    ;  integer(U), U =< B -> Js = [L-U|Js1], rcp_le(Is, B, Js1)
    ;  Js = [L-B]
    ).
rcp_repl(0, [_|Xs], Y, [Y|Xs]) :- !.
rcp_repl(I, [X|Xs], Y, [X|Ys]) :- I1 is I - 1, rcp_repl(I1, Xs, Y, Ys).

rcp_case(serial, Case, R1, R2) :-
    rcp_par(p(Sc,O0,M0)), M is M0 + 8,
    rcp_r(6, W), nth0(W, [1152921504606846970,-1152921504606846980,0,50,O0,O0], Off),
    rcp_r(6, N0), N is N0 + 1, rcp_l(N, rcp_dom(p(Sc,Off,M)), Ss), rcp_l(N, rcp_dur(Sc), Ds),
    Case = c(Ss, Ds),
    ( clpz:serial_prune(Ss, Ds, R1) -> true ; R1 = fail ),
    rcp_serial(Ss, Ds, R2).
rcp_case(tuples, Case, R1, R2) :-
    rcp_par(P), rcp_r(4, A0), A is A0 + 1, rcp_r(15, K0), K is K0 + 1,
    rcp_l(A, rcp_dom(P), Ds), rcp_l(K, rcp_row(A, P), Rows),
    rcp_r(2, W), ( W =:= 0 -> Always = true ; Always = false ),
    Case = c(Ds, Rows, Always),
    ( clpz:tuples_prune(Ds, Rows, Always, R1) -> true ; R1 = fail ),
    rcp_tuples(Ds, Rows, Always, R2).
rcp_case(element, Case, R1, R2) :-
    rcp_par(P), rcp_r(25, K0), K is K0 + 1, rcp_l(K, rcp_val(P), Is),
    rcp_dom(p(1,0,20), N0), rcp_dom(P, V0),
    ( integer(N0) -> ND = [N0-N0] ; ND = N0 ), ( integer(V0) -> VD = [V0-V0] ; VD = V0 ),
    Case = c(ND, Is, VD),
    ( clpz:element_prune(ND, Is, VD, R1) -> true ; R1 = fail ),
    rcp_element(ND, Is, VD, R2).
rcp_dur(Sc, D) :- rcp_r(6, X), D is X * Sc.
rcp_row(A, P, Row) :- rcp_l(A, rcp_val(P), Row).

:- dynamic(rcp_n/2).
rcp_n(ok, 0).  rcp_n(fail, 0).  rcp_n(diff, 0).
rcp_count(W) :- retract(rcp_n(W, N)), N1 is N + 1, assertz(rcp_n(W, N1)), !.
rcp_run(T, N) :-
    (  between(1, N, _), rcp_case(T, Case, R1, R2),
       (  R1 \== R2 -> rcp_count(diff), writeq(diff(T, Case, R1, R2)), nl
       ;  R1 == fail -> rcp_count(fail)
       ;  rcp_count(ok)
       ),
       fail
    ;  true
    ).

:- rcp_run(tuples, 1500), rcp_run(element, 1500), rcp_run(serial, 1500),
   rcp_n(diff, 0), rcp_n(ok, A), A > 1500, rcp_n(fail, B), B > 300.
