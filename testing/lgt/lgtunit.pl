% -*- prolog -*-
% Logtalks Konformitätstests (tests/) ohne Logtalk in MI.  Aufruf je
% Testdatei durch run.sh:   lgt:run('/pfad/zum/ordner/', 'tests.lgt')
%
% Teil 1 ist der Nachbau der nötigen Teile von lgtunit aus PrologEx
% (conformance/lgtunit.pl, MIT), Teil 2 ersetzt dessen run.exs.
%
% Die Testobjekte werden zu Klauseln des Moduls lgt: Ziele in {...} laufen in
% user (das getestete Prolog), ^^Helfer und lokale Prädikate des Testobjekts
% hier.  Ausgang und Optionen wie in lgtunit (convert_test_outcome/10,
% check_error/10 in tools/lgtunit/lgtunit.lgt).

:- module(lgt, [run/2]).
:- set_prolog_flag(double_quotes, codes).
:- use_module(library(lists)).
:- use_module(library(between)).
:- use_module(library(timeout)).
:- use_module(library(file_systems)).

% die Operatoren von Logtalk und lgtunit
:- op(700, xfx, =~=).
:- op(600, xfy, ::).
:- op(600, fy, ::).
:- op(600, fy, ^^).
:- op(200, fy, ?).
:- op(200, fy, @).
:- op(200, fy, ++).
:- op(200, fy, --).
:- op(700, xfx, as).

:- dynamic(lgt_dir/1).
:- dynamic(l_test/4).           % l_test(Name, Ausgang, Optionen, Rumpf)
:- dynamic(l_user/1).           % Klauseln außerhalb des Objekts
:- dynamic(l_uses/2).           % Prädikate von user, die das Objekt ohne {} ruft

forall(C, A) :- \+ ( C, \+ A ).
ignore(G) :- ( call(G) -> true ; true ).

% Laden: mit consult/1 (die Dateien enthalten nur Prolog)
user:'$lgt_load_prolog_file'(File) :- consult(File).
logtalk_load(File, _) :- user:consult(File).
logtalk_compile(File) :- file_exists(File).

% ==== 1. lgtunit =============================================================

% ungefähre Gleichheit von Gleitkommazahlen (wie lgtunit)
'=~='(X, _) :- var(X), !, throw(error(instantiation_error, _)).
'=~='(_, Y) :- var(Y), !, throw(error(instantiation_error, _)).
'=~='([], []) :- !.
'=~='([X|Xs], [Y|Ys]) :- !, '=~='(X, Y), '=~='(Xs, Ys).
'=~='(X, Y) :-
    number(X), number(Y),
    (   abs(X - Y) < 100 * epsilon -> true
    ;   abs(X - Y) < 0.00001 * max(abs(X), abs(Y))
    ).

epsilon(E) :- E is epsilon.

% lgt_run_test(+Outcome, +Goal, +Options, -Result)
% Result: passed, skipped oder failed(Grund)
lgt_run_test(Outcome, Goal, Options, Result) :-
    (   memberchk_(condition(C), Options),
        \+ catch(C, _, fail)
    ->  Result = skipped
    ;   (   memberchk_(setup(S), Options)
        ->  (   catch(S, E, (Result = failed(setup_error(E)), true))
            ->  true
            ;   Result = failed(setup_failed)
            )
        ;   true
        ),
        (   var(Result)
        ->  catch(outcome(Outcome, Goal, Result0), E2, Result0 = failed(error(E2))),
            Result = Result0
        ;   true
        ),
        (   memberchk_(cleanup(Cl), Options)
        ->  catch(Cl, _, true) -> true ; true
        ;   true
        )
    ),
    !.
lgt_run_test(_, _, _, failed(harness)).

memberchk_(X, [Y|Ys]) :- ( X = Y -> true ; memberchk_(X, Ys) ).

% Ziel einmal: success, failure oder error(E); Bindungen bleiben
once_status(G, S) :-
    catch(( call(G) -> S = success ; S = failure ), E, S = error(E)).

check(A, R) :-
    catch(( \+ \+ call(A) -> R = passed ; R = failed(assertion(A)) ),
          E, R = failed(assertion_error(E))).

