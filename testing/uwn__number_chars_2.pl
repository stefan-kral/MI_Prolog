% -*- prolog -*-
:- use_module(library(lists)).
:- set_prolog_flag(double_quotes,chars).

:- use_module(library(termio)).

:- catch(read_from_chars("number_chars(1E1,_).",_),           /* #30 */
   	 error(E,_),true)           ->write(e=E),nl, subsumes_term(syntax_error(_),E). % !!! right now: => system_error!

% section 1
:-  1=1 , number_chars(1.2,"1.2")     ->                           true.
:-  2=2 , number_chars(1.0e9,"1.0E9") ->                           true.
:-  3=3 , number_chars(1,"01")        ->                           true.
:- 18=18, number_chars(N," 1")        ->                         N == 1.
:- 19=19, number_chars(N,"\n1")       ->                         N == 1.
:- 20=20, number_chars(N," 0'a")      ->                       N == 0'a.
:- 21=21, number_chars(N,"- 1")       ->                        N == -1.
:- 22=22, number_chars(N,"/**/1")     ->                         N == 1.
:- 23=23, number_chars(N,"%\n1")      ->                         N == 1.
:- 28=28, number_chars(N,"0x1")       ->                         N == 1.
:- 31=31, number_chars( 1,[C])        ->                       C == '1'.
x.
:- 35=35, number_chars(10,[C,D])      ->             C == '1', D == '0'.

:- 47=47, \+ number_chars(  1,['.'|_]).
:- 32=32, \+ number_chars(  1,[C,D]).
:- 33=33, \+ number_chars(  1,[C,C]).
:- 34=34, \+ number_chars(  0,[C,C]).
:- 36=36, \+ number_chars(100,[C,D]).

:- 10=10, catch(number_chars(N,[X]),error(E,_),true)
   ->                                          E == instantiation_error.
:- 11=11, catch(number_chars(N,['0'|_]),error(E,_),true)
   ->                                          E == instantiation_error.
:- 37=37, catch(number_chars(N,[_|2]),error(E,_),true)        /* #37 */
   -> member(X,[instantiation_error,type_error(list,[_|2])]),
                                                     subsumes_term(X,E).
:- catch(number_chars(N,[1|_]),error(E,_),true)               /* #38 */
   ->   member(X,[instantiation_error,type_error(character,1)]), X == E.
xxx.
:- catch((L = ['1'|L],number_chars(N,L)),error(E,_),true)     /* #46 */
   ->                                subsumes_term(occurs_check(_,_),E).
:- 4=4,   catch(number_chars(1,"a"),error(E,_),true)
   ->                                  subsumes_term(syntax_error(_),E).
:- 5=5,   catch(number_chars(1,""),error(E,_),true)
   ->                                  subsumes_term(syntax_error(_),E).
xxxx.
:- 15=15, catch(number_chars(N,[]),error(E,_),true)
   ->                                  subsumes_term(syntax_error(_),E).
:- 16=16, catch(number_chars(N,"3 "),error(E,_),true)
   ->                                  subsumes_term(syntax_error(_),E).
:- 17=17, catch(number_chars(N,"3."),error(E,_),true)
   ->                                  subsumes_term(syntax_error(_),E).
:- 24=24, catch(number_chars(N,"-/**/1"),error(E,_),true)
   ->                                  subsumes_term(syntax_error(_),E).
:- 25=25, catch(number_chars(N,"1e1"),error(E,_),true)
   ->                                  subsumes_term(syntax_error(_),E).
xxx.
:- 26=26, catch(number_chars(N,"1.0e"),error(E,_),true)
   ->                                  subsumes_term(syntax_error(_),E).
:- 27=27, catch(number_chars(N,"1.0ee"),error(E,_),true)
   ->                                  subsumes_term(syntax_error(_),E).
:- 29=29, catch(number_chars(N,"0X1"),error(E,_),true)
   ->                                  subsumes_term(syntax_error(_),E).
:- 48=48, catch(number_chars(N,"+1"),error(E,_),true)
   ->                                  subsumes_term(syntax_error(_),E).
:- 49=49, catch(number_chars(N,"+ 1"),error(E,_),true)
   ->                                  subsumes_term(syntax_error(_),E).
:- 50=50, catch(number_chars(N,"'+'1"),error(E,_),true)
   ->                                  subsumes_term(syntax_error(_),E).
:- 6=6,   catch(number_chars(1,[[]]),error(E,_),true)
   ->                                     E == type_error(character,[]).
:- 7=7,   catch(number_chars(1,[' ',[]]),error(E,_),true)
   ->                                     E == type_error(character,[]).
xx.

:- 8=8,   catch(number_chars(1,[0]),error(E,_),true)
   ->                                      E == type_error(character,0).
:- 9=9,   catch(number_chars(1,[_,[]]),error(E,_),true)
   ->                                     E == type_error(character,[]).
:- 14=14, catch(number_chars(N,[49]),error(E,_),true)
   ->                                     E == type_error(character,49).
x.
:- 51=51, catch(number_chars(N,['11']),error(E,_),true)
   ->                                   E == type_error(character,'11').
:- 52=52, catch(number_chars(N,['1.1']),error(E,_),true)
   ->                                  E == type_error(character,'1.1').
:- 44=44, catch(number_chars(1,[[]|_]),error(E,_),true)
   ->                                     E == type_error(character,[]).
:- catch(number_chars(V,[1|2]),error(E,_),true)               /* #39 */
   -> member(X,[type_error(character,1),type_error(list,[1|2])]),
								 X == E.
:- catch(number_chars(1,1),error(E,_),true)                   /* #41 */
   -> member(T,[character,list]),                  E == type_error(T,1).
x.
:- 45=45, catch(number_chars(1,[[]|2]),error(E,_),true)
   -> member(X,[type_error(character,[]),type_error(list,[[]|2])]), E == X.
:- 12=12, catch(number_chars(N,'1'),error(E,_),true)
   ->                                         E == type_error(list,'1').
:- 13=13, catch(number_chars(N,[a|a]),error(E,_),true)
   ->                                       E == type_error(list,[a|a]).
:- 42=42, catch(number_chars(1,[a|2]),error(E,_),true)
   ->                                       E == type_error(list,[a|2]).
:- 43=43, catch(number_chars(1,[_|2]),error(E,_),true)
   ->                           subsumes_term(type_error(list,[_|2]),E).
:- 40=40, catch(number_chars([],1),error(E,_),true)           /* #40 */
   -> member(T-V,[list-1,number-[]]),              E == type_error(T,V).
:- catch(number_chars(1+1,['2']),error(E,_),true)             /* #53 */
   ->                                       E == type_error(number,1+1).

% --
