:- use_module(library(ints)).   % -*- prolog -*-

i8_popcount(I,P) :-
    I >= 0,
    I =< 255,
    P0 = 0,
    ( test_bit(I,0) -> succ(P0,P1) ; P1 = P0 ),
    ( test_bit(I,1) -> succ(P1,P2) ; P2 = P1 ),
    ( test_bit(I,2) -> succ(P2,P3) ; P3 = P2 ),
    ( test_bit(I,3) -> succ(P3,P4) ; P4 = P3 ),
    ( test_bit(I,4) -> succ(P4,P5) ; P5 = P4 ),
    ( test_bit(I,5) -> succ(P5,P6) ; P6 = P5 ),
    ( test_bit(I,6) -> succ(P6,P7) ; P7 = P6 ),
    ( test_bit(I,7) -> succ(P7,P8) ; P8 = P7 ),
    P8 = P.

bench(N) :-
    (  repeat(N),
       i8_popcount(123,W),
       false
    ;  true
    ).
