% (2026-12-31) the predicates of SICStus' library(lists) in
% library/lists_extra.pl: against their definitions, on all short lists;
% no choicepoint left behind the last solution; errors; meta arguments
% from another module; the helpers are not exported.
:- use_module(library(lists)).
:- use_module(library(blackboard)).

:- dynamic bad/1.
t(G) :- ( catch(G, E, (print(exc(E)), nl, fail)) -> true ; assertz(bad(G)), print(failed(G)), nl ).

name_vars(T) :- term_variables(T, Vs), name_vars(Vs, 1).
name_vars([], _).
name_vars([v(N)|Vs], N) :- N1 is N+1, name_vars(Vs, N1).

% same solutions, as often
same(T, G, S) :- findall(T, (G, name_vars(T)), L1), findall(T, (S, name_vars(T)), L2),
                 msort(L1, M1), msort(L2, M2),
                 ( M1 == M2 -> true ; print(L1), nl, print(L2), nl, fail ).
% exactly these, in this order
sols(T, G, L) :- findall(T, G, L1), L1 == L.
% one solution, without a choicepoint
% (looked at before the cut: that runs the cleanup, too)
det(G) :- call_cleanup(G, Det = true), ( Det == true -> R = yes ; R = no ), !, R == yes.
% N solutions, the last one without a choicepoint
nd(G, N) :- bb_put(cnt, 0), call_cleanup(G, Det = true), bb_get(cnt, C0), C is C0+1, bb_put(cnt, C),
            C =:= N, ( Det == true -> R = yes ; R = no ), !, R == yes.

err(G, F) :- catch((G, fail), error(E, _), true), E = F.

lst([]). lst([a]). lst([a,b]). lst([a,b,c]). lst([a,a,b]). lst([X,Y,X,Y]). lst([_,b,_,c,b]).
all(L, G) :- \+ ( lst(L), \+ G ).

