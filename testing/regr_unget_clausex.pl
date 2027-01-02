% (2027-01-01) unget_char/1,2, unget_code/1,2, unget_byte/1,2, prolog:print_current_prolog_flags/0
% (library(compat)), the flag max_unget; clausex/2
:- use_module(library(compat)).
:- use_module(library(lists)).
:- use_module(library(clpz)).

err(G, E) :- catch((G, fail), error(E0, _), true), E0 = E.
file('/tmp/mi_regr_unget.txt').
write_file(Cs) :- file(F), open(F, write, S), put(Cs, S), close(S).
put([], _).
put([C|Cs], S) :- put_char(S, C), put(Cs, S).
with(Opts, S, G) :- file(F), open(F, read, S, Opts), ( catch(G, E, true) -> true ; E = failed ), close(S), ( var(E) -> true ; write(user_error, E), nl(user_error), fail ).
rest(S, Cs) :- get_char(S, C), ( C == end_of_file -> Cs = [] ; Cs = [C|Cs1], rest(S, Cs1) ).
unget_all([], _).
unget_all([C|Cs], S) :- unget_all(Cs, S), unget_char(S, C).

% the next one read, last in first out; peek does not disturb them
:- write_file([a,b,'\n',c]).
:- with([], S, ( get_char(S, a), unget_char(S, a), peek_char(S, a), get_char(S, a), get_char(S, b), unget_char(S, b), unget_char(S, a), peek_char(S, a), rest(S, [a,b,'\n',c]) )).
:- with([], S, ( unget_char(S, x), unget_code(S, 0'y), rest(S, [y,x,a,b,'\n',c]) )).
% current input
:- file(F), open(F, read, S), current_input(S0), set_input(S), get_char(a), unget_char(a), unget_code(0'z), get_char(z), get_code(A), set_input(S0), close(S), A == 0'a.
% a term reads on from there
:- write_file([a,'.','\n',x,'.','\n']), with([], S, ( unget_char(S, '-'), read(S, T), T == -a, unget_char(S, ' '), read(S, U), U == x )).
% the number of the line
:- write_file([a,'\n',b,'\n']), with([], S, ( get_char(S, a), get_char(S, '\n'), unget_char(S, '\n'), get_char(S, '\n'), get_char(S, b) )).

% the end of the file
:- write_file([a]).
:- with([], S, ( get_char(S, a), get_char(S, E), E == end_of_file, unget_char(S, E), at_end_of_stream(S), get_char(S, E), unget_char(S, E), unget_char(S, a), \+ at_end_of_stream(S), rest(S, [a]) )).
:- with([], S, ( get_char(S, a), get_code(S, -1), unget_code(S, -1), get_code(S, -1), unget_code(S, 0'b), rest(S, [b]) )).
:- with([], S, err(unget_char(S, end_of_file), domain_error(read_before, end_of_file))).
:- with([eof_action(error)], S, ( get_char(S, a), get_char(S, end_of_file), unget_char(S, b), get_char(S, b), get_char(S, end_of_file), err(get_char(S, _), permission_error(input,past_end_of_stream,_)) )).

% max_unget: in characters, whatever their size; in bytes
chars(0, _, []) :- !.
chars(N, C, [C|Cs]) :- N1 is N-1, chars(N1, C, Cs).
full(S, C) :- current_prolog_flag(max_unget, M), chars(M, C, Cs), unget_all(Cs, S), err(unget_char(S, C), representation_error(max_unget)),
   get_char(S, C), peek_char(S, C), unget_char(S, C), peek_char(S, C), err(unget_char(S, x), representation_error(max_unget)),
   append(Cs, [a], All), rest(S, All).
:- current_prolog_flag(max_unget, M), integer(M), M >= 32, err(set_prolog_flag(max_unget, 3), permission_error(modify,flag,max_unget)).
:- with([], S, full(S, b)).
:- char_code(C, 0x1F600), with([], S, full(S, C)).
:- char_code(C, 0xFC), with([], S, full(S, C)), with([], S1, ( unget_char(S1, C), unget_char(S1, x), unget_char(S1, C), rest(S1, [C,x,C,a]) )).
bytes(0, _) :- !.
bytes(N, S) :- B is 128 + N, unget_byte(S, B), N1 is N-1, bytes(N1, S).
:- with([type(binary)], S, ( current_prolog_flag(max_unget, M), bytes(M, S), err(unget_byte(S, 1), representation_error(max_unget)), get_byte(S, 129), get_byte(S, 130), unget_byte(S, 7), peek_byte(S, 7) )).
:- with([type(binary)], S, ( get_byte(S, 97), get_byte(S, -1), unget_byte(S, -1), get_byte(S, -1), unget_byte(S, 255), get_byte(S, 255), get_byte(S, -1) )).

% the position
:- write_file([a,b,c]), with([reposition(true)], S, ( get_char(S, a), get_char(S, b), stream_property(S, position(P)), unget_char(S, b), stream_property(S, position(P0)), P0 \== P, get_char(S, b), stream_property(S, position(P)),
   unget_char(S, z), set_stream_position(S, P0), get_char(S, b) )).

% errors
:- with([], S, ( err(unget_char(S, _), instantiation_error), err(unget_char(S, ab), type_error(character,ab)), err(unget_char(S, 1), type_error(character,1)), err(unget_char(_, a), instantiation_error),
   err(unget_code(S, a), type_error(integer,a)), err(unget_code(S, 0x110000), representation_error(character_code)), err(unget_byte(S, 65), permission_error(input,text_stream,S)) )).
:- with([type(binary)], S, ( err(unget_char(S, a), permission_error(input,binary_stream,S)), err(unget_byte(S, 256), type_error(byte,256)), err(unget_byte(S, _), instantiation_error) )).
:- current_output(S), err(unget_char(S, a), permission_error(input,stream,_)), err(unget_char(foo, a), _).

% prolog:print_current_prolog_flags/0: a line for each flag, all lines of the same width
lines(S, [L|Ls]) :- get_char(S, C), C \== end_of_file, !, line(C, S, L), lines(S, Ls).
lines(_, []).
line('\n', _, []) :- !.
line(C, S, [C|Cs]) :- get_char(S, C1), line(C1, S, Cs).
:- file(F), open(F, write, S), current_output(S0), set_output(S), prolog:print_current_prolog_flags, set_output(S0), close(S),
   open(F, read, R), lines(R, Ls), close(R), Ls = [L|_], length(L, W), \+ ( member(M, Ls), \+ length(M, W) ),
   \+ ( current_prolog_flag(G, _), atom_chars(G, Gs), append([_,' '|Gs], [' '|_], P), \+ ( member(M, Ls), append(P, _, M) ) ).

% lists are broken between two elements only, within 80 characters (no terminal)
after_value(L, C) :- cells(L, [_,V|_]), last_char(V, C).
cells(L, [C|Cs]) :- append(['│'|C], ['│'|R], L), \+ member('│', C), !, cells(['│'|R], Cs).
cells(_, []).
last_char(V, C) :- append(V1, [D], V), !, ( D == ' ' -> last_char(V1, C) ; C = D ).
value_lines([L|Ls], Vs) :- append(['│',' ',' '|_], _, L), !, Vs = [L|Vs1], value_lines(Ls, Vs1).
value_lines(_, []).
table(Ls) :- file(F), open(F, write, S), current_output(S0), set_output(S), prolog:print_current_prolog_flags, set_output(S0), close(S),
   open(F, read, R), lines(R, Ls), close(R).
:- table(Ls), Ls = [L|_], length(L, W), W =< 80, append(['│',' ',j,i,t,'_',o,p,t,i,o,n,s,' '], _, P), append(_, [P|Rest], Ls), !,
   value_lines(Rest, Vs), append(Us, [V], Vs), Us = [_|_], after_value(V, ']'), \+ ( member(U, [P|Us]), \+ after_value(U, ',') ).
% the column ISO: 7.11 (max_integer and min_integer only if bounded)
:- table(Ls), findall(F, ( member(L, Ls), cells(L, [A,_,_,D]), member('✓', D), append([' '|Fs], [' '|Sp], A), \+ ( member(C, Sp), C \== ' ' ), last(Fs, E), E \== ' ', atom_chars(F, Fs) ), Is),
   Is == [bounded,char_conversion,debug,double_quotes,integer_rounding_function,max_arity,unknown].
% a long atom: its beginning and its end
has(Ls, A) :- atom_chars(A, As), member(L, Ls), append(_, R, L), append(As, _, R), !.
:- current_prolog_flag(typein_module, M), set_prolog_flag(typein_module, '/Users/abcdefghijk/Desktop/MI_Prolog/äöü/testing'),
   table(Ls), set_prolog_flag(typein_module, M), has(Ls, '\'/Users/'), has(Ls, '\'...\''), has(Ls, 'testing\' '),
   Ls = [L|_], length(L, W), W =< 80, \+ ( member(K, Ls), \+ length(K, W) ).

% clausex/2
app([], L, L).
app([X|Xs], L, [X|Ys]) :- app(Xs, L, Ys).
:- dynamic(dyn/1).
dyn(1).
dyn(X) :- app(X, _, _).
q(X) :- ( X > 1 -> true ; \+ app(X,_,_) ), !.
all(H, L) :- findall(H-B, clausex(H, B), L).
:- err(clause(app(_,_,_), _), permission_error(access,private_procedure,app/3)).
:- all(app(_,_,_), L), L = [app([],A,A)-true, app([X|Xs],Y,[X|Ys])-app(Xs,Y,Ys)].
:- all(app([1],_,_), [_]), all(dyn(_), [dyn(1)-true, dyn(Z)-app(Z,_,_)]), all(q(_), [q(V)-((V > 1 -> true ; \+ app(V,_,_)), !)]).
:- all(user:app(_,_,_), [_,_]), all(nope(_), []), \+ clausex(app(a,_,_), _).
:- clausex(clpz:tuples_in(_,_), B), nonvar(B), clausex(tuples_in(_,_), B1), nonvar(B1), !.
:- err(clausex(append(_,_,_), _), existence_error(clauses,append/3)), err(clausex(atom_length(_,_), _), existence_error(clauses,atom_length/2)), err(clausex((_,_), _), existence_error(clauses,(',')/2)).
:- err(clausex(_, _), instantiation_error), err(clausex(3, _), type_error(callable,3)), err(clausex(app(_,_,_), 3), type_error(callable,3)).
% a clause is a copy, and it is still there when the predicate has been compiled
:- clausex(app(a,_,_), _) -> fail ; clausex(app([c|X], L, Y), B), Y = [c|Z], B == app(X, L, Z).
