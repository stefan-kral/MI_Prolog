% loaded by ../regr_multifile.pl
:- initialization(note(main)).
:- discontiguous i/1.
i(0).
:- if(true).
:- include('testing/load_src/incl_1').
:- else.
i(no).
:- endif.
i(3).
j(X) :- i(X), X > 2.
