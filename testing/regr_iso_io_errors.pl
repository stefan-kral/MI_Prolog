% -*- prolog -*-
% End of stream, stream positions, and the errors of character codes, bytes,
% streams, flags: as ISO 8.11, 8.12, 8.13, 8.16 (and Scryer, Trealla, PrologEx).

:- use_module(library(lists)).
:- use_module(library(terms)).
:- use_module(library(file_systems)).

e(G, E) :- catch((G, fail), error(E0, _), true), ( E0 = E -> true ; writeq(user_error, E0), nl(user_error), fail ), !.
file('/tmp/mi_iso_io_errors').
text(T) :- file(F), open(F, write, S), write(S, T), close(S).
% G with the stream S that reads the text T
with(T, S, G) :- with(T, [], S, G).
with(T, Opts, S, G) :-
    text(T), file(F), open(F, read, S0, Opts),
    catch(( S = S0, call(G) -> R = true ; R = fail ), E, R = throw(E)),
    close(S0), call(R).
eos(S, X) :- stream_property(S, end_of_stream(X)).
pos(S, P) :- stream_property(S, position(P)).

% --- at_end_of_stream/1 looks at the next character --------------------------------------
:- with('', S, (at_end_of_stream(S), eos(S, at), get_char(S, C), C == end_of_file, eos(S, past), at_end_of_stream(S))).
:- with('', [type(binary)], S, (at_end_of_stream(S), get_byte(S, -1), eos(S, past))).
:- with(ab, S, (\+ at_end_of_stream(S), get_char(S, a), \+ at_end_of_stream(S), get_char(S, b), at_end_of_stream(S))).
:- with('foo.', S, (read(S, foo), at_end_of_stream(S), read(S, X), X == end_of_file)).
:- with('foo. bar.\n', S, (read(S, foo), \+ at_end_of_stream(S), read(S, bar), \+ at_end_of_stream(S),
                           get_char(S, '\n'), at_end_of_stream(S))).
:- with('', S, (current_input(O), set_input(S), ( at_end_of_stream -> R = yes ; R = no ), set_input(O), R == yes)).
% the loop over a file that relies on it
chars(S, []) :- at_end_of_stream(S), !.
chars(S, [C|Cs]) :- get_char(S, C), chars(S, Cs).
:- with('', S, chars(S, [])), with('a\nb', S1, chars(S1, [a,'\n',b])).

% --- read/2 at the end: past ----------------------------------------------------------------
:- with('', S, (read(S, end_of_file), eos(S, past), read(S, end_of_file))).
:- with('a. ', [eof_action(error)], S, (read(S, a), read(S, end_of_file),
      e(read(S, _), permission_error(input, past_end_of_stream, _)),
      e(get_char(S, _), permission_error(input, past_end_of_stream, _)))).
:- with('a. ', [eof_action(reset)], S, (read(S, a), read(S, end_of_file), read(S, end_of_file))).
:- with('end_of_file. b. ', S, (read(S, end_of_file), eos(S, not), read(S, b))).

% --- the position does not count what has only been looked at ----------------------------------
:- with(qwerty, S, (pos(S, P), peek_char(S, q), pos(S, P), get_char(S, q), pos(S, P1), P1 =:= P+1)).
:- with(qwerty, [type(binary)], S, (pos(S, P), peek_byte(S, 0'q), pos(S, P))).
:- with(qwerty, S, (get_char(S, q), peek_char(S, w), pos(S, P), get_char(S, w), get_char(S, e),
                    set_stream_position(S, P), get_char(S, w))).
:- with('a. b. c. ', S, (read(S, a), pos(S, P), read(S, b), set_stream_position(S, P), read(S, b), read(S, c))).

% --- codes: no integer is a type error, one that is no code a representation error ---------------
:- e(atom_codes(_, [a,b]), type_error(integer, a)), e(atom_codes(abc, [0'a,1.5]), type_error(integer, 1.5)).
:- e(atom_codes(_, [0'a,-1]), representation_error(character_code)).
:- e(number_codes(_, [0'1,'2']), type_error(integer, '2')).
:- e(char_code(a, x), type_error(integer, x)), e(char_code(_, x), type_error(integer, x)).
:- e(char_code(a, -1), representation_error(character_code)), e(char_code(_, 0x110000), representation_error(character_code)).
:- char_code(a, 0'a), \+ char_code(a, 0'b), char_code(X, 0'a), X == a, char_code(a, Y), Y == 0'a.
:- e(put_code(ty), type_error(integer, ty)), e(put_code(-1), representation_error(character_code)).
:- with(foo, S, (e(get_code(S, p), type_error(integer, p)), e(peek_code(S, 1.0), type_error(integer, 1.0)),
                 e(get_code(S, -2), representation_error(in_character_code)), get_code(S, 0'f))).
:- open('/dev/null', write, S, [type(binary)]), e(put_byte(S, ty), type_error(byte, ty)),
   e(put_byte(S, 1.0), type_error(byte, 1.0)), e(put_byte(S, 256), type_error(byte, 256)),
   e(put_byte(S, _), instantiation_error), put_byte(S, 255), close(S).

% --- streams ---------------------------------------------------------------------------------------
:- e(open(foo(1), read, _), domain_error(source_sink, foo(1))), e(open(1, write, _), domain_error(source_sink, 1)).
:- e(open(_, read, _), instantiation_error).
:- text(x), file(F), open(F, read, S), close(S), e(current_input(S), domain_error(stream, S)),
   e(current_output(S), domain_error(stream, S)).
:- current_input(S), current_input(S), current_output(O), current_output(O), \+ current_input(O).

% --- flags, numbervars/3, write options, properties ---------------------------------------------------
:- e(set_prolog_flag(debug, trace), domain_error(flag_value, debug+trace)).
:- e(set_prolog_flag(char_conversion, _), instantiation_error).
:- current_prolog_flag(char_conversion, V), set_prolog_flag(char_conversion, V).
:- e(numbervars(_, 1, a), type_error(integer, a)), numbervars(f(X,Y), 1, 3), X-Y == '$VAR'(1)-'$VAR'(2).
:- with_output_to(atom(A), write_term(f(X,Y,X), [variable_names(['X'=X,'Y'=Y,'W'=X])])), A == 'f(X,Y,X)'.
:- with_output_to(atom(A), write_term(X, [variable_names(['No'=X]), variable_names(['Yes'=X])])), A == 'Yes'.
:- predicate_property(setof(_,_,_), meta_predicate(M)), functor(M, setof, 3).
:- file(F), delete_file(F).
