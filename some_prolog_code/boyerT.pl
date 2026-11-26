% generated: 20 November 1989
% option(s): 
%
%   boyer
%
%   Evan Tick (from Lisp version by R. P. Gabriel)
%
%   November 1985
%
%   prove arithmetic theorem

%:- ensure_loaded(harness).

benchmark(Wff, NewWff) :-
	rewrite(Wff,NewWff),
	tautology(NewWff,[],[]).

data(implies(and(implies(f(plus(plus(a,b),plus(c,zero))),f(times(times(a,b),plus(c,d)))),and(implies(f(times(times(a,b),plus(c,d))),f(reverse(append(append(a,b),[])))),and(implies(f(reverse(append(append(a,b),[]))),equal(plus(a,b),boyer_difference(x,y))),implies(equal(plus(a,b),boyer_difference(x,y)),lessp(remainder(a,b),boyer_member(a,length(b))))))),implies(f(plus(plus(a,b),plus(c,zero))),lessp(remainder(a,b),boyer_member(a,length(b)))))).
/*
data(implies(and(implies(X,Y),
                and(implies(Y,Z),
                    and(implies(Z,U),
                        implies(U,W)))),
            implies(X,W))) :-
        X = f(plus(plus(a,b),plus(c,zero))),
        Y = f(times(times(a,b),plus(c,d))),
        Z = f(reverse(append(append(a,b),[]))),
        U = equal(plus(a,b),boyer_difference(x,y)),
        W = lessp(remainder(a,b),boyer_member(a,length(b))).
*/
tautologyT(Wff) :-
%        write('rewriting...'),nl,
        rewriteT(Wff,NewWff),
%        write('proving...'),nl,
        tautologyT(NewWff,[],[]).
tautology(A) :- tautologyT(A), writeq(tautologyT1(A)),nl. %%%%%%%%%%%%%%%%%%%%%%%

tautologyT(Wff,Tlist,Flist) :-
        (truepT(Wff,Tlist) -> true
        ;falsepT(Wff,Flist) -> fail
        ;Wff = if(If,Then,Else) ->
		(truepT(If,Tlist) -> tautologyT(Then,Tlist,Flist)
		;falsepT(If,Flist) -> tautologyT(Else,Tlist,Flist)
		;tautologyT(Then,[If|Tlist],Flist),	% both must hold
		 tautologyT(Else,Tlist,[If|Flist])
                )
        ),!.
tautology(A,B,C) :- tautologyT(A,B,C), writeq(tautologyT1(A,B,C)),nl. %%%%%%%%%%%%%%%%%%%%%%%

rewriteT(Atom,Atom) :-
        atomic(Atom),!.
rewriteT(Old,New) :-
        functor(Old,F,N),
        functor(Mid,F,N),
        rewrite_argsT(N,Old,Mid),
        ( equal(Mid,Next),        % should be ->, but is compiler smart
          rewriteT(Next,New)       % enough to generate cut for -> ?
        ; New=Mid
        ),!.
rewrite(A,B) :- rewriteT(A,B), writeq(rewrite1(A,B)),nl. %%%%%%%

rewrite_argsT(0,_,_) :- !.
rewrite_argsT(N,Old,Mid) :- 
        arg(N,Old,OldArg),
        arg(N,Mid,MidArg),
        rewriteT(OldArg,MidArg),
        N1 is N-1,
        rewrite_argsT(N1,Old,Mid).
rewrite_args(A,B,C) :- rewrite_argsT(A,B,C), writeq(rewrite_argsT1(A,B,C)),nl. %%%%%%%%%%%%%%%%%%%%%%%

truepT(t,_) :- !.
truepT(Wff,Tlist) :- boyer_memberT(Wff,Tlist).
truep(A,B) :- truepT(A,B), writeq(truep1(A,B)),nl. %%%%%%%

falsepT(f,_) :- !.
falsepT(Wff,Flist) :- boyer_memberT(Wff,Flist).
falsep(A,B) :- falsepT(A,B), writeq(falsep1(A,B)),nl. %%%%%%%

boyer_memberT(X,[X|_]) :- !.
boyer_memberT(X,[_|T]) :- boyer_memberT(X,T).
boyer_member(A,B) :- boyer_memberT(A,B), writeq(boyer_member1(A,B)),nl. %%%%%%%


equalT(  and(P,Q),
        if(P,if(Q,t,f),f)
        ).
equalT(  append(append(X,Y),Z),
        append(X,append(Y,Z))
        ).
equalT(  assignment(X,append(A,B)),
        if(assignedp(X,A),
           assignment(X,A),
           assignment(X,B))
        ).
