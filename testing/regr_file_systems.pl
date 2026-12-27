%  library(file_systems) after SICStus 4: creating, renaming, deleting,
%  existence with access modes, members (with glob patterns), properties,
%  the working directory, errors.  Works in a scratch directory under /tmp.

:- use_module(library(file_systems)).
:- use_module(library(lists)).
:- use_module(library(between)).

subset_([], _).
subset_([X|Xs], Ys) :- memberchk(X, Ys), subset_(Xs, Ys).

keys_([], []).
keys_([K-_|Ps], [K|Ks]) :- keys_(Ps, Ks).

:- dynamic(fs_dir/1).
% the directory as the system names it: /tmp may be a link (macOS: to
% /private/tmp); set below

fs_write(F, Text) :- open(F, write, S), write(S, Text), close(S).

:- D = '/tmp/mi_regr_file_systems',
   ( directory_exists(D) -> delete_directory(D, [if_nonempty(delete)]) ; true ),
   make_directory(D), current_directory(_, D),
   current_directory(D1), atom_concat(_, '/mi_regr_file_systems', D1), assertz(fs_dir(D1)).
:- make_directory(sub1), make_directory(sub2), fs_write('a.txt', hello), fs_write('b.pl', x).

% existence
:- file_exists('a.txt'), \+ file_exists(sub1), directory_exists(sub1), \+ directory_exists('a.txt').
:- file_exists('a.txt', read), file_exists('a.txt', [read, write]), \+ file_exists(nope).
:- catch(file_exists('a.txt', bogus), error(E, _), true), E == domain_error(access_mode, bogus).
:- fs_dir(D), atom_concat(D, '/nope', N),
   catch(file_must_exist(nope), error(E, _), true), E == existence_error(file, N).
:- fs_dir(D), atom_concat(D, '/a.txt', N),
   catch(directory_must_exist('a.txt'), error(E, _), true), E == existence_error(directory, N).
:- file_must_exist('a.txt', read), directory_must_exist(sub1, search).

% members, sets, patterns (ordered by base name; full names absolute)
:- findall(B, file_member_of_directory(B, _), Bs), Bs == ['a.txt', 'b.pl'].
:- findall(B, directory_member_of_directory(B, _), Bs), Bs == [sub1, sub2].
:- fs_dir(D), atom_concat(D, '/b.pl', F), file_members_of_directory('.', '*.pl', S), S == ['b.pl'-F].
:- file_members_of_directory('.', '[a-b].*', S), length(S, 2).
:- file_members_of_directory('.', '?.t*', S), S = ['a.txt'-_].
:- directory_members_of_directory('sub1/..', S), keys_(S, Ks), Ks == [sub1, sub2].
:- file_member_of_directory('.', 'a.txt', F), atom_concat(_, '/a.txt', F).

% properties
:- file_property('a.txt', readable), \+ file_property('a.txt', executable).
:- file_property('a.txt', size_in_bytes, N), N == 5.
:- file_property('a.txt', modify_timestamp, T), integer(T).
:- file_property('a.txt', modify_localtime, datime(Y, Mo, _, _, _, _)), Y >= 2026, between(1, 12, Mo).
:- file_property('a.txt', who_can_read, W), subset_(W, [user, group, other]).
:- directory_property(sub1, searchable), directory_property(sub1, who_can_search, _).
:- catch(file_property('a.txt', bogus, _), error(E, _), true), E == domain_error(file_property, bogus).
:- catch(directory_property(sub1, size_in_bytes, _), error(E, _), true), E == domain_error(directory_property, size_in_bytes).
:- catch(file_property(sub1, readable), error(E, _), true), E = existence_error(file, _).


% renaming, deleting
:- rename_file('a.txt', 'c.txt'), file_exists('c.txt'), \+ file_exists('a.txt').
:- catch(rename_file(nope, x), error(E, _), true), E = existence_error(file, _).
:- delete_file('c.txt'), catch(delete_file('c.txt'), error(E, _), true), E = existence_error(file, _).
:- catch(delete_file(sub1), error(E, _), true), E = existence_error(file, _).
:- rename_directory(sub2, sub3), directory_exists(sub3), delete_directory(sub3), \+ directory_exists(sub3).
:- catch(make_directory(sub1), error(E, _), true), E = permission_error(create, directory, _).
:- fs_write('sub1/f', x),
   catch(delete_directory(sub1), error(E, _), true), E = permission_error(delete, directory, _),
   delete_directory(sub1, [if_nonempty(ignore)]), directory_exists(sub1),
   \+ delete_directory(sub1, [if_nonempty(fail)]), directory_exists(sub1),
   delete_directory(sub1, [if_nonempty(delete)]), \+ directory_exists(sub1).

% the working directory; clean up
:- fs_dir(D), make_directory(sub9), current_directory(Old, sub9), Old == D,
   current_directory(Cur), atom_concat(D, '/sub9', Cur), current_directory(_, '..').
:- fs_dir(D), current_directory(_, '/tmp'), delete_directory(D, [if_nonempty(delete)]), \+ directory_exists(D).
