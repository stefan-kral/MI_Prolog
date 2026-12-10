% -*- prolog -*-
% A module created by a reference only (m:G before the module is loaded) is
% not loaded: use_module/1 still loads the library or file of that name and
% takes the module over.  Before (10 Dec 2026), use_module(library(clpz))
% after a goal mentioning clpz:... loaded nothing: its operators were
% missing, and the next clauses had syntax errors.

% referenced first: the modules exist, empty
:- catch(clpz:no_such_pred, _, true).
:- catch(meta_mod:twice(true), E, true), E = error(existence_error(procedure, _), _).
:- catch(lists:no_such_pred, _, true).

% then loaded
:- use_module(library(clpz)).
:- use_module('testing/assets/meta_mod.pl').
:- use_module(library(lists)).

:- X #> 3, X #< 5, X == 4.                                  % clpz and its operators
:- current_op(700, xfx, #=).
:- append([1], [2], L), L == [1,2].                          % a prepackaged library
:- twice(true), meta_mod:twice(true).                        % a module from a file
:- \+ catch(clpz:no_such_pred, _, fail).
