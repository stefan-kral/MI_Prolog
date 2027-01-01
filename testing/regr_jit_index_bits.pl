% JIT (2026-12-21): facts whose first-argument variant is just `cc alt'
% are called inline; integer keys in 0..62 with the same code: a bit mask
jb_a(0). jb_a(2). jb_a(62). jb_a(5).
jb_b(1). jb_b(63). jb_b(-1).               % 63, -1: no bit mask
jb_c(1). jb_c(1). jb_c(3).                 % a duplicate: two solutions
jb_d(1). jb_d(x). jb_d(f(_)). jb_d(2).
jb_e(1, a). jb_e(2, b). jb_e(3, a).
jb_test :-
   findall(X, (member(X, [-1,0,1,2,5,61,62,63,64,100000000000000000000,a,1.0]), jb_a(X)), L1), L1 == [0,2,5,62],
   findall(X, jb_a(X), L2), L2 == [0,2,62,5],
   findall(X, (member(X, [-1,0,1,62,63]), jb_b(X)), L3), L3 == [-1,1,63],
   findall(x, jb_c(1), L4), L4 == [x,x], \+ jb_c(2),
   findall(X, (member(X, [1,2,3,x,f(a),g]), jb_d(X)), L5), L5 == [1,2,x,f(a)],
   findall(Y, jb_e(1, Y), L6), L6 == [a], \+ jb_e(4, _), \+ jb_e(2, a).
:- use_module(library(lists)).
:- jb_test.
:- mi_jit:compile_all, jb_test.
% the bit mask leaves no choicepoint; the interpreter's index by integer
% value (2026-12-22) neither
:- call_cleanup(jb_a(62), Det = yes), Det == yes.
:- call_cleanup(jb_e(2, _), Det = yes), Det == yes.
:- mi_jit:compile_all, call_cleanup(jb_a(62), Det = yes), Det == yes.
