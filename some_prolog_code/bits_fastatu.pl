:- use_module(library(ints)).   % -*- prolog -*-

i8_popcountnu(I,P) :-
    I >= 0,
    I =< 255,
%    P0 = 0,
    B0 is  I       /\ 1,
    B1 is (I >> 1) /\ 1,
    B2 is (I >> 2) /\ 1,
    B3 is (I >> 3) /\ 1,
    B4 is (I >> 4) /\ 1,
    B5 is (I >> 5) /\ 1,
    B6 is (I >> 6) /\ 1,
    B7 is (I >> 7) /\ 1,

    P8 is B0+B1+B2+B3+B4+B5+B6+B7.
/*
( test_bit(I,0) -> z_inc(P0,P1) ; P1 = P0 ),
    ( test_bit(I,1) -> z_inc(P1,P2) ; P2 = P1 ),
    ( test_bit(I,2) -> z_inc(P2,P3) ; P3 = P2 ),
    ( test_bit(I,3) -> z_inc(P3,P4) ; P4 = P3 ),
    ( test_bit(I,4) -> z_inc(P4,P5) ; P5 = P4 ),
    ( test_bit(I,5) -> z_inc(P5,P6) ; P6 = P5 ),
    ( test_bit(I,6) -> z_inc(P6,P7) ; P7 = P6 ),
    ( test_bit(I,7) -> z_inc(P7,P8) ; P8 = P7 ),
    P8 = P. */

bench(N) :-
    (  repeat(N),
       i8_popcountnu(123,W),
       false
    ;  true
    ).
