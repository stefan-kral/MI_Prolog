%  clpz stress tests (testing/clpz_stress/stress1.pl, stress2.pl): about 75
%  small problems covering labeling options, sum/scalar_product, reification,
%  element, global_cardinality, tuples_in, cumulative, automaton, circuit,
%  lex_chain, ...  Each t/0 prints "Name-Count-FirstSolution" per problem; the
%  output must equal the reference below.  Runs interpreted, and jitted via
%  testing/jit_diff.sh (JIT_LIBS=clpz jits clpz itself).
%
%  The reference is MI's output.  It equals SWI-Prolog 9.0.4 clpfd's output
%  (stress*_swi variants: library(clpfd), chain(List, Rel) argument order).
%  (Until 2026-12-21 except for one line: xor is an operator now in MI too,
%  so it is written (xor), as SWI does.)
%  (q8([ff,bisect]) differed too, [1,7,4,6,8,2,5,3]: list_vars/2 returned
%  the variables reversed, so ff broke ties at the wrong end -- fixed
%  2026-12-13.)

:- ensure_loaded('testing/clpz_stress/stress1.pl').
:- ensure_loaded('testing/clpz_stress/stress2.pl').

lines_atom([], '').
lines_atom([L|Ls], A) :- lines_atom(Ls, A0), atom_concat(L, '\n', L1), atom_concat(L1, A0, A).

%  check(Goal, Expected): Goal's output equals the lines Expected; on a
%  mismatch print both, so the failing line can be found.
check(G, Ls) :-
    with_output_to(atom(A), G), lines_atom(Ls, E),
    (  A == E -> true
    ;  write(user_error, expected), nl(user_error), write(user_error, E),
       write(user_error, got), nl(user_error), write(user_error, A), fail
    ).

expected(1, [
  'q6([])-4-[2,4,6,1,3,5]',
  'q8([])-92-[1,5,8,6,3,7,2,4]',
  'q6([ff])-4-[2,4,6,1,3,5]',
  'q8([ff])-92-[1,5,8,6,3,7,2,4]',
  'q6([ffc])-4-[2,4,6,1,3,5]',
  'q8([ffc])-92-[1,5,8,6,3,7,2,4]',
  'q6([min])-4-[4,1,5,2,6,3]',
  'q8([min])-92-[1,7,5,8,2,4,6,3]',
  'q6([max])-4-[2,4,6,1,3,5]',
  'q8([max])-92-[1,5,8,6,3,7,2,4]',
  'q6([down])-4-[5,3,1,6,4,2]',
  'q8([down])-92-[8,4,1,3,6,2,7,5]',
  'q6([step])-4-[2,4,6,1,3,5]',
  'q8([step])-92-[1,5,8,6,3,7,2,4]',
  'q6([enum])-4-[2,4,6,1,3,5]',
  'q8([enum])-92-[1,5,8,6,3,7,2,4]',
  'q6([bisect])-4-[2,4,6,1,3,5]',
  'q8([bisect])-92-[1,5,8,6,3,7,2,4]',
  'q6([ff,down])-4-[5,3,1,6,4,2]',
  'q8([ff,down])-92-[8,4,1,3,6,2,7,5]',
  'q6([ff,bisect])-4-[2,4,6,1,3,5]',
  'q8([ff,bisect])-92-[1,5,8,6,3,7,2,4]',
  'q6([max,down])-4-[3,6,2,5,1,4]',
  'q8([max,down])-92-[8,2,4,1,7,5,3,6]',
  'sum-27-[0,2,5]',
  'scal-2-[-1,1]',
  'reif-16-[0,0,0]',
  'reif2-13-[0,0,0]',
  'elem-4-(1-3)',
  'gcc-12-[1,1,2,3]',
  'tuples-4-(1-2)',
  'circuit-6-[2,3,4,1]',
  'alldiff-24-[1,2,3,4]',
  'alldist-6-[1,2,3,4]',
  'neg-2- -3',
  'divmod-3-(6-2)',
  'minmax-6-(2-3)',
  'minexp-26-(4-0)',
  'holes-6-1',
  'holesdown-6-12',
  'holesstep-5-1',
  'holesbis-5-1',
  'infsup-3-4',
  'fdsize-1-(9-(1..4\\/6..10))',
  'zcmp-5-((>)-1)',
  'lex-10-[0,0,0,0]',
  'sendmore-1-[9,5,6,7,1,0,8,2]']).

expected(2, [
  'cumul-30-[0,0,2]',
  'serial-6-[0,2]',
  'disj2-32-[0,0,0,2]',
  'autom-3-[0,0,1]',
  'transp-1-[[1,3],[2,4]]',
  'sumneq-12-(0-0)',
  'sumlt-4-[0,0,0]',
  'reifchain-3-[0,1,1]',
  'reifcount-24-[0,0,1,1]',
  'notreif-6-(0-1)',
  '(xor)-2-(0-1)',
  'maxexpr-5-(2-0)',
  'minexpr-5-(0-0)',
  'powr-4-(0-0)',
  'remneg-3- -7',
  'modneg-5- -7',
  'divz-2- -5',
  'alldist_h-2-[1,2,3]',
  'alldist_f-0-none',
  'elem2-1-2',
  'elem3-2-(2-6)',
  'chain-1-[1,2,3]',
  'circ5-1-24',
  'labmin-10-(0-9)',
  'labmaxdown-12-(3-2)',
  'inset-1-(3..5\\/8..10)',
  'fdinf-1-(4-sup)',
  'bigint-1-(1180591620717411303425-3)',
  'lin-1-(3-1)',
  'neg1-1-(0..2\\/4..5)']).

:- expected(1, Ls), check(clpz_stress1:t, Ls).
:- expected(2, Ls), check(clpz_stress2:t, Ls).