after(success, A, R) :- !, check(A, R).
after(failure, _, failed(failure)).
after(error(E), _, failed(error(E))).

outcome(true, G, R) :- !, once_status(G, S), after(S, true, R).
% wie lgtunit: die Zusicherung wird geprüft, solange die Choice Points von G
% noch stehen (erst danach wird abgeschnitten)
outcome(true(A), G, R) :- !,
    catch(( call(G), check(A, R0) -> R = R0 ; R = failed(failure) ),
          E, R = failed(error(E))).
outcome(deterministic, G, R) :- !, outcome(deterministic(true), G, R).
outcome(deterministic(A), G, R) :- !,
    once_status(call_cleanup(G, D = !), S),        % (D gebunden: keine offenen Alternativen)
    (   S == success, D \== !
    ->  R = failed(nondeterministic)
    ;   after(S, A, R)
    ).
outcome(subsumes(Exp, Res), G, R) :- !, outcome(true(subsumes_term(Exp, Res)), G, R).
outcome(variant(T1, T2), G, R) :- !, outcome(true(T1 =@= T2), G, R).
outcome(exists(A), G, R) :- !,
    once_status((G, A), S), after(S, true, R).
outcome(all(A), G, R) :- !,
    catch(( \+ (G, \+ A) -> R = passed ; R = failed(all) ), E, R = failed(error(E))).
outcome(fail, G, R) :- !, outcome(false, G, R).
outcome(false, G, R) :- !,
    once_status(G, S),
    (   S == failure -> R = passed
    ;   S == success -> R = failed(success)
    ;   S = error(E), R = failed(error(E))
    ).
outcome(error(B), G, R) :- !, balls([error(B, _)], G, R).
outcome(errors(Bs), G, R) :- !, errors_balls(Bs, Es), balls(Es, G, R).
outcome(ball(B), G, R) :- !, balls([B], G, R).
outcome(balls(Bs), G, R) :- !, balls(Bs, G, R).
outcome(O, _, failed(unknown_outcome(O))).

errors_balls([], []).
errors_balls([B|Bs], [error(B, _)|Es]) :- errors_balls(Bs, Es).

balls(Expected, G, R) :-
    once_status(G, S),
    (   S = error(E)
    ->  (   member_(X, Expected), subsumes_term(X, E)
        ->  R = passed
        ;   R = failed(wrong_error(E))
        )
    ;   R = failed(S)
    ).

member_(X, [X|_]).
member_(X, [_|Xs]) :- member_(X, Xs).

% --- Helfer von lgtunit (Ein-/Ausgabe) ---------------------------------

file_path(File, Path) :-
    (   sub_atom(File, 0, 1, _, '/')
    ->  Path = File
    ;   lgt_dir(D), atom_concat(D, File, Path)
    ).

assertion(G) :- \+ \+ call(G).
assertion(_, G) :- \+ \+ call(G).

variant(T1, T2) :- T1 =@= T2.

suppress_text_output :-
    open('/dev/null', write, S, [type(text)]), set_output(S).
suppress_binary_output :-
    open('/dev/null', write, S, [type(binary)]), set_output(S).

set_text_input(Alias, Contents, Options) :-
    clean_file(Alias, 'test_input.text', Path),
    open(Path, write, W, [type(text)|Options]),
    write_text_contents(W, Contents),
    close(W),
    open(Path, read, _, [type(text), alias(Alias)|Options]).
set_text_input(Alias, Contents) :- set_text_input(Alias, Contents, []).
set_text_input(Contents) :-
    clean_file('test_input.text', Path),
    open(Path, write, W, [type(text)]),
    write_text_contents(W, Contents),
    close(W),
    open(Path, read, R, [type(text)]),
    set_input(R).

check_text_input(Alias, Expected) :-
    get_text_contents(Alias, Expected, Contents),
    clean_text_input,
    Expected == Contents.
check_text_input(Expected) :-
    current_input(S),
    get_text_contents(S, Expected, Contents),
    clean_text_input,
    Expected == Contents.

text_input_assertion(Alias, Expected, Expected == Contents) :-
    get_text_contents(Alias, Expected, Contents),
    clean_text_input.
text_input_assertion(Expected, Expected == Contents) :-
    current_input(S),
    get_text_contents(S, Expected, Contents),
    clean_text_input.

