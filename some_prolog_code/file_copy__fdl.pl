% file_copy__FDL.pl                                       -*- prolog -*-
%            ^^^
%            |||
%            \+----- Failure Driven Loop
%
% purpose: create a 1:1 copy of some file (using `get_byte`)
%
% details: * this should run in _all_ Prolog systems,
%            even the ones that have no garbage collector

file_total_copy(Src, N, Dst) :-
   open(Src,read,S,[type(binary)]),
   open(Dst,write,D,[type(binary)]),
   set_input(S),
   set_output(D),
   gen_nat(N),   % starts with 0
   get_byte(T),
   (  T == -1
   -> !
   ;  put_byte(T),
      fail
   ).


