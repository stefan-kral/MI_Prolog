:- initialization((findall(X, i(X), L), note(L))).
i(1).
:- if(fail).
i(no).
:- endif.
:- include('testing/load_src/incl_2').
k(X) :- j(X).
