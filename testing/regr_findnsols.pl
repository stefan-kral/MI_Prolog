% -*- prolog -*-
% Regression tests for findnsols/4 (commit 6ec181d): no spurious empty
% trailing batch when the solution count is an exact multiple of N; correct
% behaviour for remainders, short batches, zero solutions, a nondeterministic
% continuation, and nesting. append(_,[X|_],L) is used because it leaves a
% choicepoint after the last solution (member is last-call optimised and hid
% the original bug).

:- use_module(library(lists)).

% exact multiple of N -> no trailing []
:- findall(B, findnsols(2, X, append(_,[X|_],[a,b,c,d]),   B), Bs), Bs == [[a,b],[c,d]].
:- findall(B, findnsols(3, X, append(_,[X|_],[a,b,c,d,e,f]), B), Bs), Bs == [[a,b,c],[d,e,f]].

% remainder (last batch shorter)
:- findall(B, findnsols(2, X, append(_,[X|_],[a,b,c,d,e]), B), Bs), Bs == [[a,b],[c,d],[e]].

% fewer than N solutions -> single short batch
:- findall(B, findnsols(3, X, append(_,[X|_],[a,b]), B), Bs), Bs == [[a,b]].

% zero solutions -> findnsols/4 fails (no empty [] batch)
:- \+ findnsols(2, _, fail, _).

% nondeterministic continuation must not corrupt the batch accumulator
:- findall(B-Y, (findnsols(2, X, append(_,[X|_],[a,b,c,d]), B), member(Y,[1,2])), P),
   P == [[a,b]-1,[a,b]-2,[c,d]-1,[c,d]-2].

% nested findnsols
:- findall(B-M, ( findnsols(2, X, append(_,[X|_],[a,b,c]), B),
                  findnsols(1, Z, member(Z,B), M) ), P),
   P == [[a,b]-[a],[a,b]-[b],[c]-[c]].
