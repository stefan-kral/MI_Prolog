% goals for stress.py: rounds(N) interrupts N busy goals; what they left behind is checked after each
:- use_module(library(lists)).
:- use_module(library(between)).
:- use_module(library(clpz)).
:- dynamic(fact/2).
:- dynamic(cnt/2).
q(N,Qs) :- length(Qs,N), Qs ins 1..N, safe(Qs).
safe([]). safe([Q|Qs]) :- na(Qs,Q,1), safe(Qs).
na([],_,_). na([Q|Qs],Q0,D) :- Q0 #\= Q, abs(Q0-Q) #\= D, D1 is D+1, na(Qs,Q0,D1).
frz([]). frz([X|Xs]) :- freeze(X,(X>=0)), frz(Xs).
all1([]). all1([1|T]) :- all1(T).

term(f(A, B, g(C, A), [B, C, D], D)).
busy(1) :- repeat, term(T), copy_term(T, _), fail.
busy(2) :- findall(T, (repeat, term(T)), _).
busy(3) :- repeat, term(T), assertz(fact(T, x)), retract(fact(_, _)), fail.
busy(4) :- length(L, 2000), repeat, copy_term(L, _), fail.
busy(5) :- repeat, setof(X-Y, member(X-Y, [_-2, _-1, a-_]), _), fail.
busy(6) :- l.
busy(8) :- repeat, q(8,Qs), labeling([],Qs), fail.
busy(9) :- length(L,300), frz(L), repeat, all1(L), fail.
busy(10) :- repeat, retract(cnt(a,N)), N1 is N+1, assertz(cnt(a,N1)), fail.
busy(11) :- repeat, assertz(cnt(k,1)), assertz(cnt(k,2)), retractall(cnt(k,_)), fail.
l :- l.
intact :-
    length(L, 2000), copy_term(L, L1), sort(L1, L2), length(L2, 2000), L = L1,
    term(T), copy_term(T, C), T = f(1, 2, _, _, 4), C = f(A, B, g(C1, A1), [B1, C2, D1], D),
    var(A), var(B), var(C1), var(D), A == A1, B == B1, C1 == C2, D == D1,
    term_variables(C, Vs), length(Vs, 4),
    retractall(fact(_, _)), assertz(fact(p(X, Y, X), Y)),
    fact(p(X1, Y1, X2), Y2), X1 == X2, Y1 == Y2, X1 \== Y1.

% the state is shared over the interrupted goal: it must be as before
round(K,Qs,Fs) :-
    catch((write(go), nl, flush_output, b(K,Qs,Fs)), E, true),
    ( E = error(unix_signal(sigint,_),_) -> true ; write(falsch(E)), nl ),
    ( intact -> true ; write(kaputt(K)), nl ),
    ( findall(Qs,label(Qs),L), length(L,4) -> true ; write(kaputt_clpz(K)), nl ),
    ( \+ \+ all1(Fs), \+ Fs = [-1|_], var_all(Fs) -> true ; write(kaputt_freeze(K)), nl ),
    findall(N,cnt(a,N),Ns), ( ( Ns=[_] ; Ns=[] ) -> true ; write(kaputt_db(K,Ns)), nl ), retractall(cnt(_,_)), assertz(cnt(a,0)),
    findall(N,cnt(_,N),Ns2), ( Ns2 == [0] -> true ; write(kaputt_db2(K,Ns2)), nl ), flush_output.
b(7,Qs,_) :- !, repeat, labeling([ff],Qs), fail.
b(9,_,Fs) :- !, repeat, all1(Fs), fail.
b(K,_,_) :- busy(K).
var_all([]). var_all([X|Xs]) :- var(X), var_all(Xs).
rounds(N) :- q(6,Qs), length(Fs,300), frz(Fs), retractall(cnt(_,_)), assertz(cnt(a,0)), rounds(N,Qs,Fs).
rounds(0,_,_) :- !.
rounds(N,Qs,Fs) :- K is N mod 11 + 1, round(K,Qs,Fs), N1 is N-1, rounds(N1,Qs,Fs).
