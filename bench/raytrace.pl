% ASCII ray tracer in fixed-point integer arithmetic (scale 1024, no floats).
% Scene: a checkerboard floor, three spheres (the middle one a mirror),
% one light; diffuse shading, shadows, a specular highlight, reflections.
% benchmark/2 returns the sum of the brightness levels (0..9) of all pixels;
% ray_show/0 prints the picture.

data(img(78, 36)).

benchmark(img(W, H), Sum) :-
	rows(0, W, H, 0, Sum).

% the scene: s(Cx, Cy, Cz, Radius, Reflectivity), light direction (unit)
spheres([s(0, 1000, 1200, 1000, 0),
	 s(-1750, 650, 400, 650, 0),
	 s(1550, 450, -300, 450, 0)]).
light(-473, 567, -709).

inf(1099511627776).

rows(Y, _, H, S, S) :- Y >= H, !.
rows(Y, W, H, S0, S) :-
	cols(0, Y, W, H, S0, S1),
	Y1 is Y + 1,
	rows(Y1, W, H, S1, S).

cols(X, _, W, _, S, S) :- X >= W, !.
cols(X, Y, W, H, S0, S) :-
	pixel(X, Y, W, H, K),
	S1 is S0 + K,
	X1 is X + 1,
	cols(X1, Y, W, H, S1, S).

% a character cell is about twice as high as wide
pixel(X, Y, W, H, K) :-
	U is ((2 * X - W) * 1024) // (2 * H),
	V is ((H - 2 * Y) * 1024) // H - 420,
	normalize(U, V, 1536, Dx, Dy, Dz),
	trace(0, 1500, -2900, Dx, Dy, Dz, 2, B),
	level(B, K).

level(B, 9) :- B >= 1024, !.
level(B, 0) :- B =< 0, !.
level(B, K) :- K is (B * 10) // 1024.

% ---------------------------------------------------------------- vectors

normalize(X, Y, Z, Nx, Ny, Nz) :-
	N is X * X + Y * Y + Z * Z,
	isqrt(N, L),
	Nx is (X * 1024) // L,
	Ny is (Y * 1024) // L,
	Nz is (Z * 1024) // L.