clean_text_input :- clean_file('test_input.text', _).

set_binary_input(Alias, Bytes, Options) :-
    clean_file(Alias, 'test_input.binary', Path),
    open(Path, write, W, [type(binary)|Options]),
    write_binary_contents(Bytes, W),
    close(W),
    open(Path, read, _, [type(binary), alias(Alias)|Options]).
set_binary_input(Alias, Bytes) :- set_binary_input(Alias, Bytes, []).
set_binary_input(Bytes) :-
    clean_file('test_input.binary', Path),
    open(Path, write, W, [type(binary)]),
    write_binary_contents(Bytes, W),
    close(W),
    open(Path, read, R, [type(binary)]),
    set_input(R).

check_binary_input(Alias, Expected) :-
    get_binary_contents(Alias, Expected, Contents),
    clean_binary_input,
    Expected == Contents.
check_binary_input(Expected) :-
    current_input(S),
    get_binary_contents(S, Expected, Contents),
    clean_binary_input,
    Expected == Contents.

binary_input_assertion(Alias, Expected, Expected == Contents) :-
    get_binary_contents(Alias, Expected, Contents),
    clean_binary_input.
binary_input_assertion(Expected, Expected == Contents) :-
    current_input(S),
    get_binary_contents(S, Expected, Contents),
    clean_binary_input.

clean_binary_input :- clean_file('test_input.binary', _).

set_text_output(Alias, Contents, Options) :-
    clean_file(Alias, 'test_output.text', Path),
    open(Path, write, S, [type(text), alias(Alias)|Options]),
    write_text_contents(S, Contents).
set_text_output(Alias, Contents) :- set_text_output(Alias, Contents, []).
set_text_output(Contents) :-
    clean_file('test_output.text', Path),
    open(Path, write, S, [type(text)]),
    write_text_contents(S, Contents),
    set_output(S).

check_text_output(Alias, Expected, Options) :-
    close(Alias),
    file_path('test_output.text', Path),
    open(Path, read, In, Options),
    get_text_contents(In, Expected, Contents),
    clean_text_output,
    Expected == Contents.
check_text_output(Alias, Expected) :- check_text_output(Alias, Expected, []).
check_text_output(Expected) :-
    current_output(Out),
    close(Out),
    file_path('test_output.text', Path),
    open(Path, read, In),
    get_text_contents(In, Expected, Contents),
    clean_text_output,
    Expected == Contents.

text_output_assertion(Alias, Expected, Options, Expected == Contents) :-
    close(Alias),
    file_path('test_output.text', Path),
    open(Path, read, In, Options),
    get_text_contents(In, Expected, Contents),
    clean_text_output.
text_output_assertion(Alias, Expected, Expected == Contents) :-
    text_output_assertion(Alias, Expected, [], Expected == Contents).
text_output_assertion(Expected, Expected == Contents) :-
    current_output(Out),
    close(Out),
    file_path('test_output.text', Path),
    open(Path, read, In),
    get_text_contents(In, Expected, Contents),
    clean_text_output.

text_output_contents(Alias, Contents, Options) :-
    close(Alias),
    file_path('test_output.text', Path),
    open(Path, read, In, Options),
    get_text_contents(In, Contents),
    clean_text_output.
text_output_contents(Alias, Contents) :-
    close(Alias),
    file_path('test_output.text', Path),
    open(Path, read, In),
    get_text_contents(In, Contents),
    clean_text_output.
text_output_contents(Contents) :-
    current_output(Out),
    close(Out),
    file_path('test_output.text', Path),
    open(Path, read, In),
    get_text_contents(In, Contents),
    clean_text_output.

clean_text_output :- clean_file('test_output.text', _).

set_binary_output(Alias, Bytes, Options) :-
    clean_file(Alias, 'test_output.binary', Path),
    open(Path, write, S, [type(binary), alias(Alias)|Options]),
    write_binary_contents(Bytes, S).
set_binary_output(Alias, Bytes) :- set_binary_output(Alias, Bytes, []).
set_binary_output(Bytes) :-
    clean_file('test_output.binary', Path),
    open(Path, write, S, [type(binary)]),
    write_binary_contents(Bytes, S),
    set_output(S).