% ---- parts ----
:- t(all(L, same(P-S-N, append_length(P,S,L,N), (append(P,S,L), length(P,N))))).
:- t(all(L, same(S-N, append_length(S,L,N), (append(P,S,L), length(P,N))))).
:- t(all(L, same(P, prefix(L,P), append(P,_,L)))).
:- t(all(L, same(P, proper_prefix(L,P), append(P,[_|_],L)))).
:- t(all(L, same(P-N, prefix_length(L,P,N), (append(P,_,L), length(P,N))))).
:- t(all(L, same(P-N, proper_prefix_length(L,P,N), (append(P,[_|_],L), length(P,N))))).
:- t(all(L, same(S, suffix(L,S), append(_,S,L)))).
:- t(all(L, same(S, proper_suffix(L,S), append([_|_],S,L)))).
:- t(all(L, same(S-N, suffix_length(L,S,N), (append(_,S,L), length(S,N))))).
:- t(all(L, same(S-N, proper_suffix_length(L,S,N), (append([_|_],S,L), length(S,N))))).
sub(W,P,B,N,A) :- append(X,R,W), append(P,Y,R), length(X,B), length(P,N), length(Y,A).
:- t(all(W, same(s(P,B,N,A), sublist(W,P,B,N,A), sub(W,P,B,N,A)))).
:- t(all(W, same(s(P,B,N), sublist(W,P,B,N), sub(W,P,B,N,_)))).
:- t(all(W, same(s(P,B), sublist(W,P,B), sub(W,P,B,_,_)))).
:- t(all(W, same(P, segment(W,P), sub(W,P,_,_,_)))).
:- t(all(W, same(P, proper_segment(W,P), (sub(W,P,B,_,A), B+A > 0)))).
num(_). num(0). num(1). num(2). num(6).
seg(_). seg([]). seg([b]). seg([a,_]). seg([_,_]). seg([b|_]). seg([X,X]). seg(x).
% every mode of sublist/5 and the _length predicates
:- t(\+ ( lst(W), seg(P), num(B), num(N), num(A), \+ same(s(W,P,B,N,A), sublist(W,P,B,N,A), sub(W,P,B,N,A)) )).
:- t(\+ ( lst(L), seg(P), num(N), \+ same(L-P-N, prefix_length(L,P,N), (append(P,_,L), length(P,N))) )).
:- t(\+ ( lst(L), seg(P), num(N), \+ same(L-P-N, proper_prefix_length(L,P,N), (append(P,[_|_],L), length(P,N))) )).
:- t(\+ ( lst(L), seg(S), num(N), \+ same(L-S-N, suffix_length(L,S,N), (append(_,S,L), length(S,N))) )).
:- t(\+ ( lst(L), seg(S), num(N), \+ same(L-S-N, append_length(S,L,N), (append(P,S,L), length(P,N))) )).
:- t(\+ ( lst(L), seg(P), \+ same(L-P, proper_prefix(L,P), append(P,[_|_],L)) )).
:- t(\+ ( lst(L), seg(P), \+ same(L-P, suffix(L,P), append(_,P,L)) )).
% partial lists
:- t((append_length(P,S,[a|T],0), P == [], S == [a|T])).
:- t((append_length([a,b],S,L,N), L == [a,b|S], N == 2)).
:- t((prefix([a|T],[a,b]), T = [b|V], var(V))).
:- t((prefix(L,[a,b]), L = [a,b|V], var(V))).
:- t(\+ prefix([a|_],[b])).
:- t((append_length(S,L,2), L = [_,_|S1], S1 == S)).
:- t(sols(P, prefix([a,b],P), [[],[a],[a,b]])).
:- t(sols(S, suffix([a,b],S), [[a,b],[b],[]])).
:- t(sols(S, segment([a,b],S), [[],[a],[a,b],[],[b],[]])).
:- t((last(F,X,[a,b,c]), F-X == [a,b]-c)).
:- t(\+ last(_,_,[])).
:- t((last(F,X,[a|T]), F-X-T == []-a-[])).
:- t((last([a],X,L), L == [a,X])).
:- t(all(L, same(X-Y, nextto(X,Y,L), append(_,[X,Y|_],L)))).
pow([], []). pow([X|Xs], [X|Ys]) :- pow(Xs, Ys). pow([_|Xs], Ys) :- pow(Xs, Ys).
:- t(all(L, same(S, subseq0(L,S), pow(L,S)))).
:- t(all(L, (name_vars(L), findall(S,subseq1(L,S),L1), findall(S,subseq0(L,S),[_|L2]), msort(L1,M), msort(L2,M2), M == M2))).
:- t(all(L, same(S, subseq(L,S,_), pow(L,S)))).
:- t(sols(S, subseq0([a,b,c],S), [[a,b,c],[b,c],[c],[],[b],[a,c],[a],[a,b]])).

% ---- cons(Head, Tail, List) ----
:- t((cons(h,[t],L), L == [h,t])).
:- t((cons(H,T,[h,t]), H-T == h-[t])).
:- t((cons(H,x,L), L = [H1|T], H1 == H, T == x)).
:- t(\+ cons(_,_,[])).
:- t(\+ cons(a,_,[b])).
oc_cons :- catch((cons(_,L,L), fail), error(occurs_check(_,_),_), true).
:- t(oc_cons).
:- t(det(cons(_,_,[a,b]))).

% ---- lengths ----
:- t((proper_length([a,b],N), N == 2)).
:- t(\+ proper_length([a|_],_)).
:- t(\+ proper_length(_,_)).
:- t((same_length(X,Y,2), X = [_,_], Y = [_,_])).
:- t((same_length(X,[a,b],N), N == 2, X = [_,_])).
:- t(\+ same_length([a],[a,b],_)).
:- t((findall(S, shorter_list(S,[a,b]), L), L = [[],[X]], var(X))).
:- t(\+ shorter_list([a],[b])).
:- t((one_longer(X,[a]), X = [_,_])).
:- t(\+ one_longer([],_)).

