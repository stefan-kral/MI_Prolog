:- use_module(library(ints)).   % -*- prolog -*-

i8_popcountnunu(I,P) :-
    I >= 0,
    I =< 255,
%    P0 = 0,
    get_nth0_bit(I,0,B0),
    get_nth0_bit(I,1,B1),
    z_z_sum(B0,B1,B01),
    get_nth0_bit(I,2,B2),
    get_nth0_bit(I,3,B3),
    z_z_sum(B2,B3,B23),
    z_z_sum(B01,B23,B0123),

    get_nth0_bit(I,4,B4),
    get_nth0_bit(I,5,B5),
    z_z_sum(B4,B5,B45),

    get_nth0_bit(I,6,B6),
    get_nth0_bit(I,7,B7),
    z_z_sum(B6,B7,B67),
    z_z_sum(B45,B67,B4567),

%nth0_bit_of ==> get_nth0_bit  (better name?)

    z_z_sum(B0123,B4567, P).


bench(N) :-
    (  repeat(N),
       i8_popcountnunu(123,W),
       false
    ;  true
    ).
