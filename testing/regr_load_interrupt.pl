% -*- prolog -*-
% An interruption from outside (Ctrl-C, time_out/3) ends the loading of a
% file, with all files that are loading it; it used to end only the running
% directive.  What is left behind must be usable: a module of which only a
% part has been read does not count as loaded, a file without module
% declaration keeps what has been read and is replaced when loaded again.

:- use_module(library(lists)).
:- use_module(library(timeout)).

:- dynamic(li_slow/0).
:- dynamic(li_log/1).
li_slow.

to(G) :- time_out(G, 60, R), R == time_out.
all(X, G, L) :- findall(X, G, L0), L0 == L.
log(L) :- all(X, li_log(X), L), retractall(li_log(_)).

% a file without module declaration; the file it includes
:- to(consult('testing/assets/li_plain.pl')).
:- all(X, li_q(X), [1]), all(X, li_i(X), [1]), log([]).
:- catch(li_p2(_), error(existence_error(procedure, _), _), true).
:- to(consult('testing/assets/li_plain.pl')), all(X, li_q(X), [1]), all(X, li_i(X), [1]).

% a module, and the file that uses it: interrupted twice
:- to(consult('testing/assets/li_outer.pl')), log([]).
:- catch((li_s(_), fail), error(existence_error(procedure, _), _), true).
:- catch((li_mod:li_r(_), fail), error(existence_error(procedure, _), _), true).
:- to(use_module('testing/assets/li_mod.pl')).

% an initialization goal: the file is loaded then; the later goals do not run
:- to(use_module('testing/assets/li_init.pl')), log([]).
:- all(X, li_init:li_t(X), [1, 2]).

% again, without interruption
:- retract(li_slow).
:- consult('testing/assets/li_plain.pl').
:- all(X, li_p2(X), [1]), all(X, li_i(X), [1, 2]), log([init]).
:- consult('testing/assets/li_outer.pl'), log([outer]).
:- all(X, li_o(X), [1, 2]), all(X, li_mod:li_r(X), [1, 2]), li_n(yes).

% ordinary errors still end only the directive, and time_out/3 in a directive its goal
:- time_out((repeat, fail), 20, R), R == time_out.
:- assertz(li_log(here)).
:- log([here]).
