% -*- prolog -*-
% JIT stage 4: jitted code is dropped when its predicates change, and the
% auto mode compiles hot predicates by itself.  Needs a writable temp dir.

:- use_module(library(lists)).

jtmp(Name, Path) :-
    atom_concat('/tmp/mi_prolog_regr_jit_', Name, Path).

write_file(Name, Clauses) :-
    jtmp(Name, Path), atom_concat(Path, '.pl', File),
    open(File, write, S),
    \+ ( member(C, Clauses), \+ ( writeq(S, C), write(S, '.'), nl(S) ) ),
    close(S).

load(Name) :- jtmp(Name, Path), consult(Path).


numlist_(I, N, L) :- ( I > N -> L = [] ; L = [I|T], I1 is I + 1, numlist_(I1, N, T) ).

% --- reconsult of a file drops the jitted code of its predicates -------------
:- write_file(a, [ (ap(X) :- aq(X)), aq(1) ]),
   load(a), mi_jit:compile_preds([ap/1, aq/1]),
   ap(X), X == 1.
:- write_file(a, [ (ap(X) :- aq(X)), aq(2) ]),
   load(a),
   ap(X), X == 2.                         % new clauses, not the jitted old ones
:- findall(X, ap(X), L), L == [2].

% --- a batch spanning two files: reloading one file drops the whole batch
%     (the other member called the old code directly) ------------------------
:- write_file(hq, [ hq(1) ]), write_file(hp, [ (hp(X) :- hq(X)) ]),
   load(hq), load(hp), mi_jit:compile_preds([hp/1, hq/1]),
   hp(X), X == 1,
   write_file(hq, [ hq(2) ]), load(hq),
   hp(Y), Y == 2.

% --- clauses added after jit/1 (mid-consult) are not lost ------------------
:- write_file(b, [ br(1), (:- mi_jit:compile_preds(br/1)), br(2) ]),
   load(b),
   findall(X, br(X), L), L == [1,2].

% --- jit/1 during a consult, predicate used before the file ends -------------
:- write_file(c, [ cr(1), cr(2), (:- mi_jit:compile_preds(cr/1)), (:- findall(X, cr(X), L), L == [1,2]) ]),
   load(c),
   findall(X, cr(X), L), L == [1,2].

% --- abolish is still refused for static (consulted) predicates -----------
:- write_file(d, [ dp(1) ]), load(d), mi_jit:compile_preds(dp/1),
   catch(abolish(dp/1), error(permission_error(modify, static_procedure, _), _), true),
   dp(X), X == 1.

% --- mi_jit:reset puts the engine's code back ------------------------------------
:- write_file(e, [ ep(X, Y) :- Y is X * 2 ]), load(e), mi_jit:compile_preds(ep/2),
   ep(3, Y), Y == 6,
   mi_jit:reset,
   ep(4, Z), Z == 8.

% --- auto mode: hot predicates get compiled, results stay the same ----------
:- write_file(f, [ (fl([], 0)),
                   (fl([_|T], N) :- fl(T, N0), N is N0 + 1),
                   (fsum([], 0)),
                   (fsum([X|T], S) :- fsum(T, S0), S is S0 + X) ]),
   load(f),
   mi_jit:auto(50),
   numlist_(1, 100, L),
   fl(L, N), N == 100,                    % 100 calls of fl/2 -> compiled
   fsum(L, S), S == 5050,
   mi_jit:auto(0).
:- numlist_(1, 10, L), fl(L, N), N == 10, fsum(L, S), S == 55.

% --- a reconsult in auto mode recompiles the new definition later ----------
:- mi_jit:auto(20),
   write_file(g, [ (gc(0) :- !), (gc(N) :- N1 is N - 1, gc(N1)), gval(1) ]),
   load(g), gc(100), gval(V1), V1 == 1,
   write_file(g, [ (gc(0) :- !), (gc(N) :- N1 is N - 1, gc(N1)), gval(2) ]),
   load(g), gc(100), gval(V2), V2 == 2,
   mi_jit:auto(0).


% --- clean up ------------------------------------------------------------------
:- \+ ( member(F, [a,b,c,d,e,f,g,hp,hq]), jtmp(F, P), atom_concat(P, '.pl', File),
        \+ catch(delete_file(File), _, true) ).
