% -*- prolog -*-
% byte I/O (8.13): get_byte/1,2 and peek_byte/1,2 are semidet with
% functional forms (get_byte(-)/get_byte(+,-): the JIT let-binds the byte),
% put_byte/1,2 det -- declared in MI_Pl__builtins.preds.mlh.

:- use_module(library(lists)).
:- use_module(library(compat)).
:- use_module(library(file_systems)).

try(G, R) :- catch((G -> R = ok(G) ; R = failed), E, (E = error(F, _) -> R = error(F) ; R = ball(E))).

tmp('regr_byte_io.tmp').

write_bytes(Bs) :- tmp(F), open(F, write, S, [type(binary)]), put_all(S, Bs), close(S).
put_all(_, []).
put_all(S, [B|Bs]) :- put_byte(S, B), put_all(S, Bs).

% /2: read all bytes, fresh output (functional form)
read_all(S, Bs) :- get_byte(S, B), ( B == -1 -> Bs = [] ; Bs = [B|Bs1], read_all(S, Bs1) ).
% peek then get: the same byte
peek_get(S, P-G) :- peek_byte(S, P), get_byte(S, G).
% output given: semidet unification (consumes the byte also on failure)
expect(S, B) :- get_byte(S, B), true.

with_in(G) :- tmp(F), open(F, read, S, [type(binary)]), call(G, S), close(S).

% /1 on the current input
read_all1(Bs) :- get_byte(B), ( B == -1 -> Bs = [] ; Bs = [B|Bs1], read_all1(Bs1) ).
peek_get1(P-G) :- peek_byte(P), get_byte(G).
with_cur(G) :- tmp(F), open(F, read, S, [type(binary)]), current_input(Old), set_input(S),
               call(G), set_input(Old), close(S).

% put_byte/1 on the current output
write_bytes1(Bs) :- tmp(F), open(F, write, S, [type(binary)]), current_output(Old), set_output(S),
                    forall(member(B, Bs), put_byte(B)), set_output(Old), close(S).

:- write_bytes([0, 1, 127, 128, 255]), tmp(F), open(F, read, S, [type(binary)]), read_all(S, Bs), close(S), Bs == [0, 1, 127, 128, 255].
:- write_bytes([65, 66]), tmp(F), open(F, read, S, [type(binary)]), peek_get(S, X), peek_get(S, Y), peek_get(S, Z), close(S), X == 65-65, Y == 66-66, Z == -1 - -1.
:- write_bytes([7, 8]), tmp(F), open(F, read, S, [type(binary)]), expect(S, 7), \+ expect(S, 9), expect(S, -1), close(S).
:- write_bytes([3]), tmp(F), open(F, read, S, [type(binary)]), try(expect(S, a), T), close(S), T == error(type_error(in_byte, a)).
:- write_bytes([3]), tmp(F), open(F, read, S, [type(binary)]), try(expect(S, 256), T), close(S), T == error(type_error(in_byte, 256)).
:- tmp(F), open(F, read, S, [type(text)]), try(read_all(S, _), T), close(S), T = error(permission_error(input, text_stream, _)).
:- try(read_all(_, _), T), T == error(instantiation_error).
:- try(read_all(foo, _), T), T = error(existence_error(stream, foo)).

:- write_bytes([10, 20, 30]), tmp(F), open(F, read, S, [type(binary)]), current_input(Old), set_input(S), read_all1(Bs), set_input(Old), close(S), Bs == [10, 20, 30].
:- write_bytes([42]), tmp(F), open(F, read, S, [type(binary)]), current_input(Old), set_input(S), peek_get1(X), peek_get1(Y), set_input(Old), close(S), X == 42-42, Y == -1 - -1.
:- try(read_all1(_), T), T = error(permission_error(input, text_stream, _)).

:- write_bytes1([5, 6, 250]), tmp(F), open(F, read, S, [type(binary)]), read_all(S, Bs), close(S), Bs == [5, 6, 250].
:- try(put_byte(256), T), T == error(type_error(byte, 256)).
:- try(put_byte(_), T), T == error(instantiation_error).
:- try(put_byte(1), T), T = error(permission_error(output, text_stream, _)).

% get_code(S, -1) at the end of a text file (in_character_code: a code or -1)
:- tmp(F), open(F, write, S), write(S, a), close(S), open(F, read, R), get_code(R, 0'a), get_code(R, -1), close(R).

% the error names the stream's type, for /1 as for /2
:- tmp(F), open(F, read, S, [type(binary)]), current_input(Old), set_input(S),
   catch(get_char(_), error(E1, _), true), set_input(Old),
   catch(get_char(S, _), error(E2, _), true), close(S),
   E1 = permission_error(input, binary_stream, _), E2 = permission_error(input, binary_stream, _).

:- tmp(F), delete_file(F).
