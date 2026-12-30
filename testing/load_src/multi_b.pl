% loaded by ../regr_multifile.pl, after multi_a.pl
:- multifile p/1.
p(b1).
:- ps([a1,a2,b1]) -> true ; seen(ps).
p(b2) :- r(1).
r(1).
dy(b).
user:hook(b).