equalT(  assume_false(Var,Alist),
        cons(cons(Var,f),Alist)
        ).
equalT(  assume_true(Var,Alist),
        cons(cons(Var,t),Alist)
        ).
equalT(  boolean(X),
        or(equal(X,t),equal(X,f))
        ).
equalT(  car(gopher(X)),
        if(listp(X),
        car(flatten(X)),
        zero)
        ).
equalT(  compile(Form),
        reverse(codegen(optimize(Form),[]))
        ).
equalT(  count_list(Z,sort_lp(X,Y)),
        plus(count_list(Z,X),
             count_list(Z,Y))
        ).
equalT(  countps_(L,Pred),
        countps_loop(L,Pred,zero)
        ).
equalT(  boyer_difference(A,B),
        C
        ) :- boyer_differenceT(A,B,C).
equalT(  divides(X,Y),
        zerop(remainder(Y,X))
        ).
equalT(  dsort(X),
        sort2(X)
        ).
equalT(  eqp(X,Y),
        equal(fix(X),fix(Y))
        ).
equalT(  equal(A,B),
        C
        ) :- eqT(A,B,C).
equalT(  even1(X),
        if(zerop(X),t,odd(decr(X)))
        ).
equalT(  exec(append(X,Y),Pds,Envrn),
        exec(Y,exec(X,Pds,Envrn),Envrn)
        ).
equalT(  exp(A,B),
        C
        ) :- expT(A,B,C).
equalT(  fact_(I),
        fact_loop(I,1)
        ).
equalT(  falsify(X),
        falsify1(normalize(X),[])
        ).
equalT(  fix(X),
        if(numberp(X),X,zero)
        ).
equalT(  flatten(cdr(gopher(X))),
        if(listp(X),
           cdr(flatten(X)),
           cons(zero,[]))
        ).
equalT(  gcd(A,B),
        C
        ) :- gcdT(A,B,C).
equalT(  get(J,set(I,Val,Mem)),
        if(eqp(J,I),Val,get(J,Mem))
        ).
equalT(  greatereqp(X,Y),
        not(lessp(X,Y))
        ).
equalT(  greatereqpr(X,Y),
        not(lessp(X,Y))
        ).
equalT(  greaterp(X,Y),
        lessp(Y,X)
        ).
equalT(  if(if(A,B,C),D,E),
        if(A,if(B,D,E),if(C,D,E))
        ).
equalT(  iff(X,Y),
        and(implies(X,Y),implies(Y,X))
        ).
equalT(  implies(P,Q),
        if(P,if(Q,t,f),t)
        ).
equalT(  last(append(A,B)),
        if(listp(B),
           last(B),
           if(listp(A),
              cons(car(last(A))),
              B))
        ).
equalT(  length(A),
        B
        ) :- mylengthT(A,B).
equalT(        lesseqp(X,Y),
        not(lessp(Y,X))
        ).
equalT(  lessp(A,B),
        C
        ) :- lesspT(A,B,C).
equalT(  listp(gopher(X)),
        listp(X)
        ).
equalT(  mc_flatten(X,Y),
        append(flatten(X),Y)
        ).
equalT(  meaning(A,B),
        C
        ) :- meaningT(A,B,C).
equalT(  boyer_member(A,B),
        C
        ) :- myboyer_memberT(A,B,C).
equalT(  not(P),
        if(P,f,t)
        ).
equalT(  nth(A,B),
        C
        ) :- nthT(A,B,C).
equalT(  numberp(greatest_factor(X,Y)),
        not(and(or(zerop(Y),equal(Y,1)),
                not(numberp(X))))            
        ).
equalT(  or(P,Q),
        if(P,t,if(Q,t,f),f)
        ).
equalT(  plus(A,B),
        C
        ) :- plusT(A,B,C).
equalT(  power_eval(A,B),
        C
        ) :- power_evalT(A,B,C).
equalT(  prime(X),
        and(not(zerop(X)),
            and(not(equal(X,add1(zero))),
                prime1(X,decr(X))))
        ).
equalT(  prime_list(append(X,Y)),
        and(prime_list(X),prime_list(Y))
        ).
equalT(  quotient(A,B),
        C
        ) :- quotientT(A,B,C).
equalT(  remainder(A,B),
        C
        ) :- remainderT(A,B,C).
equalT(  reverse_(X),
        reverse_loop(X,[])
        ).
equalT(  reverse(append(A,B)),
        append(reverse(B),reverse(A))
        ).
equalT(  reverse_loop(A,B),
        C
        ) :- reverse_loopT(A,B,C).
equalT(  samefringe(X,Y),
        equal(flatten(X),flatten(Y))
        ).
