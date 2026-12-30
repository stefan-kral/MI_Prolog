% loaded by ../regr_multifile.pl
:- multifile p/1.
:- multifile([m1/1, m2/1]).
:- multifile dy/1.
:- dynamic([dy/1, dz/2]).
p(a1). p(a2).
dy(a).