check_binary_output(Alias, Expected) :-
    close(Alias),
    file_path('test_output.binary', Path),
    open(Path, read, In, [type(binary)]),
    get_binary_contents(In, Expected, Contents),
    clean_binary_output,
    Expected == Contents.
check_binary_output(Expected) :-
    current_output(Out),
    close(Out),
    file_path('test_output.binary', Path),
    open(Path, read, In, [type(binary)]),
    get_binary_contents(In, Expected, Contents),
    clean_binary_output,
    Expected == Contents.

binary_output_assertion(Alias, Expected, Expected == Contents) :-
    close(Alias),
    file_path('test_output.binary', Path),
    open(Path, read, In, [type(binary)]),
    get_binary_contents(In, Expected, Contents),
    clean_binary_output.
binary_output_assertion(Expected, Expected == Contents) :-
    current_output(Out),
    close(Out),
    file_path('test_output.binary', Path),
    open(Path, read, In, [type(binary)]),
    get_binary_contents(In, Expected, Contents),
    clean_binary_output.

binary_output_contents(Alias, Contents) :-
    close(Alias),
    file_path('test_output.binary', Path),
    open(Path, read, In, [type(binary)]),
    get_binary_contents(In, Contents),
    clean_binary_output.
binary_output_contents(Contents) :-
    current_output(Out),
    close(Out),
    file_path('test_output.binary', Path),
    open(Path, read, In, [type(binary)]),
    get_binary_contents(In, Contents),
    clean_binary_output.

clean_binary_output :- clean_file('test_output.binary', _).

create_text_file(File, Contents, Options) :-
    file_path(File, Path),
    open(Path, write, S, Options),
    write_text_contents(S, Contents),
    close(S).
create_text_file(File, Contents) :- create_text_file(File, Contents, []).

create_binary_file(File, Bytes) :-
    file_path(File, Path),
    open(Path, write, S, [type(binary)]),
    write_binary_contents(Bytes, S),
    close(S).

check_text_file(File, Expected, Options) :-
    file_path(File, Path),
    open(Path, read, S, Options),
    get_text_contents(S, Expected, Contents),
    Expected == Contents.
check_text_file(File, Expected) :- check_text_file(File, Expected, []).

text_file_assertion(File, Expected, Options, Expected == Contents) :-
    file_path(File, Path),
    open(Path, read, S, Options),
    get_text_contents(S, Expected, Contents).
text_file_assertion(File, Expected, Assertion) :-
    text_file_assertion(File, Expected, [], Assertion).

check_binary_file(File, Expected) :-
    file_path(File, Path),
    open(Path, read, S, [type(binary)]),
    get_binary_contents(S, Expected, Contents),
    Expected == Contents.

binary_file_assertion(File, Expected, Expected == Contents) :-
    file_path(File, Path),
    open(Path, read, S, [type(binary)]),
    get_binary_contents(S, Expected, Contents).

clean_file(File) :- clean_file(File, _).
clean_file(File, Path) :-
    file_path(File, Path),
    forall(stream_property(S, file_name(Path)), close(S)),
    (   file_exists(Path) -> delete_file(Path) ; true ).
clean_file(Alias, File, Path) :-
    (   stream_property(S, alias(Alias)) -> close(S) ; true ),
    clean_file(File, Path).

write_text_contents(S, Contents) :-
    (   atom(Contents) -> write(S, Contents)
    ;   write_text_contents_list(Contents, S)
    ).
write_text_contents_list([], _).
write_text_contents_list([A|As], S) :-
    write(S, A),
    write_text_contents_list(As, S).

get_text_contents(S, Expected, Contents) :-
    atom_length(Expected, Length),
    Limit is Length + 1,
    get_chars(S, Chars, Limit),
    atom_chars(Contents, Chars).

get_chars(S, Chars, Countdown) :-
    get_char(S, C),
    (   C == end_of_file -> Chars = [], close(S)
    ;   Countdown =< 0 -> Chars = []
    ;   Chars = [C|Rest], N is Countdown - 1, get_chars(S, Rest, N)
    ).

get_text_contents(S, Chars) :-
    get_char(S, C),
    (   C == end_of_file -> Chars = [], close(S)
    ;   Chars = [C|Rest], get_text_contents(S, Rest)
    ).