equalT(  sigma(zero,I),
        quotient(times(I,add1(I)),2)
        ).
equalT(  sort2(delete(X,L)),
        delete(X,sort2(L))
        ).
equalT(  tautology_checker(X),
        tautologyp(normalize(X),[])
        ).
equalT(  times(A,B),
        C
        ) :- timesT(A,B,C).
equalT(  times_list(append(X,Y)),
        times(times_list(X),times_list(Y))
        ).
equalT(  value(normalize(X),A),
        value(X,A)
        ).
equalT(  zerop(X),
        or(equal(X,zero),not(numberp(X)))
        ).
equal(A,B) :- equalT(A,B), writeq(equal1(A,B)),nl. %%%%%%%

boyer_differenceT(X, X, zero) :- !.
boyer_differenceT(plus(X,Y), X, fix(Y)) :- !.
boyer_differenceT(plus(Y,X), X, fix(Y)) :- !.
boyer_differenceT(plus(X,Y), plus(X,Z), boyer_difference(Y,Z)) :- !.
boyer_differenceT(plus(B,plus(A,C)), A, plus(B,C)) :- !.
boyer_differenceT(add1(plus(Y,Z)), Z, add1(Y)) :- !.
boyer_differenceT(add1(add1(X)), 2, fix(X)).
boyer_difference(A,B,C) :- boyer_differenceT(A,B,C), writeq(boyer_differenceT1(A,B,C)),nl. %%%%%%%%%%%%%%%%%%%%%%%

eqT(plus(A,B), zero, and(zerop(A),zerop(B))) :- !.
eqT(plus(A,B), plus(A,C), equal(fix(B),fix(C))) :- !.
eqT(zero, boyer_difference(X,Y),not(lessp(Y,X))) :- !.
eqT(X, boyer_difference(X,Y),and(numberp(X),
                          and(or(equal(X,zero),
                                 zerop(Y))))) :- !.
eqT(times(X,Y), zero, or(zerop(X),zerop(Y))) :- !.
eqT(append(A,B), append(A,C), equal(B,C)) :- !.
eqT(flatten(X), cons(Y,[]), and(nlistp(X),equal(X,Y))) :- !.
eqT(greatest_factor(X,Y),zero, and(or(zerop(Y),equal(Y,1)),
                                     equal(X,zero))) :- !.
eqT(greatest_factor(X,_),1, equal(X,1)) :- !.
eqT(Z, times(W,Z), and(numberp(Z),
                      or(equal(Z,zero),
                         equal(W,1)))) :- !.
eqT(X, times(X,Y), or(equal(X,zero),
                     and(numberp(X),equal(Y,1)))) :- !.
eqT(times(A,B), 1, and(not(equal(A,zero)),
                      and(not(equal(B,zero)),
                          and(numberp(A),
                              and(numberp(B),
                                  and(equal(decr(A),zero),
                                      equal(decr(B),zero))))))) :- !.
eqT(boyer_difference(X,Y), boyer_difference(Z,Y),if(lessp(X,Y),
                                       not(lessp(Y,Z)),
                                       if(lessp(Z,Y),
                                          not(lessp(Y,X)),
                                          equal(fix(X),fix(Z))))) :- !.
eqT(lessp(X,Y), Z, if(lessp(X,Y),
                     equal(t,Z),
                     equal(f,Z))).
eq(A,B,C) :- eqT(A,B,C), writeq(eqT1(A,B,C)),nl. %%%%%%%%%%%%%%%%%%%%%%%

expT(I, plus(J,K), times(exp(I,J),exp(I,K))) :- !.
expT(I, times(J,K), exp(exp(I,J),K)).
exp(A,B,C) :- expT(A,B,C), writeq(exp1(A,B,C)),nl. %%%%%%%%%%%%%%%%%%%%%

gcdT(X, Y, gcd(Y,X)) :- !.
gcdT(times(X,Z), times(Y,Z), times(Z,gcd(X,Y))).
gcd(A,B,C) :- gcdT(A,B,C), writeq(gcd1(A,B,C)),nl. %%%%%%%%%%%%%%%%%%%%%%

mylengthT(reverse(X),length(X)).
mylengthT(cons(_,cons(_,cons(_,cons(_,cons(_,cons(_,X7)))))),
         plus(6,length(X7))).
mylength(A,B) :- mylengthT(A,B), writeq(mylength1(A,B)),nl. %%%%%%%

lesspT(remainder(_,Y), Y, not(zerop(Y))) :- !.
lesspT(quotient(I,J), I, and(not(zerop(I)),
                            or(zerop(J),
                               not(equal(J,1))))) :- !.
