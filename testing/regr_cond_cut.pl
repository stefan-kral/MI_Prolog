% -*- prolog -*-
% A cut in the condition of ->, *-> or \+ is local to the condition
% (ISO 7.8.7, 7.8.8): the clause and its generators keep their alternatives.
% It used to cut the whole clause -- and a choicepoint that the cut had
% dropped came back to life after ->, with its part of the trail gone: then
% bindings made before the clause was called were lost on backtracking.

:- use_module(library(lists)).

cc1(R) :- ( (!, fail) -> R = a ; R = b ).
cc1(c).
cc2(X) :- member(X, [1,2,3]), ( ! -> true ).
cc2(9).
cc3(X) :- member(X, [1,2,3]), ( (member(Y, [1,2]), !, Y > 1) -> true ; true ).
cc3(9).
cc4(X-R) :- member(X, [1,2,3]), ( (member(Y, [1,2]), !) *-> R = Y ; R = n ).
cc4(9).
cc5(X-R) :- member(X, [1,2,3]), ( (!, X > 1) *-> R = y ; R = n ).
cc5(9).
cc6(X) :- member(X, [1,2,3]), \+ (!, X > 1).
cc6(9).
cc7(X) :- member(X, [1,2,3]), ( X > 1 -> ! ; true ).       % not in the condition
cc7(9).
cc8(X) :- member(X, [1,2,3]), ( (X = 2 ; X = 3), ! -> true ; true ).
cc8(9).
cc9(X) :- member(X, [1,2,3]), ( ( (!, X > 1 -> true ; fail) ) -> ! ; true ).
cc9(9).
cc10(X-Y) :- member(X, [1,2]), ( ( member(Y, [1,2,3]), ( Y > 1 -> ! ; fail ) ) -> true ; Y = n ).
cc10(9).
cc11(X-Y) :- ( member(X, [1,2]) *-> member(Y, [a,b]), ! ; X = n ).
cc11(9).
cc12(X-R) :- member(X, [1,2,3]), ( X > 1, ! -> R = y ; R = n ).
cc12(9).

cc_exp(cc1(X),  X, [b,c]).
cc_exp(cc2(X),  X, [1,2,3,9]).
cc_exp(cc3(X),  X, [1,2,3,9]).
cc_exp(cc4(X),  X, [1-1,2-1,3-1,9]).
cc_exp(cc5(X),  X, [1-n,2-y,3-y,9]).
cc_exp(cc6(X),  X, [1,9]).
cc_exp(cc7(X),  X, [1,2]).
cc_exp(cc8(X),  X, [1,2,3,9]).
cc_exp(cc9(X),  X, [1,2]).
cc_exp(cc10(X), X, [1-2,2-2,9]).
cc_exp(cc11(X), X, [1-a]).
cc_exp(cc12(X), X, [1-n,2-y,3-y,9]).
cc_exp(( (!, fail) -> X = a ; X = b ), X, [b]).
cc_exp((member(X, [1,2]), ( ! -> true )), X, [1,2]).
cc_exp((member(X, [1,2]), ( (!, X > 1) *-> true ; true )), X, [1,2]).
cc_exp((member(X, [1,2]), \+ (!, X > 1)), X, [1]).
cc_exp((member(X, [1,2]), ( ! *-> true ; fail )), X, [1,2]).        % no else branch
cc_exp((member(X, [1,2]), ( ! *-> true )), X, [1,2]).
cc_exp((member(X, [1,2,3]), ( X > 1 -> ! ; true )), X, [1,2]).

cc_ok :- \+ ( cc_exp(G, X, L), \+ ( findall(X, G, L1), L1 == L ) ).

% The lost binding (a random program of tools/oc_diff/gen.py, shrunk): I must
% keep its value over all of the backtracking.
cc_p14(_,_) :-
    member(N1,[[],_,N3]), N3=[_|N5], N6=N7, (N1=N6, g(g(b,1),h(_,a,N9,[]))=N1;N10=f(1), N12=N11),
    ((N7=_, _=_;_=N5)->member([_|_],[[],f([_|_]),_]), N12=[_,g(a,[])];_=N11, (N12=g([b|1],g(_,_)), N10=[_,g(1,_)]*->N9=_;N10=_)).
cc_p21([f(A)|B],a-A,D,[g(A,A)|C]) :-
    member(N1,[f([_|N3]),[],N4]),
    (member(N5,[g(N4,N1),g(N6,N7),N8]);N5=N9),
    (member(N5,[D,[N11],N7])->freeze(N9,N11=f(N4));(C=[a|[]-[]]->N5=N16;h(1-N17,_,h(_,_,_,a),[_,_])=N7), cc_p7(f([_|_]),[b]-C)),
    (!, (N6=_, N3=[1|_]*->N4=N16, _=f(_);_=_, B=_-1)->(_=N17, f(b)=_*->B=[_-_,N37], _=f([_,_]);N37=[[a,N40]|h(_,b,b,[])]);(N16=g(_,[1|_]), N8=_->_=a;N40=_), cc_p2(_,b)).
cc_q(687,[_,_,Z]) :-
    cc_p14(Z,g(_,Q2)), cc_p21(Q2,Z,Q3,Q5), member(b-a,[h(Q5,Q3,_,Q5),h(c,Q3,a,a)]).
cc_p7(_, _).
cc_p2(_, _).
cc_trail(L) :- findall(I-Vs, ( member(I, [686,687,688]), findall(X, cc_q(I, X), Vs) ), L).
cc_trail_ok :- cc_trail(L), L == [686-[],687-[],688-[]].

:- cc_ok.
:- cc_trail_ok.
:- mi_jit:compile_all.
:- cc_ok.
:- cc_trail_ok.