% ---- by position ----
n0(N,L,E,R) :- append(P,[E|S],L), append(P,S,R), length(P,N).
n1(N,L,E,R) :- n0(M,L,E,R), N is M+1.
:- t(\+ ( lst(L), num(N), \+ same(N-L-E-R, nth0(N,L,E,R), n0(N,L,E,R)) )).
:- t(\+ ( lst(L), num(N), \+ same(N-L-E-R, nth1(N,L,E,R), (n0(M,L,E,R), N is M+1)) )).
:- t((nth0(1,L,x,[a,b]), L == [a,x,b])).
:- t((nth1(3,L,x,[a,b]), L == [a,b,x])).
:- t(sols(N-L, nth0(N,L,x,[a,b]), [0-[x,a,b],1-[a,x,b],2-[a,b,x]])).
:- t(\+ nth1(0,[a],_,_)).
:- t(( findall(Y-L, select(b,[a,b,c,b],Y,L), S), S = [Y1-[a,Z1,c,b],Y2-[a,b,c,Z2]], Y1 == Z1, Y2 == Z2 )).
:- t(sols(L, select(b,[a,b,c,b],x,L), [[a,x,c,b],[a,b,c,x]])).
:- t(sols(X, select(X,[a,b],x,[a,x]), [b])).
:- t((selectchk(b,[a,b,c,b],x,L), L == [a,x,c,b])).
:- t(det(selectchk(b,[a,b,c,b],x,_))).
:- t((keys_and_values([a-1,b-2],K,V), K-V == [a,b]-[1,2])).
:- t((keys_and_values(P,[a,b],[1,2]), P == [a-1,b-2])).
:- t(\+ keys_and_values(_,[a,b],[1])).

% ---- deleting ----
:- t((delete([a,b,a,c],a,L), L == [b,c])).
:- t((delete([a,X,a],a,L), L == [], var(X))).
:- t((delete([f(X),b],f(1),L), L == [b], var(X))).
:- t((delete([a,b,a,c,a],a,2,L), L == [b,c,a])).
:- t((delete([a,b],a,0,L), L == [a,b])).
:- t((delete([],a,3,L), L == [])).
:- t((remove_dups([c,a,b,a,c],L), L == [a,b,c])).

% ---- order ----
:- t((rev([1,2,3],L), L == [3,2,1])).
:- t(\+ rev([1|_],_)).
:- t(sols(P, perm([1,2,3],P), [[1,2,3],[1,3,2],[2,1,3],[2,3,1],[3,1,2],[3,2,1]])).
:- t(sols(C-D, perm2(a,b,C,D), [a-b,b-a])).
:- t((rotate_list([a,b,c],R), R == [b,c,a])).
:- t((rotate_list(L,[a,b,c]), L == [c,a,b])).
:- t((rotate_list(2,[a,b,c],R), R == [c,a,b])).
:- t((rotate_list(-1,[a,b,c],R), R == [c,a,b])).
:- t((rotate_list(3,[a,b,c],R), R == [a,b,c])).
:- t(\+ rotate_list(4,[a,b,c],_)).
:- t(\+ rotate_list(-4,[a,b,c],_)).

% ---- greatest, least ----
key(A-_, B-_) :- A @=< B.
:- t((max_member(key,M,[1-a,2-b,2-c,1-d]), M == 2-b)).
:- t((min_member(key,M,[2-a,1-b,2-c,1-d]), M == 1-b)).
:- t((select_max(key,M,[1-a,2-b,2-c,1-d],R), M-R == (2-b)-[1-a,2-c,1-d])).
:- t((select_min(key,M,[2-a,1-b,2-c,1-d],R), M-R == (1-b)-[2-a,2-c,1-d])).
:- t((select_max(M,[1,3,2,3],R), M-R == 3-[1,2,3])).
:- t((select_min(M,[3],R), M-R == 3-[])).
:- t(\+ select_max(_,[],_)).
:- t(\+ max_member(@=<,_,[])).

% ---- with a predicate ----
p2(X,Y,V0,V) :- V is V0+X*Y.
p3(X,Y,Z,V0,V) :- V is V0+X*Y*Z.
lt(X,Y) :- X < Y.
sum(X,Y,Z) :- Z =:= X+Y.
:- t((cumlist(p2,[1,2,3],[4,5,6],0,L), L == [4,14,32])).
:- t((cumlist(p3,[1,2],[3,4],[5,6],0,L), L == [15,63])).
:- t((scanlist(p3,[1,2],[3,4],[5,6],0,V), V == 63)).
:- t((include(lt,[1,5,3],[2,4,6],L), L == [1,3])).
:- t((exclude(lt,[1,5,3],[2,4,6],L), L == [5])).
:- t((include(sum,[1,5,3],[2,4,6],[3,0,9],L), L == [1,3])).
:- t((exclude(sum,[1,5,3],[2,4,6],[3,0,9],L), L == [5])).