lesspT(remainder(X,Y), X, and(not(zerop(Y)),
                             and(not(zerop(X)),
                                 not(lessp(X,Y))))) :- !.
lesspT(plus(X,Y), plus(X,Z), lessp(Y,Z)) :- !.
lesspT(times(X,Z), times(Y,Z), and(not(zerop(Z)),
                                  lessp(X,Y))) :- !.
lesspT(Y, plus(X,Y), not(zerop(X))) :- !.
lesspT(length(delete(X,L)), length(L), boyer_member(X,L)).
lessp(A,B,C) :- lesspT(A,B,C), writeq(lessp1(A,B,C)),nl. %%%%%%%%%%%%%%%


meaningT(plus_tree(append(X,Y)),A,
        plus(meaning(plus_tree(X),A),
             meaning(plus_tree(Y),A))) :- !.
meaningT(plus_tree(plus_fringe(X)),A,
        fix(meaning(X,A))) :- !.
meaningT(plus_tree(delete(X,Y)),A,
        if(boyer_member(X,Y),
           boyer_difference(meaning(plus_tree(Y),A),
                      meaning(X,A)),
           meaning(plus_tree(Y),A))).
meaning(A,B,C) :- meaningT(A,B,C), writeq(meaning1(A,B,C)),nl. %%%%%%%%%%%%%%%

myboyer_memberT(X,append(A,B),or(boyer_member(X,A),boyer_member(X,B))) :- !.
myboyer_memberT(X,reverse(Y),boyer_member(X,Y)) :- !.
myboyer_memberT(A,intersect(B,C),and(boyer_member(A,B),boyer_member(A,C))).
myboyer_member(A,B,C) :- myboyer_memberT(A,B,C), writeq(myboyer_member1(A,B,C)),nl. %%%%%%%%

nthT(zero,_,zero).
nthT([],I,if(zerop(I),[],zero)).
nthT(append(A,B),I,append(nth(A,I),nth(B,boyer_difference(I,length(A))))).
nth(A,B,C) :- nthT(A,B,C), writeq(nth1(A,B,C)),nl. %%%%%%%%

plusT(plus(X,Y),Z,
     plus(X,plus(Y,Z))) :- !.
plusT(remainder(X,Y),
     times(Y,quotient(X,Y)),
     fix(X)) :- !.
plusT(X,add1(Y),
     if(numberp(Y),
        add1(plus(X,Y)),
        add1(X))).
plus(A,B,C) :- plusT(A,B,C), writeq(plus1(A,B,C)),nl. %%%%%%%%

power_evalT(big_plus1(L,I,Base),Base,
           plus(power_eval(L,Base),I)) :- !.
power_evalT(power_rep(I,Base),Base,
           fix(I)) :- !.
power_evalT(big_plus(X,Y,I,Base),Base,
           plus(I,plus(power_eval(X,Base),
                       power_eval(Y,Base)))) :- !.
power_evalT(big_plus(power_rep(I,Base),
                    power_rep(J,Base),
                    zero,
                    Base),
           Base,
           plus(I,J)).
power_eval(A,B,C) :- power_evalT(A,B,C), writeq(power_eval1(A,B,C)),nl. %%%%%%%%

quotientT(plus(X,plus(X,Y)),2,plus(X,quotient(Y,2))).
quotientT(times(Y,X),Y,if(zerop(Y),zero,fix(X))).
quotient(A,B,C) :- quotientT(A,B,C), writeq(quotient1(A,B,C)),nl.

remainderT(_,         1,zero) :- !.
remainderT(X,         X,zero) :- !.
remainderT(times(_,Z),Z,zero) :- !.
remainderT(times(Y,_),Y,zero).
remainder(A,B,C) :- remainderT(A,B,C), writeq(remainder1(A,B,C)),nl.

reverse_loopT(X,Y,  append(reverse(X),Y)) :- !.
reverse_loopT(X,[], reverse(X)          ).
reverse_loop(A,B,C) :- reverse_loopT(A,B,C), writeq(reverse_loop1(A,B,C)),nl.

timesT(X,         plus(Y,Z),      plus(times(X,Y),times(X,Z))      ) :- !.
timesT(times(X,Y),Z,              times(X,times(Y,Z))              ) :- !.
timesT(X,         boyer_difference(C,W),boyer_difference(times(C,X),times(W,X))) :- !.
timesT(X,         add1(Y),        if(numberp(Y),
                                    plus(X,times(X,Y)),
                                    fix(X))                       ).
times(A,B,C) :- timesT(A,B,C), writeq(times1(A,B,C)),nl.
