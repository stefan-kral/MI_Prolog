% Mandelbrot set in fixed-point integer arithmetic (scale 2^12, no floats).
% benchmark/2 returns the sum of the iteration counts over the grid;
% mandel_show/0 prints the set as ASCII art.

data(grid(78, 36, 200)).          % width, height, max iterations

benchmark(grid(W, H, Max), Sum) :-
	rows(0, H, W, H, Max, 0, Sum).

rows(Y, Y, _, _, _, S, S) :- !.
rows(Y, H, W, H0, Max, S0, S) :-
	Ci is -4915 + (9830 * Y) // H0,          % -1.2 .. 1.2
	cols(0, W, W, Ci, Max, S0, S1),
	Y1 is Y + 1,
	rows(Y1, H, W, H0, Max, S1, S).

cols(X, X, _, _, _, S, S) :- !.
cols(X, W, W0, Ci, Max, S0, S) :-
	Cr is -8602 + (12288 * X) // W0,         % -2.1 .. 0.9
	iter(0, 0, Cr, Ci, 0, Max, N),
	S1 is S0 + N,
	X1 is X + 1,
	cols(X1, W, W0, Ci, Max, S1, S).

% iter(Zr, Zi, Cr, Ci, I, Max, N): N iterations until |z| > 2 (or Max)
iter(_, _, _, _, Max, Max, Max) :- !.
iter(Zr, Zi, Cr, Ci, I, Max, N) :-
	Zr2 is (Zr * Zr) // 4096,
	Zi2 is (Zi * Zi) // 4096,
	(   Zr2 + Zi2 > 16384 ->
	    N = I
	;   Zi1 is (2 * Zr * Zi) // 4096 + Ci,
	    Zr1 is Zr2 - Zi2 + Cr,
	    I1 is I + 1,
	    iter(Zr1, Zi1, Cr, Ci, I1, Max, N)
	).

% ASCII picture (not part of the timed benchmark)
mandel_show :-
	data(grid(W, H, Max)),
	show_rows(0, H, W, Max).

show_rows(Y, Y, _, _) :- !.
show_rows(Y, H, W, Max) :-
	Ci is -4915 + (9830 * Y) // H,
	show_cols(0, W, Ci, Max),
	nl,
	Y1 is Y + 1,
	show_rows(Y1, H, W, Max).

show_cols(X, X, _, _) :- !.
show_cols(X, W, Ci, Max) :-
	Cr is -8602 + (12288 * X) // W,
	iter(0, 0, Cr, Ci, 0, Max, N),
	shade(N, Max, C),
	put_char(C),
	X1 is X + 1,
	show_cols(X1, W, Ci, Max).

shade(Max, Max, '@') :- !.
shade(N, _, C) :-
	K is min(N // 2, 9),
	sub_atom(' .:-=+*#%$', K, 1, _, C).