% integer square root, Newton from above
isqrt(N, N) :- N < 2, !.
isqrt(N, R) :-
	X is (1024 + N // 1024) // 2,
	newton(N, X, R).

newton(N, X, R) :-
	Y is (X + N // X) // 2,
	newton_(Y, X, N, R).

newton_(Y, X, _, X) :- Y >= X, !.
newton_(Y, _, N, R) :- newton(N, Y, R).

% ---------------------------------------------------------------- tracing

trace(Ox, Oy, Oz, Dx, Dy, Dz, Depth, B) :-
	spheres(Ss),
	inf(Inf),
	nearest(Ss, Ox, Oy, Oz, Dx, Dy, Dz, Inf, none, T, Hit),
	floor_t(Oy, Dy, Tf),
	shade(Hit, T, Tf, Ox, Oy, Oz, Dx, Dy, Dz, Depth, B).

nearest([], _, _, _, _, _, _, T, H, T, H).
nearest([S|Ss], Ox, Oy, Oz, Dx, Dy, Dz, T0, H0, T, H) :-
	sphere_t(S, Ox, Oy, Oz, Dx, Dy, Dz, T1),
	closer(T1, T0, S, H0, T2, H2),
	nearest(Ss, Ox, Oy, Oz, Dx, Dy, Dz, T2, H2, T, H).

closer(T1, T0, S, _, T1, S) :- T1 < T0, !.
closer(_, T0, _, H0, T0, H0).

% distance along the (unit) ray to the sphere, or inf
sphere_t(s(Cx, Cy, Cz, R, _), Ox, Oy, Oz, Dx, Dy, Dz, T) :-
	Lx is Ox - Cx, Ly is Oy - Cy, Lz is Oz - Cz,
	B is (Lx * Dx + Ly * Dy + Lz * Dz) // 1024,
	C is (Lx * Lx + Ly * Ly + Lz * Lz - R * R) // 1024,
	Disc is (B * B) // 1024 - C,
	root(Disc, B, T).

root(Disc, _, T) :- Disc < 0, !, inf(T).
root(Disc, B, T) :-
	N is Disc * 1024,
	isqrt(N, Q),
	T0 is -B - Q,
	front(T0, T).

front(T, T) :- T > 16, !.
front(_, T) :- inf(T).

% the floor is the plane y = 0
floor_t(Oy, Dy, T) :- Dy < -2, Oy > 8, !, T is (Oy * 1024) // (-Dy).
floor_t(_, _, T) :- inf(T).

shade(_, T, Tf, _, _, _, _, Dy, _, _, B) :-
	inf(Inf), T >= Inf, Tf >= Inf, !,
	B is Dy // 5.                                   % sky
shade(S, T, Tf, Ox, Oy, Oz, Dx, Dy, Dz, Depth, B) :-
	T < Tf, !,
	sphere_shade(S, T, Ox, Oy, Oz, Dx, Dy, Dz, Depth, B).
shade(_, _, Tf, Ox, _, Oz, Dx, Dy, Dz, Depth, B) :-
	floor_shade(Tf, Ox, Oz, Dx, Dy, Dz, Depth, B).

% a checkerboard, slightly glossy
floor_shade(T, Ox, Oz, Dx, Dy, Dz, Depth, B) :-
	Px is Ox + (T * Dx) // 1024,
	Pz is Oz + (T * Dz) // 1024,
	Check is (Px div 1024 + Pz div 1024) mod 2,
	tile(Check, B0),
	light(Lx, Ly, Lz),
	spheres(Ss),
	shadowed(Ss, Px, 1, Pz, Lx, Ly, Lz, Sh),
	dim(Sh, B0, B1),
	NDy is -Dy,
	mirror(Depth, 300, Px, 1, Pz, Dx, NDy, Dz, B1, B2),
	B is (B2 * 9000) // (9000 + T).                 % fade with distance

tile(0, 720).
tile(1, 220).

dim(0, B, B).
dim(1, B0, B) :- B is B0 // 4.

shadowed([], _, _, _, _, _, _, 0).
shadowed([S|Ss], Ox, Oy, Oz, Dx, Dy, Dz, Sh) :-
	sphere_t(S, Ox, Oy, Oz, Dx, Dy, Dz, T),
	shadowed_(T, Ss, Ox, Oy, Oz, Dx, Dy, Dz, Sh).

shadowed_(T, _, _, _, _, _, _, _, 1) :- inf(Inf), T < Inf, !.
shadowed_(_, Ss, Ox, Oy, Oz, Dx, Dy, Dz, Sh) :-
	shadowed(Ss, Ox, Oy, Oz, Dx, Dy, Dz, Sh).

sphere_shade(s(Cx, Cy, Cz, R, Refl), T, Ox, Oy, Oz, Dx, Dy, Dz, Depth, B) :-
	Px0 is Ox + (T * Dx) // 1024,
	Py0 is Oy + (T * Dy) // 1024,
	Pz0 is Oz + (T * Dz) // 1024,
	Nx is ((Px0 - Cx) * 1024) // R,
	Ny is ((Py0 - Cy) * 1024) // R,
	Nz is ((Pz0 - Cz) * 1024) // R,
	Px is Px0 + Nx // 64,                           % step off the surface
	Py is Py0 + Ny // 64,
	Pz is Pz0 + Nz // 64,
	light(Lx, Ly, Lz),
	Dif0 is (Nx * Lx + Ny * Ly + Nz * Lz) // 1024,
	spheres(Ss),
	lit(Dif0, Ss, Px, Py, Pz, Lx, Ly, Lz, Dif),
	DN is (Dx * Nx + Dy * Ny + Dz * Nz) // 1024,    % reflected ray
	Rx is Dx - (2 * DN * Nx) // 1024,
	Ry is Dy - (2 * DN * Ny) // 1024,
	Rz is Dz - (2 * DN * Nz) // 1024,
	RL is (Rx * Lx + Ry * Ly + Rz * Lz) // 1024,
	specular(RL, Dif, Spec),
	Local is 120 + (Dif * 760) // 1024,
	mirror(Depth, Refl, Px, Py, Pz, Rx, Ry, Rz, Local, B0),
	B is B0 + Spec.

% diffuse term, 0 on the dark side or in the shadow
lit(Dif, _, _, _, _, _, _, _, 0) :- Dif =< 0, !.
lit(Dif0, Ss, Px, Py, Pz, Lx, Ly, Lz, Dif) :-
	shadowed(Ss, Px, Py, Pz, Lx, Ly, Lz, Sh),
	unshadowed(Sh, Dif0, Dif).

unshadowed(0, D, D).
unshadowed(1, _, 0).

% (R.L)^32 for a sharp highlight, only where the light reaches
specular(RL, _, 0) :- RL =< 0, !.
specular(_, Dif, 0) :- Dif =< 0, !.
specular(RL, _, S) :-
	S1 is (RL * RL) // 1024, S2 is (S1 * S1) // 1024,
	S3 is (S2 * S2) // 1024, S4 is (S3 * S3) // 1024,
	S is (S4 * S4) // 1024.

mirror(0, _, _, _, _, _, _, _, L, L) :- !.
mirror(_, 0, _, _, _, _, _, _, L, L) :- !.
mirror(Depth, Refl, Px, Py, Pz, Rx, Ry, Rz, Local, B) :-
	D1 is Depth - 1,
	trace(Px, Py, Pz, Rx, Ry, Rz, D1, Br),
	B is (Local * (1024 - Refl) + Br * Refl) // 1024.

% ---------------------------------------------------------------- picture

ray_show :-
	data(img(W, H)),
	show_rows(0, W, H).

show_rows(Y, _, H) :- Y >= H, !.
show_rows(Y, W, H) :-
	show_cols(0, Y, W, H),
	nl,
	Y1 is Y + 1,
	show_rows(Y1, W, H).

show_cols(X, _, W, _) :- X >= W, !.
show_cols(X, Y, W, H) :-
	pixel(X, Y, W, H, K),
	sub_atom(' .:-=+*#%@', K, 1, _, C),
	put_char(C),
	X1 is X + 1,
	show_cols(X1, Y, W, H).
