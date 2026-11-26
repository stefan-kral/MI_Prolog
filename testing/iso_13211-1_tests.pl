% -*- prolog -*-

% 8.2.1  (=)/2 -- Prolog unify
:- 1 = 1.
:- X = 1                                                      -> X == 1.
:- X = Y                                                      -> X == Y.
:- _ = _.
:- X = Y, X = abc                                 -> X == abc, Y == abc.
:- f(X,def) = f(def,Y)                            -> X == def, Y == def.
:- \+ 1 = 2.
:- \+ 1 = 1.0.
:- \+ g(X) = f(f(X)).
:- \+ f(X,1) = f(a(X)).
:- \+ f(X,Y,X) = f(a(X),a(Y),Y,2).

% 8.2.2  unify_with_occurs_check/2 -- unify

:- unify_with_occurs_check(1,1).
:- unify_with_occurs_check(X,1)                               -> X == 1.
:- unify_with_occurs_check(X,Y)                               -> X == Y.
:- unify_with_occurs_check(_,_).
:- unify_with_occurs_check(X,Y), unify_with_occurs_check(X,abc)
   ->                                                X == abc, Y == abc.
:- unify_with_occurs_check(f(X,def), f(def,Y))    -> X == def, Y == def.

:- \+ unify_with_occurs_check(1, 2).
:- \+ unify_with_occurs_check(1, 1.0).

:- \+ unify_with_occurs_check(g(X),
			      f(f(X))).

:- \+ unify_with_occurs_check(f(X,1),
			      f(a(X))).

:- \+ unify_with_occurs_check(f(X,Y,X),
			      f(a(X),a(y),Y,2)).

:- \+ unify_with_occurs_check(X,
			      a(X)).

:- \+ unify_with_occurs_check(f(  X ,1),
			      f(a(X),2)).

:- \+ unify_with_occurs_check(f(1,  X ,1),
			      f(2,a(X),2)).

:- \+ unify_with_occurs_check(f(1,  X ),
			      f(2,a(X))).

:- \+ unify_with_occurs_check(f(  X ,  Y ,X,1),
			      f(a(X),a(Y),Y,2)).

% 8.2.3  (\=)/2 -- not Prolog unifiable
%...

% 8.3.1  var/1
:- \+ var(foo).
:- var(Foo).
:- \+ (foo=Foo, var(Foo)).
:- var(_).

% 8.3.2  atom/1
:- atom(atom).
:- atom('string').
:- \+ atom(a(b)).
:- \+ atom(Var).
:- atom([]).
:- \+ atom(6).
:- \+ atom(3.3).

% 8.3.3  integer/1
:- integer(3).
:- integer(-3).
:- \+ integer(3.3).
:- \+ integer(X).
:- \+ integer(atom).

% 8.3.4  float/1
:- float(3.3).
:- float(-3.3).
:- \+ float(3).
:- \+ float(atom).
:- \+ float(X).

% 8.3.5  atomic/1
:- atomic(atom).
:- \+ atomic(a(b)).
:- \+ atomic(Var).
:- atomic(6).
:- atomic(3.3).

% 8.3.6  compound/1
:- \+ compound(33.3).
:- \+ compound(-33.3).
:- compound(-a).
:- \+ compound(_).
:- \+ compound(a).
:- compound(a(b)).
:- \+ compound([]).
:- compound([a]).

% 8.3.7  nonvar/1
:- nonvar(33.3).
:- nonvar(foo).
:- \+ nonvar(Foo).
:- foo = Foo, nonvar(Foo).
:- \+ nonvar(_).
:- nonvar(a(b)).

% 8.3.8  number/1
:- number(3).
:- number(3.3).
:- number(-3).
:- \+ number(a).
:- \+ number(X).

% 8.4.1  (@<)/2, (@=<)/2, (==)/2, (\==)/2, (@>=)/2, (@>)/2
:- 1.0 @=< 1.
:- 1.0 @< 1.
:- \+ '\\=='(1, 1).
:- aardvark @=< zebra.
:- short @=< short.
:- short @=< shorter.
:- \+ short @>= shorter.
:- \+ foo(a,b) @< north(a).
:- foo(b) @> foo(a).
:- foo(a,X) @< foo(b,Y).
:- X @=< X.
:- X == X.
:- \+ X == Y.
:- _ \== _.
:- \+ _ == _.


% 8.5.1  functor/3
:- functor(foo(a,b,c),foo,3).
:- functor(foo(a,b,c),X,Y)                          -> X == foo, Y == 3.
:- functor(X,foo,3)                      -> subsumes_term(foo(_,_,_),X).
:- functor(X,foo,0)                                         -> X == foo.
:- functor(mats(A,B),A,B)                          -> A == mats, B == 2.
:- \+ functor(foo(a),foo,2).
:- \+ functor(foo(a),fo,1).
:- functor(1,X,Y)                                     -> X == 1, Y == 0.
:- functor([_|_],'.',2).
:- functor([],[],0).
:- catch(functor(X,Y,3),
	 error(E,_),true)                   -> E == instantiation_error.
