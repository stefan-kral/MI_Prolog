% -*- prolog -*-
% writeq/1 must write terms so that read/1 gives them back (7.10.5).
%  * -(1) was written "-1", which reads as the integer -1; now "- (1)"
%    (the reader takes "- 1" as the number -1, as 6.3.4.1 says);
%  * -(2^2) was written "-2^2", which reads as (-2)^2; now "- (2^2)";
%  * a bracketed prefix-operator term began with a space: " (- (1))^2".
% Expected texts follow the ISO conformity tables where they differ from
% SWI-Prolog 7 (which writes "- 1").

wq_file('/tmp/mi_regr_writeq_ops.tmp').

% Text is what writeq(T) prints; T2 is what read/1 gives back
wq(T, Text, T2) :-
    wq_file(F),
    open(F, write, S), writeq(S, T), write(S, ' .'), nl(S), close(S),
    open(F, read, R), wq_chars(R, Cs), close(R), atom_chars(Text, Cs),
    open(F, read, R2), read(R2, T2), close(R2).

wq_chars(R, Cs) :-
    get_char(R, C),
    (   C == ' ' -> peek_char(R, C1), ( C1 == '.' -> Cs = [] ; Cs = [C|Cs1], wq_chars(R, Cs1) )
    ;   C == end_of_file -> Cs = []
    ;   Cs = [C|Cs1], wq_chars(R, Cs1)
    ).

% writes Text and reads back as T
wq_ok(T, Text) :- wq(T, Text0, T2), Text0 == Text, T2 == T.
% reads back as T (text not checked)
wq_rt(T) :- wq(T, _, T2), T2 == T.

:- wq_ok(-(1), '- (1)').
:- wq_ok(-(-(1)), '- - (1)').
:- wq_ok(-(1.0), '- (1.0)').
:- wq_ok(-(-1), '- -1').
:- wq_ok(-1, '-1').
:- wq_ok(-(a), '-a').
:- wq_ok(-(-(a)), '- -a').
:- wq_ok(1 - (-(1)), '1- - (1)').
:- wq_ok(1 - (-1), '1- -1').
:- wq_ok(-(2^2), '- (2^2)').
:- wq_ok((-2)^2, '-2^2').
:- wq_ok((-(2))^2, '(- (2))^2').
:- wq_ok(f(-(1)), 'f(- (1))').
:- wq_ok([-1, -(1)], '[-1,- (1)]').
:- wq_ok(-(1*2), '- (1*2)').
:- wq_ok(-(1)*2, '- (1)*2').
:- wq_ok((-a)^b, '(-a)^b').
:- wq_ok(-(+(1,2)), '- (1+2)').
:- wq_ok(-(-), '- (-)').
:- wq_ok((-)-(-), '(-)-(-)').
:- wq_ok(a^(-(1)), 'a^ - (1)').
:- wq_ok(+(1), '+1').

ops :- op(700, xfx, wq_in), op(500, yfx, wq_xor).
:- ops.
:- wq_ok(wq_in(0, -2), '0 wq_in -2').
:- wq_ok(-(wq_xor,2), '(wq_xor)-2').
:- wq_ok(wq_xor(wq_xor,wq_xor), '(wq_xor)wq_xor(wq_xor)').
:- wq_rt(wq_in(x, ..(-(2),2))).
:- wq_rt(wq_xor(-(1), -1)).
:- wq_rt(-(-(1)-2)).
:- wq_rt(1 - (-(-(1)))).
:- wq_rt((- (1))^ - (1)).
% -0.0 is written with a minus sign, too: "--0.0" cannot be read
:- wq_ok(-(-0.0), '- -0.0').
:- wq_ok(a-(-0.0), 'a- -0.0').
% a bracket that opens right after a prefix operator needs a space before it:
% "-(->)**a" reads as (-(->))**a
:- wq_ok(-((->)**a), '- (->)**a').
:- wq_ok(-((a:-b)*c), '- ((a:-b)*c)').
:- wq_ok(-((a:-b)**c), '- (a:-b)**c').
:- wq_ok(\ ((mod)**(-)), '\\ (mod)**(-)').
:- wq_ok(-(-), '- (-)').