write_binary_contents([], _).
write_binary_contents([B|Bs], S) :-
    put_byte(S, B),
    write_binary_contents(Bs, S).

get_binary_contents(S, Expected, Bytes) :-
    length(Expected, Length),
    Limit is Length + 1,
    get_bytes(S, Bytes, Limit).

get_bytes(S, Bytes, Countdown) :-
    get_byte(S, B),
    (   B == -1 -> close(S), Bytes = []
    ;   Countdown =< 0 -> Bytes = []
    ;   Bytes = [B|Rest], N is Countdown - 1, get_bytes(S, Rest, N)
    ).

get_binary_contents(S, Bytes) :-
    get_byte(S, B),
    (   B == -1 -> close(S), Bytes = []
    ;   Bytes = [B|Rest], get_binary_contents(S, Rest)
    ).

closed_input_stream(R, Options) :-
    file_path(temporary_file, Path),
    open(Path, write, W),
    close(W),
    open(Path, read, R, Options),
    close(R),
    delete_file(Path).

closed_output_stream(W, Options) :-
    file_path(temporary_file, Path),
    open(Path, write, W, Options),
    close(W),
    delete_file(Path).

stream_position(Position) :-
    file_path(temporary_file, Path),
    open(Path, write, S),
    stream_property(S, position(Position)),
    close(S),
    delete_file(Path).

% ==== 2. Testdatei lesen und ausführen =========================================

% Meldungen auf user_error, je Zeile:
%   @@total N        so viele Tests hat die Datei
%   @@passed NAME, @@skipped NAME, @@FAIL NAME<tab>GRUND
%   @@UNREADABLE GRUND        eine Klausel, die MI nicht lesen kann
run(Dir, File) :-
    assertz(lgt_dir(Dir)),
    atom_concat(Dir, 'tester.lgt', TF),
    (   file_exists(TF) -> l_read(TF, T0) ; T0 = [] ),
    % Prolog-Dateien, die tester.lgt vor den Tests lädt
    findall(F, ( member((:- initialization(G)), T0), l_pl_file(G, F0),
                 atom_concat(Dir, F0, F), file_exists(F) ), Pre),
    (   member(F, Pre), catch(user:consult(F), _, true), fail ; true ),
    findall(T, ( member(T, T0), T \= (:- initialization(_)) ), T1),
    atom_concat(Dir, File, P),
    l_read(P, T2),
    append(T1, T2, Ts),
    l_items(Ts, [], no),
    % was außerhalb des Objekts steht: eine gewöhnliche Datei für user
    atom_concat(Dir, 'lgt_user_part.pl', UF),
    open(UF, write, US),
    (   l_user(T), write_term(US, T, [quoted(true), ignore_ops(true)]), write(US, ' .'), nl(US), fail
    ;   true
    ),
    close(US),
    catch(user:consult(UF), _, true),
    findall(t(N,O,Op,B), l_test(N,O,Op,B), L),
    length(L, Len),
    write(user_error, '@@total '), write(user_error, Len), nl(user_error),
    l_optional(setup),
    l_tests(L),
    l_optional(cleanup).

l_optional(G) :-
    (   current_predicate(G/0), catch(l_quiet(G), _, true) -> true ; true ).

l_pl_file(A, A) :- atom(A), sub_atom(A, _, 3, 0, '.pl').
l_pl_file(T, A) :- compound(T), T =.. [_|As], member(X, As), l_pl_file(X, A).

% --- lesen: op, double_quotes und include wirken sofort ------------------------
l_read(P, Ts) :-
    current_prolog_flag(double_quotes, Q),
    set_prolog_flag(double_quotes, codes),              % Logtalks Voreinstellung
    open(P, read, S),
    l_read_terms(S, Ts),
    close(S),
    set_prolog_flag(double_quotes, Q).
l_read_terms(S, Ts) :-
    catch(read_term(S, T, []), E, T = '$err'(E)),
    (   T == end_of_file -> Ts = []
    ;   T = '$err'(E1)
    ->  write(user_error, '@@UNREADABLE '), writeq(user_error, E1), nl(user_error),
        l_read_terms(S, Ts)
    ;   l_effect(T),
        (   T = (:- include(F)), l_include(F, Is) -> append(Is, Ts1, Ts) ; Ts = [T|Ts1] ),
        l_read_terms(S, Ts1)
    ).
