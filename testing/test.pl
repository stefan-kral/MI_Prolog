:- true, false.

:- true.
    
?- member(X,[1,2,3]).

:- X is A.
%8.16.5.4
:- atom_codes('',L), !, De == true, X is A, L == [].

:- prolog:call_det(atom_codes([],L),Det), !, De == true, L == [ 0'[, 0'] ].
:- prolog:call_det(atom_codes([],L),Det), !, Det == true, L == [ 0'[, 0'] ].



:- /* atom_chars(X,Y) shall raise a `instantiation_error` */
   catch(\+ atom_chars(x,Y), error(instantiation_error,_), true).
    
:- x.
    
:- true.