:- catch(functor(X,foo,N),
	 error(E,_),true)                   -> E == instantiation_error.
:- catch(functor(X,foo,a),
	 error(E,_),true)                 -> E == type_error(integer,a).
:- catch(functor(F,1.5,1),error(E,_),true) -> E == type_error(atom,1.5).
:- catch(functor(F,foo(a),1),
	 error(E,_),true)             -> E == type_error(atomic,foo(a)).
:- catch((current_prolog_flag(max_arity,A), X is A+1, functor(T,foo,X)),
	 error(E,_),true)       -> E == representation_error(max_arity).
:- catch((Minus_1 is 0 - 1,functor(F,foo,Minus_1)),
	 error(E,_),true)   -> E == domain_error(not_less_than_zero,-1).

% 8.5.2  arg/3
:- arg(1, foo(a,b), a).
:- arg(1, foo(a,b), X)                                        -> X == a.
:- arg(1, foo(X,b), Y)                                        -> X == Y.
:- \+ arg(1, foo(a,b), b).
:- \+ arg(0, foo(a,b), foo).
:- \+ arg(3, foo(3,4), N).
:- catch(arg(X,foo(a,b),a),error(E,_),true) -> E == instantiation_error.
:- catch(arg(1,X,a),error(E,_),true)        -> E == instantiation_error.
:- catch(arg(0,atom,A),error(E,_),true)
   ->                                    E == type_error(compound,atom).
:- catch(arg(0,3,A),error(E,_),true)     -> E == type_error(compound,3).
:- catch(arg(1,foo(X),u(X)),error(E,_),true)
   ->                                subsumes_term(occurs_check(_,_),E).

% 8.5.3  (=..)/2 -- "univ"
:- foo(a,b) =.. [foo,a,b].
:-        X =.. [foo,a,b]                              -> X == foo(a,b).
:- foo(a,b) =.. L                                     -> L == [foo,a,b].
:- foo(X,b) =.. [foo,a,Y]                             -> X == a, Y == b.
:- 1 =.. [1].
:- \+ foo(a,b) =.. [foo,b,a].
:- catch(X =.. Y,error(E,_),true)           -> E == instantiation_error.
:- catch(X =.. [foo,a|Y],error(E,_),true)   -> E == instantiation_error.
:- catch(X =.. [foo|bar],error(E,_),true)
   ->                                   E == type_error(list,[foo|bar]).
:- catch(X =.. [Foo,bar],error(E,_),true)   -> E == instantiation_error.
:- catch(X =.. [3,1],error(E,_),true)        -> E == type_error(atom,3).
:- catch(X =.. [1.1,foo],error(E,_),true)  -> E == type_error(atom,1.1).
:- catch(X =.. [a(b),1],error(E,_),true)  -> E == type_error(atom,a(b)).
:- catch(X =.. 4,error(E,_),true)            -> E == type_error(list,4).

% 8.5.4  copy_term/2
:- copy_term(X,Y).
:- copy_term(X,3)                                    -> var(X), X \== 3.
:- copy_term(3,X)                                             -> X == 3.
:- copy_term(_,a).
:- copy_term(a+X, X+b)                                        -> X == a.
:- \+ copy_term(a,b).
:- \+ (copy_term(a+X, X+b), copy_term(a+X,X+b)).

% 8.6.1  (is)/2 -- evaluate expression
:- 'is'(Result, 3+11.0)                               -> Result == 14.0.
:- X = 1+2, Y is X * 3                              -> X == 1+2, Y == 9.
:- 'is'(3, 3).
:- \+ 'is'(3, 3.0).
:- \+ 'is'(foo, 77).
:- catch('is'(77,N),error(E,_),true)        -> E == instantiation_error.

% 8.7.1  (<)/2, (=<)/2, (=:=)/2, (=\=)/2, (>=)/2, (>)/2
:- \+ 0 =:= 1.
:- 0 =\= 1.
:- 0 < 1.
:- \+ 0 > 1.
:- \+ 0 >= 1.
:- 0 =< 1.
:- 1.0 =:= 1.
:- \+ 1.0 =\= 1.
:- \+ 1.0 < 1.
:- \+ 1.0 > 1.
:- 1.0 >= 1.
:- 1.0 =< 1.
:- 3*2 =:= 7-1.
:- \+ 3*2 =\= 7-1.
:- \+ 3*2  <  7-1.
:- \+ 3*2  >  7-1.
:-    3*2 =<  7-1.
:-    3*2  >= 7-1.
:- catch(X =:= 5,error(E,_),true)           -> E == instantiation_error.
:- catch(X =\= 5,error(E,_),true)           -> E == instantiation_error.
:- catch(X  <  5,error(E,_),true)           -> E == instantiation_error.
:- catch(X  >  5,error(E,_),true)           -> E == instantiation_error.
:- catch(X  >= 5,error(E,_),true)           -> E == instantiation_error.
:- catch(X =<  5,error(E,_),true)           -> E == instantiation_error.


