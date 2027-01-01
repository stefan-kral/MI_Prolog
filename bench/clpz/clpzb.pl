%  clpz micro benchmark (queens ff 40..80, all 352 9-queens, SEND+MORE x200,
%  sudoku x5).  Run from the repository root:
%      ./MI_Pl.opt --goal "['bench/clpz/clpzb'], run(plain), halt"   (modes: plain, user, clpz)
%  See bench/clpz/run.sh.

:- use_module(library(clpz)).
:- use_module(library(lists)).
:- use_module(library(between)).
:- use_module(library(compat)).
queens(N, Qs, Opts) :- length(Qs, N), Qs ins 1..N, safe(Qs), labeling(Opts, Qs).
safe([]).
safe([Q|Qs]) :- no_attack(Q, Qs, 1), safe(Qs).
no_attack(_, [], _).
no_attack(Q, [Q1|Qs], D) :- Q #\= Q1, abs(Q - Q1) #\= D, D1 is D + 1, no_attack(Q, Qs, D1).
puzzle([S,E,N,D,M,O,R,Y]) :-
        Vars = [S,E,N,D,M,O,R,Y], Vars ins 0..9, all_different(Vars),
        S*1000 + E*100 + N*10 + D + M*1000 + O*100 + R*10 + E #=
        M*10000 + O*1000 + N*100 + E*10 + Y, M #\= 0, S #\= 0, label(Vars).
sudoku(Rows) :-
        length(Rows, 9), maplist(same_length(Rows), Rows),
        append(Rows, Vs), Vs ins 1..9,
        maplist(all_distinct, Rows),
        transpose(Rows, Columns), maplist(all_distinct, Columns),
        Rows = [As,Bs,Cs,Ds,Es,Fs,Gs,Hs,Is],
        blocks(As, Bs, Cs), blocks(Ds, Es, Fs), blocks(Gs, Hs, Is).
blocks([], [], []).
blocks([N1,N2,N3|Ns1], [N4,N5,N6|Ns2], [N7,N8,N9|Ns3]) :-
        all_distinct([N1,N2,N3,N4,N5,N6,N7,N8,N9]), blocks(Ns1, Ns2, Ns3).
problem(1, [[_,_,_,_,_,_,_,_,_],[_,_,_,_,_,3,_,8,5],[_,_,1,_,2,_,_,_,_],
            [_,_,_,5,_,7,_,_,_],[_,_,4,_,_,_,1,_,_],[_,9,_,_,_,_,_,_,_],
            [5,_,_,_,_,_,_,7,3],[_,_,2,_,1,_,_,_,_],[_,_,_,_,4,_,_,_,9]]).
w(queens_ff) :- forall(member(N, [40,50,60,70,80]), (queens(N, Q, [ff]), ground(Q))).
w(queens_all) :- findall(x, queens(9, _, []), L), length(L, 352).
w(sendmore) :- forall(between(1, 200, _), findall(P, puzzle(P), [_])).
w(sudoku) :- forall(between(1, 5, _), (problem(1, Rows), sudoku(Rows), maplist(labeling([ff]), Rows))).
time(G, T) :- statistics(runtime, [T0,_]), call(G), statistics(runtime, [T1,_]), T is T1 - T0.
run(Mode) :-
    ( Mode == plain -> Tc = 0
    ; statistics(runtime, [C0,_]),
      ( Mode == user -> mi_jit:compile_all ; mi_jit:compile_all, M = clpz, mi_jit:compile_all(M) ),
      statistics(runtime, [C1,_]), Tc is C1 - C0 ),
    forall(member(W, [queens_ff, queens_all, sendmore, sudoku]),
           ( time(w(W), T) -> format("~w ~w ~w~n", [Mode, W, T]) ; format("~w ~w FAILED~n", [Mode, W]) )),
    format("~w compile ~w~n", [Mode, Tc]).
