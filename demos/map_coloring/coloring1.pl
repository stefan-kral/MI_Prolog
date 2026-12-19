% -*- prolog -*-

:- use_module(library(lists)).
:- use_module(library(lambda)).
:- use_module(library(clpz)).
:- [closure].
:- ['border_with.europe'].

q1(L, Xs, Vs, Gs) :-
    setof(X, Path^Rest^( length_bound(Path,L), Path = [austria|Rest],
                         path_to_(Path,X,border_with,[austria]) ), Xs),
    maplist(\X^Y^(X=Y)^true, Xs, Vs, Gs),
    findall(C1-C2, ( member(C1,Xs), border_with(C1,C2), member(C2,Xs), C1 @< C2 ), C12s),
    maplist(Gs+\(C1-C2)^( member(C1=V1,Gs),
                          member(C2=V2,Gs),
                          V1 #\= V2 ), C12s).

%%%

value_precedence(Vs) :- vp(Vs, 0).

vp([], _).
vp([V|Vs], Max0) :-
    V #=< Max0 + 1,
    Max #= max(Max0, V),
    vp(Vs, Max).

%%%

/*

[user]  #31  ?- q1(3,A,B,C), B ins 1..4, value_precedence(B), time((repeat(10),labeling([],B),false;true)).
q1(3,A,B,C), B ins 1..4, value_precedence(B), time((repeat(10),labeling([],B),false;true)).
% elapsed time: runtime = total_runtime = walltime = 1.19s
   A = [austria,belgium,croatia,czech_republic,denmark,france,germany,hungary,italy,liechtenstein,luxembourg,netherlands,poland,romania,san_marino,serbia,slovakia,slovenia,switzerland,ukraine,vatican_city], B = [1,_A,_B,_C,_D,_E,_F,_G,_H,_I,_J,_K,_L,_M,_N,_O,_P,_Q,_R,_S,_T], C = [austria=1,belgium=_A,croatia=_B,czech_republic=_C,denmark=_D,france=_E,germany=_F,hungary=_G,italy=_H,liechtenstein=_I,luxembourg=_J,netherlands=_K,poland=_L,romania=_M,san_marino=_N,serbia=_O,slovakia=_P,slovenia=_Q,switzerland=_R,ukraine=_S,vatican_city=_T], _U#=max(1,_A), _V#=max(_U,_B), _W#=max(_V,_C), _X#=max(_W,_D), _Y#=max(_X,_E), _Z#=max(_Y,_F), _AA#=max(_Z,_G), _AB#=max(_AA,_H), _AC#=max(_AB,_I), _AD#=max(_AC,_J), _AE#=max(_AD,_K), _AF#=max(_AE,_L), _AG#=max(_AF,_M), _AH#=max(_AG,_N), _AI#=max(_AH,_O), _AJ#=max(_AI,_P), _AK#=max(_AJ,_Q), _AL#=max(_AK,_R), _AM#=max(_AL,_S), _AN#=max(_AM,_T), _B#=<_U+1, _C#=<_V+1, _D#=<_W+1, _E#=<_X+1, _F#=<_Y+1, _G#=<_Z+1, _H#=<_AA+1, _I#=<_AB+1, _J#=<_AC+1, _K#=<_AD+1, _L#=<_AE+1, _M#=<_AF+1, _N#=<_AG+1, _O#=<_AH+1, _P#=<_AI+1, _Q#=<_AJ+1, _R#=<_AK+1, _S#=<_AL+1, _T#=<_AM+1, _U#>=_A, _V#>=_B, _V#>=_U, _W#>=_C, _W#>=_V, _X#>=_D, _X#>=_W, _Y#>=_E, _Y#>=_X, _Z#>=_F, _Z#>=_Y, _AA#>=_G, _AA#>=_Z, _AB#>=_H, _AB#>=_AA, _AC#>=_I, _AC#>=_AB, _AD#>=_J, _AD#>=_AC, _AE#>=_K, _AE#>=_AD, _AF#>=_L, _AF#>=_AE, _AG#>=_M, _AG#>=_AF, _AH#>=_N, _AH#>=_AG, _AI#>=_O, _AI#>=_AH, _AJ#>=_P, _AJ#>=_AI, _AK#>=_Q, _AK#>=_AJ, _AL#>=_R, _AL#>=_AK, _AM#>=_S, _AM#>=_AL, _AN#>=_T, _AN#>=_AM, _A#\=_E, _A#\=_F, _A#\=_J, _A#\=_K, _B#\=_G, _B#\=_O, _B#\=_Q, _C#\=_F, _C#\=_L, _C#\=_P, _D#\=_F, _E#\=_F, _E#\=_H, _E#\=_J, _E#\=_R, _F#\=_J, _F#\=_K, _F#\=_L, _F#\=_R, _G#\=_M, _G#\=_O, _G#\=_P, _G#\=_Q, _G#\=_S, _H#\=_N, _H#\=_Q, _H#\=_R, _H#\=_T, _I#\=_R, _L#\=_P, _L#\=_S, _M#\=_O, _M#\=_S, _P#\=_S, _A in 1..2, _B in 1..3, _C in 2..4, _D in 1..4, _E in 1..4, _F in 2..4, _G in 2..4, _H in 2..4, _I in 2..4, _J in 1..4, _K in 1..4, _L in 1..4, _M in 1..4, _N in 1..4, _O in 1..4, _P in 2..4, _Q in 2..4, _R in 2..4, _S in 1..4, _T in 1..4, _U in 1..2, _V in 1..3, _W in 2..4, _X in 2..4, _Y in 2..4, _Z in 2..4, _AA in 2..4, _AB in 2..4, _AC in 2..4, _AD in 2..4, _AE in 2..4, _AF in 2..4, _AG in 2..4, _AH in 2..4, _AI in 2..4, _AJ in 2..4, _AK in 2..4, _AL in 2..4, _AM in 2..4, _AN in 2..4
;  false.

*/