l_effect((:- op(A,B,C))) :- !, catch(op(A,B,C), _, true).
l_effect((:- set_logtalk_flag(double_quotes, V))) :- !, set_prolog_flag(double_quotes, V).
l_effect((:- set_prolog_flag(double_quotes, V))) :- !, set_prolog_flag(double_quotes, V).
l_effect((:- end_object)) :- !, set_prolog_flag(double_quotes, codes).
l_effect(_).
l_include(F, Is) :-
    atom(F), lgt_dir(D),
    member(X, ['.lgt', '.pl', '']),
    atom_concat(F, X, F1), atom_concat(D, F1, P), file_exists(P), !,
    l_read(P, Is).

% --- die Terme der Reihe nach: St sind die offenen :- if (on, off, done, dead),
%     Ob: im Testobjekt? -----------------------------------------------------------
l_items([], _, _).
l_items([T|Ts], St, Ob) :-
    (   l_item(T, St, Ob, St1, Ob1) -> l_items(Ts, St1, Ob1) ; l_items(Ts, St, Ob) ).

l_active(St) :- \+ ( member(X, St), X \== on ).

l_item((:- if(C)), St, Ob, [X|St], Ob) :- !,
    (   \+ l_active(St) -> X = dead ; l_cond(C) -> X = on ; X = off ).
l_item((:- elif(C)), [X0|St], Ob, [X|St], Ob) :- !,
    (   ( X0 == on ; X0 == done ) -> X = done
    ;   X0 == dead -> X = dead
    ;   l_cond(C) -> X = on
    ;   X = off
    ).
l_item((:- else), [X0|St], Ob, [X|St], Ob) :- !,
    member(X0-X, [off-on, on-done, done-done, dead-dead]).
l_item((:- endif), [_|St], Ob, St, Ob) :- !.
l_item(_, St, Ob, St, Ob) :- \+ l_active(St), !.
l_item((:- O), St, _, St, yes) :- nonvar(O), functor(O, object, _), !.
l_item((:- end_object), St, _, St, no) :- !.
l_item(T, St, no, St, no) :- !, assertz(l_user(T)).
l_item((:- dynamic(X)), St, Ob, St, Ob) :- !, l_dynamic(X).
l_item((:- uses(M, L)), St, Ob, St, Ob) :- M == user, !,
    (   member(X, L), nonvar(X), X = F/N, assertz(l_uses(F, N)), fail ; true ).
l_item((:- _), St, Ob, St, Ob) :- !.
l_item(C, St, Ob, St, Ob) :-
    (   C = (H :- B) -> true ; H = C, B = true ),
    (   l_head(H, B) -> true
    ;   l_tr(B, B1), l_define((H :- B1))
    ).

l_dynamic(X) :- var(X), !.
l_dynamic([]) :- !.
l_dynamic([X|Xs]) :- !, l_dynamic(X), l_dynamic(Xs).
l_dynamic((X,Y)) :- !, l_dynamic(X), l_dynamic(Y).
l_dynamic(_::X) :- !,                                   % user::p/1: hier statt in user
    (   X = F/N, retract(l_uses(F, N)), fail ; true ),
    l_dynamic(X).
l_dynamic(X) :- catch(dynamic(X), _, true).

% ein lokales Prädikat des Testobjekts; eines, das es schon gibt (memberchk/2), nicht
l_define(C) :-
    catch(assertz(C), E, true),
    (   ( var(E) ; E = error(permission_error(_,_,_),_) ) -> true
    ;   write(user_error, '@@UNREADABLE '), writeq(user_error, E), nl(user_error)
    ).

l_head(-(H), _) :- nonvar(H), l_h(H, N, _, _), !, assertz(l_test(N, skip, [], true)).
l_head(H, B) :- l_h(H, N, O, Op), l_tr_outcome(O, O1), assertz(l_test(N, O1, Op, B)).
l_h(test(N), N, true, []).
l_h(test(N,O), N, O, []).
l_h(test(N,O,Op), N, O, Op).
l_h(succeeds(N), N, true, []).
l_h(deterministic(N), N, deterministic, []).
l_h(fails(N), N, false, []).
l_h(throws(N,B), N, O, []) :- ( B = [_|_] -> O = balls(B) ; O = ball(B) ).

