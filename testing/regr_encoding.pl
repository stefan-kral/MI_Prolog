% -*- prolog -*-
% Text is UTF-8: encoding(_) and bom(_) of open/4 and stream_property/2, the
% byte order mark, :- encoding(_), the flag encoding, \uXXXX and \UXXXXXXXX.

:- use_module(library(lists)).
:- use_module(library(file_systems)).

e(G, E) :- catch((G, fail), error(E0, _), true), ( E0 = E -> true ; writeq(user_error, E0), nl(user_error), fail ), !.
file('/tmp/mi_regr_encoding.pl').
write_with(Opts, X) :- file(F), open(F, write, S, Opts), write(S, X), close(S).
bytes(Bs) :- file(F), open(F, read, S, [type(binary)]), bytes(S, Bs), close(S).
bytes(S, Bs) :- get_byte(S, B), ( B == -1 -> Bs = [] ; Bs = [B|Bs1], bytes(S, Bs1) ).
put(Bs) :- file(F), open(F, write, S, [type(binary)]), put(Bs, S), close(S).
put([], _).
put([B|Bs], S) :- put_byte(S, B), put(Bs, S).
with(Opts, S, G) :- file(F), open(F, read, S0, Opts), ( S = S0, call(G) -> R = true ; R = fail ), close(S0), call(R).
props(S, E, B) :- stream_property(S, encoding(E)), stream_property(S, bom(B)).

% --- writing ----------------------------------------------------------------------------
:- write_with([encoding('UTF-8')], 'aä'), bytes([97,0xc3,0xa4]).
:- write_with([encoding(utf8), bom(false)], a), bytes([97]).
:- write_with([bom(true)], a), bytes([0xef,0xbb,0xbf,97]).
:- write_with([], a), file(F), open(F, append, S, [bom(true)]), props(S, 'UTF-8', false), write(S, b), close(S), bytes([97,98]).
:- file(F), open(F, write, S, [bom(true)]), props(S, 'UTF-8', true), close(S).
:- file(F), open(F, write, S, [type(binary),bom(true)]), \+ stream_property(S, bom(_)),
   \+ stream_property(S, encoding(_)), put_byte(S, 1), close(S), bytes([1]).

% --- reading: a byte order mark is skipped, unless bom(false) --------------------------------
:- put([0xef,0xbb,0xbf,0xc3,0xa4,98]).
:- with([], S, (props(S, 'UTF-8', true), get_char(S, 'ä'), get_char(S, b), at_end_of_stream(S))).
:- with([bom(true)], S, get_char(S, 'ä')).
:- with([bom(false)], S, (props(S, 'UTF-8', false), get_code(S, 0xfeff), get_char(S, 'ä'))).
:- with([type(binary)], S, get_byte(S, 0xef)).
:- with([], S, (stream_property(S, position(P)), get_char(S, 'ä'), set_stream_position(S, P), get_char(S, 'ä'))).
:- put([97,98,99,100]), with([], S, (props(S, 'UTF-8', false), get_char(S, a), stream_property(S, position(1)))).
:- put([0xef,0xbb]), with([bom(true)], S, stream_property(S, bom(false))).
:- put([]), with([], S, (props(S, _, false), at_end_of_stream(S))).
:- with([], S, (findall(P, stream_property(S, P), Ps), memberchk(encoding('UTF-8'), Ps), memberchk(bom(false), Ps))).
:- current_output(S), props(S, 'UTF-8', false).
:- open('/dev/null', read, S), props(S, 'UTF-8', false), close(S).

% --- errors, the flag ---------------------------------------------------------------------------
:- file(F), e(open(F, read, _, [encoding('UTF-16')]), domain_error(stream_option, encoding('UTF-16'))),
   e(open(F, read, _, [bom(x)]), domain_error(stream_option, bom(x))),
   e(open(F, read, _, [encoding(_)]), instantiation_error).
:- current_prolog_flag(encoding, E), E == 'UTF-8', set_prolog_flag(encoding, E).
:- e(set_prolog_flag(encoding, foo), domain_error(flag_value, encoding+foo)).

% --- source files --------------------------------------------------------------------------------
:- put([0xef,0xbb,0xbf]), file(F), open(F, append, S), write(S, ':- encoding(utf8). enc(\'ä\'). :- encoding(\'UTF-8\'). enc(b).'), close(S).
:- initialization((file(F), consult(F), findall(X, enc(X), L), L == ['ä',b])).
:- initialization((file(F), atom_concat(I, '.pl', F), file_inc(I, G), consult(G), findall(X, enc(X), L), L == ['ä',b])).
file_inc(I, G) :- atom_concat(I, '_2.pl', G), open(G, write, S), writeq(S, (:- include(I))), write(S, '.\n'), close(S).

% --- escape sequences ---------------------------------------------------------------------------------
:- atom_codes('\u00e4', [0xe4]), atom_codes('a\u20ACb', [97,0x20ac,98]), atom_codes('\U0001F600', [0x1f600]).
:- atom_codes('\u004123', [0x41,0'2,0'3]), "\u0041\u0042" == ['A','B'].
:- X = 0'\u20ac, X == 0x20ac, Y = 0'\U0001F600, Y == 0x1f600.
writeq_to(T, A) :- with_output_to(atom(A0), writeq(T)), ( A0 == A -> true ; write(user_error, A0), nl(user_error), fail ).
:- initialization(writeq_to('\u00e4\u200b', '\'ä\\x200b\\\'')).
r(Text) :- file(F), open(F, write, S), write(S, Text), close(S), open(F, read, R),
           catch(read(R, _), E, true), read(R, T), close(R), T == next, throw(E).
:- initialization(e(r('a(\'\\u3AC\'). next. '), syntax_error(undefined_char_escape(u)))).
:- initialization(e(r('a(\'\\U1F01D\'). next. '), syntax_error(undefined_char_escape('U')))).
:- initialization(e(r('a(\'x\\u\'). next. '), syntax_error(undefined_char_escape(u)))).
:- initialization(e(r('a(0\'\\u12). next. '), syntax_error(_))).
:- initialization(e(r('a(\'\\ud800\'). next. '), representation_error(character))).
:- initialization(e(r('a(\'\\UFFFFFFFF\'). next. '), representation_error(character))).
:- initialization(e(r('a(\'\\xd800\\\'). next. '), representation_error(character))).
:- initialization((file(F), delete_file(F), atom_concat(I, '.pl', F), file_inc(I, G), delete_file(G))).