% 8.10.1  findall/3
:- findall(X, (X=1;X=2), S)                       -> var(X), S == [1,2].
:- findall(X+Y, (X=1), S)     -> var(X), var(Y), subsumes_term([1+_],S).
:- findall(X, (X=1;X=1), S)                       -> var(X), S == [1,1].
:- \+ findall(X, (X=2;X=1), [1,2]).
:- findall(X, (X=1;X=2), [X,Y])                       -> X == 1, Y == 2.
:- catch(findall(X,Goal,S),error(E,_),true) -> E == instantiation_error.
:- catch(findall(X,4,S),error(E,_),true) -> E == type_error(callable,4).

% 8.15.1  (\+)/1 -- not provable
:- \+ \+ true.
:- \+ \+ !.
:- \+ (!,fail).
:- findall(X, ((X=1 ; X=2), \+ (!,fail)), Xs)    -> var(X), Xs == [1,2].
:- \+ (4 = 5).
:- catch(\+ 3,error(E,_),true)           -> E == type_error(callable,3).
:- catch(\+ X,error(E,_),true)              -> E == instantiation_error.
    
% 8.15.2  once/1
:- findall(t, once(!), Xs)                                 -> Xs == [t].
:- findall(X, (once(!), (X=1;X=2)), Xs)          -> var(X), Xs == [1,2].
:- findall(t, once(repeat), Xs)                            -> Xs == [t].
:- findall(t, once(fail), Xs)                               -> Xs == [].

% 8.15.3  repeat/0
:- findall(t, (repeat,!,fail), Xs)                          -> Xs == [].

%sk
:- findall(X, ((X=1;X=2), findall(t,!,_)), Xs)           -> Xs == [1,2].

% 8.15.4  false/0



% 8.16.1  atom_length/2
:- atom_length('enchanted evening', N)                       -> N == 17.
:- atom_length('enchanted\
 evening',N)                                                 -> N == 17.
:- atom_length('', N)                                         -> N == 0.
:- \+ atom_length('scarlet', 5).
:- catch(atom_length(Atom,4),error(E,_),true)
   ->                                          E == instantiation_error.
:- catch(atom_length(1.23,4),error(E,_),true)
   ->                                       E == type_error(atom, 1.23).
:- catch(atom_length(atom,'4'),error(E,_),true)
   ->                                      E == type_error(integer,'4').

% 8.16.2  atom_concat/3
:- atom_concat('hello', ' world', S)              -> S == 'hello world'.
:- atom_concat(T, ' world', 'small world')              -> T == 'small'.
:- \+ atom_concat('hello', ' world', 'small world').
:- findall(T1-T2, atom_concat(T1,T2,'hello'), Xs)
   ->             Xs == [''-hello,h-ello,he-llo,hel-lo,hell-o,hello-''].
:- catch(atom_concat(small,V2,V4),error(E,_),true)
   ->                                          E == instantiation_error.

% 8.16.3  sub_atom/5

% 8.16.4  atom_chars/2
:- atom_chars('',L)                                          -> L == [].
:- atom_chars([],L)                                        -> L == "[]".
:- atom_chars('''',L)                                       -> L == "'".
:- atom_chars('North',['N'|X])                           -> X == "orth".
:- atom_chars(ant,L)                                      -> L == "ant".
:- atom_chars(Str,"sop")                                  -> Str == sop.

:- \+ atom_chars(soap,"sop").
:- catch(atom_chars(X,Y),error(E,_),true)   -> E == instantiation_error.


% 8.16.5  atom_codes/2
:- atom_codes('',L)                                          -> L == [].
:- atom_codes([],L)                                   -> L == [0'[,0']].
:- atom_codes('''',L)                                    -> L == [0'''].

:- atom_codes('North',[0'N|X])                -> X == [0'o,0'r,0't,0'h].
:- atom_codes(ant,L)                              -> L == [0'a,0'n,0't].
:- atom_codes(Str,[0's,0'o,0'p])                          -> Str == sop.

:- \+ atom_codes(soap,[0's,0'o,0'p]).
:- catch(atom_codes(X,Y),error(E,_),true)   -> E == instantiation_error.

% 8.16.6  char_code/2
:- char_code(a,X)                                            -> X == 97.
:- char_code(X,99)                                            -> X == c.
:- char_code(X,0'c)                                           -> X == c.
:- catch(char_code(ab,_),error(E,_),true)
   ->                                     E == type_error(character,ab).
:- catch(char_code(C,I),error(E,_),true)    -> E == instantiation_error.

% 8.16.7  number_chars/2
% 8.16.8  number_codes/2

% 8.17.1  set_prolog_flag/2
% 8.17.2  current_prolog_flag/2
% 8.17.3  halt/0
% 8.17.4  halt/1
