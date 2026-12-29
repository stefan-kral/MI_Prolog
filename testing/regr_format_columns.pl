% -*- prolog -*-
% Columns of format/2,3: ~N| counts from the start of the line, whatever has
% been written there before; ~N+ from the last column stop (at first the place
% where the output starts).  Also when the line has been flushed in between or
% crosses the end of the stream's buffer (64 KB).

:- use_module(library(lists)).
:- use_module(library(between)).

fc_out(G, A) :- with_output_to(atom(A), G).

:- fc_out((write(abc), format("~t~w~10|", [x])), A), A == 'abc      x'.
:- fc_out((write(abc), format("~w~t~10||", [x])), A), A == 'abcx      |'.
:- fc_out((write(abc), nl, write(de), format("~t~w~10|", [x])), A), A == 'abc\nde       x'.
:- fc_out((put_char(a), put_char(b), format("~t~w~5|", [x])), A), A == 'ab  x'.
:- fc_out((write_canonical('A'), print(b), writeq(c), format("~t~w~8|", [x])), A), A == '\'A\'bc  x'.
:- fc_out((format("~w~t~6|", [ab]), format("~w~t~12|", [cd]), format("~w~t~18||", [ef])), A), A == 'ab    cd    ef    |'.
:- fc_out((write(abcdef), format("~t~w~4||", [x])), A), A == 'abcdefx|'.
:- fc_out((write(abc), format("x~ny~t~w~5|", [z])), A), A == 'abcx\ny   z'.
:- fc_out((write(abc), format("~w~|~w~t~5||", [x,y])), A), A == 'abcxy|'.
:- fc_out((write('a\tb'), format("~t~w~12|", [x])), A), A == 'a\tb  x'.
% ~N+
:- fc_out((write(abc), format("~w~t~4+~w~t~4+|", [x,y])), A), A == 'abcx   y   |'.
:- fc_out((format("~w~t~8|", [t]), format("~t~w~4+", [1]), format("~t~w~4+", [22])), A), A == 't          1  22'.
:- fc_out((write(abc), format("~w~t~6|~w~t~4+|", [x,y])), A), A == 'abcx  y   |'.
% ~N: a newline unless at the start of a line
:- fc_out((write(abc), format("~Nx~n~Ny~N~Nz", [])), A), A == 'abc\nx\ny\nz'.
:- fc_out(format("~Nx", []), A), A == x.
% the space that is left goes to all fill points
:- format(atom(A), "~ta~tb~t~10|", []), A == '  a   b   '.
:- format(atom(A), "~`-ta~`+tb~`*t~13|", []), A == '---a++++b****'.
% not for a sink
:- fc_out((write(abc), format(atom(B), "~t~w~5|", [x]), write(B)), A), A == 'abc    x'.
% a character of several bytes is one column
:- fc_out(format("~c~t~w~5||", [0xe4, x]), A), atom_codes(A, Cs), length(Cs, N), N =:= 6.

% to a file, flushed amid a line, two streams at the same time
fc_file('/tmp/mi_regr_format_columns.tmp').
fc_file2('/tmp/mi_regr_format_columns2.tmp').
fc_line(I, S, S2) :-
    write(S, I), ( I mod 3 =:= 0 -> flush_output(S) ; true ),
    ( I mod 7 =:= 0 -> write(S2, xyz) ; true ),
    format(S, "~w~t~20|", [ab]), ( I mod 5 =:= 0 -> flush_output(S) ; true ),
    format(S, "~t~w~10+", [I]), put_char(S, '|'), nl(S).
fc_check(S, N) :- fc_read(S, L, End), ( End == end -> L == [], N =:= 0 ; length(L, 31), append(_, ['|'], L), N1 is N-1, fc_check(S, N1) ).
fc_read(S, L, End) :- get_char(S, C), fc_read(C, S, L, End).
fc_read(end_of_file, _, [], end) :- !.
fc_read('\n', _, [], nl) :- !.
fc_read(C, S, [C|L], End) :- fc_read(S, L, End).
:- fc_file(F), fc_file2(F2), open(F, write, S), open(F2, write, S2), N = 6000,
   ( between(1, N, I), fc_line(I, S, S2), fail ; true ),
   format(S2, "~N~w~t~5||~n", [a]), close(S), close(S2),
   open(F, read, R), fc_check(R, N), close(R),
   open(F2, read, R2), fc_read(R2, _, nl), fc_read(R2, L, nl), close(R2), L == [a,' ',' ',' ',' ','|'].
% a line longer than the buffer, in pieces and at once
:- fc_file(F), length(L, 70000), maplist(=(a), L), atom_chars(A, L),
   open(F, write, S), write(S, A), format(S, "~w~t~70010||~n", [b]),
   ( member(C, L), put_char(S, C), fail ; true ), format(S, "~w~t~70010||~n", [b]), close(S),
   open(F, read, R), fc_read(R, L1, nl), fc_read(R, L2, nl), close(R), L1 == L2, length(L1, 70011).