% ---- groups ----
near(X,Y) :- Y-X =< 1.
:- t((group(near,[1,2,3,4],G), G == [[1,2],[3,4]])).        % with the first of the group
:- t((group(integer,[1,2,a,3],F,B), F-B == [1,2]-[a,3])).
:- t((group(integer,[1,2],F,B), F-B == [1,2]-[])).
:- t((group(<,2,[3,4,1,5],F,B), F-B == [3,4]-[1,5])).
:- t((increasing_prefix([1,2,2,1,5],P,S), P-S == [1,2]-[2,1,5])).
:- t((increasing_prefix([a],P,S), P-S == []-[a])).
:- t((increasing_prefix([],P,S), P-S == []-[])).
:- t((increasing_prefix(<,[1,2,2,3],P,S), P-S == [1]-[2,2,3])).
:- t((decreasing_prefix([3,2,2,5],P,S), P-S == [3,2]-[2,5])).
:- t((decreasing_prefix(<,[3,2,2,5],P,S), P-S == [3]-[2,2,5])).
:- t((increasing_prefix(Q,[1,2],[3]), Q == [1,2,3])).
:- t((clumps([a,a,X,X,_,b,a],C), C = [[a,a],[X,X],[_],[b],[a]])).
:- t((clumped([a,a,b,a],C), C == [a-2,b-1,a-1])).
:- t((keyclumps([a-1,a-2,b-3,a-4],C), C == [[a-1,a-2],[b-3],[a-4]])).
:- t((keyclumped([a-1,a-2,b-3,a-4],C), C == [a-[1,2],b-[3],a-[4]])).
:- t((clumps([],C), C == [])).

% ---- no choicepoint left ----
:- t(( member(G, [append_length(_,_,[a,b],1), append_length([a],_,_,_), append_length([a],[b],_,_),
                  append_length([b],[a,b],_), append_length(_,[a,b],1), prefix([a,b],[a]), prefix_length([a,b],_,1),
                  proper_prefix([a,b],[a]), proper_prefix([a],_), suffix([a,b],[_]), suffix_length([a,b],_,1),
                  proper_suffix([a,b],[b]), sublist([a,b,c],_,1,1), sublist([a,b,c],_,1,_,1), sublist([a,b,c],_,_,1,1),
                  last(_,_,[a,b]), last([a],_,_), nextto(_,_,[a,b]), proper_length([a],_), same_length(_,[a],_),
                  same_length(_,_,2), one_longer([a,b],_), one_longer(_,[a]), nth0(1,[a,b],_,_), nth1(1,_,x,[a]),
                  nth0(_,[a],_,_), select(_,[a],b,_), keys_and_values([a-1],_,_), keys_and_values(_,[a],_),
                  keys_and_values(_,_,[1]), delete([a,b,a],a,_), delete([a,b,a],a,1,_), remove_dups([a],_), rev([a,b],_),
                  rotate_list([a,b],_), rotate_list(_,[a,b]), rotate_list(-1,[a,b],_), max_member(@=<,_,[a,b]),
                  min_member(@=<,_,[a,b]), select_max(_,[a,b],_), select_min(_,[a,b],_),
                  cumlist(p2,[1],[2],0,_), cumlist(p3,[1],[2],[3],0,_), include(lt,[1],[2],_), exclude(lt,[1],[2],_),
                  group(near,[1,2,5],_), group(integer,[1,a],_,_), group(<,1,[2,0],_,_), increasing_prefix([1,2,1],_,_),
                  decreasing_prefix([1,2,1],_,_), clumps([a,a,b],_), clumped([a,a,b],_), keyclumps([a-1,b-2],_),
                  keyclumped([a-1,b-2],_), perm([],_), shorter_list([],[a])]),
       \+ det(G), print(choicepoint(G)), nl -> fail ; true )).
