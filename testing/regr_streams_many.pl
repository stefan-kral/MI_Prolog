% -*- prolog -*-
% Many open streams: the table grows as needed (it had 10 places, so the
% eighth open/3 raised resource_error(file_descriptors)).

:- use_module(library(lists)).
:- use_module(library(file_systems)).

name(I, F) :- number_codes(I, Cs), atom_codes(A, Cs), atom_concat('/tmp/mi_streams_', A, F).

open_all(N, N, _, []) :- !.
open_all(I, N, Mode, [S|Ss]) :- name(I, F), open(F, Mode, S), I1 is I+1, open_all(I1, N, Mode, Ss).
write_all([], _).
write_all([S|Ss], I) :- writeq(S, t(I)), write(S, '.'), nl(S), I1 is I+1, write_all(Ss, I1).
read_all([], _).
read_all([S|Ss], I) :- read(S, T), T == t(I), I1 is I+1, read_all(Ss, I1).
close_all([]).
close_all([S|Ss]) :- close(S), close_all(Ss).
delete_all(N, N) :- !.
delete_all(I, N) :- name(I, F), delete_file(F), I1 is I+1, delete_all(I1, N).
count(N) :- findall(S, current_stream(S), Ss), length(Ss, N).

round(N) :-
    count(N0),
    open_all(0, N, write, Ws), write_all(Ws, 0),
    sort(Ws, Sorted), length(Sorted, N),               % all different
    N1 is N0+N, count(N1),
    findall(S, stream_property(S, mode(write)), Ps), length(Ps, L), L >= N,
    reverse(Ws, Rs), close_all(Rs), count(N0),
    open_all(0, N, read, Is), read_all(Is, 0),
    close_all(Is), count(N0),
    delete_all(0, N).

:- round(8).
:- round(100).
:- round(3).
:- round(100).

% aliases, and the current output among many streams
:- open_all(0, 40, write, Ws),
   open('/tmp/mi_streams_x', write, X, [alias(x_out)]),
   current_output(O), set_output(x_out), write('a. '), set_output(O), write(x_out, 'b. '), close(x_out),
   close_all(Ws), delete_all(0, 40),
   open('/tmp/mi_streams_x', read, R), read(R, A), read(R, B), close(R), A-B == a-b, nonvar(X),
   delete_file('/tmp/mi_streams_x').
% nested with_output_to/2: a stream for each
nest(0) :- !, write(x).
nest(N) :- N1 is N-1, with_output_to(atom(A), nest(N1)), write(A), write(N).
:- with_output_to(atom(A), nest(12)), A == x123456789101112.
