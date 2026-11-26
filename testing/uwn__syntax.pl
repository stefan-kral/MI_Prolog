%

% cf. https://www.complang.tuwien.ac.at/ulrich/iso-prolog/conformity_testing


:- compound(+1)                                               /* #65 */.
:- compound(+ 1)                                              /* #66 */.

:- use_module(library(termio)).

:- catch(read_from_chars("var(a:-b).",_),error(E,_),true)     /* #75 */
   ->                                  subsumes_term(syntax_error(_),E).

:- catch(read_from_chars(":- = :- .",_),error(E,_),true)      /* #76 */
   ->                                  subsumes_term(syntax_error(_),E).

:- catch(read_from_chars("- = - .",_),error(E,_),true)        /* #77 */
   ->                                  subsumes_term(syntax_error(_),E).

:- catch(read_from_chars("* = * .",_),error(E,_),true)        /* #78 */
   ->                                  subsumes_term(syntax_error(_),E).

:- {- - c}={-(-(c))}                                          /* #81 */.

:- {1} = {}(1) 						      /* #95 */.

:- write_canonical_to_chars(X,{1})            -> X == "{}(1)" /* #96 */.
:- '[]'(1) = [ ](X)                                 -> X == 1 /* #97 */.

:- catch(read_from_chars("X = [] (1).",_),                    /* #98 */
	 error(E,_),true)           -> subsumes_term(syntax_error(_),E).

:- catch(op(100,yfy,op),error(E,_),true)                      /* #99 */
   ->             subsumes_term(domain_error(operator_specifier,yfy),E).

:- '''' = '\''                                               /* #100 */.
:- a = '\141\'                                               /* #101 */.

  
:- set_prolog_flag(double_quotes,chars).

:- catch(read_from_chars("a = '\\141'.",_),                  /* #102 */
	 error(E,_),true)           -> subsumes_term(syntax_error(_),E).

:- X = '\141\141'                               -> X == a141 /* #103 */.

:- a = '\x61\'                                               /* #108 */.

:- integer(0'\')                                             /* #114 */.
:- integer(0''')                                             /* #115 */.
:- 0''' = 0'\'                                               /* #116 */.

:- catch(read_from_chars("X = 2'1.",_),error(E,_),true)      /* #121 */
   ->                                  subsumes_term(syntax_error(_),E).

:- X is 16'mod'2                                   -> X == 0 /* #127 */.
:- X is 37'mod'2                                   -> X == 1 /* #128 */.
:- catch(read_from_chars("X is 0'mod'1.",_),error(E,_),true) /* #129 */
   ->                                  subsumes_term(syntax_error(_),E).

:- X is 1'+'1                                      -> X == 2 /* #130 */.

:- X is 1'\
+'1                                                -> X == 2 /* #212 */.

:- X is 0'\
+'1                                                -> X == 1 /* #213 */.

:- X = 0'\
+'/*'. %*/1                                      -> X == 0+1 /* #259 */.

    
:- write_canonical_to_chars(X,'$VAR'(0)) -> X == "'$VAR'(0)" /* #145 */.
:- write_term_to_chars(X,'$VAR'(0),[])     -> X == "$VAR(0)" /* #146 */.

:- writeq_to_chars(X,'$VAR'(0))                  -> X == "A" /* #244 */.
:- writeq_to_chars(X,'$VAR'(-1))        -> X == "'$VAR'(-1)" /* #245 */.
:- writeq_to_chars(X,'$VAR'(-2))        -> X == "'$VAR'(-2)" /* #246 */.
:- writeq_to_chars(X,'$VAR'(x))          -> X == "'$VAR'(x)" /* #247 */.
:- writeq_to_chars(X,'$VAR'('A'))      -> X == "'$VAR'('A')" /* #289 */.

:- 1.0e-323=:=10.0** -323                                    /* #173 */.
:- -1 = -0x1                                                 /* #174 */.
:- T = t(0b1,0o1,0x1)                       -> T == t(1,1,1) /* #175 */.
:- X is 0b1mod 2                                             /* #176 */.

:- X/* /*/=7                                       -> X == 7 /* #186 */.
:- X/*/*/=7                                        -> X == 7 /* #187 */.
:- atom($-)                                                  /* #198 */.
:- atom(-$)                                                  /* #199 */.

:- integer('-'/*.*/1)                                         /* #61 */.
:- atom(-/*.*/-)                                              /* #62 */.

:- [] = '[]'                                                 /* #302 */.

:- atom('.''-''.')                                           /* #165 */.

%:- [(:-)|(:-)]=[:-|:-]                                        /* #68 */.

:- catch(read_from_chars("X=[a|b,c].",_),error(E,_),true)     /* #69 */
   ->                                  subsumes_term(syntax_error(_),E).

:- catch(op(1000,xfy,','),error(E,_),true)                    /* #70 */
   ->                        E == permission_error(modify,operator,',').

%:- catch(op(1001,xfy,','),error(E,_),true)                    /* #71 */
%   ->  member(X,[modify,create]), E == permission_error(X,operator,',').
%      ;                     E == permission_error(create,operator,',')).

:- catch(op(999,xfy,'|'),error(E,_),true)                     /* #72 */
   ->                        E == permission_error(create,operator,'|').
