%  library(clpz): the supremum/size cache in XDom = Dom-Cache
%  (xdomain_supremum/2, xdomain_finsup/2, xdomain_size/2 in library(xclpz)).
%  Cache: [] (unknown), Sup, or Sup-Size; filled in place, not trailed.

:- use_module(library(clpz)).
:- use_module(library(lists)).

% values
:- X = [1-3,5-9]-[], clpz:xdomain_supremum(X, S), S == 9, clpz:xdomain_size(X, N), N == 8.
:- X = [1-3,5-9]-[], clpz:xdomain_size(X, N), N == 8, clpz:xdomain_supremum(X, S), S == 9,
   clpz:xdomain_finsup(X, F), F == 9.
:- X = [inf-3]-[], clpz:xdomain_supremum(X, S), S == 3, clpz:xdomain_size(X, N), N == sup.
:- X = [0-sup]-[], clpz:xdomain_size(X, N), N == sup, \+ clpz:xdomain_finsup(X, _),
   clpz:xdomain_supremum(X, S), S == sup.
:- X = []-[], \+ clpz:xdomain_supremum(X, _), clpz:xdomain_size(X, N), N == 0.
% a cache holding only Sup gets Sup-Size
:- X = [2-4]-4, clpz:xdomain_size(X, N), N == 3, arg(2, X, C), C == 4-3.
% filled in place: the cache survives backtracking
:- X = [1-3,7-7]-[], ( clpz:xdomain_size(X, _), fail ; true ), arg(2, X, C), C == 7-4.
:- X = [1-3,7-7]-[], ( clpz:xdomain_supremum(X, _), fail ; true ), arg(2, X, C), C == 7.
% fd_size/2 and ff labeling go through the cache
:- X in 1..3 \/ 6..9, fd_size(X, N), N == 7, X #\= 7, fd_size(X, N2), N2 == 6.
:- findall(Qs, (length(Qs, 6), Qs ins 1..6, all_different(Qs),
                Qs = [A,B|_], A #< B, labeling([ff], Qs)), L), length(L, 360).