:- t(( member(G-N, [append_length(_,_,[a,b],_)-3, append_length(_,[a,b],_)-3, prefix([a,b],_)-3, proper_prefix([a,b],_)-2,
                    suffix([a,b],_)-3, proper_suffix([a,b],_)-2, suffix_length([a,b],_,_)-3, prefix_length([a,b],_,_)-3,
                    segment([a,b],_)-6, nextto(_,_,[a,b,c])-2, nth0(_,[a,b],_,_)-2, nth1(_,[a,b],_,_)-2,
                    select(_,[a,b],c,_)-2]),
       \+ nd(G, N), print(choicepoint(G,N)), nl -> fail ; true )).

% ---- the rest of a list with each solution: one occurs check for all ----
% (append/3, too: with one for each solution 40000 elements took 20 s)
from_to(N, N, []) :- !.
from_to(I, N, [I|L]) :- I1 is I+1, from_to(I1, N, L).
:- t(( from_to(0, 40000, L), statistics(runtime, [T0,_]),
       ( member(G-R, [append(_,S,L)-S, append(P,_,L)-P, append_length(S,L,_)-S, append_length(_,S,L,_)-S,
                      nth0(_,L,_,S)-S, select(_,L,_,S)-S, suffix(L,S)-S, sublist(L,[x,y],_)-S, group(<,L,S)-S,
                      clumps(L,S)-S, clumped(L,S)-S]), G, R == x -> true ; true ),
       statistics(runtime, [T1,_]), T1-T0 < 10000 )).
% it is still made where it matters
oc(G) :- catch((G, fail), error(occurs_check(_,_),_), true).
:- t(oc(append_length(_,S,[a,f(S),b],_))).
:- t(oc(append_length(S,[a,f(S),b],_))).
:- t(oc(append(_,S,[a,f(S),b]))).
:- t(oc(nth0(0,[a,f(R),b],_,R))).
:- t(oc(select(a,[a,g(R)],c,R))).
:- set_prolog_flag(occurs_check, true).
:- t(( findall(P-S, append_length(P,S,[a,f(S),b],_), L), L = [[a,f([b])]-[b],[a,f([]),b]-[]] )).
:- t(( findall(P-S, append(P,S,[a,f(S),b]), L), L = [[a,f([b])]-[b],[a,f([]),b]-[]] )).
:- t(( findall(R, nth0(_,[a,f(R),b],_,R), L), L == [[a,b]] )).
:- t(( findall(R, select(_,[a,g(R)],c,R), L), L == [[a,c]] )).
:- set_prolog_flag(occurs_check, error).

% ---- errors ----
:- t(err(append_length(_,_,[a],-1), domain_error(not_less_than_zero,-1))).
:- t(err(append_length(_,[a],x), type_error(integer,x))).
:- t(err(sublist([a],_,-1), domain_error(not_less_than_zero,-1))).
:- t(err(suffix_length([a],_,1.0), type_error(integer,1.0))).
:- t(err(nth0(-1,[a],_,_), domain_error(not_less_than_zero,-1))).
:- t(err(same_length(_,_,-1), domain_error(not_less_than_zero,-1))).
:- t(err(delete([a],a,_,_), instantiation_error)).
:- t(err(rotate_list(_,[a],_), instantiation_error)).
:- t(err(include(nope,[1],[2],_), existence_error(procedure,_))).

% ---- modules ----
% the helpers are not imported
:- t(\+ predicate_property('$split'(_,_,_,_), imported_from(_))).
% meta arguments belong to the caller: here in a module of its own, with
% local predicates; also through maplist/3 and call/N
:- use_module('testing/lists_sicstus_mod').
:- t(( m_group(X), X == [[1,3],[2],[5]] )).
:- t(( m_maplist(X), X == [[1],[2]] )).
:- t(( m_call(X), X == 5-[4] )).
:- t(( m_late(X), X == [[1,1],[2]] )).

% a file's own definition replaces the imported one; library(lists) itself
% goes on using its own
suffix(own, own).
:- t(suffix(own, own)).
:- t(( segment([a],S), S == [a] )).

:- \+ bad(_).