% --- Ziele übersetzen ---------------------------------------------------------------
l_cond(C) :- \+ l_logtalk(C), l_tr(C, C1), catch(C1, _, fail), !.

% braucht Logtalk selbst: Obj::Nachricht
l_logtalk(T) :- var(T), !, fail.
l_logtalk(_::_) :- !.
l_logtalk(::(_)) :- !.
l_logtalk(T) :- compound(T), T =.. [_|As], member(A, As), l_logtalk(A), !.

l_tr(G, G) :- var(G), !.
l_tr({G}, user:G) :- !.
l_tr(^^(G), G) :- !.
l_tr(T, U) :- functor(T, F, 2), member(F, [(','),(;),(->),(*->)]), !,
    T =.. [F,A,B], l_tr(A, A1), l_tr(B, B1), U =.. [F,A1,B1].
l_tr(T, U) :- functor(T, F, 1), member(F, [(\+),once,ignore,call,assertion]), !,
    T =.. [F,A], l_tr(A, A1), U =.. [F,A1].
l_tr(assertion(N,G), assertion(N,H)) :- !, l_tr(G, H).
l_tr(catch(A,B,C), catch(A1,B,C1)) :- !, l_tr(A, A1), l_tr(C, C1).
l_tr(findall(T,G,L), findall(T,H,L)) :- !, l_tr(G, H).
l_tr(forall(A,B), forall(A1,B1)) :- !, l_tr(A, A1), l_tr(B, B1).
l_tr(setof(T,G,L), setof(T,H,L)) :- !, l_tr_caret(G, H).
l_tr(bagof(T,G,L), bagof(T,H,L)) :- !, l_tr_caret(G, H).
l_tr(G, user:G) :- callable(G), functor(G, F, N), l_uses(F, N), !.
l_tr(G, G).
l_tr_caret(G, G) :- var(G), !.
l_tr_caret(V^G, V^H) :- !, l_tr_caret(G, H).
l_tr_caret(G, H) :- l_tr(G, H).

l_tr_outcome(O, O1) :- O =.. [K,X], member(K, [true,deterministic,exists,all]), !,
    l_tr(X, X1), O1 =.. [K,X1].
l_tr_outcome(O, O).
l_tr_options([], []).
l_tr_options([O|Os], [P|Ps]) :-
    (   nonvar(O), O =.. [K,G], member(K, [condition,setup,cleanup])
    ->  l_tr(G, H), P =.. [K,H]
    ;   P = O
    ),
    l_tr_options(Os, Ps).

% --- ausführen: höchstens 5 s, die Ausgabe wird verschluckt ----------------------------
l_tests([]).
l_tests([t(N,O,Op,B)|L]) :- l_one(N, O, Op, B, R), l_report(R, N), l_tests(L).

l_one(_, O, Op, B, skipped) :- ( O == skip ; l_logtalk(B) ; l_logtalk(Op) ), !.
l_one(_, O, Op, B, R) :-
    l_tr(B, B1), l_tr_options(Op, Op1),
    (   catch(l_quiet(time_out(lgt_run_test(O, B1, Op1, R0), 5000, TR)), E, R0 = failed(harness_error(E)))
    ->  true
    ;   R0 = failed(harness_fail)
    ),
    (   TR == time_out -> R = failed(time_out) ; R = R0 ).

l_quiet(G) :-
    current_input(In0), current_output(Out0),
    open('/dev/null', write, Nul), set_output(Nul),
    catch(( call(G) -> S = true ; S = fail ), E, S = throw(E)),
    set_output(Out0), set_input(In0),
    (   stream_property(X, file_name(_)), X \== Out0, X \== In0, catch(close(X), _, true), fail
    ;   true
    ),
    call(S).

l_report(R, N) :-
    (   R = failed(W) -> write(user_error, '@@FAIL ') ; write(user_error, @@), write(user_error, R), write(user_error, ' ') ),
    writeq(user_error, N),
    (   R = failed(W) -> write(user_error, '\t'), writeq(user_error, W) ; true ),
    nl(user_error).
