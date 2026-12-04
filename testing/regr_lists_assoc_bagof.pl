% -*- prolog -*-
% Regression tests for library(assoc) get_assoc/put_assoc (commit 9fa3562 --
% get_assoc searched the wrong subtree) and bagof/2+setof/3 (bootstrap 80b7cf2).

:- use_module(library(lists)).
:- use_module(library(assoc)).

% get_assoc must find every key (not just the root)
:- list_to_assoc([a-1,b-2,c-3,d-4,e-5], A),
   get_assoc(a,A,1), get_assoc(b,A,2), get_assoc(c,A,3), get_assoc(d,A,4), get_assoc(e,A,5).
% absent key -> get_assoc fails
:- list_to_assoc([a-1,b-2,c-3], A), \+ get_assoc(z, A, _).
% put_assoc then read back (new key and an existing one)
:- list_to_assoc([a-1,b-2], A0), put_assoc(c, A0, 3, A1),
   get_assoc(c,A1,3), get_assoc(a,A1,1), get_assoc(b,A1,2).
% put_assoc overwrites an existing key
:- list_to_assoc([a-1,b-2], A0), put_assoc(b, A0, 20, A1), get_assoc(b, A1, 20).
% assoc_to_list stays sorted by key
:- list_to_assoc([c-3,a-1,b-2], A), assoc_to_list(A, L), L == [a-1,b-2,c-3].

% bagof/setof (embedded Prolog builtins, promoted via transform_to_builtin_as)
:- setof(X, member(X,[c,a,b,a]), L), L == [a,b,c].
:- bagof(X, member(X,[c,a,b,a]), L), L == [c,a,b,a].
:- setof(K-V, member(K-V,[b-2,a-1,b-1]), L), L == [a-1,b-1,b-2].
% setof fails when there are no solutions (unlike findall)
:- \+ setof(X, (member(X,[1,2,3]), X > 5), _).

% same_length/2 with a Cons cell whose tail is a (bound var to a) compact list:
% the tail is one element SHORTER than the whole list (was off by one, which
% made permutation/2 fail on incrementally built lists).
:- Ns = [1|T], T = [2], same_length(Ns, [_,_]).
:- Ns = [1|T], T = [2], same_length([_,_], Ns).
:- Ns = [1|T], T = [2], \+ same_length(Ns, [_]).
:- Ns = [1|T], T = [2], \+ same_length(Ns, [_,_,_]).
:- Ns = [1|T], T = [2,3], findall(Q, (Q = [_,_,_], permutation(Ns, Q)), L), length(L, 6).

% member/2, select/3, nth1/3 with an unbound element over a list where a
% compound follows an atomic element: the binding to the atomic element was
% not trailed per solution, so the compound one was skipped.
:- findall(G, member(G, [a,f(1),c]), L), L == [a,f(1),c].
:- findall(G, member(G, [true,f(1)]), L), L == [true,f(1)].
:- findall(G, member(G, [1,g(x,y),[],h]), L), L == [1,g(x,y),[],h].
:- findall(G-R, select(G, [a,f(1)], R), L), L == [a-[f(1)], f(1)-[a]].
:- findall(G, nth1(_, [a,f(1)], G), L), L == [a,f(1)].
:- findall(G, nth0(_, [a,f(1)], G), L), L == [a,f(1)].
