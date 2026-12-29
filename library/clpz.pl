
/*
n_queens(N, Qs) :-
   length(Qs, N),
   domain(Qs,1,N), %Qs ins 1..N,
   safe_queens(Qs).

safe_queens([]).
safe_queens([Q|Qs]) :- safe_queens(Qs, Q, 1), safe_queens(Qs).

safe_queens([], _, _).
safe_queens([Q|Qs], Q0, D0) :-
        Q0      #\= Q,
        Q0 + D0 #\= Q,
        Q0 - D0 #\= Q,
        D1 is D0 + 1,
        safe_queens(Qs, Q0, D1).

*/

/*  CLP(Z): Constraint Logic Programming over Integers.

    Author:        Markus Triska
    E-mail:        triska@metalevel.at
    WWW:           https://www.metalevel.at
    Copyright (C): 2016-2023 Markus Triska

    This library provides CLP(Z):

              Constraint Logic Programming over Integers
              ==========================================

    Highlights:

    -) DECLARATIVE implementation of integer arithmetic.
    -) Fully relational, MONOTONIC execution mode.
    -) Always TERMINATING labeling.

    Redistribution and use in source and binary forms, with or without
    modification, are permitted provided that the following conditions
    are met:

    1. Redistributions of source code must retain the above copyright
       notice, this list of conditions and the following disclaimer.

    2. Redistributions in binary form must reproduce the above copyright
       notice, this list of conditions and the following disclaimer in
       the documentation and/or other materials provided with the
       distribution.

    3. If you distribute any modified version of this library, then
       the following conditions must all hold:

       (a) There must be some version of SICStus Prolog that compiles
           the modified version without errors and without warnings.
       (b) All Prolog goals that succeed with the original version
           of this library must also succeed with the modified version.
       (c) All Prolog goals that fail with the original version of this
           library must also fail with the modified version.

    THIS SOFTWARE IS PROVIDED BY THE COPYRIGHT HOLDERS AND CONTRIBUTORS
    "AS IS" AND ANY EXPRESS OR IMPLIED WARRANTIES, INCLUDING, BUT NOT
    LIMITED TO, THE IMPLIED WARRANTIES OF MERCHANTABILITY AND FITNESS
    FOR A PARTICULAR PURPOSE ARE DISCLAIMED. IN NO EVENT SHALL THE
    COPYRIGHT OWNER OR CONTRIBUTORS BE LIABLE FOR ANY DIRECT, INDIRECT,
    INCIDENTAL, SPECIAL, EXEMPLARY, OR CONSEQUENTIAL DAMAGES (INCLUDING,
    BUT NOT LIMITED TO, PROCUREMENT OF SUBSTITUTE GOODS OR SERVICES;
    LOSS OF USE, DATA, OR PROFITS; OR BUSINESS INTERRUPTION) HOWEVER
    CAUSED AND ON ANY THEORY OF LIABILITY, WHETHER IN CONTRACT, STRICT
    LIABILITY, OR TORT (INCLUDING NEGLIGENCE OR OTHERWISE) ARISING IN
    ANY WAY OUT OF THE USE OF THIS SOFTWARE, EVEN IF ADVISED OF THE
    POSSIBILITY OF SUCH DAMAGE.

*/


:- module(clpz, [ %  get_var_clpzatt/2,
              %  put_var_clpzatt/2,
                 (#>)/2,
                 (#<)/2,
                 (#>=)/2,
                 (#=<)/2,
                 (#=)/2,
                 (#\=)/2,
                 (#\)/1,
                 (#<==>)/2,
                 (#==>)/2,
                 (#<==)/2,
                 (#\/)/2,
                 (#\)/2,
                 (#/\)/2,
                 (in)/2,
                 (ins)/2,
                 domain/3,
                 all_different/1,
                 all_distinct/1,
                 nvalue/2,
                 sum/3,
                 scalar_product/4,
                 tuples_in/2,
                 labeling/2,
                 label/1,
                 indomain/1,
                 lex_chain/1,
                 serialized/2,
                 global_cardinality/2,
                 global_cardinality/3,
                 circuit/1,
                 cumulative/1,
                 cumulative/2,
                 disjoint2/1,
                 element/3,
                 maximum/2,
                 minimum/2,
                 automaton/3,
                 automaton/8,
%                 transpose/2,
                 zcompare/3,
                 chain/2,
                 fd_var/1,
                 fd_inf/2,
                 fd_sup/2,
                 fd_size/2,
                 fd_dom/2,
		 fd_degree/2
                ]).

:- public                               % called from goal_expansion
        clpz_equal/2,
        clpz_geq/2.

:- use_module(library(assoc)).   % needed for all_distinct/1
:- use_module(library(between)).
:- use_module(library(lists)).
:- use_module(library(atts)).
:- use_module(library(samsort), [samsort/2]).
:- use_module(library(terms)).
:- use_module(library(types)).

:- use_module(library(mutable)). % not with SICStus!

% cyclic_term/1 is a global built-in in MI-Prolog (like acyclic_term/1), so it
% needs no import. (It used to be imported from library(prolog) here.)

:- use_module(library(xclpz)). % only with MI-Prolog
:- use_module(library(system), [environ/2]). % $TMPDIR, see generated_clauses

%samsort(X,Y) :- msort(X,Y).

%x.

:- attribute
        clpz/1,
        clpz_aux/1,
        clpz_relation/1,
        edges/1,
        flow/1,
        parent/1,
        free/1,
        g0_edges/1,
        used/1,
        lowlink/1,
        value/1,
        visited/1,
        index/1,
        in_stack/1,
        clpz_gcc_vs/1,
        clpz_gcc_num/1,
        clpz_gcc_occurred/1,
%        queue/2,
        enabled/1.


:- dynamic(monotonic/0).

/* - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - -
  Compatibility predicates.
- - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - */

list_itype(L, Where) :-
   prolog:'$skip_list'(_,L,R),
   (   nonvar(R)
   ->  R == []
   ;   instantiation_error(L, Where)
   ).

must_be(What, Term) :- must_be(What, unknown(Term)-1, Term).

must_be(acyclic, Where, Term) :- !,
        (   acyclic_term(Term) ->
            true
        ;   domain_error(acyclic_term, Term, Where)
        ).
must_be(list, Where, Term) :- !,
        (   list_itype(Term, Where) -> true
        ;   type_error(list, Term, Where)
        ).
must_be(list(What), Where, Term) :- !,
        must_be(list, Where, Term),
        maplist(must_be(What, Where), Term).
must_be(Type, Goal-Arg, Term) :-
        must_be(Term, Type, Goal, Arg).

%must_be(_A,_B,_C,_D) :- !.
%write(must_be(A,B,C,D)),nl,!.

instantiation_error(Term) :- instantiation_error(Term, unknown(Term)-1).

instantiation_error(_, Goal-Arg) :-
	throw(error(instantiation_error, instantiation_error(Goal, Arg))).


domain_error(Expectation, Term) :-
        domain_error(Expectation, Term, unknown(Term)-1).

domain_error(Expectation, Term, Goal-Arg) :-
        throw(error(domain_error(Expectation, Term), domain_error(Goal, Arg, Expectation, Term))).


type_error(Expectation, Term) :-
        type_error(Expectation, Term, unknown(Term)-1).

type_error(Expectation, Term, Goal-Arg) :-
        throw(error(type_error(Expectation, Term), type_error(Goal, Arg, Expectation, Term))).


% - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - -
%   foldl/4
% - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - -
/*
foldl(Goal_3, Ls, A0, A) :-
        foldl_(Ls, Goal_3, A0, A).

foldl_([], _, A, A).
foldl_([L|Ls], G_3, A0, A) :-
        call(G_3, L, A0, A1),
        foldl_(Ls, G_3, A1, A).
*/
% - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - -
%   foldl/5
% - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - -
/*
foldl(Goal_4, Xs, Ys, A0, A) :-
        foldl_(Xs, Ys, Goal_4, A0, A).

foldl_([], [], _, A, A).
foldl_([X|Xs], [Y|Ys], G_4, A0, A) :-
        call(G_4, X, Y, A0, A1),
        foldl_(Xs, Ys, G_4, A1, A).
*/

%partition(Pred, Ls0, As, Bs) :-
%        include(Pred, Ls0, As),
%        exclude(Pred, Ls0, Bs).

%sum_list(Ls, S) :- sumlist(Ls, S).
%sum_list(Ls, S) :- scanlist(ints:z_z_sum,Ls,0,S).
/*
sum_list([]    ,0).
sum_list([X|Xs],S) :-
    sum_list(Xs,S0),
    S is S0 + X.
*/
/*
include(_P,[]    ,[]).
include( P,[X|Xs],Ys) :-
    (  call(P,X)
    -> Ys = [X|Ys0]
    ;  Ys =    Ys0
    ),
    include(P,Xs,Ys0).

exclude(_P,[]    ,[]).
exclude( P,[X|Xs],Ys) :-
    (  call(P,X)
    -> Ys =    Ys0
    ;  Ys = [X|Ys0]
    ),
    exclude(P,Xs,Ys0).
*/

/* - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - -
  Pairs.
- - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - */

pairs_keys_values([], [], []).
pairs_keys_values([A-B|ABs], [A|As], [B|Bs]) :-
        pairs_keys_values(ABs, As, Bs).

pairs_keys(Ps, Ks) :- pairs_keys_values(Ps, Ks, _).

pairs_values(Ps, Vs) :- pairs_keys_values(Ps, _, Vs).

map_list_to_pairs(Pred, Ls, Ps) :-
        map_list_to_pairs2(Ls, Pred, Ps).

map_list_to_pairs2([], _, []).
map_list_to_pairs2([H|T0], Pred, [K-H|T]) :-
        call(Pred, H, K),
        map_list_to_pairs2(T0, Pred, T).


%goal_expansion(get_attr(Var, Module, Value), _, clpz, (var(Var),get_atts(Var, +Access)), []) :-
%        Access =.. [Module,Value].
%
%goal_expansion(put_attr(Var, Module, Value), _, clpz, put_atts(Var, +Access), []) :-
%        Access =.. [Module,Value].
%
%goal_expansion(del_attr(Var, Module), _, clpz, (var(Var) -> put_atts(Var, -Access);true), []) :-
%        Access =.. [Module,_].

/* - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - -
  Public operators.
- - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - */

:- op(760, yfx, #<==>).
:- op(750, xfy, #==>).
:- op(750, yfx, #<==).
:- op(740, yfx, #\/).
:- op(730, yfx, #\).
:- op(720, yfx, #/\).
:- op(710,  fy, #\).
:- op(700, xfx, #>).
:- op(700, xfx, #<).
:- op(700, xfx, #>=).
:- op(700, xfx, #=<).
:- op(700, xfx, #=).
:- op(700, xfx, #\=).
:- op(700, xfx, in).
:- op(700, xfx, ins).
:- op(450, xfx, ..). % should bind more tightly than \/
:- op(150, fx, #).

/* - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - -
  Privately needed operators.
- - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - */

:- op(700, xfx, cis).
:- op(700, xfx, cis_geq).
:- op(700, xfx, cis_gt).
:- op(700, xfx, cis_leq).
:- op(700, xfx, cis_lt).
%:- op(1200, xfx, ++>).

/** <module> Constraint Logic Programming over Integers

## Introduction			{#clpz-intro}

This library provides CLP(Z): Constraint Logic Programming over
Integers.

CLP(Z) is an instance of the general CLP(.) scheme, extending logic
programming with reasoning over specialised domains. CLP(Z) lets us
reason about **integers** in a way that honors the relational nature
of Prolog.

There are two major use cases of CLP(Z) constraints:

    1. [**declarative integer arithmetic**](<#clpz-integer-arith>)
    2. solving **combinatorial problems** such as planning, scheduling
       and allocation tasks.

The predicates of this library can be classified as:

    * _arithmetic_ constraints like #=/2, #>/2 and #\=/2 [](<#clpz-arithmetic>)
    * the _membership_ constraints in/2 and ins/2 [](<#clpz-membership>)
    * the _enumeration_ predicates indomain/1, label/1 and labeling/2 [](<#clpz-enumeration>)
    * _combinatorial_ constraints like all_distinct/1 and global_cardinality/2 [](<#clpz-global>)
    * _reification_ predicates such as #<==>/2 [](<#clpz-reification-predicates>)
    * _reflection_ predicates such as fd_dom/2 [](<#clpz-reflection-predicates>)

In most cases, [_arithmetic constraints_](<#clpz-arith-constraints>)
are the only predicates you will ever need from this library. When
reasoning over integers, simply replace low-level arithmetic
predicates like `(is)/2` and `(>)/2` by the corresponding CLP(Z)
constraints like #=/2 and #>/2 to honor and preserve declarative
properties of your programs. For satisfactory performance, arithmetic
constraints are implicitly rewritten at compilation time so that
low-level fallback predicates are automatically used whenever
possible.

Almost all Prolog programs also reason about integers. Therefore, it
is highly advisable that you make CLP(Z) constraints available in all
your programs. One way to do this is to put the following directive in
your =|~/.scryerrc|= initialisation file:

==
:- use_module(library(clpz)).
==

All example programs that appear in the CLP(Z) documentation assume
that you have done this.

Important concepts and principles of this library are illustrated by
means of usage examples that are available in a public git repository:
[**github.com/triska/clpz**](https://github.com/triska/clpz)

If you are used to the complicated operational considerations that
low-level arithmetic primitives necessitate, then moving to CLP(Z)
constraints may, due to their power and convenience, at first feel to
you excessive and almost like cheating. It _isn't_. Constraints are an
integral part of all popular Prolog systems, and they are designed
to help you eliminate and avoid the use of low-level and less general
primitives by providing declarative alternatives that are meant to be
used instead.

When teaching Prolog, CLP(Z) constraints should be introduced
_before_ explaining low-level arithmetic predicates and their
procedural idiosyncrasies. This is because constraints are easy to
explain, understand and use due to their purely relational nature. In
contrast, the modedness and directionality of low-level arithmetic
primitives are impure limitations that are better deferred to more
advanced lectures.

More information about CLP(Z) constraints and their implementation is
contained in: [**metalevel.at/drt.pdf**](https://www.metalevel.at/drt.pdf)

The best way to discuss applying, improving and extending CLP(Z)
constraints is to use the dedicated `clpz` tag on
[stackoverflow.com](http://stackoverflow.com). Several of the world's
foremost CLP(Z) experts regularly participate in these discussions
and will help you for free on this platform.

## Arithmetic constraints		{#clpz-arith-constraints}

In modern Prolog systems, *arithmetic constraints* subsume and
supersede low-level predicates over integers. The main advantage of
arithmetic constraints is that they are true _relations_ and can be
used in all directions. For most programs, arithmetic constraints are
the only predicates you will ever need from this library.

The most important arithmetic constraint is #=/2, which subsumes both
`(is)/2` and `(=:=)/2` over integers. Use #=/2 to make your programs
more general.

In total, the arithmetic constraints are:

    | Expr1 `#=`  Expr2  | Expr1 equals Expr2                       |
    | Expr1 `#\=` Expr2  | Expr1 is not equal to Expr2              |
    | Expr1 `#>=` Expr2  | Expr1 is greater than or equal to Expr2  |
    | Expr1 `#=<` Expr2  | Expr1 is less than or equal to Expr2     |
    | Expr1 `#>` Expr2   | Expr1 is greater than Expr2              |
    | Expr1 `#<` Expr2   | Expr1 is less than Expr2                 |

`Expr1` and `Expr2` denote *arithmetic expressions*, which are:

    | _integer_          | Given value                          |
    | _variable_         | Unknown integer                      |
    | ?(_variable_)      | Unknown integer                      |
    | -Expr              | Unary minus                          |
    | Expr + Expr        | Addition                             |
    | Expr * Expr        | Multiplication                       |
    | Expr - Expr        | Subtraction                          |
    | Expr ^ Expr        | Exponentiation                       |
    | min(Expr,Expr)     | Minimum of two expressions           |
    | max(Expr,Expr)     | Maximum of two expressions           |
    | Expr `mod` Expr    | Modulo induced by floored division   |
    | Expr `rem` Expr    | Modulo induced by truncated division |
    | abs(Expr)          | Absolute value                       |
    | Expr // Expr       | Truncated integer division           |
    | Expr div Expr      | Floored integer division             |

where `Expr` again denotes an arithmetic expression.

The bitwise operations `(\)/1`, `(/\)/2`, `(\/)/2`, `(>>)/2`,
`(<<)/2`, `lsb/1`, `msb/1`, `popcount/1` and `(xor)/2` are also
supported.

## Declarative integer arithmetic		{#clpz-integer-arith}

The [_arithmetic constraints_](<#clpz-arith-constraints>) #=/2, #>/2
etc. are meant to be used _instead_ of the primitives `(is)/2`,
`(=:=)/2`, `(>)/2` etc. over integers. Almost all Prolog programs also
reason about integers. Therefore, it is recommended that you put the
following directive in your =|~/.scryerrc|= initialisation file to make
CLP(Z) constraints available in all your programs:

==
:- use_module(library(clpz)).
==

Throughout the following, it is assumed that you have done this.

The most basic use of CLP(Z) constraints is _evaluation_ of
arithmetic expressions involving integers. For example:

==
?- X #= 1+2.
   X = 3.
==

This could in principle also be achieved with the lower-level
predicate `(is)/2`. However, an important advantage of arithmetic
constraints is their purely relational nature: Constraints can be used
in _all directions_, also if one or more of their arguments are only
partially instantiated. For example:

==
?- 3 #= Y+2.
   Y = 1.
==

This relational nature makes CLP(Z) constraints easy to explain and
use, and well suited for beginners and experienced Prolog programmers
alike. In contrast, when using low-level integer arithmetic, we get:

==
?- 3 is Y+2.
   error(instantiation_error,(is)/2).

?- 3 =:= Y+2.
   error(instantiation_error,(is)/2).
==

Due to the necessary operational considerations, the use of these
low-level arithmetic predicates is considerably harder to understand
and should therefore be deferred to more advanced lectures.

For supported expressions, CLP(Z) constraints are drop-in
replacements of these low-level arithmetic predicates, often yielding
more general programs. See [`n_factorial/2`](<#clpz-factorial>) for an
example.

This library uses goal_expansion/2 to automatically rewrite
constraints at compilation time so that low-level arithmetic
predicates are _automatically_ used whenever possible. For example,
the predicate:

==
positive_integer(N) :- N #>= 1.
==

is executed as if it were written as:

==
positive_integer(N) :-
        (   integer(N)
        ->  N >= 1
        ;   N #>= 1
        ).
==

This illustrates why the performance of CLP(Z) constraints is almost
always completely satisfactory when they are used in modes that can be
handled by low-level arithmetic. To disable the automatic rewriting,
set the Prolog flag `clpz_goal_expansion` to `false`.

If you are used to the complicated operational considerations that
low-level arithmetic primitives necessitate, then moving to CLP(Z)
constraints may, due to their power and convenience, at first feel to
you excessive and almost like cheating. It _isn't_. Constraints are an
integral part of all popular Prolog systems, and they are designed
to help you eliminate and avoid the use of low-level and less general
primitives by providing declarative alternatives that are meant to be
used instead.


## Example: Factorial relation {#clpz-factorial}

We illustrate the benefit of using #=/2 for more generality with a
simple example.

Consider first a rather conventional definition of `n_factorial/2`,
relating each natural number _N_ to its factorial _F_:

==
n_factorial(0, 1).
n_factorial(N, F) :-
        N #> 0,
        N1 #= N - 1,
        n_factorial(N1, F1),
        F #= N * F1.
==

This program uses CLP(Z) constraints _instead_ of low-level
arithmetic throughout, and everything that _would have worked_ with
low-level arithmetic _also_ works with CLP(Z) constraints, retaining
roughly the same performance. For example:

==
?- n_factorial(47, F).
   F = 258623241511168180642964355153611979969197632389120000000000
;  false.
==

Now the point: Due to the increased flexibility and generality of
CLP(Z) constraints, we are free to _reorder_ the goals as follows:

==
n_factorial(0, 1).
n_factorial(N, F) :-
        N #> 0,
        N1 #= N - 1,
        F #= N * F1,
        n_factorial(N1, F1).
==

In this concrete case, _termination_ properties of the predicate are
improved. For example, the following queries now both terminate:

==
?- n_factorial(N, 1).
   N = 0
;  N = 1
;  false.

?- n_factorial(N, 3).
   false.
==

To make the predicate terminate if _any_ argument is instantiated, add
the (implied) constraint `F #\= 0` before the recursive call.
Otherwise, the query `n_factorial(N, 0)` is the only non-terminating
case of this kind.

The value of CLP(Z) constraints does _not_ lie in completely freeing
us from _all_ procedural phenomena. For example, the two programs do
not even have the same _termination properties_ in all cases.
Instead, the primary benefit of CLP(Z) constraints is that they allow
you to try different execution orders and apply [**declarative
debugging**](https://www.metalevel.at/prolog/debugging.html)
techniques _at all_!  Reordering goals (and clauses) can significantly
impact the performance of Prolog programs, and you are free to try
different variants if you use declarative approaches. Moreover, since
all CLP(Z) constraints _always terminate_, placing them earlier can
at most _improve_, never worsen, the termination properties of your
programs. An additional benefit of CLP(Z) constraints is that they
eliminate the complexity of introducing `(is)/2` and `(=:=)/2` to
beginners, since _both_ predicates are subsumed by #=/2 when reasoning
over integers.

## Combinatorial constraints  {#clpz-combinatorial}

In addition to subsuming and replacing low-level arithmetic
predicates, CLP(Z) constraints are often used to solve combinatorial
problems such as planning, scheduling and allocation tasks. Among the
most frequently used *combinatorial constraints* are all_distinct/1,
global_cardinality/2 and cumulative/2. This library also provides
several other constraints like disjoint2/1 and automaton/8, which are
useful in more specialized applications.

## Domains                             {#clpz-domains}

Each CLP(Z) variable has an associated set of admissible integers,
which we call the variable's *domain*. Initially, the domain of each
CLP(Z) variable is the set of _all_ integers. CLP(Z) constraints
like #=/2, #>/2 and #\=/2 can at most reduce, and never extend, the
domains of their arguments. The constraints in/2 and ins/2 let us
explicitly state domains of CLP(Z) variables. The process of
determining and adjusting domains of variables is called constraint
*propagation*, and it is performed automatically by this library. When
the domain of a variable contains only one element, then the variable
is automatically unified to that element.

Domains are taken into account when further constraints are stated,
and by enumeration predicates like labeling/2.

## Example: Sudoku {#clpz-sudoku}

As another example, consider _Sudoku_: It is a popular puzzle
over integers that can be easily solved with CLP(Z) constraints.

==
sudoku(Rows) :-
        length(Rows, 9), maplist(same_length(Rows), Rows),
        append(Rows, Vs), Vs ins 1..9,
        maplist(all_distinct, Rows),
        transpose(Rows, Columns),
        maplist(all_distinct, Columns),
        Rows = [As,Bs,Cs,Ds,Es,Fs,Gs,Hs,Is],
        blocks(As, Bs, Cs),
        blocks(Ds, Es, Fs),
        blocks(Gs, Hs, Is).

blocks([], [], []).
blocks([N1,N2,N3|Ns1], [N4,N5,N6|Ns2], [N7,N8,N9|Ns3]) :-
        all_distinct([N1,N2,N3,N4,N5,N6,N7,N8,N9]),
        blocks(Ns1, Ns2, Ns3).

problem(1, [[_,_,_,_,_,_,_,_,_],
            [_,_,_,_,_,3,_,8,5],
            [_,_,1,_,2,_,_,_,_],
            [_,_,_,5,_,7,_,_,_],
            [_,_,4,_,_,_,1,_,_],
            [_,9,_,_,_,_,_,_,_],
            [5,_,_,_,_,_,_,7,3],
            [_,_,2,_,1,_,_,_,_],
            [_,_,_,_,4,_,_,_,9]]).
==

Sample query:

==
?- problem(1, Rows), sudoku(Rows), maplist(portray_clause, Rows).
[9,8,7,6,5,4,3,2,1].
[2,4,6,1,7,3,9,8,5].
[3,5,1,9,2,8,7,4,6].
[1,2,8,5,3,7,6,9,4].
[6,3,4,8,9,2,1,5,7].
[7,9,5,4,6,1,8,3,2].
[5,1,9,2,8,6,4,7,3].
[4,7,2,3,1,9,5,6,8].
[8,6,3,7,4,5,2,1,9].
   Rows = [[9,8,7,6,5,4,3,2,1]|...].
==

In this concrete case, the constraint solver is strong enough to find
the unique solution without any search.


## Residual goals				{#clpz-residual-goals}

Here is an example session with a few queries and their answers:

==
?- X #> 3.
   clpz:(X in 4..sup).

?- X #\= 20.
   clpz:(X in inf..19\/21..sup).

?- 2*X #= 10.
   X = 5.

?- X*X #= 144.
   clpz:(X in-12\/12)
;  false.

?- 4*X + 2*Y #= 24, X + Y #= 9, [X,Y] ins 0..sup.
   X = 3, Y = 6.

?- X #= Y #<==> B, X in 0..3, Y in 4..5.
   B = 0, clpz:(X in 0..3), clpz:(Y in 4..5).
==

The answers emitted by the toplevel are called _residual programs_,
and the goals that comprise each answer are called **residual goals**.
In each case above, and as for all pure programs, the residual program
is declaratively equivalent to the original query. From the residual
goals, it is clear that the constraint solver has deduced additional
domain restrictions in many cases.

To inspect residual goals, it is best to let the toplevel display them
for us. Wrap the call of your predicate into call_residue_vars/2 to
make sure that all constrained variables are displayed. To make the
constraints a variable is involved in available as a Prolog term for
further reasoning within your program, use copy_term/3. For example:

==
?- X #= Y + Z, X in 0..5, copy_term([X,Y,Z], [X,Y,Z], Gs).
   Gs = [clpz:(Y+Z#=X),clpz:(X in 0..5)].
==

This library also provides _reflection_ predicates (like fd_dom/2,
fd_size/2 etc.) with which we can inspect a variable's current
domain. These predicates can be useful if you want to implement your
own labeling strategies.

## Core relations and search    {#clpz-search}

Using CLP(Z) constraints to solve combinatorial tasks typically
consists of two phases:

    1. First, all relevant constraints are stated.
    2. Second, if the domain of each involved variable is _finite_,
       then _enumeration predicates_ can be used to search for
       concrete solutions.

It is good practice to keep the modeling part, via a dedicated
predicate called the *core relation*, separate from the actual
search for solutions. This lets us observe termination and
determinism properties of the core relation in isolation from the
search, and more easily try different search strategies.

As an example of a constraint satisfaction problem, consider the
cryptoarithmetic puzzle SEND + MORE = MONEY, where different letters
denote distinct integers between 0 and 9. It can be modeled in CLP(Z)
as follows:

==
puzzle([S,E,N,D] + [M,O,R,E] = [M,O,N,E,Y]) :-
        Vars = [S,E,N,D,M,O,R,Y],
        Vars ins 0..9,
        all_different(Vars),
                  S*1000 + E*100 + N*10 + D +
                  M*1000 + O*100 + R*10 + E #=
        M*10000 + O*1000 + N*100 + E*10 + Y,
        M #\= 0, S #\= 0.
==

Notice that we are _not_ using labeling/2 in this predicate, so that
we can first execute and observe the modeling part in isolation.
Sample query and its result (actual variables replaced for
readability):

==
?- puzzle(As+Bs=Cs).
   As = [9,_A,_B,_C],
   Bs = [1,0,_D,_A],
   Cs = [1,0,_B,_A,_E],
   clpz:all_different([9,_A,_B,_C,1,0,_D,_E]),
   clpz:(91*_A+_C+10*_D#=90*_B+_E),
   clpz:(_A in 4..7),
   clpz:(_B in 5..8),
   clpz:(_C in 2..8),
   clpz:(_D in 2..8),
   clpz:(_E in 2..8).
==

From this answer, we see that this core relation _terminates_ and is in
fact _deterministic_. Moreover, we see from the residual goals that
the constraint solver has deduced more stringent bounds for all
variables. Such observations are only possible if modeling and search
parts are cleanly separated.

Labeling can then be used to search for solutions in a separate
predicate or goal:

==
?- puzzle(As+Bs=Cs), label(As).
   As = [9,5,6,7], Bs = [1,0,8,5], Cs = [1,0,6,5,2]
;  false.
==

In this case, it suffices to label a subset of variables to find the
puzzle's unique solution, since the constraint solver is strong enough
to reduce the domains of remaining variables to singleton sets. In
general though, it is necessary to label all variables to obtain
ground solutions.

## Example: Eight queens puzzle {#clpz-n-queens}

We illustrate the concepts of the preceding sections by means of the
_eight queens puzzle_. The task is to place 8 queens on an
8x8 chessboard such that none of the queens is under attack. This
means that no two queens share the same row, column or diagonal.

To express this puzzle via CLP(Z) constraints, we must first pick a
suitable representation. Since CLP(Z) constraints reason over
_integers_, we must find a way to map the positions of queens to
integers. Several such mappings are conceivable, and it is not
immediately obvious which we should use. On top of that, different
constraints can be used to express the desired relations. For such
reasons, _modeling_ combinatorial problems via CLP(Z) constraints
often necessitates some creativity and has been described as more of
an art than a science.

In our concrete case, we observe that there must be exactly one queen
per column. The following representation therefore suggests itself: We
are looking for 8 integers, one for each column, where each integer
denotes the _row_ of the queen that is placed in the respective
column, and which are subject to certain constraints.

In fact, let us now generalize the task to the _N queens
puzzle_, which is obtained by replacing 8 by _N_ everywhere it occurs
in the above description. We implement the above considerations in the
**core relation** `n_queens/2`, where the first argument is the number
of queens (which is identical to the number of rows and columns of the
generalized chessboard), and the second argument is a list of _N_
integers that represents a solution in the form described above.

==
n_queens(N, Qs) :-
        length(Qs, N),
        Qs ins 1..N,
        safe_queens(Qs).

safe_queens([]).
safe_queens([Q|Qs]) :- safe_queens(Qs, Q, 1), safe_queens(Qs).

safe_queens([], _, _).
safe_queens([Q|Qs], Q0, D0) :-
        Q0 #\= Q,
        abs(Q0 - Q) #\= D0,
        D1 #= D0 + 1,
        safe_queens(Qs, Q0, D1).
==

Note that all these predicates can be used in _all directions_: We
can use them to _find_ solutions, _test_ solutions and _complete_
partially instantiated solutions.

The original task can be readily solved with the following query:

==
?- n_queens(8, Qs), label(Qs).
   Qs = [1,5,8,6,3,7,2,4]
;  ... .
==

Using suitable labeling strategies, we can easily find solutions with
80 queens and more:

==
?- n_queens(80, Qs), labeling([ff], Qs).
   Qs = [1,3,5,44,42,4,50,7,68,57,76,61,6,39,30,40,8,54,36,41,...]
;  ... .

?- time((n_queens(90, Qs), labeling([ff], Qs))).
   % CPU time: 81.716s
   Qs = [1,3,5,50,42,4,49,7,59,48,46,63,6,55,47,64,8,70,58,67,...]
;  ... .
==

Experimenting with different search strategies is easy because we have
separated the core relation from the actual search.



## Optimisation    {#clpz-optimisation}

We can use labeling/2 to minimize or maximize the value of a CLP(Z)
expression, and generate solutions in increasing or decreasing order
of the value. See the labeling options `min(Expr)` and `max(Expr)`,
respectively.

Again, to easily try different labeling options in connection with
optimisation, we recommend to introduce a dedicated predicate for
posting constraints, and to use `labeling/2` in a separate goal. This
way, we can observe properties of the core relation in isolation,
and try different labeling options without recompiling our code.

If necessary, we can use `once/1` to commit to the first optimal
solution. However, it is often very valuable to see alternative
solutions that are _also_ optimal, so that we can choose among optimal
solutions by other criteria. For the sake of
[**purity**](https://www.metalevel.at/prolog/purity.html) and
completeness, we recommend to avoid `once/1` and other constructs that
lead to impurities in CLP(Z) programs.

Related to optimisation with CLP(Z) constraints are `library(simplex)`
and CLP(Q) which reason about _linear_ constraints over rational
numbers.

## Reification				{#clpz-reification}

The constraints in/2, #=/2, #\=/2, #</2, #>/2, #=</2, and #>=/2 can be
_reified_, which means reflecting their truth values into Boolean
values represented by the integers 0 and 1. Let P and Q denote
reifiable constraints or Boolean variables, then:

    | #\ Q      | True iff Q is false                  |
    | P #\/ Q   | True iff either P or Q               |
    | P #/\ Q   | True iff both P and Q                |
    | P #\ Q    | True iff either P or Q, but not both |
    | P #<==> Q | True iff P and Q are equivalent      |
    | P #==> Q  | True iff P implies Q                 |
    | P #<== Q  | True iff Q implies P                 |

The constraints of this table are reifiable as well.

When reasoning over Boolean variables, also consider using CLP(B)
constraints as provided by `library(clpb)`.

## Enabling monotonic CLP(Z)		{#clpz-monotonicity}

In the default execution mode, CLP(Z) constraints still exhibit some
non-relational properties. For example, _adding_ constraints can yield
new solutions:

==
?-          X #= 2, X = 1+1.
false.

?- X = 1+1, X #= 2, X = 1+1.
X = 1+1.
==

This behaviour is highly problematic from a logical point of view, and
it may render declarative debugging techniques inapplicable.

Assert `clpz:monotonic` to make CLP(Z) **monotonic**: This means
that _adding_ new constraints _cannot_ yield new solutions. When this
flag is `true`, we must wrap variables that occur in arithmetic
expressions with the functor `(?)/1` or `(#)/1`. For example:

==
?- assertz(clpz:monotonic).
   true.

?- #X + #Y #= #Z.
   clpz:(#X+ #Y#= #Z).

?- X #= 2, X = 1+1.
   error(instantiation_error,instantiation_error(unknown(_3965),1)).
==

The wrapper can be omitted for variables that are already constrained
to integers.

## Custom constraints			{#clpz-custom-constraints}

We can define custom constraints. The mechanism to do this is not yet
finalised, and we welcome suggestions and descriptions of use cases
that are important to you.

As an example of how it can be done currently, let us define a new
custom constraint `oneground(X,Y,Z)`, where Z shall be 1 if at least
one of X and Y is instantiated:

==
:- multifile clpz:run_propagator/2.

oneground(X, Y, Z) :-
        clpz:make_propagator(oneground(X, Y, Z), Prop),
        clpz:init_propagator(X, Prop),
        clpz:init_propagator(Y, Prop),
        clpz:trigger_once(Prop).

clpz:run_propagator(oneground(X, Y, Z), MState) :-
        (   integer(X) -> clpz:kill(MState), Z = 1
        ;   integer(Y) -> clpz:kill(MState), Z = 1
        ;   true
        ).
==

First, clpz:make_propagator/2 is used to transform a user-defined
representation of the new constraint to an internal form. With
clpz:init_propagator/2, this internal form is then attached to X and
Y. From now on, the propagator will be invoked whenever the domains of
X or Y are changed. Then, clpz:trigger_once/1 is used to give the
propagator its first chance for propagation even though the variables'
domains have not yet changed. Finally, clpz:run_propagator/2 is
extended to define the actual propagator. As explained, this predicate
is automatically called by the constraint solver. The first argument
is the user-defined representation of the constraint as used in
clpz:make_propagator/2, and the second argument is a mutable state
that can be used to prevent further invocations of the propagator when
the constraint has become entailed, by using clpz:kill/1. An example
of using the new constraint:

==
?- oneground(X, Y, Z), Y = 5.
Y = 5,
Z = 1,
X in inf..sup.
==

@author [Markus Triska](https://www.metalevel.at)
*/

/* - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - -
                               Duo DCGs
                               ========

   A Duo DCG is like a DCG, except that it describes *two* lists at
   the same time.

   A Duo DCG rule has the form Head ++> Body.  The language construct
   As+Bs is used within Duo DCGs to describe that the elements in As
   occur in the first list, and the elements in Bs occur in the second
   list. Duo DCGs are compiled to Prolog code via term expansion. The
   interface predicates are:

     *) duophrase(NT, As, Bs)
     *) duophrase(NT, As0, As, Bs0, Bs) (difference list version).

   Duo DCGs could be used to efficiently describe scheduled
   propagators, taking into account the two possible propagator
   priorities. However, it turns out that passing around a single
   argument is more efficient than passing around multiple arguments,
   and therefore regular DCGs are used for propagator scheduling.

   Still, everything is completely pure: No global data structures are
   needed to schedule the propagators!
- - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - */

/*
duophrase(NT, As, Bs) :-
        duophrase(NT, As, [], Bs, []).

duophrase(NT, As0, As, Bs0, Bs) :-
        call(NT, As0, As, Bs0, Bs).

:- multifile user:term_expansion/6.
user:term_expansion(Term0, _Layout1, Ids, Term, [], [duodcg|Ids]) :-
        nonmember(duodcg, Ids),
        nonvar(Term0),
        Term0 = (Head0 ++> Body0),
        Term = (Head :- Body),
        duodcg_head(Head0, Head, As0, As, Bs0, Bs),
        once(duodcg_body(Body0, Body, As0, As, Bs0, Bs)).

duodcg_body([], (As0=As,Bs0=Bs), As0, As, Bs0, Bs).
duodcg_body(Xs+Ys, (phrase(list(Xs), As0, As),
                       phrase(list(Ys), Bs0, Bs)), As0, As, Bs0, Bs).
duodcg_body({Goal}, call(Goal), As, As, Bs, Bs).
duodcg_body((A0,B0), (A,B), As0, As, Bs0, Bs) :-
        duodcg_body(A0, A, As0, As1, Bs0, Bs1),
        duodcg_body(B0, B, As1, As, Bs1, Bs).
duodcg_body((A0->B0;C0), (A->B;C), As0, As, Bs0, Bs) :-
        duodcg_body(A0, A, As0, As1, Bs0, Bs1),
        duodcg_body(B0, B, As1, As, Bs1, Bs),
        duodcg_body(C0, C, As0, As, Bs0, Bs).
duodcg_body((A->B), Body, As0, As, Bs0, Bs) :-
        duodcg_body((A->B;false), Body, As0, As, Bs0, Bs).
duodcg_body((A0;B0), (A;B), As0, As, Bs0, Bs) :-
        duodcg_body(A0, A, As0, As, Bs0, Bs),
        duodcg_body(B0, B, As0, As, Bs0, Bs).
duodcg_body(NT0, NT, As0, As, Bs0, Bs) :-
        duodcg_head(NT0, NT, As0, As, Bs0, Bs).

duodcg_head(Head0, Head, As0, As, Bs0, Bs) :-
        Head0 =.. [F|Args0],
        append(Args0, [As0,As,Bs0,Bs], Args),
        Head =.. [F|Args].
*/

/* - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - -
   A bound is either:

   n(N):    integer N
   inf:     infimum of Z (= negative infinity)
   sup:     supremum of Z (= positive infinity)
- - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - */

:- use_module(library(si),[integer_si/1]).   % was library(susi), renamed to si

%integer_si(X) :-
%    (  var(X)
%    -> throw(error(instantiation_error,integer_si/1))
%    ;  integer(X)
%    ).

is_bound(N) :- integer_si(N).
is_bound(inf).
is_bound(sup).

defaulty_to_bound(D, P) :- ( integer_si(D) -> P = D ; P = D ).

/* - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - -
   Compactified is/2 and predicates for several arithmetic expressions
   with infinities, tailored for the modes needed by this solver.
- - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - */

:- discontiguous clpz:goal_expansion/5.

%goal_expansion(_,_,_,_,_) :-
%    \+ prolog_load_context(_,_),
%    !,
%    false.
goal_expansion(A cis B, _, clpz, Expansion, []) :-
    phrase(cis_goals(B,A), Goals),
    list_goal(Goals, Expansion).
goal_expansion(A cis_lt  B, _, clpz, B cis_gt  A, []).
goal_expansion(A cis_leq B, _, clpz, B cis_geq A, []).
goal_expansion(A cis_geq B, _, clpz, cis_leq_numeric(B,N), []) :- integer(A), A = N.
goal_expansion(A cis_geq B, _, clpz, cis_geq_numeric(A,N), []) :- integer(B), B = N.
goal_expansion(A cis_gt  B, _, clpz, cis_lt_numeric(B,N) , []) :- integer(A), A = N.
goal_expansion(A cis_gt  B, _, clpz, cis_gt_numeric(A,N) , []) :- integer(B), B = N.
%goal_expansion(A cis_gt  B, _, clpz, prolog:cis_gt(A,B), []).
%goal_expansion(cis_plus(A,B,C),_,clpz,prolog:cis_plus(A,B,C),[]).
goal_expansion(kill(MState),_, clpz, update_mutable(dead,MState),[]).
goal_expansion(A == B, _, clpz, eq_empty(A),[]) :- var(A), B == empty, !.
goal_expansion(A == B, _, clpz, eq_upto_ground(A),[]) :- var(A), B == upto_ground, !.

goal_expansion(A == B, _, clpz, eq_yes(A),[]) :- var(A), B == yes, !.
goal_expansion(A == B, _, clpz, eq_no(A),[]) :- var(A), B == no, !.
goal_expansion(A == B, _, clpz, eq_dot(A),[]) :- var(A), B == (.), !.

goal_expansion(A \== B, _, clpz, neq_free(A),[]) :- var(A), B == free, !.
goal_expansion(A \== B, _, clpz, neq_empty(A),[]) :- var(A), B == empty, !.

%cis(A,B) :-
%    phrase(cis_goals(B, A), Goals),
%    list_goal(Goals, Expansion),
%    call(Expansion).
/*
cis(A,B) :-
    cis_r(B,A).

cis_r(V,_) :- var(V), !, instantiation_error(cis_r(V,_)).
cis_r(n(N), n(N)).
cis_r(inf, inf).
cis_r(sup, sup).
cis_r(sign(A0), R) :-
    cis_r(A0, A),
    cis_sign(A, R).
cis_r(abs(A0), R) :-
    cis_r(A0, A),
    cis_abs(A, R).
cis_r(-A0, R) :-
    cis_r(A0, A),
    cis_uminus(A, R).
cis_r(A0+B0, R) :-
    cis_r(A0, A),
    cis_r(B0, B),
    cis_plus(A, B, R).
cis_r(A0-B0, R) :-
    cis_r(A0, A),
    cis_r(B0, B),
    cis_minus(A, B, R).
cis_r(min(A0,B0), R) :-
    cis_r(A0, A),
    cis_r(B0, B),
    cis_min(A, B, R).
cis_r(max(A0,B0), R) :-
    cis_r(A0, A),
    cis_r(B0, B),
    cis_max(A, B, R).
cis_r(A0*B0, R) :-
    cis_r(A0, A),
    cis_r(B0, B),
    cis_times(A, B, R).
cis_r(div(A0,B0), R) :-
    cis_r(A0, A),
    cis_r(B0, B),
    cis_div(A, B, R).
cis_r(A0//B0, R) :-
    cis_r(A0, A),
    cis_r(B0, B),
    cis_slash(A, B, R).
cis_r(A0^B0, R) :-
    cis_r(A0, A),
    cis_r(B0, B),
    cis_exp(A, B, R).
*/
%cis_lt(A,B) :- cis_gt(B,A).

%cis_leq(A,B) :- cis_geq(B,A).

% cis_gt only works for terms of depth 0 on both sides
%cis_gt(N, B) :- prolog:cis_gt(N,B).
%cis_gt(N, B) :- ( integer(N) -> cis_lt_numeric(B, N) ; N == sup, B \== sup ).

%cis_lt_numeric( A,N /* integer */) :- ( integer(A) -> A <  N ; A == inf ).
%cis_gt_numeric( A,N /* integer */) :- ( integer(A) -> A > N  ; A == sup ).

%cis_leq_numeric(A,N /* integer */) :- ( integer(A) -> A =< N ; A == inf ).
%cis_geq_numeric(A,N /* integer */) :- ( integer(A) -> A >= N ; A == sup ).


/*
cis_geq(A,B) :- (  integer(A) -> cis_leq_numeric(B, A)
                ;  A == inf   -> B == inf
                ;                A == sup
                ).
*/

%cis_min(A,B, Min) :- prolog:cis_min(A,B,Min).
/*
cis_min(A,B, Min) :- (  integer(A), integer(B) -> Min is min(A,B)
                     ;   inf == A              -> Min = inf
                     ;   sup == A              -> Min = B
                     ;               inf == B  -> Min = inf
                     ;               sup == B  -> Min = A
                     ).
*/
%cis_max(A,B, Max) :- prolog:cis_max(A,B,Max).
/*
cis_max(A,B, Max) :- (  integer(A), integer(B) -> Max is max(A,B)
                     ;   sup == A              -> Max = sup
                     ;   inf == A              -> Max = B
                     ;               inf == B  -> Max = A
                     ;               sup == B  -> Max = sup
                     ).
*/
%cis_plus(A,B,Plus) :- prolog:cis_plus(A,B,Plus).
/*
cis_plus(A,B,Plus) :- (  integer(A) -> (  integer(B) -> Plus is A+B
                                       ;  B == inf   -> Plus = inf
                                       ;  B == sup   -> Plus = sup
                                       )
                      ;  integer(B) -> Plus = A
                      ;  A == B     -> Plus = A
                      ).
*/
/*
cis_plus(A,B,Plus) :- (  integer(A), integer(B) -> Plus is A+B
                      ;  integer(A), B == inf   -> Plus = inf
                      ;  integer(A), B == sup   -> Plus = sup
                      ;  A == inf,   integer(B) -> Plus = inf
                      ;  A == sup,   integer(B) -> Plus = sup
                      ;  A == inf,   B == inf   -> Plus = inf
                      ;  A == sup,   B == sup   -> Plus = sup
                      ).
*/

%cis_minus(A,B,Minus) :- prolog:cis_minus(A,B,Minus).

%cis_minus(A,B,Minus) :- (  integer(A)           -> (  integer(B)  -> Minus is A-B
%                                                   ;  B == inf    -> Minus = sup
%                                                   ;  /* B == sup */ Minus = inf
%                                                   )
%                        ;  integer(B)           -> Minus = A
%                        ;  A == inf, B == sup   -> Minus = inf
%                        ;  A == sup, B == inf   -> Minus = sup
%     ).
%
/*
cis_minus(A,B,Minus) :- (  integer(A), integer(B) -> Minus is A-B
                        ;  integer(A), B == inf   -> Minus = sup
                        ;  integer(A), B == sup   -> Minus = inf
                        ;  A == inf,   integer(B) -> Minus = inf
                        ;  A == sup,   integer(B) -> Minus = sup
                        ;  A == inf,   B == sup   -> Minus = inf
                        ;  A == sup,   B == inf   -> Minus = sup
                        ).
*/

%cis_uminus(A, B) :- (  integer(A)  -> B is -A
%                    ;  A == sup    -> B = inf
%                    ;  /* A == inf */ B = sup
%                    ).

%cis_abs(A, Abs) :- ( integer(A) -> Abs is abs(A) ; Abs = sup ).

%cis_sign(A, Sign) :- (  integer(A)  -> Sign is sign(A)
%$                     ;  A == sup    -> Sign =  1
%                     ;  /* A == inf */ Sign = -1
%                     ).

% A bound times a bound.  As the original's cis_times/3 (with n(N) for N):
% inf*inf = sup*sup = sup, inf*sup = sup*inf = inf, an infinity times 0 is
% 0, times N =\= 0 an infinity by the sign of N.  (The version before
% compared inf and sup arithmetically -- A < 0 with A = inf or sup -- and
% had no case for inf*inf: X #= Y*2, X = 4 raised
% type_error(evaluable, inf/0); testing/regr_clpz_times.pl.)
cis_times(A, B, Times) :-
        (   integer(A) ->
            (   integer(B) -> Times is A*B
            ;   cis_times_inf(B, A, Times)
            )
        ;   integer(B) -> cis_times_inf(A, B, Times)
        ;   A == B     -> Times = sup           % inf*inf, sup*sup
        ;   Times = inf                         % inf*sup, sup*inf
        ).

% an infinity (inf or sup) times an integer
cis_times_inf(inf, N, P) :- ( N < 0 -> P = sup ; N > 0 -> P = inf ; P = 0 ).
cis_times_inf(sup, N, P) :- ( N < 0 -> P = inf ; N > 0 -> P = sup ; P = 0 ).

cis_div(X,Y,Z) :- (  integer(X) -> cis_div_(Y, X, Z)
                  ;  X == sup   -> ( Y cis_geq 0 -> Z = sup ; Z = inf )
                  ;  X == inf   -> ( Y cis_geq 0 -> Z = inf ; Z = sup )
                  ).

cis_div_(Y,X,Z) :- (  integer(Y)  -> (  Y =\= 0 -> Z is X // Y
                                     ;  X >= 0  -> Z = sup
                                     ;             Z = inf
                                     )
                   ;  Y == sup    -> Z = 0
                   ;  /* Y == inf */ Z = 0
                   ).

cis_slash(N,B,S) :- (  integer(N)             -> cis_slash_(B, N, S)
                    ;  /* N == sup ; N == inf */ S = N
                    ).

cis_slash_(B,A,S) :- (  integer(B)             -> S is A // B
                     ;  /* B == sup ; B == inf */ S = 0
                     ).

cis_exp(N,Y,R) :- (  integer(N)           -> cis_exp_(Y, N, R)
                  ;  N == inf, integer(Y) -> ( even(Y) -> R = sup ; R = inf )
                  ;  N == sup             -> R = sup
                  ).

cis_exp_(Y,N,R) :- (  integer(Y) -> R is N^Y
                   ;  Y == sup   -> R = sup
                   ;  Y == inf   -> R = inf
                   ).

cis_goals(V, V)          --> { var(V)     }, !.
cis_goals(N, N)          --> { integer(N) }, !.
cis_goals(inf, inf)      --> [].
cis_goals(sup, sup)      --> [].
cis_goals(sign(A0), R)   --> cis_goals(A0, A), [cis_sign(A, R)].
cis_goals(abs(A0), R)    --> cis_goals(A0, A), [cis_abs(A, R)].
cis_goals(-A0, R)        --> cis_goals(A0, A), [cis_uminus(A, R)].
cis_goals(A0+B0, R)      --> cis_goals(A0, A), cis_goals(B0, B), [cis_plus(A, B, R)].
cis_goals(A0-B0, R)      --> cis_goals(A0, A), cis_goals(B0, B), [cis_minus(A, B, R)].
cis_goals(min(A0,B0), R) --> cis_goals(A0, A), cis_goals(B0, B), [cis_min(A, B, R)].
cis_goals(max(A0,B0), R) --> cis_goals(A0, A), cis_goals(B0, B), [cis_max(A, B, R)].
cis_goals(A0*B0, R)      --> cis_goals(A0, A), cis_goals(B0, B), [cis_times(A, B, R)].
cis_goals(div(A0,B0), R) --> cis_goals(A0, A), cis_goals(B0, B), [cis_div(A, B, R)].
cis_goals(A0//B0, R)     --> cis_goals(A0, A), cis_goals(B0, B), [cis_slash(A, B, R)].
cis_goals(A0^B0, R)      --> cis_goals(A0, A), cis_goals(B0, B), [cis_exp(A, B, R)].

list_goal([], true).
list_goal([G|Gs], Goal) :-
%    prolog:nonemptylist_to_commalist_si([G|Gs],Goal).
    scanlist(list_goal_, Gs, G, Goal).

list_goal_(G, G0, (G0,G)).




/* - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - -
   Type definition and inspection of domains.
- - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - */

check_domain(D) :-
        (   var(D)       -> instantiation_error(D)
        ;   is_domain(D) -> true
        ;   domain_error(clpz_domain, D)
        ).

%domain_infimum(X-_, X).

:- use_module(library(blackboard)).
%:- bb_put(inf_cache_hit,0).
%:- bb_put(inf_cache_miss,0).

%xdomain_infimum(XDom, Inf) :-
%    prolog:xdomain_infimum(XDom,Inf).
/*
xdomain_infimum(Dom-_, Inf) :-
    (  nonvar(Inf0)
    -> bb_inc(inf_cache_hit),
       Inf0 = Inf
    ;  bb_inc(inf_cache_miss),
       domain_infimum(Dom,Inf0),
       Inf0 = Inf
    ).
*/

%domain_supremum(_-X, X).

%:- bb_put(sup_cache_hit,0).
%:- bb_put(sup_cache_miss,0).

%xdomain_supremum(XDom, Sup) :- prolog:xdomain_supremum(XDom, Sup).
/*
xdomain_supremum(Dom-Sup0, Sup) :-
    (  nonvar(Sup0)
    -> bb_inc(sup_cache_hit),
       Sup0 = Sup
    ;  bb_inc(sup_cache_miss),
       domain_supremum(Dom,Sup0),
       Sup0 = Sup
    ).
*/


%domain_num_elements(Dom,N) :- prolog:domain_num_elements(Dom,N).

% R. O'Keefe, M. Carlsson
% two variants, one for "u"p, one for "d"own
between1u(L, U, N) :- L=:=U, !, N = L.
between1u(L, _, L).
between1u(L, U, N) :- M is L+1,	between1u(M, U, N).

:- use_module(library(ints), [z_succ/2, z_pred/2]).
between1uX(L, U, X) :-
    (  L == U
    -> X = L
    ;  X = L
    ;  z_succ(L,L1),  %L1 is L+1,  % succ/2, but with neg numbers also...
       between1uX(L1,U,X)
    ).

between1dX(L, U, X) :-
    (  L == U
    -> X = U
    ;  X = U
    ;  z_pred(U,U0), % U0 is U-1,
       between1dX(L,U0,X)
    ).

between1d(L, U, N) :- L=:=U, !, N = L.
between1d(_, U, U).
between1d(L, U, N) :- M is U-1, between1d(L, M, N).

% a specialisation of `domain_direction_element/3`
:- use_module(library(between),[between/3]).

/* - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - -
   Test whether domain contains a given integer.
- - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - */

cis_leq3(A,B,C) :- cis_leq(A,B), cis_leq(B,C).

/* - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - -
   Test whether a domain contains another domain.
- - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - */

/* - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - -
   Remove an integer from a domain. The domain is traversed until an
   interval is reached from which the element can be removed, or until
   it is clear that no such interval exists.
- - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - */

%:- bb_put(domain_removeX__branch0,0).
%:- bb_put(domain_removeX__branch1,0).
%:- bb_put(domain_removeX__branch2a,0).
%:- bb_put(domain_removeX__branch2b,0).

% X must be finite, otherwise plain is/2 arithmetic doesn't work

%domain_remove_(L0, U0, X, D) :-

/* - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - -
   Remove all elements greater than / less than a constant.
- - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - */

/* - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - -
   Remove a whole domain from another domain. (Set difference.)
- - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - */

/* - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - -
   Complement of a domain
- - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - */

/* - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - -
   Convert domain to a list of disjoint intervals From-To.
- - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - */

/* - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - -
   To compute the intersection of two domains D1 and D2, we choose D1
   as the reference domain. For each interval of D1, we compute how
   far and to which values D2 lets us extend it.
- - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - */

/* - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - -
   Union of 2 domains.
- - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - */

/* - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - -
   Shift the domain by an offset.
- - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - */

/* - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - -
   The new domain contains all values of the old domain,
   multiplied by a constant multiplier.
- - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - */

/* - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - -
   similar to domain_expand/3, tailored for truncated division: an
   interval [From,To] is extended to [From*M, ((To+1)*M - 1)], i.e.,
   to all values that truncated integer-divided by M yield a value
   from interval.
- - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - */

/* - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - -
   Scale a domain down by a constant multiplier. Assuming (//)/2.
- - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - */

/* - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - -
   Similar to domain_contract, tailored for division, i.e.,
   {21,23} contracted by 4 is 5. It contracts "less".
- - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - */

/* - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - -
   Negate the domain. Left and Right sub-domains and bounds switch sides.
- - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - */

/* - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - -
   Construct a domain from a list of integers. Try to balance it.
- - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - */

list_to_disjoint_intervals([], []).
list_to_disjoint_intervals([N|Ns], Is) :-
        list_to_disjoint_intervals(Ns, N, N, Is).

list_to_disjoint_intervals([], M, N, [M-N]).
list_to_disjoint_intervals([B|Bs], M, N, Is) :-
        (   B =:= N + 1 ->
            list_to_disjoint_intervals(Bs, M, B, Is)
        ;   Is = [M-N|Rest],
            list_to_disjoint_intervals(Bs, B, B, Rest)
        ).

/* - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - -
   DOMAIN REPRESENTATION: a domain is a list
   [L1-U1, L2-U2, ...] of intervals in ascending order, canonical:
     - Li cis_leq Ui, and L(i+1) > U(i)+1 (disjoint, not adjacent);
     - inf can only be L1, sup only the last U;
     - [] is the empty domain.
   Being canonical, two domains are equal as sets iff they are ==.
- - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - */

% domain_contains/2, domain_remove(X)/3, domain_remove_greater_than(X)/3,
% domain_remove_smaller_than(X)/3, domain_subtract/3, domains_intersection(_)/3,
% domains_union/3, domain_shift/3, domain_negate/2, domain_negate_and_shift/3,
% findom_fininf_removed/3 and findom_finsup_removed/3 are in library(xclpz)
% (OCaml), as are domain_infimum/2, domain_supremum/2, domain_num_elements/2
% and domain_singleton/2.


is_domain([]).
is_domain([L-U|Is]) :-
        is_bound(L), is_bound(U), L cis_leq U,
        is_domain_(Is, U).

is_domain_([], _).
is_domain_([L-U|Is], U0) :-
        integer(U0), integer(L), L > U0 + 1,
        is_bound(U), L cis_leq U,
        is_domain_(Is, U).

default_domain([inf-sup]).

domain_up_element([L-U|Is], E) :-
    (  between(L, U, E)
    ;  domain_up_element(Is, E)
    ).

domain_down_element(Is, E) :- reverse(Is, Rs), domain_down_element_(Rs, E).
domain_down_element_([L-U|Rs], E) :-
    (  between1dX(L, U, E)
    ;  domain_down_element_(Rs, E)
    ).

% fails for an empty Dom (as the former tree-based version did)
domain_subdomain([I|Is], Sub) :- subdomain_(Sub, I, Is).
subdomain_([], _, _).
subdomain_([SL-SU|Ss], L-U, Is) :-
    (  U cis_lt SL -> Is = [I|Is1], subdomain_([SL-SU|Ss], I, Is1)
    ;  L cis_leq SL, SU cis_leq U, subdomain_(Ss, L-U, Is)
    ).

% X integer; fails if X is not in the domain
% G integer; fails if nothing is removed
% V integer; fails if nothing is removed
domain_complement(D, C) :-
        default_domain(Default),
        domain_subtract(Default, D, C).

domain_intervals(D, D).

% fails for the empty domain (as the former tree-based version did)
domain_expand(D0, M, D) :-
        (   M < 0 ->
            domain_negate(D0, D1),
            M1 is abs(M),
            domain_expand_(D1, M1, D)
        ;   M =:= 1 -> D = D0
        ;   domain_expand_(D0, M, D)
        ).

domain_expand_([], _, []).
domain_expand_([L0-U0|Is0], M, [L-U|Is]) :-
        L cis L0*M, U cis U0*M,
        domain_expand_(Is0, M, Is).

domain_expand_more(D0, M, D) :-
        (   M < 0 -> domain_negate(D0, D1), M1 is abs(M)
        ;   D1 = D0, M1 = M
        ),
        domain_expand_more_(D1, M1, D).

domain_expand_more_([], _, []).
domain_expand_more_([From0-To0|Is0], M, [From-To|Is]) :-
        (   From0 cis_leq 0 ->
            From cis (From0-1)*M + 1
        ;   From cis From0*M
        ),
        (   To0 cis_lt 0 ->
            To cis To0*M
        ;   To cis (To0+1)*M - 1
        ),
        domain_expand_more_(Is0, M, Is).

domain_contract(D0, M, D) :-
        (   M < 0 -> domain_negate(D0, D1), M1 is abs(M)
        ;   D1 = D0, M1 = M
        ),
        contract_map_(D1, M1, Is),
        merge_intervals(Is, D).

% an interval without a multiple of M (e.g. 11-11, M = 4) yields From > To
% and is dropped (the former tree-based version kept it as a bogus interval)
contract_map_([], _, []).
contract_map_([From0-To0|Is0], M, Is) :-
        (   From0 cis_geq 0 ->
            From cis (From0 + M - 1) // M
        ;   From cis From0 // M
        ),
        (   To0 cis_geq 0 ->
            To cis To0 // M
        ;   To cis (To0 - M + 1) // M
        ),
        (   From cis_gt To -> Is = Is1
        ;   Is = [From-To|Is1]
        ),
        contract_map_(Is0, M, Is1).

domain_contract_less(D0, M, D) :-
        (   M < 0 -> domain_negate(D0, D1), M1 is abs(M)
        ;   D1 = D0, M1 = M
        ),
        contract_less_map_(D1, M1, Is),
        merge_intervals(Is, D).

contract_less_map_([], _, []).
contract_less_map_([From0-To0|Is0], M, [From-To|Is]) :-
        From cis From0 // M, To cis To0 // M,
        contract_less_map_(Is0, M, Is).

list_to_domain(List0, D) :-
        (   List0 == [] -> D = []
        ;   sort(List0, List),
            list_to_disjoint_intervals(List, D)
        ).

intervals_to_domain(Is, Is).

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

%% ?Var in +Domain
%
%  Var is an element of Domain. Domain is one of:
%
%         * Integer
%           Singleton set consisting only of _Integer_.
%         * Lower..Upper
%           All integers _I_ such that _Lower_ =< _I_ =< _Upper_.
%           _Lower_ must be an integer or the atom *inf*, which
%           denotes negative infinity. _Upper_ must be an integer or
%           the atom *sup*, which denotes positive infinity.
%         * Domain1 \/ Domain2
%           The union of Domain1 and Domain2.

Var in Dom :- clpz_in(Var, Dom).

clpz_in(V, D) :-
        (   nonvar(D), D = \ D0, not_in_fast(V, D0, Put) -> call(Put)  % [SK] V in \ (1\/5)
        ;   fd_variable(V),
            drep_to_domain(D, Dom),
            domain(V, Dom)
        ).

fd_variable(V) :-
        (   var(V)     -> true
        ;   integer(V) -> true
        ;   type_error(integer, V)
        ).

%% +Vars ins +Domain
%
%  The variables in the list Vars are elements of Domain.

Vs ins D :-
        fd_must_be_list(Vs),
        maplist(fd_variable, Vs),
        drep_to_domain(D, Dom),
        domains(Vs, Dom).

domain(Vs,Lo,Hi) :- Vs ins Lo..Hi. % stay SICStus compatible [SK]

fd_must_be_list(Ls) :-
        (   fd_var(Ls) -> type_error(list, Ls)
        ;   must_be(list, Ls)
        ).

fd_must_be_list(Ls, Where) :-
        (   fd_var(Ls) -> type_error(list, Ls, Where)
        ;   must_be(list, Where, Ls)
        ).

%% indomain(?Var)
%
% Bind Var to all feasible values of its domain on backtracking. The
% domain of Var must be finite.
indomain(Var) :- labeling([enum],[Var]).
%% label(+Vars)
%
% Equivalent to labeling([], Vars).

label(Vs) :- labeling([], Vs).


%% labeling(+Options, +Vars)
%
% Assign a value to each variable in Vars. Labeling means systematically
% trying out values for the finite domain   variables  Vars until all of
% them are ground. The domain of each   variable in Vars must be finite.
% Options is a list of options that   let  you exhibit some control over
% the search process. Several categories of options exist:
%
% The variable selection strategy lets you specify which variable of
% Vars is labeled next and is one of:
%
%   * leftmost
%   Label the variables in the order they occur in Vars. This is the
%   default.
%
%   * ff
%   _|First fail|_. Label the leftmost variable with smallest domain next,
%   in order to detect infeasibility early. This is often a good
%   strategy.
%
%   * ffc
%   Of the variables with smallest domains, the leftmost one
%   participating in most constraints is labeled next.
%
%   * min
%   Label the leftmost variable whose lower bound is the lowest next.
%
%   * max
%   Label the leftmost variable whose upper bound is the highest next.
%
% The value order is one of:
%
%   * up
%   Try the elements of the chosen variable's domain in ascending order.
%   This is the default.
%
%   * down
%   Try the domain elements in descending order.
%
% The branching strategy is one of:
%
%   * step
%   For each variable X, a choice is made between X = V and X #\= V,
%   where V is determined by the value ordering options. This is the
%   default.
%
%   * enum
%   For each variable X, a choice is made between X = V_1, X = V_2
%   etc., for all values V_i of the domain of X. The order is
%   determined by the value ordering options.
%
%   * bisect
%   For each variable X, a choice is made between X #=< M and X #> M,
%   where M is the midpoint of the domain of X.
%
% At most one option of each category can be specified, and an option
% must not occur repeatedly.
%
% The order of solutions can be influenced with:
%
%   * min(Expr)
%   * max(Expr)
%
% This generates solutions in ascending/descending order with respect
% to the evaluation of the arithmetic expression Expr. Labeling Vars
% must make Expr ground. If several such options are specified, they
% are interpreted from left to right, e.g.:
%
% ==
% ?- [X,Y] ins 10..20, labeling([max(X),min(Y)],[X,Y]).
% ==
%
% This generates solutions in descending order of X, and for each
% binding of X, solutions are generated in ascending order of Y. To
% obtain the incomplete behaviour that other systems exhibit with
% "maximize(Expr)" and "minimize(Expr)", use once/1, e.g.:
%
% ==
% once(labeling([max(Expr)], Vars))
% ==
%
% Labeling is always complete, always terminates, and yields no
% redundant solutions.
%

labeling(Options, Vars) :-
        must_be(list, labeling(Options, Vars)-1, Options),
        fd_must_be_list(Vars, labeling(Options, Vars)-2),
        maplist(finite_domain(labeling(Options, Vars), 2), Vars),
        label(Options, Options, default(leftmost), default(up), default(step), [], upto_ground, Vars).


finite_domain(Goal, Arg, Var) :-
        (   fd_get(Var, Dom, _) ->
            (   domain_infimum(Dom, Inf), integer(Inf), domain_supremum(Dom, Sup), integer(Sup) -> true
            ;   illarg(var, Goal, Arg)
            )
        ;   integer(Var) -> true
        ;   must_be(integer, Goal-Arg, Var)
        ).

finite_domain(Var) :-
        finite_domain(finite_domain(Var), 1, Var).

label([O|Os], Options, Selection, Order, Choice, Optim, Consistency, Vars) :-
        (   var(O) -> illarg(var, labeling(Options, Vars), 1)
        ;   override(selection, Selection, O, Options, S1) ->
            label(Os, Options, S1, Order, Choice, Optim, Consistency, Vars)
        ;   override(order, Order, O, Options, O1) ->
            label(Os, Options, Selection, O1, Choice, Optim, Consistency, Vars)
        ;   override(choice, Choice, O, Options, C1) ->
            label(Os, Options, Selection, Order, C1, Optim, Consistency, Vars)
        ;   optimisation(O) ->
            label(Os, Options, Selection, Order, Choice, [O|Optim], Consistency, Vars)
        ;   consistency(O, O1) ->
            label(Os, Options, Selection, Order, Choice, Optim, O1, Vars)
        ;   domain_error(labeling_option, O)
        ).
label([], _, Selection, Order, Choice, Optim0, Consistency, Vars) :-
        maplist(arg(1), [Selection,Order,Choice], [S,O,C]),
        (   Optim0 == [] ->
            label(Vars, S, O, C, Consistency)
        ;   reverse(Optim0, Optim),
            exprs_singlevars(Optim, SVs),
            optimise(Vars, [S,O,C], SVs)
        ).

% Introduce new variables for each min/max expression to avoid
% reparsing expressions during optimisation.

exprs_singlevars([], []).
exprs_singlevars([E|Es], [SV|SVs]) :-
        E =.. [F,Expr],
        #Single #= Expr,
        SV =.. [F,Single],
        exprs_singlevars(Es, SVs).

all_dead(fd_props(Bs,Gs,Os)) :-
        all_dead_(Bs),
        all_dead_(Gs),
        all_dead_(Os).

all_dead_([]).
all_dead_([propagatr(_,S)|Ps]) :- get_mutable(dead,S), all_dead_(Ps).

%:- bb_put(label_nonvar,0).
%:- bb_put(label_var,0).
%:- bb_put(label_no_var,0).

label__ff_up_bisect_uptoGround([]).
label__ff_up_bisect_uptoGround([V|Vs]) :-
    (  nonvar(V)
    -> label__ff_up_bisect_uptoGround(Vs)
    ;  fd_size_(V, S),
       integer(S),
       find_ff(Vs, V, S, Var),
       delete_eq([V|Vs], Var, RVars),
       bisect_ff_up_variable(Var,[Var|RVars])
    ).



bisect_ff_up_variable(V, Vars0) :-
    get_atts(V, clpz(Vm)),
    get_mutable(Vats,Vm),

    Vats = t(_,XDom0,Ps,Q),

    XDom0 = Dom0-_,

    xdomain_fininf(XDom0,Inf),
    xdomain_finsup(XDom0,Sup),

    Mid0 is (Inf + Sup) >> 1, % // 2,
    ( Mid0 == Sup -> z_pred(Mid0, Mid) /*Mid is Mid0 - 1 */ ; Mid = Mid0 ),
    z_succ(Mid,Mid1), % Mid1 is Mid+1,

    domain_remove_greater_thanX(Dom0,Mid ,DomL),
    domain_remove_smaller_thanX(Dom0,Mid1,DomR),

    (  XDom1 = DomL-[]
    ;  XDom1 = DomR-Sup
    ),

    put_terminatingD_xdom(V,Vats,Vm, XDom1, Ps, Q),
    do_queue(Q),

    label__ff_up_bisect_uptoGround(Vars0).



label([], _, _, _, Consistency) :-
    (  Consistency == upto_ground
    -> true
    ;  Consistency = upto_in(I0,I)
    -> I0 = I
    ;  Consistency == upto_in
    ).
label([V|Vs], Selection, Order, Choice, Consistency) :-
    (  nonvar(V)
    ->% bb_inc(label_nonvar),
       label(Vs, Selection, Order, Choice, Consistency)
    ;%  bb_inc(label_var),
       Vars = [V|Vs],
       select_var(Selection, Vars, Var, RVars),
%       (  Selection == ff
%       -> select_var_ff(Vars, Var, RVars)
%       ;  select_var(Selection, Vars, Var, RVars)
%       ),
       (  Consistency == upto_ground
       -> choice_order_variable(Choice, Order, Var, RVars, Vars, Selection, Consistency)
       ;  Consistency = upto_in(I0,I), fd_get(Var, _, Ps), all_dead(Ps)
       -> fd_size(Var, Size),
          I1 is I0*Size,
          label(RVars, Selection, Order, Choice, upto_in(I1,I))
       ;  Consistency = upto_in, fd_get(Var, _, Ps), all_dead(Ps)
       -> label(RVars, Selection, Order, Choice, Consistency)
          %          ;  %write(c),
%             choice_order_variable(Choice, Order, Var, RVars, Vars, Selection, Consistency)
       )
%       ;  bb_inc(label_no_var),
%          label(RVars, Selection, Order, Choice, Consistency)
%       )
    ).


% Var may have been bound meanwhile (propagation runs nested, after every
% unification), then only compare -- as the original's  F = n(X)  does.
% put_atts/2 on the bound Var threw uninstantiation_error.
assign_value_vm_q(Var-Attr,Value,Q) :-
    (  var(Var)
    -> get_mutable(t(_,Dom-_,Ps,_),Attr),
       domain_contains(Dom, Value),
       put_atts(Var, -clpz(_)),
       Var = Value,
       trigger_props(Ps,Q)
    ;  Var =:= Value
    ).


%domain_singleton(F-F,F).

unsafe_assign_value_q(Var,Value,Ps,Q) :-      % see assign_value_vm_q/3
    (  var(Var)
    -> put_atts(Var, -clpz(_)),
       Var = Value,
       trigger_props(Ps,Q)
    ;  Var =:= Value
    ).



%:- bb_put(xi_nonvar,0).
%:- bb_put(xi_var,0).
%:- bb_put(xs_nonvar,0).
%:- bb_put(xs_var,0).

:- discontiguous choice_order_variable/7.  % clauses are split by inf_sup_mid_mid1/4 below
choice_order_variable(step, Order, Var, Vars, Vars0, Selection, Consistency) :-
    get_atts(Var, clpz(Attr)),
    get_mutable(t(LRS,Dom-_,Ps,Q),Attr),

    (  Order == up -> findom_fininf_removed(Dom,Next,Dom1)
    ;                 findom_finsup_removed(Dom,Next,Dom1)
    ),

    Ps = fd_props(Gs,Bs,Os),
    trigger_props_(Os,Q), % dom.ch.
    trigger_props_(Bs,Q), % bnds.ch.

    (  domain_singleton(Dom1, F)   % Dom1 = F-F, integer(F)
    -> trigger_props_(Gs,Q),
       put_atts(Var,-clpz(_)),
       Vars1 = Vars,
       (  Var = Next
       ;  Var = F
       )

    ;  trigger_props_(Gs,Q),
       put_atts(Var,-clpz(_)),
       Var   = Next,
       Vars1 = Vars
    ;  Dom1 \== [],
       update_mutable(t(LRS,Dom1-[],Ps,Q),Attr),
       Vars1 = Vars0
    ),
    do_queue(Q),
    label(Vars1, Selection, Order, step, Consistency).

choice_order_variable(enum, Order, Var, Vars, _, Selection, Consistency) :-
    get_atts(Var, clpz(Attr)),
    get_mutable(t(_,Dom0-_,Ps,Q),Attr),

    trigger_props(Ps,Q), % MOVABLE!
    put_atts(Var,-clpz(_)),

    (     Order == up   -> domain_up_element(  Dom0, Var)
    ;  /* Order == down */ domain_down_element(Dom0, Var)
    ),

    do_queue(Q),

    label(Vars, Selection, Order, enum, Consistency).


inf_sup_mid_mid1(Inf, Sup, Mid,Mid1) :-
    Mid0 is (Inf + Sup) >> 1, % // 2,
    ( Mid0 == Sup -> z_pred(Mid0, Mid) /*Mid is Mid0 - 1 */ ; Mid = Mid0 ),
    z_succ(Mid,Mid1). % Mid1 is Mid+1,

inf_sup_mid_mid1X(Inf, Sup, Mid,Mid1) :-
    Mid0 is (Inf + Sup) >> 1, % // 2,
    Mid = Mid0, % ( Mid0 == Sup -> z_pred(Mid0, Mid) /*Mid is Mid0 - 1 */ ; Mid = Mid0 ),
    z_succ(Mid,Mid1). % Mid1 is Mid+1,

%:- bb_put(bisect_inf_plus_one_eq_sup,0).
%:- bb_put(bisect_inf_plus_one_neq_sup,0).

%:- bb_put(bisect_dom_singleton,0).
%:- bb_put(bisect_dom_nonsingleton,0).



choice_order_variable(bisect, Order, V, Vars, Vars0, Selection, Consistency) :-
    get_atts(V, clpz(Vm)),
    get_mutable(Vats,Vm),

    Vats = t(_,XDom0,Ps,Q),
    arg(1,XDom0,Dom0),

%    XDom0 = Dom0-_,

    xdomain_fininf(XDom0,Inf),
    xdomain_finsup(XDom0,Sup),

    (  z_succ(Inf,Sup)
    -> %bb_inc(bisect_inf_plus_one_eq_sup),
       trigger_props(Ps,Q), % MOVABLE!
       put_atts(V,-clpz(_)),

       unify_or(Order,Inf,Sup,V),
%       (     Order == up   -> unify_or(Inf,Sup,V) % ( V = Inf ; V = Sup ) % domain_up_element(  Dom0, V)
%       ;  /* Order == down */ unify_or(Sup,Inf,V) % ( V = Sup ; V = Inf ) % domain_down_element(Dom0, V)
%       )

       Vars1 = Vars
%       do_queue(Q),
%       label(Vars, Selection, Order, bisect, Consistency)
%       label(Vars0, Selection, Order, bisect, Consistency)

    
    ;  %bb_inc(bisect_inf_plus_one_neq_sup),
       Vars0 = Vars1,
       Mid is (Inf + Sup) >> 1, % // 2,
%%       ( Mid0 == Sup -> z_pred(Mid0, Mid) /*Mid is Mid0 - 1 */ ; Mid = Mid0 ),
%       Mid0 is (Inf + Sup) >> 1, % // 2,
%       ( Mid0 == Sup -> z_pred(Mid0, Mid) /*Mid is Mid0 - 1 */ ; Mid = Mid0 ),
       z_succ(Mid,Mid1), % Mid1 is Mid+1,
       %    ( Mid0 == Sup -> Mid is Mid0 - 1 ; Mid = Mid0 ),
       %    Mid1 is Mid+1,

       domain_remove_greater_thanX(Dom0,Mid ,DomL),
       domain_remove_smaller_thanX(Dom0,Mid1,DomR),
%       XDomL = DomL-_,
%       XDomR = DomR-Sup,

%5       Ps = fd_props(Gs,Bs,Os),
%       trigger_props_(Os,Q), % dom.ch.
%       trigger_props_(Bs,Q), % bnds.ch.


       unify_or(Order,DomL-[],DomR-Sup,XDom1),
%       (     Order ==  up  -> ( XDom1 = XDomL ; XDom1 = XDomR )
%       ;  /* Order == down */ ( XDom1 = XDomR ; XDom1 = XDomL )
%       ),
%       (  domain_singleton(XDom1,F)
%       -> bb_inc(bisect_dom_singleton),
%          trigger_props_(Bs,Q) % bnds.ch.
%       ;  bb_inc(bisect_dom_nonsingleton),
%          true
%       ),
%       update_mutable(t(.,XDom1,Ps,Q),Vm),

       put_terminatingD_xdom(V,Vats,Vm, XDom1, Ps, Q)
%       put_terminatingD_xdom(    V,Vats,Vm, XDom1, Ps, Q)
%      put_terminatingD_xdom_neq(X,Xats,XatsM, XD1, XPs, Q)
       
    ),
    do_queue(Q),
    label(Vars1, Selection, Order, bisect, Consistency).



override(What, Prev, Value, Options, Result) :-
        call(What, Value),
        override_(Prev, Value, Options, Result).

override_(default(_), Value, _, user(Value)).
override_(user(Prev), Value, Options, _) :-
        (   Value == Prev ->
            domain_error(nonrepeating_labeling_options, Options)
        ;   domain_error(consistent_labeling_options, Options)
        ).

selection(ff).
selection(ffc).
selection(min).
selection(max).
selection(leftmost).

choice(step).
choice(enum).
choice(bisect).

order(up).
order(down).

consistency(upto_in(I) , upto_in(1,I)).
consistency(upto_in    , upto_in     ).
consistency(upto_ground, upto_ground ).

optimisation(min(_)).
optimisation(max(_)).


%:- bb_put(select_var_ff__dom_size_eq_two,0).
%:- bb_put(select_var_ff__dom_size_neq_two,0).
%
%list_vars([],[]).
%list_vars([X|Xs],Vs) :-
%    (  integer(X)
%    -> list_vars(Xs,Vs)
%    ;  Vs = [X|Vs0],
%       list_vars(Xs,Vs0)
%    ).

% Vs == []: only one variable left (on the last level of the search tree,
% the most of its nodes) -- it is the choice of every strategy: no domain
% sizes, no find_*/delete_eq.  labeling/2 rejects infinite domains before
% (instantiation_error).
select_var(leftmost, [Var|Vars], Var, Vars).
select_var(min, [V|Vs], Var, RVars) :-
    (  Vs == [] -> Var = V, RVars = []
    ;  find_min(Vs, V, Var),
       delete_eq([V|Vs], Var, RVars)
    ).
select_var(max, [V|Vs], Var, RVars) :-
    (  Vs == [] -> Var = V, RVars = []
    ;  find_max(Vs, V, Var),
       delete_eq([V|Vs], Var, RVars)
    ).
select_var(ff, [V|Vs], Var, RVars) :-
    (  Vs == [] -> Var = V, RVars = []
    ;  fd_size_(V, S),
%      find_ffX(Vs, V, S, Var, RVars0),
%      delete_eqX([V|RVars0], Var, RVars).
       (  S == 2
       -> Var = V, list_vars(Vs,RVars) % RVars = Vs % bb_inc(select_var_ff__dom_size_eq_two)
       ;  %bb_inc(select_var_ff__dom_size_neq_two),
          integer(S),
          find_ff(Vs, V, S, Var),
          delete_eq([V|Vs], Var, RVars)
       )
    ).


select_var(ffc, [V|Vs], Var, RVars) :-
    (  Vs == [] -> Var = V, RVars = []
    ;  find_ffc(Vs, V, Var),
       delete_eq([V|Vs], Var, RVars)
    ).

select_var_ff([V|Vs], Var, RVars) :-
%    VVs = [V|Vs],
    fd_size_(V, S),
%    find_ffX(Vs, V, S, Var, RVars0),
%    delete_eqX([V|RVars0], Var, RVars).
    (  S == 2
    -> Var = V, RVars = Vs % bb_inc(select_var_ff__dom_size_eq_two)
    ;  %bb_inc(select_var_ff__dom_size_neq_two),
       integer(S),
       find_ff(Vs, V, S, Var),
       delete_eq([V|Vs], Var, RVars)
    ).


% NB: like find_ff/4, skip the elements already bound -- an integer smaller
% (larger) than every bound would otherwise be "selected", and
% choice_order_variable/7 does get_atts/2 on it (uninstantiation_error)
find_min([], Var, Var).
find_min([V|Vs], CM, Min) :-
    (  nonvar(V)
    -> find_min(Vs, CM, Min)
    ;  min_lt(V, CM)
    -> find_min(Vs, V,  Min)
    ;  find_min(Vs, CM, Min)
    ).

find_max([],    Var, Var).
find_max([V|Vs], CM, Max) :-
    (  nonvar(V)
    -> find_max(Vs, CM, Max)
    ;  max_gt(V, CM)
    -> find_max(Vs, V,  Max)
    ;  find_max(Vs, CM, Max)
    ).

find_ff([],     Var,  _, Var).
find_ff([V|Vs], CM,  S0, FF) :-
    (  nonvar(V)
    -> find_ff(Vs, CM, S0, FF)
    ;  fd_size_(V, S1),
       (  S1 == 2
       -> V = FF                % early out
       ;  S1 < S0
       -> find_ff(Vs, V,  S1, FF)
       ;  find_ff(Vs, CM, S0, FF)
       )
    ).

find_ffX([],     Var,  _, Var, []).
find_ffX([V|Vs], CM,  S0, FF, Vars0) :-
    (  nonvar(V)
    -> find_ffX(Vs, CM, S0, FF, Vars0)
    ;  fd_size_(V, S1),

%       (  S1 == 2
%       -> V = FF, Vars0 = [V|Vs]                % early out
       ( Vars0 = [V|Vars1],
          (  S1 < S0
          -> find_ffX(Vs, V,  S1, FF,Vars1)
          ;  find_ffX(Vs, CM, S0, FF,Vars1)
          )
       )
    ).


find_ffc([], Var, Var).
find_ffc([V|Vs], Prev, FFC) :-
        (   nonvar(V) ->
            find_ffc(Vs, Prev, FFC)
        ;   ffc_lt(V, Prev) ->
            find_ffc(Vs, V,    FFC)
        ;   find_ffc(Vs, Prev, FFC)
        ).


ffc_lt(X, Y) :-
        (   fd_get(X, XD, XPs) ->
            domain_num_elements(XD, NXD),
            integer(NXD)
        ;   NXD = 1, XPs = []
        ),
        (   fd_get(Y, YD, YPs) ->
            domain_num_elements(YD, NYD),
            integer(NYD)
        ;   NYD = 1, YPs = []
        ),
        (   NXD < NYD -> true
        ;   NXD = NYD,
            props_number(XPs, NXPs),
            props_number(YPs, NYPs),
            NXPs > NYPs
        ).

min_lt(X,Y) :- bounds(X,LX,_), bounds(Y,LY,_), LX < LY.

max_gt(X,Y) :- bounds(X,_,UX), bounds(Y,_,UY), UX > UY.

bounds(X, L, U) :-
        (   fd_get(X, Dom, _) ->
            domain_infimum(Dom,  L),
            integer(L),
            domain_supremum(Dom, U),
            integer(U)
        ;   L = X, U = L
        ).


delete_eq([],     _, []).
delete_eq([X|Xs], Y, List) :-
    (  nonvar(X)
    -> % bb_inc(delete_eq__nonvar),
       delete_eq(Xs, Y, List)
    ;  X == Y
    -> % bb_inc(delete_eq__identical),
       List = Xs                        % found first equal, skip the rest of the list
    ;  List = [X|Tail],
       delete_eq(Xs, Y, Tail)
    ).


delete_eqX([],     _, []).
delete_eqX([X|Xs], Y, List) :-
    (  X == Y
    -> % bb_inc(delete_eq__identical),
       List = Xs                        % found first equal, skip the rest of the list
%    ;  nonvar(X)
%    -> % bb_inc(delete_eq__nonvar),
%       delete_eq(Xs, Y, List)
    ;  List = [X|Tail],
       delete_eqX(Xs, Y, Tail)
    ).


/* - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - -
   contracting/1 -- subject to change

   This can remove additional domain elements from the boundaries.
- - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - */

contracting(Vs) :-
        must_be(list, contracting(Vs)-1, Vs),
        maplist(finite_domain(contracting(Vs), 1), Vs),
        contracting(Vs, false, Vs).

contracting([], Repeat, Vars) :-
        (   Repeat -> contracting(Vars, false, Vars)
        ;   true
        ).
contracting([V|Vs], Repeat, Vars) :-
        fd_inf(V, Min),
        (   \+ \+ (V = Min) ->
            fd_sup(V, Max),
            (   \+ \+ (V = Max) ->
                contracting(Vs, Repeat, Vars)
            ;   V #\= Max,
                contracting(Vs, true, Vars)
            )
        ;   V #\= Min,
            contracting(Vs, true, Vars)
        ).

/* - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - -
   fds_sespsize(Vs, S).

   S is an upper bound on the search space size with respect to finite
   domain variables Vs.
- - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - */

fds_sespsize(Vs, S) :-
        must_be(list, Vs),
        maplist(fd_variable, Vs),
        fds_sespsize(Vs, 1, S1),
        bound_portray(S1, S).

fd_size_(V, S) :-
    (  fd_getXDom(V, XD)
    -> xdomain_size(XD, S)          % cached in XD, see xdomain_size/2
    ;  S = 1
    ).

fds_sespsize([], S, S).
fds_sespsize([V|Vs], S0, S) :-
        fd_size_(V, S1),
        S2 cis S0*S1,
        fds_sespsize(Vs, S2, S).

/* - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - -
   Optimisation: find a solution, then a better one, until there is none.
   Each is left by an exception that takes the value of the expression with
   it, so nothing of the search remains.
   [SK] The original keeps the best value in the clause database.  Then an
   optimisation within another one (by a goal woken while labeling) removed
   the value of the outer one, and engines could not optimise at all (no
   side effects).
- - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - */

optimise(Vars, Options, Whats) :-
        Whats = [What|WhatsRest],
        best_value(Vars, Options, What, Val),
        arg(1, What, Expr),
        append(WhatsRest, Options, Options1),
        (   Expr #= Val,
            labeling(Options1, Vars)
        ;   Expr #\= Val,
            optimise(Vars, Options, Whats)
        ).

best_value(Vars, Options, What, Val) :-
        functor(What, Direction, _),
        arg(1, What, Expr),
        solution_value(true, Vars, Options, Expr, Val0),
        must_be(ground, Val0),
        better_value(Direction, Vars, Options, Expr, Val0, Val).

better_value(Direction, Vars, Options, Expr, Val0, Val) :-
        (   solution_value(tighten(Direction,Expr,Val0), Vars, Options, Expr, Val1) ->
            better_value(Direction, Vars, Options, Expr, Val1, Val)
        ;   Val = Val0
        ).

% Out of time (time_limit_exceeded): as if there was no other solution, so
% the best one until then is taken.
solution_value(Goal, Vars, Options, Expr, Val) :-
        catch((call(Goal), labeling(Options, Vars), throw(solution_value(Expr))),
              Ball,
              (   Ball = solution_value(Val0) -> Val0 = Val
              ;   Ball == time_limit_exceeded -> false
              ;   throw(Ball)
              )).

tighten(min, E, V) :- E #< V.
tighten(max, E, V) :- E #> V.

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

%% all_different(+Vars)
%
% Like all_distinct/1, but with weaker propagation.

all_different(Ls) :-
        fd_must_be_list(Ls, all_different(Ls)-1),
        maplist(fd_variable, Ls),
        Ls ins inf..sup,
        all_different_(Ls).

% Integers in the list: pairwise distinct, removed from every variable's
% domain; that may bind further variables, so repeat on the rest.
all_different_(Ls) :-
        ints_vars(Ls, Ns, Vs),
        (  Ns == []
        -> all_different_vars(Vs)
        ;  sort(Ns, Ns1),
           length(Ns, L), length(Ns1, L),
           vars_neq_nums(Vs, Ns1),
           all_different_(Vs)
        ).

ints_vars([], [], []).
ints_vars([X|Xs], Ns, Vs) :-
        (  var(X) -> Vs = [X|Vs1], ints_vars(Xs, Ns, Vs1)
        ;  Ns = [X|Ns1], ints_vars(Xs, Ns1, Vs)
        ).

vars_neq_nums([], _).
vars_neq_nums([V|Vs], Ns) :-
        neq_nums(Ns, V),
        vars_neq_nums(Vs, Ns).

neq_nums([], _).
neq_nums([N|Ns], V) :- V #\= N, neq_nums(Ns, V).

all_different_vars(Ls) :-
        map_to_aux_repr(Ls,Triples),
        create_mutable(Triples,SharedState),
        fire_up_all_different_propagators(Triples,SharedState),
        do_queue.


fire_up_all_different_propagators([]            ,_MIState).
fire_up_all_different_propagators([t(V,_M,I)|Xs], MIState) :-
    make_propagator(pdifferentNU(V,I,MIState), Prop),
    init_propagator(V, Prop),
    trigger_prop(Prop),
    fire_up_all_different_propagators(Xs, MIState).


map_to_aux_repr(Zs, Xs) :-
    map_to_aux_repr_(Zs, Xs, 1).

map_to_aux_repr_([], [], _).
map_to_aux_repr_([V|Vs], [t(V,M,I)|Xs], I) :-
    var(V),
    get_atts(V, clpz(M)),
    I1 is I+1,
    map_to_aux_repr_(Vs,Xs,I1).


%all_different([], _, _).
%all_different([X|Right], Left, Orig) :-
%        (  nonvar(X)
%        -> exclude_fire(Left, Right, X)
%        ;  append(Left,Right,LeftRight),
%           make_propagator(pdifferent(LeftRight,X,Orig), Prop),
%           init_propagator(X, Prop),
%           trigger_prop(Prop)
%        ),
%        all_different(Right, [X|Left], Orig).


%% all_distinct(+Vars).
%
%  True iff Vars are pairwise distinct. For example, all_distinct/1
%  can detect that not all variables can assume distinct values given
%  the following domains:
%
%  ==
%  ?- maplist(in, Vs,
%             [1\/3..4, 1..2\/4, 1..2\/4, 1..3, 1..3, 1..6]),
%     all_distinct(Vs).
%  false.
%  ==

all_distinct(Ls) :-
        fd_must_be_list(Ls, all_distinct(Ls)-1),
        maplist(fd_variable, Ls),
        make_propagator(pdistinct(Ls), Prop),
        distinct_attach(Ls, Prop, []),
        trigger_once(Prop).

%% nvalue(?N, +Vars).
%
%  True if N is the number of distinct values taken by Vars. Vars is a
%  list of domain variables, and N is a domain variable. Can be
%  thought of as a relaxed version of all_distinct/1.

nvalue(N, Vars) :-
    fd_must_be_list(Vars),
    maplist(fd_variable, Vars),
    length(Vars, Len),
    N in 0..Len,
    zero_or_more(Vars, N),
    propagator_init_trigger(Vars, pnvalue(N, Vars)).

zero_or_more([],    0).
zero_or_more([_|_], N) :- N #> 0.    % [SK] why `#>`

%% sum(+Vars, +Rel, ?Expr)
%
% The sum of elements of the list Vars is in relation Rel to Expr.
% Rel is one of #=, #\=, #<, #>, #=< or #>=. For example:
%
% ==
% ?- [A,B,C] ins 0..sup, sum([A,B,C], #=, 100).
% A in 0..100,
% A+B+C#=100,
% B in 0..100,
% C in 0..100.
% ==

sum(Vs, Op, Value) :-
        must_be(list, Vs),
        same_length(Vs, Ones),
        maplist(=(1), Ones),
        scalar_product(Ones, Vs, Op, Value).

%% scalar_product(+Cs, +Vs, +Rel, ?Expr)
%
% True iff the scalar product of Cs and Vs is in relation Rel to Expr.
% Cs is a list of integers, Vs is a list of variables and integers.
% Rel is #=, #\=, #<, #>, #=< or #>=.

scalar_product(Cs, Vs, Op, Value) :-
        must_be(list(integer), Cs),
        must_be(list, Vs),
        maplist(fd_variable, Vs),
        (  Op = (#=), single_value(Value, Right), ground(Vs)
        -> scanlist(coeff_int_linsum, Cs, Vs, 0, Right)
        ;  (  memberchk(Op, [#=,#\=,#<,#>,#=<,#>=])
           -> true
           ;  must_be(callable, Op),
              domain_error(scalar_product_relation, Op)
           ),
           must_be(acyclic, Value),
           scanlist(coeff_var_plusterm, Cs, Vs, 0, Left),
           (  left_right_linsum_const(Left, Value, Cs1, Vs1, Const)
           -> scalar_product_(Op, Cs1, Vs1, Const)
           ;  sum(Cs, Vs, 0, Op, Value)
           )
        ).

single_value(V, V)    :- var(V), !, non_monotonic(V).
single_value(V, V)    :- integer(V).
single_value(?(V), V) :- fd_variable(V).
single_value(#(V), V) :- fd_variable(V).     % (as upstream; cumulative/2 uses #Area)

coeff_var_plusterm(C, V, T0, T0+(C* #V)).

coeff_int_linsum(C, I, S0, S) :- S is S0 + C*I.

sum([], _, Sum, Op, Value) :- call(Op, Sum, Value).
sum([C|Cs], [X|Xs], Acc, Op, Value) :-
        #NAcc #= Acc + C* #X,
        sum(Cs, Xs, NAcc, Op, Value).

multiples([], [], _).
multiples([C|Cs], [V|Vs], Left) :-
        (   (   Cs = [N|_] ; Left = [N|_] ) ->
            (   N =\= 1, gcd(C,N) =:= 1 ->
                gcd(Cs, N, GCD0),
                gcd(Left, GCD0, GCD),
                (   GCD > 1 -> #V #= GCD * #_
                ;   true
                )
            ;   true
            )
        ;   true
        ),
        multiples(Cs, Vs, [C|Left]).

abs(N, A) :- A is abs(N).

divide(D, N, R) :- R is N // D.

% A variable may already be bound when its propagator is made (e.g. by the
% multiples/3 constraints posted just before scalar_product_eq); failing here
% made make_propagator/2 fall back to a non-mutable propagator that has no
% run_propagator/3 clause, so the constraint failed.  The users
% (coeffs_variables_const_vm/4, neq_num_vm_q/4) test nonvar(V) first.
var_varstate(V,V-M) :-
    (  var(V)
    -> fd_getD(V,M)
    ;  M = V
    ).
%    get_atts(V, clpz(M)).



%scalar_product_(Rel, Cs0, Vs, S0) :-
%    write(scalar_product_(Rel, Cs0, Vs, S0)),nl,false.
scalar_product_(#=, Cs0, Vs, S0) :-
        (   Cs0 = [C|Rest] ->
            gcd(Rest, C, GCD),
            S0 mod GCD =:= 0,
            maplist(divide(GCD), [S0|Cs0], [S|Cs])
        ;   S0 =:= 0, S = S0, Cs = Cs0
        ),
        (   S0 =:= 0 ->
            maplist(abs, Cs, As),
            multiples(As, Vs, [])
        ;   true
        ),
%        maplist(var_varstate,Vs,VMs),
        propagator_init_trigger(Vs, scalar_product_eq(Cs, Vs, S)).
scalar_product_(#\=, Cs, Vs, C) :-
        propagator_init_trigger(Vs, scalar_product_neq(Cs, Vs, C)).
scalar_product_(#=<, Cs, Vs, C) :-
        propagator_init_trigger(Vs, scalar_product_leq(Cs, Vs, C)).
scalar_product_(#<, Cs, Vs, C) :-
        C1 is C - 1,
        scalar_product_(#=<, Cs, Vs, C1).
scalar_product_(#>, Cs, Vs, C) :-
        C1 is C + 1,
        scalar_product_(#>=, Cs, Vs, C1).
scalar_product_(#>=, Cs, Vs, C) :-
        maplist(negative, Cs, Cs1),
        C1 is -C,
        scalar_product_(#=<, Cs1, Vs, C1).

negative(X0, X) :- X is -X0.

coeffs_variables_const([],     [],     [],  [],  I,  I).
coeffs_variables_const([C|Cs], [V|Vs], Cs1, Vs1, I0, I) :-
    (  var(V)
    -> Cs1 = [C|CRest], Vs1 = [V|VRest], I1  = I0
    ;  Cs1 =    CRest , Vs1 =    VRest , I1 is I0 + C*V
    ),
    coeffs_variables_const(Cs, Vs, CRest, VRest, I1, I).


remove_dist_upper([], _).
remove_dist_upper([C*V|CVs], D) :-
        (   fd_get(V, VD, VPs) ->
            (   C < 0 ->
                (   domain_supremum(VD, Sup), integer(Sup) ->
                    L is Sup + D//C,
                    domain_remove_smaller_than(VD, L, VD1)
                ;   VD1 = VD
                )
            ;   (   domain_infimum(VD, Inf), integer(Inf) ->
                    G is Inf + D//C,
                    domain_remove_greater_than(VD, G, VD1)
                ;   VD1 = VD
                )
            ),
            fd_put(V, VD1, VPs)
        ;   true
        ),
        remove_dist_upper(CVs, D).

remove_dist_lower([], _).
remove_dist_lower([C*V|CVs], D) :-
        (   fd_get(V, VD, VPs) ->
            (   C < 0 ->
                (   domain_infimum(VD, Inf), integer(Inf) ->
                    G is Inf - D//C,
                    domain_remove_greater_than(VD, G, VD1)
                ;   VD1 = VD
                )
            ;   (   domain_supremum(VD, Sup), integer(Sup) ->
                    L is Sup - D//C,
                    domain_remove_smaller_than(VD, L, VD1)
                ;   VD1 = VD
                )
            ),
            fd_put(V, VD1, VPs)
        ;   true
        ),
        remove_dist_lower(CVs, D).

remove_upper([], _).
remove_upper([C*X|CXs], Max) :-
        (   fd_get(X, XD, XPs) ->
            D is Max//C,
            (   C < 0 ->
                domain_remove_smaller_than(XD, D, XD1)
            ;   domain_remove_greater_than(XD, D, XD1)
            ),
            fd_put(X, XD1, XPs)
        ;   true
        ),
        remove_upper(CXs, Max).

remove_lower([], _).
remove_lower([C*X|CXs], Min) :-
        (   fd_get(X, XD, XPs) ->
            D is -Min//C,
            (   C < 0 ->
                domain_remove_greater_than(XD, D, XD1)
            ;   domain_remove_smaller_than(XD, D, XD1)
            ),
            fd_put(X, XD1, XPs)
        ;   true
        ),
        remove_lower(CXs, Min).

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%


/* - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - -
   Parsing a CLP(Z) expression has two important side-effects: First,
   it constrains the variables occurring in the expression to
   integers. Second, it constrains some of them even more: For
   example, in X/Y and X mod Y, Y is constrained to be #\= 0.
- - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - */

constrain_to_integer(Var) :-
        (   integer(Var) -> true
        ;   fd_get(Var, D, Ps),
            fd_put(Var, D, Ps)
        ).

power_var_num(P, X, N) :-
        (   var(P) -> X = P, N = 1
        ;   P = Left*Right,
            power_var_num(Left, XL, L),
            power_var_num(Right, XR, R),
            XL == XR,
            X = XL,
            N is L + R
        ).

/* - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - -
   Given expression E, we obtain the finite domain variable R by
   interpreting a simple committed-choice language that is a list of
   conditions and bodies. In conditions, g(Goal) means literally Goal,
   and m(Match) means that E can be decomposed as stated. The
   variables are to be understood as the result of parsing the
   subexpressions recursively. In the body, g(Goal) means again Goal,
   and p(Propagator) means to attach and trigger once a propagator.
- - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - */

:- op(800, xfx, =>).

parse_clpz(E, R,
            [g(cyclic_term(E)) => [g(domain_error(clpz_expression, E))],
             g(var(E))         => [g(non_monotonic(E)),
                                   g(constrain_to_integer(E)), g(E = R)],
             g(integer(E))     => [g(R = E)],
             ?(E)              => [g(must_be_fd_integer(E)), g(R = E)],
             #E                => [g(must_be_fd_integer(E)), g(R = E)],
             m(A+B)            => [p(pplus(A, B, R))],
             % power_var_num/3 must occur before */2 to be useful
             g(power_var_num(E, V, N)) => [p(pexp(V, N, R))],
             m(A*B)            => [p(ptimes(A, B, R))],
             m(A-B)            => [p(pplus(R,B,A))],
             m(-A)             => [p(ptimes(-1,A,R))],
             m(max(A,B))       => [g(A #=< #R), g(B #=< R), p(pmax(A, B, R))],
             m(min(A,B))       => [g(A #>= #R), g(B #>= R), p(pmin(A, B, R))],
             m(A mod B)        => [g(B #\= 0), p(pmod(A, B, R))],
             m(A rem B)        => [g(B #\= 0), p(prem(A, B, R))],
             m(abs(A))         => [g(#R #>= 0), p(pabs(A, R))],
             m(A/B)            => [g(B #\= 0), p(prdiv(A, B, R))],
             m(A//B)           => [g(B #\= 0), p(ptzdiv(A, B, R))],
             m(A div B)        => [g(#R #= (A - (A mod B)) // B)],
             m(A^B)            => [p(pexp(A, B, R))],
             % bitwise operations
             m(\A)             => [p(pfunction(\, A, R))],
             m(msb(A))         => [g(#A #>= 1), p(pfunction(msb, A, R))],
             m(lsb(A))         => [g(#A #>= 1), p(pfunction(lsb, A, R))],
             m(popcount(A))    => [g(#A #>= 0), p(pfunction(popcount, A, R))],
             m(A<<B)           => [p(pfunction(<<, A, B, R))],
             m(A>>B)           => [p(pfunction(>>, A, B, R))],
             m(A/\B)           => [p(pfunction(/\, A, B, R))],
             m(A\/B)           => [p(pfunction(\/, A, B, R))],
             m(xor(A,B))       => [p(pfunction(xor, A, B, R))],
             g(true)           => [g(domain_error(clpz_expression, E))]
            ]).

non_monotonic(X) :-
        (   \+ fd_var(X), monotonic ->
            instantiation_error(X)
        ;   true
        ).

% Here, we compile the committed choice language to a single
% predicate, parse_clpz/2.

make_parse_clpz(Clauses) :-
        parse_clpz_clauses(Clauses0),
        maplist(goals_goal, Clauses0, Clauses).

goals_goal((Head :- Goals), (Head :- Body)) :-
        list_goal(Goals, Body).

parse_clpz_clauses(Clauses) :-
        parse_clpz(E, R, Matchers),
        maplist(parse_matcher(E, R), Matchers, Clauses).

parse_matcher(E, R, Matcher, Clause) :-
        Matcher = (Condition0 => Goals0),
        phrase((parse_condition(Condition0, E, Head),
                parse_goals(Goals0)), Goals),
        Clause = (parse_clpz(Head, R) :- Goals).

parse_condition(g(Goal), E, E)       --> [Goal, !].
parse_condition(?(E), _, ?(E))       --> [!].
parse_condition(#E, _, #E)           --> [!].
parse_condition(m(Match), _, Match0) -->
        [!],
        { copy_term_nat(Match, Match0),
          term_variables(Match0, Vs0),
          term_variables(Match, Vs)
        },
        parse_match_variables(Vs0, Vs).

parse_match_variables([], []) --> [].
parse_match_variables([V0|Vs0], [V|Vs]) -->
        [parse_clpz(V0, V)],
        parse_match_variables(Vs0, Vs).

parse_goals([]) --> [].
parse_goals([G|Gs]) --> parse_goal(G), parse_goals(Gs).

parse_goal(g(Goal)) --> [Goal].
parse_goal(p(Prop)) -->
        [make_propagator(Prop, P)],
        { term_variables(Prop, Vs) },
        parse_init(Vs, P),
        [trigger_once(P)].

parse_init([], _)     --> [].
parse_init([V|Vs], P) --> [init_propagator(V,P)], parse_init(Vs, P).

%?- set_prolog_flag(answer_write_options, [portray(true)]),
%   clpz:parse_clpz_clauses(Clauses), maplist(portray_clause, Clauses).


%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
trigger_once(Prop) :- new_queue(Q),
                      trigger_prop(Prop,Q),
                      do_queue(Q).

neq(A, B) :- propagator_init_trigger(pneq(A, B)).

%neq(A,B,Q) :- neq(A,B). % SKRAL ??!? 

propagator_init_trigger(P) -->
        { term_variables(P, Vs) },
        propagator_init_trigger(Vs, P).

% [SK] pit_/3 (library(xclpz)) does the prop_init/variables_same_queue/
% trigger_prop part natively when all variables have their attribute
propagator_init_trigger(Vs, P) -->
        [p(Prop)],
        { make_propagator(P, Prop),
          (  pit_(Vs, Prop, Q) -> true
          ;  maplist(prop_init(Prop), Vs),
             variables_same_queue(Vs, Q),
             trigger_prop(Prop, Q)
          ),
          do_queue(Q) }.

%mpropagator_init_trigger(Vs, P) :-
%    create_mutable(P, MProp),
%    make_propagator(MProp, Prop),
%    maplist(prop_init(Prop), Vs),
%    variables_same_queue(Vs),
%    trigger_once(Prop).


% variables_same_queue(+Vs, -Q): one fresh queue Q for all variables in Vs,
% holding everything that was pending in their queues.  The caller must run
% do_queue(Q): the pending propagators are in state `queued', so nothing
% else will ever schedule them again (they were lost when Q was dropped).
variables_same_queue(Vs0, Q) :-
    include(var, Vs0, Vs),
    new_queue(Q),
    maplist(variable_queue, Vs, Qs),
    collect_goal(Qs,Q),
    collect_fast(Qs,Q),
    collect_slow(Qs,Q),
    maplist(set_variable_queue(Q),Vs).
%        maplist(clear_queue, Qs),
%        maplist(=(Q), Qs).

%clear_queue(queue(Goals,Fast,Slow,Aux)) :-
%        put_atts(Goals, -queue(_,_)),
%        put_atts(Fast, -queue(_,_)),
%        put_atts(Slow, -queue(_,_)),
%        update_mutable(enabled(true),Aux).
%%        put_atts(Aux, -enabled(_)).

collect_goal(Qs,Q) :- collect_arg(Qs, 1, Q).
collect_fast(Qs,Q) :- collect_arg(Qs, 2, Q).
collect_slow(Qs,Q) :- collect_arg(Qs, 3, Q).

collect_arg([], _, _Queue).
collect_arg([Q|Qs], Which, Queue) :-
        collect_all_(Q, Which, Queue),
        collect_arg(Qs, Which, Queue).

collect_all_(Q, Which, Queue) :-
    (  queue_get_arg_(Q, Which, Element)
    -> insert_queue(Element, Which, Queue),
       collect_all_(Q, Which, Queue)
    ;  true
    ).

variable_queue(Var, Q) :-
    var(Var),
    get_atts(Var, clpz(Attr)),
    get_mutable_arg(4, Attr, Q).        % [SK] t(_LeftRightSpread,_Dom,_Ps,Q)

set_variable_queue(Q, Var) :-
    var(Var),
    get_atts(Var, clpz(Attr)),
    update_mutable_arg(4, Attr, Q).     % [SK] t(LeftRightSpread,Dom,Ps,_Q0) -> ..Q


propagator_init_trigger(P) :- phrase(propagator_init_trigger(P), _).

propagator_init_trigger(Vs, P) :- phrase(propagator_init_trigger(Vs, P), _).

prop_init(Prop, V) :- init_propagator(V, Prop).

geq(A, B) :-
%    write(geq(A,B)),nl,
        (   fd_get(A, AD, APs) ->
            domain_infimum(AD, AI),
            (   fd_get(B, BD, _) ->
                domain_supremum(BD, BS),
                (   AI cis_geq BS -> true
                ;   propagator_init_trigger(pgeq(A,B))
                )
            ;   (   AI cis_geq B -> true
                ;   domain_remove_smaller_than(AD, B, AD1),
                    fd_put(A, AD1, APs),
                    do_queue
                )
            )
        ;   fd_get(B, BD, BPs) ->
            domain_remove_greater_than(BD, A, BD1),
            fd_put(B, BD1, BPs),
            do_queue
        ;   A >= B
        ).

/* - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - -
   Naive parsing of inequalities and disequalities can result in a lot
   of unnecessary work if expressions of non-trivial depth are
   involved: Auxiliary variables are introduced for sub-expressions,
   and propagation proceeds on them as if they were involved in a
   tighter constraint (like equality), whereas eventually only very
   little of the propagated information is actually used. For example,
   only extremal values are of interest in inequalities. Introducing
   auxiliary variables should be avoided when possible, and
   specialised propagators should be used for common constraints.

   We again use a simple committed-choice language for matching
   special cases of constraints. m_c(M,C) means that M matches and C
   holds. d(X, Y) means decomposition, i.e., it is short for
   g(parse_clpz(X, Y)). r(X, Y) means to rematch with X and Y.

   Two things are important: First, although the actual constraint
   functors (#\=2, #=/2 etc.) are used in the description, they must
   expand to the respective auxiliary predicates (match_expand/2)
   because the actual constraints are subject to goal expansion.
   Second, when specialised constraints (like scalar product) post
   simpler constraints on their own, these simpler versions must be
   handled separately and must occur before.
- - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - */

match_expand(#>=, clpz_geq_).
match_expand(#=, clpz_equal_).
match_expand(#\=, clpz_neq).

symmetric(#=).
symmetric(#\=).

matches([
         m_c(any(X) #>= any(Y), left_right_linsum_const(X, Y, Cs, Vs, Const)) =>
            [g((   Cs = [1], Vs = [A] -> geq(A, Const)
               ;   Cs = [-1], Vs = [A] -> Const1 is -Const, geq(Const1, A)
               ;   Cs = [1,1], Vs = [A,B] -> #A + #B #= #S, geq(S, Const)
               ;   Cs = [1,-1], Vs = [A,B] ->
                   (   Const =:= 0 -> geq(A, B)
                   ;   C1 is -Const,
                       propagator_init_trigger(x_leq_y_plus_c(B, A, C1))
                   )
               ;   Cs = [-1,1], Vs = [A,B] ->
                   (   Const =:= 0 -> geq(B, A)
                   ;   C1 is -Const,
                       propagator_init_trigger(x_leq_y_plus_c(A, B, C1))
                   )
               ;   Cs = [-1,-1], Vs = [A,B] ->
                   #A + #B #= #S, Const1 is -Const, geq(Const1, S)
               ;   scalar_product_(#>=, Cs, Vs, Const)
               ))],
         m(any(X) - any(Y) #>= integer(C))     => [d(X, X1), d(Y, Y1), g(C1 is -C), p(x_leq_y_plus_c(Y1, X1, C1))],
         m(integer(X) #>= any(Z) + integer(A)) => [g(C is X - A), r(C, Z)],
         m(abs(any(X)-any(Y)) #>= any(Z))  =>
           [d(X, X1), d(Y, Y1), d(Z, Z1), g((abs(#A)#= #B,Y1+A#=X1,Z1#=<B))],
         m(abs(any(X)) #>= integer(I))         => [d(X, RX), g((I>0 -> I1 is -I, RX in inf..I1 \/ I..sup; true))],
         m(integer(I) #>= abs(any(X)))         => [d(X, RX), g(I>=0), g(I1 is -I), g(RX in I1..I)],
         m(any(X) #>= any(Y))                  => [d(X, RX), d(Y, RY), g(geq(RX, RY))],

         %%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
         %%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

         m(var(X) #= var(Y))        => [g(constrain_to_integer(X)), g(X=Y)],
         m(var(X) #= var(Y)+var(Z)) => [p(pplus(Y,Z,X))],
         m(var(X) #= var(Y)-var(Z)) => [p(pplus(X,Z,Y))],
         m(var(X) #= var(Y)*var(Z)) => [p(ptimes(Y,Z,X))],
         m(var(X) #= -var(Z))       => [p(ptimes(-1, Z, X))],
         m_c(any(X) #= any(Y), left_right_linsum_const(X, Y, Cs, Vs, S)) =>
            [g(scalar_product_(#=, Cs, Vs, S))],
         m_c(var(X) #= abs(var(Y)) + any(V0), X == Y) => [d(V0,V),p(x_eq_abs_plus_v(X,V))],
         m_c(var(X) #= abs(var(Y)) - any(V0), X == Y) => [d(-V0,V),p(x_eq_abs_plus_v(X,V))],
         m(var(X) #= any(Y))       => [d(Y,X)],
         m(any(X) #= any(Y))       => [d(X, RX), d(Y, RX)],

         %%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
         %%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

         m(var(X) #\= integer(Y))             => [g(neq_num(X, Y))],
         m(var(X) #\= var(Y))                 => [g(neq(X,Y))],
         m(var(X) #\= var(Y) + var(Z))        => [p(x_neq_y_plus_z(X, Y, Z))],
         m(var(X) #\= var(Y) - var(Z))        => [p(x_neq_y_plus_z(Y, X, Z))],
         m(var(X) #\= var(Y)*var(Z))          => [p(ptimes(Y,Z,P)), g(neq(X,P))],
         m(integer(X) #\= abs(any(Y)-any(Z))) => [d(Y, Y1), d(Z, Z1), p(absdiff_neq(Y1, Z1, X))],
         m_c(any(X) #\= any(Y), left_right_linsum_const(X, Y, Cs, Vs, S)) =>
            [g(scalar_product_(#\=, Cs, Vs, S))],
         m(any(X) #\= any(Y) + any(Z))        => [d(X, X1), d(Y, Y1), d(Z, Z1), p(x_neq_y_plus_z(X1, Y1, Z1))],
         m(any(X) #\= any(Y) - any(Z))        => [d(X, X1), d(Y, Y1), d(Z, Z1), p(x_neq_y_plus_z(Y1, X1, Z1))],
         m(any(X) #\= any(Y)) => [d(X, RX), d(Y, RY), g(neq(RX, RY))]
        ]).

/* - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - -
   We again compile the committed-choice matching language to the
   intended auxiliary predicates. We now must take care not to
   unintentionally unify a variable with a complex term.
- - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - */

make_matches(Clauses) :-
        matches(Ms),
        findall(F, (member(M=>_, Ms), arg(1, M, M1), functor(M1, F, _)), Fs0),
        sort(Fs0, Fs),
        maplist(prevent_cyclic_argument, Fs, PrevCyclicClauses),
        phrase(matchers(Ms), Clauses0),
        maplist(goals_goal, Clauses0, MatcherClauses),
        append(PrevCyclicClauses, MatcherClauses, Clauses1),
        sort_by_predicate(Clauses1, Clauses).

sort_by_predicate(Clauses, ByPred) :-
        map_list_to_pairs(predname, Clauses, Keyed),
        keysort(Keyed, KeyedByPred),
        pairs_values(KeyedByPred, ByPred).

predname((H:-_), Key)   :- !, predname(H, Key).
predname(M:H, M:Key)    :- !, predname(H, Key).
predname(H, Name/Arity) :- !, functor(H, Name, Arity).

prevent_cyclic_argument(F0, Clause) :-
        match_expand(F0, F),
        Head =.. [F,X,Y],
        Clause = (Head :- (   cyclic_term(X) ->
                              domain_error(clpz_expression, X)
                          ;   cyclic_term(Y) ->
                              domain_error(clpz_expression, Y)
                          ;   false
                          )).

matchers([]) --> [].
matchers([Condition => Goals|Ms]) -->
        matcher(Condition, Goals),
        matchers(Ms).

matcher(m(M), Gs) --> matcher(m_c(M,true), Gs).
matcher(m_c(Matcher,Cond), Gs) -->
        [(Head :- Goals0)],
        { Matcher =.. [F,A,B],
          match_expand(F, Expand),
          Head =.. [Expand,X,Y],
          phrase((match(A, X), match(B, Y)), Goals0, [Cond,!|Goals1]),
          phrase(match_goals(Gs, Expand), Goals1) },
        (   { symmetric(F), \+ (subsumes_term(A, B), subsumes_term(B, A)) } ->
            { Head1 =.. [Expand,Y,X] },
            [(Head1 :- Goals0)]
        ;   []
        ).

match(any(A), T)     --> [A = T].
match(var(V), T)     --> [( nonvar(T), ( T = ?(Var) ; T = #Var ) ->
                            must_be_fd_integer(Var), V = Var
                          ; v_or_i(T), V = T
                          )].
match(integer(I), T) --> [integer(T), I = T].
match(-X, T)         --> [nonvar(T), T = -A], match(X, A).
match(abs(X), T)     --> [nonvar(T), T = abs(A)], match(X, A).
match(X+Y, T)        --> [nonvar(T), T = A + B], match(X, A), match(Y, B).
match(X-Y, T)        --> [nonvar(T), T = A - B], match(X, A), match(Y, B).
match(X*Y, T)        --> [nonvar(T), T = A * B], match(X, A), match(Y, B).

match_goals([], _)     --> [].
match_goals([G|Gs], F) --> match_goal(G, F), match_goals(Gs, F).

match_goal(r(X,Y), F)  --> { G =.. [F,X,Y] }, [G].
match_goal(d(X,Y), _)  --> [parse_clpz(X, Y)].
match_goal(g(Goal), _) --> [Goal].
match_goal(p(Prop), _) --> [make_propagator(Prop, P)],
                           { term_variables(Prop, Vs) },
                           parse_init(Vs, P),
                           [trigger_once(P)].

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

%% ?X #>= ?Y
%
% Same as Y #=< X. When reasoning over integers, replace >=/2 by #>=/2
% to obtain more general relations.

X #>= Y :- clpz_geq(X, Y).

clpz_geq(X, Y) :-
%    write(clpz_geq(X,Y)),nl,
    clpz_geq_(X, Y), reinforce(X), reinforce(Y).

%% ?X #=< ?Y
%
% The arithmetic expression X is less than or equal to Y. When
% reasoning over integers, replace =</2 by #=</2 to obtain more
% general relations.

X #=< Y :- Y #>= X.

%% ?X #= ?Y
%
% The arithmetic expression X equals Y. When reasoning over integers,
% replace is/2 by #=/2 to obtain more general relations.

X #= Y :- clpz_equal(X, Y).

clpz_equal(X, Y) :- clpz_equal_(X, Y), reinforce(X).

/* - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - -
   Conditions under which an equality can be compiled to built-in
   arithmetic. Their order is significant. (/)/2 becomes (//)/2.
- - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - */

expr_conds(E, E)                 --> [integer(E)],
        { var(E), !, \+ monotonic }.
expr_conds(E, E)                 --> { integer(E) }.
expr_conds(?(E), E)              --> [integer(E)].
expr_conds(#E, E)                --> [integer(E)].
expr_conds(-E0, -E)              --> expr_conds(E0, E).
expr_conds(abs(E0), abs(E))      --> expr_conds(E0, E).
expr_conds(A0+B0, A+B)           --> expr_conds(A0, A), expr_conds(B0, B).
expr_conds(A0*B0, A*B)           --> expr_conds(A0, A), expr_conds(B0, B).
expr_conds(A0-B0, A-B)           --> expr_conds(A0, A), expr_conds(B0, B).
expr_conds(A0//B0, A//B)         -->
        expr_conds(A0, A), expr_conds(B0, B),
        [B =\= 0].
%expr_conds(A0/B0, AB)            --> expr_conds(A0//B0, AB).
expr_conds(min(A0,B0), min(A,B)) --> expr_conds(A0, A), expr_conds(B0, B).
expr_conds(max(A0,B0), max(A,B)) --> expr_conds(A0, A), expr_conds(B0, B).
expr_conds(A0 mod B0, A mod B)   -->
        expr_conds(A0, A), expr_conds(B0, B),
        [B =\= 0].
expr_conds(A0^B0, A^B)           -->
        expr_conds(A0, A), expr_conds(B0, B),
        [(B >= 0 ; A =:= -1)].
% Bitwise operations, added to make CLP(Z) usable in more cases
expr_conds(\ A0, \ A) --> expr_conds(A0, A).
expr_conds(A0<<B0, A<<B) --> expr_conds(A0, A), expr_conds(B0, B).
expr_conds(A0>>B0, A>>B) --> expr_conds(A0, A), expr_conds(B0, B).
expr_conds(A0/\B0, A/\B) --> expr_conds(A0, A), expr_conds(B0, B).
expr_conds(A0\/B0, A\/B) --> expr_conds(A0, A), expr_conds(B0, B).
expr_conds(xor(A0,B0), xor(A,B)) --> expr_conds(A0, A), expr_conds(B0, B).
expr_conds(lsb(A0), lsb(A)) --> expr_conds(A0, A), [A >= 1].
expr_conds(msb(A0), msb(A)) --> expr_conds(A0, A), [A >= 1].
expr_conds(popcount(A0), popcount(A)) --> expr_conds(A0, A), [A >= 0].

clpz_expandable(_ in _).
clpz_expandable(_ #= _).
clpz_expandable(_ #>= _).
clpz_expandable(_ #=< _).
clpz_expandable(_ #> _).
clpz_expandable(_ #< _).
clpz_expandable(_ #\= _).

clpz_expansion(Var in Dom, In) :-
        (   ground(Dom), Dom = L..U, integer(L), integer(U) ->
            expansion_simpler(
                (   integer(Var) ->
                    between(L, U, Var)
                ;   clpz:clpz_in(Var, Dom)
                ), In)
        ;   In = clpz:clpz_in(Var, Dom)
        ).
clpz_expansion(X0 #= Y0, Equal) :-
        phrase(expr_conds(X0, X), CsX),
        phrase(expr_conds(Y0, Y), CsY),
        list_goal(CsX, CondX),
        list_goal(CsY, CondY),
        expansion_simpler(
                (   CondX ->
                    (   var(Y) -> Y is X
                    ;   CondY -> X =:= Y
                    ;   T is X, clpz:clpz_equal(T, Y0)
                    )
                ;   CondY ->
                    (   var(X) -> X is Y
                    ;   T is Y, clpz:clpz_equal(X0, T)
                    )
                ;   clpz:clpz_equal(X0, Y0)
                ), Equal).
clpz_expansion(X0 #>= Y0, Geq) :-
        phrase(expr_conds(X0, X), CsX),
        phrase(expr_conds(Y0, Y), CsY),
        list_goal(CsX, CondX),
        list_goal(CsY, CondY),
        expansion_simpler(
              (   CondX ->
                  (   CondY -> X >= Y
                  ;   T is X, clpz:clpz_geq(T, Y0)
                  )
              ;   CondY -> T is Y, clpz:clpz_geq(X0, T)
              ;   clpz:clpz_geq(X0, Y0)
              ), Geq).
clpz_expansion(X #=< Y,  Leq) :- clpz_expansion(Y #>= X, Leq).
clpz_expansion(X #> Y, Gt)    :- clpz_expansion(X #>= Y+1, Gt).
clpz_expansion(X #< Y, Lt)    :- clpz_expansion(Y #> X, Lt).
clpz_expansion(X0 #\= Y0, Neq) :-
        phrase(expr_conds(X0, X), CsX),
        phrase(expr_conds(Y0, Y), CsY),
        list_goal(CsX, CondX),
        list_goal(CsY, CondY),
        expansion_simpler(
              (   CondX ->
                  (   CondY -> X =\= Y
                  ;   T is X, clpz:clpz_neq(T, Y0)
                  )
              ;   CondY -> T is Y, clpz:clpz_neq(X0, T)
              ;   clpz:clpz_neq(X0, Y0)
              ), Neq).


expansion_simpler((True->Then0;_), Then) :-
        is_true(True), !,
        expansion_simpler(Then0, Then).
expansion_simpler((False->_;Else0), Else) :-
        is_false(False), !,
        expansion_simpler(Else0, Else).
expansion_simpler((If->Then0;Else0), (If->Then;Else)) :- !,
        expansion_simpler(Then0, Then),
        expansion_simpler(Else0, Else).
expansion_simpler((A0,B0), (A,B)) :-
        expansion_simpler(A0, A),
        expansion_simpler(B0, B).
expansion_simpler(Var is Expr0, Goal) :-
        ground(Expr0), !,
        phrase(expr_conds(Expr0, Expr), Gs),
        (   maplist(call, Gs) -> Var is Expr, Goal = true
        ;   Goal = false
        ).
expansion_simpler(Var =:= Expr0, Goal) :-
        ground(Expr0), !,
        phrase(expr_conds(Expr0, Expr), Gs),
        (   maplist(call, Gs) -> Goal = (Var =:= Expr)
        ;   Goal = false
        ).
expansion_simpler(between(L,U,V), Goal) :- maplist(integer, [L,U,V]), !,
        (   between(L,U,V) -> Goal = true
        ;   Goal = false
        ).
expansion_simpler(Goal, Goal).

is_true(true).
is_true(integer(I))  :- integer(I).

% var_property/2 would be useful to detect fresh variables
% is_true(var(X))      :- var(X), var_property(X, fresh(true)).
% is_false(integer(X)) :- var(X), var_property(X, fresh(true)).

is_false((A,B))  :- is_false(A) ; is_false(B).
is_false(var(X)) :- nonvar(X).

:- dynamic(goal_expansion/1).

goal_expansion(Goal0, _Layout1, _Module, Goal, []) :-
        \+ goal_expansion(false),
        clpz_expandable(Goal0),
        clpz_expansion(Goal0, Goal).

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

linsum(X, S, S)    --> { var(X), !, non_monotonic(X) }, [vn(X,1)].
linsum(I, S0, S)   --> { integer(I), S is S0 + I }.
linsum(?(X), S, S) --> { must_be_fd_integer(X) }, [vn(X,1)].
linsum(#X, S, S)   --> { must_be_fd_integer(X) }, [vn(X,1)].
linsum(-A, S0, S)  --> mulsum(A, -1, S0, S).
linsum(N*A, S0, S) --> { integer(N) }, !, mulsum(A, N, S0, S).
linsum(A*N, S0, S) --> { integer(N) }, !, mulsum(A, N, S0, S).
linsum(A+B, S0, S) --> linsum(A, S0, S1), linsum(B, S1, S).
linsum(A-B, S0, S) --> linsum(A, S0, S1), mulsum(B, -1, S1, S).

mulsum(A, M, S0, S) -->
        { phrase(linsum(A, 0, CA), As), S is S0 + M*CA },
        lin_mul(As, M).

lin_mul([], _)             --> [].
lin_mul([vn(X,N0)|VNs], M) --> { N is N0*M }, [vn(X,N)], lin_mul(VNs, M).

v_or_i(V) :- var(V), !, non_monotonic(V).
v_or_i(I) :- integer(I).

must_be_fd_integer(X) :-
        (   var(X) -> constrain_to_integer(X)
        ;   must_be(integer, X)
        ).

left_right_linsum_const(Left, Right, Cs, Vs, Const) :-
    phrase(linsum(Left, 0, CL), Lefts0, Rights),
%    write(phrase(linsum(Left, 0, CL), Lefts0, Rights)),nl,
    phrase(linsum(Right, 0, CR), Rights0),
%    write(phrase(linsum(Right, 0, CR), Rights0)),nl,
    maplist(linterm_negate, Rights0, Rights),
%    write(maplist(linterm_negate, Rights0, Rights)),nl,
%    write(samsort(Lefts0, Lefts)),nl,
    samsort(Lefts0, Lefts1),

%    write(samsort(Lefts0, Lefts1)),nl,
    Lefts1=Lefts,
%    reverse(Lefts1,Lefts), % !!!
    Lefts = [vn(First,N)|LeftsRest],
    vns_coeffs_variables(LeftsRest, N, First, Cs0, Vs0),
%    write(vns_coeffs_variables(LeftsRest, N, First, Cs0, Vs0)),nl,
    filter_linsum(Cs0, Vs0, Cs, Vs),
%    write(filter_linsum(Cs0, Vs0, Cs, Vs)),nl,
    Const is CR - CL,
%    write(left_right_linsum_const(Left, Right, Cs, Vs, Const)),nl,
    true.
%format("linear sum: ~w ~w ~w\n", [Cs,Vs,Const]).

linterm_negate(vn(V,N0), vn(V,N)) :- N is -N0.

vns_coeffs_variables([], N, V, [N], [V]).
vns_coeffs_variables([vn(V,N)|VNs], N0, V0, Ns, Vs) :-
    (  V == V0
    -> N1 is N0 + N,
       vns_coeffs_variables(VNs, N1, V0, Ns, Vs)
    ;  Ns = [N0|NRest],
       Vs = [V0|VRest],
       vns_coeffs_variables(VNs, N, V, NRest, VRest)
    ).

filter_linsum([], [], [], []).

filter_linsum([C0|Cs0], [V0|Vs0], Cs, Vs) :-
    (  C0 =:= 0
    -> constrain_to_integer(V0),
       filter_linsum(Cs0, Vs0, Cs, Vs)
    ;  Cs = [C0|Cs1], Vs = [V0|Vs1],
       filter_linsum(Cs0, Vs0, Cs1, Vs1)
    ).

gcd([], G, G).
gcd([N|Ns], G0, G) :-
        G1 is gcd(N, G0),
        gcd(Ns, G1, G).

even(N) :- 0 =:= N /\ 1.
odd(N)  :- 1 =:= N /\ 1.

/* - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - -
   k-th root of N, if N is a k-th power.

   TODO: Replace this when the GMP function becomes available.
- - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - */

integer_kth_root(N, K, R) :-
        (   even(K) ->
            N >= 0
        ;   true
        ),
        (   K < 0 ->
            (   N =:= 1 -> R = 1
            ;   N =:= -1 -> odd(K), R = -1
            ;   false
            )
        ;   (   N < 0 ->
                odd(K),
                kroot_bound(N, K, B),
                L is -B,
                integer_kroot(L, 0, N, K, R)
            ;   kroot_bound(N, K, B),
                integer_kroot(0, B, N, K, R)
            )
        ).

integer_kroot(L, U, N, K, R) :-
        (   L =:= U -> N =:= L^K, R = L
        ;   L + 1 =:= U ->
            (   L^K =:= N -> R = L
            ;   U^K =:= N -> R = U
            ;   false
            )
        ;   Mid is (L + U)//2,
            (   Mid^K > N ->
                integer_kroot(L, Mid, N, K, R)
            ;   integer_kroot(Mid, U, N, K, R)
            )
        ).

integer_log_b(N, B, Log0, Log) :-
        T is B^Log0,
        (   T =:= N -> Log = Log0
        ;   T < N,
            Log1 is Log0 + 1,
            integer_log_b(N, B, Log1, Log)
        ).

floor_integer_log_b(N, B, Log0, Log) :-
        T is B^Log0,
        (   T > N -> Log is Log0 - 1
        ;   T =:= N -> Log = Log0
        ;   T < N,
            Log1 is Log0 + 1,
            floor_integer_log_b(N, B, Log1, Log)
        ).

/* - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - -
   Largest R such that R^K =< N.

   TODO: Replace this when the GMP function becomes available.
- - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - */

integer_kth_root_leq(N, K, R) :-
        (   even(K) ->
            N >= 0
        ;   true
        ),
        (   N < 0 ->
            odd(K),
            kroot_bound(N, K, B),
            L is -B,
            integer_kroot_leq(L, 0, N, K, R)
        ;   kroot_bound(N, K, B),
            integer_kroot_leq(0, B, N, K, R)
        ).

% B^K >= abs(N), and B is not much more than needed: the bisections start
% with it.  (From abs(N) on they computed powers far beyond N, for K = 4096
% until no memory was left.)
kroot_bound(N, K, B) :-
        A is abs(N),
        (   A =< 1 -> B = A
        ;   B is min(A, 1 << (msb(A)//K + 1))
        ).

integer_kroot_leq(L, U, N, K, R) :-
        (   L =:= U -> R = L
        ;   L + 1 =:= U ->
            (   U^K =< N -> R = U
            ;   R = L
            )
        ;   Mid is (L + U)//2,
            (   Mid^K > N ->
                integer_kroot_leq(L, Mid, N, K, R)
            ;   integer_kroot_leq(Mid, U, N, K, R)
            )
        ).

%% ?X #\= ?Y
%
% The arithmetic expressions X and Y evaluate to distinct integers.
% When reasoning over integers, replace =\=/2 by #\=/2 to obtain more
% general relations.

X #\= Y :- clpz_neq(X, Y), do_queue.

% X #\= Y + Z

x_neq_y_plus_z(X, Y, Z) :-
        propagator_init_trigger(x_neq_y_plus_z(X,Y,Z)).

% X is distinct from the number N. This is used internally, and does
% not reinforce other constraints.

%num_neq(N,X) :- neq_num(X,N).

neq_num(X, N) :-
        (   fd_get(X, XD, XPs) ->
            domain_remove(XD, N, XD1),
            fd_put(X, XD1, XPs)
        ;   X =\= N
        ).


%       fd_getD(X, XatsM), get_mutable(Xats,XatsM), Xats = t(_,XD,XPs,_),
%    ;  fd_get(Y, YD, YPs1),
%       fd_get(X, XD, XPs),
%       (  domain_supremum(YD, n(YSup))
%       -> YS1 is YSup + C,
%          domain_remove_greater_than(XD, YS1, XD1),
%          put_terminatingD(X,Xats,XatsM, XD1, XPs, Q)

%neq_num(X, N, Q) :-
%    (  fd_getD(X, XatsM), get_mutable(Xats,XatsM), Xats = t(_,XD,XPs,_)
%5    -> domain_remove(XD, N, XD1),
%       put_terminatingD(X,Xats,XatsM, XD1, XPs, Q)
%%       fd_put(X, XD1, XPs, Q)
%    ;  X =\= N
%    ).

% [SK] natively: neq_num_q_/4 (library(xclpz)); neq_num_q_pl/3 for the rest
neq_num_q(X, N, Q) :-
    neq_num_q_(X, N, Q, R),
    (  R == fallback -> neq_num_q_pl(X, N, Q) ; pp_steps(R, Q) ).

neq_num_q_pl(X, N, Q) :-
%    (  fd_get(X,XD,XPs)
%    -> domain_remove(XD, N, XD1),
%       fd_put(X, XD1, XPs, Q)
%    ;  X =\= N
%    ).
    (  fd_getD(X, XatsM), get_mutable(Xats,XatsM), Xats = t(_,XD-_,XPs,_)
    -> (  domain_removeX(XD, N, XD1)
       -> put_terminatingD(X,Xats,XatsM, XD1, XPs, Q)
       ;  true
       )

%       (  XD == XD1
%       -> bb_inc(neq_num_q__eq)
%       ;  bb_inc(neq_num_q__neq)
%       ),

%       put_terminatingD(X,Xats,XatsM, XD1, XPs, Q)
%       fd_put(X, XD1, XPs, Q)
    ;  X =\= N
    ).



neq_num(X, N) -->
        (   { fd_get(X, XD, XPs) } ->
            { domain_remove(XD, N, XD1) },
            fd_put(X, XD1, XPs)
        ;   X =\= N
        ).


neq_num_vm_q(X,XatsM, N, Q) :-
    (  nonvar(X)
    -> X =\= N
    ;  get_mutable(Xats,XatsM),
       Xats = t(_,XD-_,XPs,_),

       (  domain_removeX(XD, N, XD1)
       -> (  domain_singleton(XD1,F)  % XD1 = n(F)-n(F)     % future: XD1 = F-F, integer(F) % integer(F) is redundant as inf-inf /sup-sup don't exist
          -> unsafe_assign_value_q(X, F, XPs, Q)
          ;  XD1 = empty
          -> false
          ;  put_terminatingD_xdom_neq(X,Xats,XatsM, XD1, XPs, Q)
          )
       ;  true
       )
    ).



%% ?X #> ?Y
%
% Same as Y #< X.

X #> Y :- X #>= Y + 1.

%% #<(?X, ?Y)
%
% The arithmetic expression X is less than Y. When reasoning over
% integers, replace </2 by #</2 to obtain more general relations.
%
% In addition to its regular use in tasks that require it, this
% constraint can also be useful to eliminate uninteresting symmetries
% from a problem. For example, all possible matches between pairs
% built from four players in total:
%
% ==
% ?- Vs = [A,B,C,D], Vs ins 1..4,
%         all_different(Vs),
%         A #< B, C #< D, A #< C,
%    findall(pair(A,B)-pair(C,D), label(Vs), Ms).
% Ms = [ pair(1, 2)-pair(3, 4),
%        pair(1, 3)-pair(2, 4),
%        pair(1, 4)-pair(2, 3)].
% ==

X #< Y :- Y #> X.

%% #\ +Q
%
% The reifiable constraint Q does _not_ hold. For example, to obtain
% the complement of a domain:
%
% ==
% ?- #\ X in -3..0\/10..80.
% X in inf.. -4\/1..9\/81..sup.
% ==

#\ Q :-
        (   nonvar(Q), Q = (V in Drep), not_in_fast(V, Drep, Put) -> call(Put)
        ;   reify(Q, 0), do_queue
        ).

% [SK] not_in_fast(+V, +Drep, -Put): V a variable or integer, Drep a union of integers
% and integer intervals: Put removes its values from V's domain in one put,
% computed in one pass (library(xclpz) domain_minus_drep/3: one merge of
% the two interval lists, not one filtering per value), as neq_num/2 does
% for one value.  Fails for anything else: then the general way.
not_in_fast(V, Drep, Put) :-
        (   integer(V)                  % V bound: only whether it is in Drep
        ->  domain_minus_drep([V-V], Drep, VD1),
            VD1 \== fallback,
            (   VD1 == [] -> Put = false ; Put = true )
        ;   var(V),
            fd_get(V, VD, VPs),
            domain_minus_drep(VD, Drep, VD1),
            VD1 \== fallback,
            (   VD1 == [] -> Put = false
            ;   VD1 == VD -> Put = true
            ;   Put = fd_put(V, VD1, VPs)
            )
        ).

%% ?P #<==> ?Q
%
% P and Q are equivalent. For example:
%
% ==
% ?- X #= 4 #<==> B, X #\= 4.
% B = 0,
% X in inf..3\/5..sup.
% ==
% The following example uses reified constraints to relate a list of
% finite domain variables to the number of occurrences of a given value:
%
% ==
% vs_n_num(Vs, N, Num) :-
%         maplist(eq_b(N), Vs, Bs),
%         sum(Bs, #=, Num).
%
% eq_b(X, Y, B) :- X #= Y #<==> B.
% ==
%
% Sample queries and their results:
%
% ==
% ?- Vs = [X,Y,Z], Vs ins 0..1, vs_n_num(Vs, 4, Num).
% Vs = [X, Y, Z],
% Num = 0,
% X in 0..1,
% Y in 0..1,
% Z in 0..1.
%
% ?- vs_n_num([X,Y,Z], 2, 3).
% X = 2,
% Y = 2,
% Z = 2.
% ==

L #<==> R :- reify(L, B), reify(R, B), do_queue.

%% ?P #==> ?Q
%
% P implies Q.

/* - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - -
   Implication is special in that created auxiliary constraints can be
   retracted when the implication becomes entailed, for example:

   %?- X + 1 #= Y #==> Z, Z #= 1.
   %@ Z = 1,
   %@ X in inf..sup,
   %@ Y in inf..sup.

   We cannot use propagator_init_trigger/1 here because the states of
   auxiliary propagators are themselves part of the propagator.
- - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - */

L #==> R :-
        reify(L, LB, LPs),
        reify(R, RB, RPs),
        append(LPs, RPs, Ps),
        propagator_init_trigger([LB,RB], pimpl(LB,RB,Ps)).

%% ?P #<== ?Q
%
% Q implies P.

L #<== R   :- R #==> L.

%% ?P #/\ ?Q
%
% P and Q hold.

L #/\ R    :- reify(L, 1), reify(R, 1), do_queue.

conjunctive_neqs_var_drep(Eqs, Var, Drep) :-
        conjunctive_neqs_var(Eqs, Var),
        phrase(conjunctive_neqs_vals(Eqs), Vals),
        list_to_domain(Vals, Dom),
        domain_complement(Dom, C),
        domain_to_drep(C, Drep).

conjunctive_neqs_var(V, _) :- var(V), !, false.
conjunctive_neqs_var(L #\= R, Var) :-
        (   var(L), integer(R) -> Var = L
        ;   integer(L), var(R) -> Var = R
        ;   false
        ).
conjunctive_neqs_var(A #/\ B, VA) :-
        conjunctive_neqs_var(A, VA),
        conjunctive_neqs_var(B, VB),
        VA == VB.

conjunctive_neqs_vals(L #\= R) --> ( { integer(L) } -> [L] ; [R] ).
conjunctive_neqs_vals(A #/\ B) -->
        conjunctive_neqs_vals(A),
        conjunctive_neqs_vals(B).

%% ?P #\/ ?Q
%
% P or Q holds. For example, the sum of natural numbers below 1000
% that are multiples of 3 or 5:
%
% ==
% ?- findall(N, (N mod 3 #= 0 #\/ N mod 5 #= 0, N in 0..999,
%                indomain(N)),
%            Ns),
%    sum(Ns, #=, Sum).
% Ns = [0, 3, 5, 6, 9, 10, 12, 15, 18|...],
% Sum = 233168.
% ==

L #\/ R :-
        (   disjunctive_eqs_var_drep(L #\/ R, Var, Drep) -> Var in Drep
        ;   reify(L, X, Ps1),
            reify(R, Y, Ps2),
            propagator_init_trigger([X,Y], reified_or(X,Ps1,Y,Ps2,1))
        ).

disjunctive_eqs_var_drep(Eqs, Var, Drep) :-
        disjunctive_eqs_var(Eqs, Var),
        phrase(disjunctive_eqs_vals(Eqs), Vals),
        list_to_drep(Vals, Drep).

disjunctive_eqs_var(V, _) :- var(V), !, false.
disjunctive_eqs_var(V in I, V) :- var(V), integer(I).
disjunctive_eqs_var(L #= R, Var) :-
        (   var(L), integer(R) -> Var = L
        ;   integer(L), var(R) -> Var = R
        ;   false
        ).
disjunctive_eqs_var(A #\/ B, VA) :-
        disjunctive_eqs_var(A, VA),
        disjunctive_eqs_var(B, VB),
        VA == VB.

disjunctive_eqs_vals(L #= R)  --> ( { integer(L) } -> [L] ; [R] ).
disjunctive_eqs_vals(_ in I)  --> [I].
disjunctive_eqs_vals(A #\/ B) -->
        disjunctive_eqs_vals(A),
        disjunctive_eqs_vals(B).

%% ?P #\ ?Q
%
% Either P holds or Q holds, but not both.

L #\ R :- (L #\/ R) #/\ #\ (L #/\ R).

/* - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - -
   A constraint that is being reified need not hold. Therefore, in
   X/Y, Y can as well be 0, for example. Note that it is OK to
   constrain the *result* of an expression (which does not appear
   explicitly in the expression and is not visible to the outside),
   but not the operands, except for requiring that they be integers.

   In contrast to parse_clpz/2, the result of an expression can now
   also be undefined, in which case the constraint cannot hold.
   Therefore, the committed-choice language is extended by an element
   d(D) that states D is 1 iff all subexpressions are defined. a(V)
   means that V is an auxiliary variable that was introduced while
   parsing a compound expression. a(X,V) means V is auxiliary unless
   it is ==/2 X, and a(X,Y,V) means V is auxiliary unless it is ==/2 X
   or Y. l(L) means the literal L occurs in the described list.

   When a constraint becomes entailed or subexpressions become
   undefined, created auxiliary constraints are killed, and the
   "clpz" attribute is removed from auxiliary variables.

   For mod/2, div/2, rem/2 etc. we create a skeleton propagator and
   remember it as an auxiliary constraint. The pskeleton propagator
   can use the skeleton when the constraint is defined.

   We cannot use a skeleton propagator for (/)/2, since (/)/2 can
   fail in cases such as 0 #==> X #= 1/2, where we expect success.
- - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - */

parse_reified(E, R, D,
              [g(cyclic_term(E)) => [g(domain_error(clpz_expression, E))],
               g(var(E))     => [g(non_monotonic(E)),
                                 g(constrain_to_integer(E)), g(R = E), g(D=1)],
               g(integer(E)) => [g(R=E), g(D=1)],
               ?(E)          => [g(must_be_fd_integer(E)), g(R=E), g(D=1)],
               #E            => [g(must_be_fd_integer(E)), g(R=E), g(D=1)],
               m(A+B)        => [d(D), p(pplus(A,B,R)), a(A,B,R)],
               m(A*B)        => [d(D), p(ptimes(A,B,R)), a(A,B,R)],
               m(A-B)        => [d(D), p(pplus(R,B,A)), a(A,B,R)],
               m(-A)         => [d(D), p(ptimes(-1,A,R)), a(R)],
               m(max(A,B))   => [d(D), p(pgeq(R, A)), p(pgeq(R, B)), p(pmax(A,B,R)), a(A,B,R)],
               m(min(A,B))   => [d(D), p(pgeq(A, R)), p(pgeq(B, R)), p(pmin(A,B,R)), a(A,B,R)],
               m(abs(A))     => [g(#R#>=0), d(D), p(pabs(A, R)), a(A,R)],
               m(A/B)        => [slash(A,B,D,R)],
               m(A//B)       => [skeleton(A,B,D,R,ptzdiv)],
               m(A div B)    => [skeleton(A,B,D,R,pdiv)],
               m(A mod B)    => [skeleton(A,B,D,R,pmod)],
               m(A rem B)    => [skeleton(A,B,D,R,prem)],
               m(A^B)        => [power(A,B,D,R)],
               % bitwise operations
               m(\A)         => [function(D,\,A,R)],
               m(msb(A))     => [pfunction(D,msb,1,A,R)],
               m(lsb(A))     => [pfunction(D,lsb,1,A,R)],
               m(popcount(A)) => [pfunction(D,popcount,0,A,R)],
               m(A<<B)       => [function(D,<<,A,B,R)],
               m(A>>B)       => [function(D,>>,A,B,R)],
               m(A/\B)       => [function(D,/\,A,B,R)],
               m(A\/B)       => [function(D,\/,A,B,R)],
               m(xor(A, B))  => [function(D,xor,A,B,R)],
               g(true)       => [g(domain_error(clpz_expression, E))]]
             ).

% Again, we compile this to a predicate, parse_reified_clpz//3. This
% time, it is a DCG that describes the list of auxiliary variables and
% propagators for the given expression, in addition to relating it to
% its reified (Boolean) finite domain variable and its Boolean
% definedness.

make_parse_reified(Clauses) :-
        parse_reified_clauses(Clauses0),
        maplist(goals_goal_dcg, Clauses0, Clauses).

goals_goal_dcg((Head --> Goals), Clause) :-
        list_goal(Goals, Body),
        expand_term((Head --> Body), Clause).

parse_reified_clauses(Clauses) :-
        parse_reified(E, R, D, Matchers),
        maplist(parse_reified(E, R, D), Matchers, Clauses).

parse_reified(E, R, D, Matcher, Clause) :-
        Matcher = (Condition0 => Goals0),
        phrase((reified_condition(Condition0, E, Head, Ds),
                reified_goals(Goals0, Ds)), Goals, [a(D)]),
        Clause = (parse_reified_clpz(Head, R, D) --> Goals).

reified_condition(g(Goal), E, E, []) --> [{Goal}, !].
reified_condition(?(E), _, ?(E), []) --> [!].
reified_condition(#E, _, #E, [])     --> [!].
reified_condition(m(Match), _, Match0, Ds) -->
        [!],
        { copy_term_nat(Match, Match0),
          term_variables(Match0, Vs0),
          term_variables(Match, Vs)
        },
        reified_variables(Vs0, Vs, Ds).

reified_variables([], [], []) --> [].
reified_variables([V0|Vs0], [V|Vs], [D|Ds]) -->
        [parse_reified_clpz(V0, V, D)],
        reified_variables(Vs0, Vs, Ds).

reified_goals([], _) --> [].
reified_goals([G|Gs], Ds) --> reified_goal(G, Ds), reified_goals(Gs, Ds).

reified_goal(d(D), Ds) -->
        (   { Ds = [X] } -> [{D=X}]
        ;   { Ds = [X,Y] } ->
            { phrase(reified_goal(p(reified_and(X,[],Y,[],D)), _), Gs),
              list_goal(Gs, Goal) },
            [( {X==1, Y==1} -> {D = 1} ; Goal )]
        ;   { domain_error(one_or_two_element_list, Ds) }
        ).
reified_goal(g(Goal), _) --> [{Goal}].
reified_goal(p(Vs, Prop), _) -->
        [{make_propagator(Prop, P)}],
        parse_init_dcg(Vs, P),
        [{trigger_once(P)}],
        [( { propagator_state(P,MS), get_mutable(dead,MS) } -> [] ; [p(P)])].
reified_goal(p(Prop), Ds) -->
        { term_variables(Prop, Vs) },
        reified_goal(p(Vs,Prop), Ds).
reified_goal(function(D,Op,A,B,R), Ds) -->
        reified_goals([d(D),p(pfunction(Op,A,B,R)),a(A,B,R)], Ds).
reified_goal(function(D,Op,A,R), Ds) -->
        reified_goals([d(D),p(pfunction(Op,A,R)),a(A,R)], Ds).
% Op(A) is defined only if A >= Min
reified_goal(pfunction(D,Op,Min,A,R), Ds) -->
        reified_goals([d(D1),p([A,D2,R], pfunction_from(Op,Min,A,D2,R)),
                       p(reified_and(D1,[],D2,[],D)),a(D2),a(A,R)], Ds).
reified_goal(skeleton(A,B,D,R,F), Ds) -->
        { Prop =.. [F,X,Y,Z] },
        reified_goals([d(D1),l(p(P)),g(make_propagator(Prop, P)),
                       p([A,B,D2,R], pskeleton(A,B,D2,[X,Y,Z]-P,R,F)),
                       p(reified_and(D1,[],D2,[],D)),a(D2),a(A,B,R)], Ds).
% like skeleton, but A^B is undefined if B < 0, unless A is 1 or -1
reified_goal(power(A,B,D,R), Ds) -->
        { Prop = pexp(X,Y,Z) },
        reified_goals([d(D1),l(p(P)),g(make_propagator(Prop, P)),
                       p([A,B,D2,R], preified_exp(A,B,D2,[X,Y,Z]-P,R)),
                       p(reified_and(D1,[],D2,[],D)),a(D2),a(A,B,R)], Ds).
% [SK] A/B is undefined, too, if A or B is, as in Scryer (ignored before:
% B #<==> X/(1//0) #> 0 left B open)
reified_goal(slash(A,B,D,R), Ds) -->
        reified_goals([d(D1),p(preified_slash(A,B,D2,R)),
                       p(reified_and(D1,[],D2,[],D)),a(D2),a(A,B,R)], Ds).
reified_goal(a(V), _)     --> [a(V)].
reified_goal(a(X,V), _)   --> [a(X,V)].
reified_goal(a(X,Y,V), _) --> [a(X,Y,V)].
reified_goal(l(L), _)     --> [[L]].

parse_init_dcg([], _)     --> [].
parse_init_dcg([V|Vs], P) --> [{init_propagator(V, P)}], parse_init_dcg(Vs, P).

%?- set_prolog_flag(answer_write_options, [portray(true)]),
%   clpz:parse_reified_clauses(Cs), maplist(portray_clause, Cs).

reify(E, B) :- reify(E, B, _).

reify(Expr, B, Ps) :-
        (   acyclic_term(Expr), reifiable(Expr) -> phrase(reify(Expr, B), Ps)
        ;   domain_error(clpz_reifiable_expression, Expr)
        ).

reifiable(E)      :- var(E), non_monotonic(E).
reifiable(E)      :- integer(E), E in 0..1.
reifiable(?(E))   :- must_be_fd_integer(E).
reifiable(#E)     :- must_be_fd_integer(E).
reifiable(V in _) :- fd_variable(V).
reifiable(Expr)   :-
        Expr =.. [Op,Left,Right],
        (   memberchk(Op, [#>=,#>,#=<,#<,#=,#\=])
        ;   memberchk(Op, [#==>,#<==,#<==>,#/\,#\/,#\]),
            reifiable(Left),
            reifiable(Right)
        ).
reifiable(#\ E) :- reifiable(E).
reifiable(tuples_in(Tuples, Relation)) :-
        must_be(list(list), Tuples),
        maplist(maplist(fd_variable), Tuples),
        must_be(list(list(integer)), Relation).
reifiable(finite_domain(V)) :- fd_variable(V).

reify(E, B) --> { B in 0..1 }, reify_(E, B).

reify_(E, B) --> { var(E), !, E = B }.
reify_(E, B) --> { integer(E), E = B }.
reify_(?(B), B) --> [].
reify_(#B, B) --> [].
reify_(V in Drep, B) -->
        { drep_to_domain(Drep, Dom) },
        propagator_init_trigger(reified_in(V,Dom,B)),
        a(B).
reify_(tuples_in(Tuples, Relation), B) -->
        { maplist(relation_tuple_b_prop(Relation), Tuples, Bs, Ps),
          maplist(monotonic, Bs, Bs1),
          fold_statement(conjunction, Bs1, And),
          #B #<==> And },
        propagator_init_trigger([B], tuples_not_in(Tuples, Relation, B)),
        kill_reified_tuples(Bs, Ps, Bs),
        list(Ps),
        as([B|Bs]).
reify_(finite_domain(V), B) -->
        propagator_init_trigger(reified_fd(V,B)),
        a(B).
reify_(L #>= R, B) --> arithmetic(L, R, B, reified_geq).
reify_(L #= R, B)  --> arithmetic(L, R, B, reified_eq).
reify_(L #\= R, B) --> arithmetic(L, R, B, reified_neq).
reify_(L #> R, B)  --> reify_(L #>= (R+1), B).
reify_(L #=< R, B) --> reify_(R #>= L, B).
reify_(L #< R, B)  --> reify_(R #>= (L+1), B).
reify_(L #==> R, B)  --> reify_((#\ L) #\/ R, B).
reify_(L #<== R, B)  --> reify_(R #==> L, B).
reify_(L #<==> R, B) --> reify_((L #==> R) #/\ (R #==> L), B).
reify_(L #\ R, B) --> reify_((L #\/ R) #/\ #\ (L #/\ R), B).
reify_(L #/\ R, B)   -->
        (   { conjunctive_neqs_var_drep(L #/\ R, V, D) } -> reify_(V in D, B)
        ;   boolean(L, R, B, reified_and)
        ).
reify_(L #\/ R, B) -->
        (   { disjunctive_eqs_var_drep(L #\/ R, V, D) } -> reify_(V in D, B)
        ;   boolean(L, R, B, reified_or)
        ).
reify_(#\ Q, B) -->
        reify(Q, QR),
        propagator_init_trigger(reified_not(QR,B)),
        a(B).

arithmetic(L, R, B, Functor) -->
        { phrase((parse_reified_clpz(L, LR, LD),
                  parse_reified_clpz(R, RR, RD)), Ps),
          Prop =.. [Functor,LD,LR,RD,RR,Ps,B] },
        list(Ps),
        propagator_init_trigger([LD,LR,RD,RR,B], Prop),
        a(B).

boolean(L, R, B, Functor) -->
        { reify(L, LR, Ps1), reify(R, RR, Ps2),
          Prop =.. [Functor,LR,Ps1,RR,Ps2,B] },
        list(Ps1), list(Ps2),
        propagator_init_trigger([LR,RR,B], Prop),
        a(LR, RR, B).

list([])     --> [].
list([L|Ls]) --> [L], list(Ls).

a(X,Y,B) -->
        (   { nonvar(X) } -> a(Y, B)
        ;   { nonvar(Y) } -> a(X, B)
        ;   [a(X,Y,B)]
        ).

a(X, B) -->
        (   { var(X) } -> [a(X, B)]
        ;   a(B)
        ).

a(B) -->
        (   { var(B) } -> [a(B)]
        ;   []
        ).

as([])     --> [].
as([B|Bs]) --> a(B), as(Bs).

kill_reified_tuples([], _, _) --> [].
kill_reified_tuples([B|Bs], Ps, All) -->
        propagator_init_trigger([B], kill_reified_tuples(B, Ps, All)),
        kill_reified_tuples(Bs, Ps, All).

relation_tuple_b_prop(Relation, Tuple, B, p(Prop)) :-
        put_atts(R,clpz_relation(Relation)),
        make_propagator(reified_tuple_in(Tuple, R, B), Prop),
        tuple_freeze_(Tuple, Prop),
        init_propagator(B, Prop).


tuples_in_conjunction(Tuples, Relation, Conj) :-
        maplist(tuple_in_disjunction(Relation), Tuples, Disjs),
        fold_statement(conjunction, Disjs, Conj).

tuple_in_disjunction(Relation, Tuple, Disj) :-
        maplist(tuple_in_conjunction(Tuple), Relation, Conjs),
        fold_statement(disjunction, Conjs, Disj).

tuple_in_conjunction(Tuple, Element, Conj) :-
        maplist(var_eq, Tuple, Element, Eqs),
        fold_statement(conjunction, Eqs, Conj).

fold_statement(Operation, List, Statement) :-
        (   List = [] -> Statement = 1
        ;   List = [First|Rest],
            scanlist(Operation, Rest, First, Statement)
        ).

conjunction(E, Conj, Conj #/\ E).

disjunction(E, Disj, Disj #\/ E).

var_eq(V, N, #V #= N).

% Match variables to created skeleton.

skeleton(Vs, Vs-Prop) :-
        maplist(prop_init(Prop), Vs),
        trigger_once(Prop).

/* - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - -
   A drep is a user-accessible and visible domain representation. N,
   N..M, and D1 \/ D2 are dreps, if D1 and D2 are dreps.
- - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - */

is_drep(N)      :- integer(N).
is_drep(N..M)   :- drep_bound(N), drep_bound(M), N \== sup, M \== inf.
is_drep(D1\/D2) :- is_drep(D1), is_drep(D2).
is_drep({AI})   :- is_and_integers(AI).
is_drep(\D)     :- is_drep(D).

is_and_integers(I)     :- integer(I).
is_and_integers((A,B)) :- is_and_integers(A), is_and_integers(B).

drep_bound(I)   :- integer(I).
drep_bound(sup).
drep_bound(inf).

drep_to_intervals(I)        --> { integer(I) }, [I-I].
drep_to_intervals(N..M)     -->
        (   { defaulty_to_bound(N, N1), defaulty_to_bound(M, M1),
              N1 cis_leq M1} -> [N1-M1]
        ;   []
        ).
drep_to_intervals(D1 \/ D2) -->
        drep_to_intervals(D1), drep_to_intervals(D2).
drep_to_intervals(\D0) -->
        { drep_to_domain(D0, D1),
          domain_complement(D1, D),
          domain_to_drep(D, Drep) },
        drep_to_intervals(Drep).
drep_to_intervals({AI}) -->
        and_integers_(AI).

and_integers_(I)     --> { integer(I) }, [I-I].
and_integers_((A,B)) --> and_integers_(A), and_integers_(B).

drep_to_domain(DR, D) :-
        must_be(ground, DR),
        (   is_drep(DR) -> true
        ;   domain_error(clpz_domain, DR)
        ),
        phrase(drep_to_intervals(DR), Is0),
        merge_intervals(Is0, Is1),
        intervals_to_domain(Is1, D).

% Bounds are plain integers, inf and sup (not n(N) as in the original), so
% keysort/2 puts an `inf-U` interval (atom key) after all integer keys; it
% must come first.
merge_intervals(Is0, Is) :-
        keysort(Is0, Is1),
        inf_keys_first(Is1, Is2),
        merge_overlapping(Is2, Is).

inf_keys_first(Is0, Is) :-
        finite_prefix(Is0, Fins, Infs),
        (   Infs == [] -> Is = Is0
        ;   append_intervals(Infs, Fins, Is)
        ).

finite_prefix([], [], []).
finite_prefix([I|Is], Fins, Infs) :-
        (   I = inf-_ -> Fins = [], Infs = [I|Is]
        ;   Fins = [I|Fins1], finite_prefix(Is, Fins1, Infs)
        ).

append_intervals([], Ys, Ys).
append_intervals([X|Xs], Ys, [X|Zs]) :- append_intervals(Xs, Ys, Zs).

merge_overlapping([], []).
merge_overlapping([A-B0|ABs0], [A-B|ABs]) :-
        merge_remaining(ABs0, B0, B, Rest),
        merge_overlapping(Rest, ABs).

merge_remaining([], B, B, []).
merge_remaining([N-M|NMs], B0, B, Rest) :-
        Next cis B0 + 1,
        (   N cis_gt Next -> B = B0, Rest = [N-M|NMs]
        ;   B1 cis max(B0,M),
            merge_remaining(NMs, B1, B, Rest)
        ).

domain(V, Dom) :-
    (  fd_get(V, Dom0, VPs)
    -> domains_intersection(Dom, Dom0, Dom1),
%       write(domain(Dom,Dom0,Dom1)),nl,
       fd_put(V, Dom1, VPs),
       do_queue,
       reinforce(V)
    ;  domain_contains(Dom, V)
    ).

domains([], _).
domains([V|Vs], D) :- domain(V, D), domains(Vs, D).

props_number([], 0).  % [SK] never needed, but should be there still.
props_number(fd_props(Gs,Bs,Os), N) :-
        length(Gs, N1),
        length(Bs, N2),
        length(Os, N3),
        N is N1 + N2 + N3.

% [SK] fd_get/3, fd_getD/2, fd_getXDom/2 and fd_var/1 are native: semidet
% predicates of library(xclpz).  fd_get_pl/3 and fd_getD_pl/2 say in Prolog
% what fd_get/3 and fd_getD/2 do (testing/regr_clpz_fd_native.pl compares).
fd_getD_pl(X, Attr) :-
    var(X),
    (  get_atts(X, clpz(Attr0))
    -> Attr = Attr0
    ;  new_queue(Q),
       default_domain(Dom),
       Ps = fd_props([],[],[]),
       create_mutable(t(no-no-no,Dom-[],Ps,Q),Attr),
       put_atts(X, clpz(Attr))
    ).

fd_getD_q(X, Attr, Q) :-
    var(X),
    (  get_atts(X, clpz(Attr))
    -> true
    ;  default_domain(Dom),
       Ps = fd_props([],[],[]),
       create_mutable(t(no-no-no,Dom-[],Ps,Q),Attr),
       put_atts(X, clpz(Attr))
    ).



/*
    -> get_mutable(t(_,_,_,Dom,Ps,_),Attr)
    ;  var(X)
    -> default_domain(Dom), Ps = fd_props([],[],[])
    ).
*/

fd_getDom(X, Dom) :-
    var(X),
    get_atts(X, clpz(Attr)),
    get_mutable(M,Attr),
    arg(2,M,XDom),
    arg(1,XDom,Dom).


% [SK] put_terminating/4 runs natively (library(xclpz): put_terminating_/5);
% the Prolog version (*_pl) takes what the native one leaves: anything
% unusual.  ?- clpz:fd_native(_, false).  runs the Prolog versions only.
fd_get_pl(X, Dom, Ps) :-
    var(X),
    (  get_atts(X, clpz(Attr))
    -> get_mutable_arg(2,Attr,XDom),    % [SK] t(_,XDom,Ps,_): no binding of the
       arg(1,XDom,Dom),                 %      whole state term
       get_mutable_arg(3,Attr,Ps)
%    -> get_mutable(t(_,Dom-_,Ps,_),Attr)
    ;  default_domain(Dom),
       Ps = fd_props([],[],[]),
       new_queue(Q),
       create_mutable(t(no-no-no,Dom-[],Ps,Q),Attr),
       put_atts(X, clpz(Attr))           % missing put_atts/2 ? [SK]
    ).

fd_get(X, Dom, Inf, Sup, Ps) :-
        fd_get(X, Dom, Ps),
        domain_infimum(Dom, Inf),
        domain_supremum(Dom, Sup).

/* - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - -
   Constraint propagation always terminates. Currently, this is
   ensured by allowing the left and right boundaries, as well as the
   distance between the smallest and largest number occurring in the
   domain representation to be changed at most once after a constraint
   is posted, unless the domain is bounded.
- - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - */

fd_put_q(X, Dom, Ps, Q) :- put_terminating(X, Dom, Ps, Q).

%fd_put(X, Dom, Ps, Q) :- put_terminating(X, Dom, Ps, Q).

fd_put(X, Dom, Ps) :- new_queue(Q),
                      put_terminating(X, Dom, Ps, Q),
%                     { portray_clause(done_terminating) },
                      do_queue(Q).
/*
bb_inc(K) :-
    (  bb_get(K,V0)
    -> true
    ;  V0 = 0
    ),
    V is V0 + 1,
    bb_put(K,V).
*/
%domain_equals(Dom1, Dom2) :-
%    Dom1 == Dom2.

%    (  Dom1 == Dom2
%    -> bb_inc(dom_eq)
%    ;  bb_inc(dom_neq),
%       false
%    ).

%:- bb_put(run_test_olddom_eq_dom,0).
%:- bb_put(test_olddom_eq_dom_succeeds,0).

put_terminatingD_xdom(X, Xats,XatsM, XDom, Ps, Queue) :-
    arg(1,XDom,Dom), %
    %$XDom = Dom-_,
    (  domain_singleton(Dom, F) % Dom = n(F)-n(F)
    -> %queue_goal((bb_inc(unify1),F = X), Queue)
       unsafe_assign_value_q(X, F, Ps, Queue)
    %    -> queue_goal((bb_inc(unify1),F = X), Queue)

%       write(F=X),nl,
%       queue_goal(unsafe_assign_value(X,F), Queue)
    ;  Dom \== [],
       Xats = t(LeftRightSpread,OldDom0,_OldPs,Q),
       OldDom0 = OldDom-_,
       %get_mutable(t(Left,Right,Spread,OldDom,_OldPs,Q),Attr),
       (  %bb_inc(run_test_olddom_eq_dom),
          OldDom == Dom     % canonical domains: set equality
          %OldDom == Dom,
          %bb_inc(test_olddom_eq_dom_succeeds)
       -> update_mutable(t(LeftRightSpread,OldDom0,Ps,Q),XatsM)
       ;  (  LeftRightSpread == (.)
          -> Bounded = yes
          ;  %write(d),
             xdomain_infimum( XDom, Inf),
             xdomain_supremum(XDom, Sup),
             (  integer(Inf), integer(Sup)      %%Inf = n(_), Sup = n(_)
             -> Bounded = yes
             ;  Bounded = no
             )
          ),
          (  Bounded == yes
          -> %XDom = Dom-_,
             update_mutable(t(.,XDom,Ps,Q),XatsM),
             trigger_props_xdom(Ps, X, OldDom0, XDom, Queue)

          ;  % infinite domain; consider border and spread changes
             LeftRightSpread = Left-Right-Spread,
             domain_infimum(OldDom, OldInf),
             (   Inf == OldInf -> LeftP = Left
             ;   LeftP = yes
             ),
             xdomain_supremum(OldDom0, OldSup),
             (   Sup == OldSup -> RightP = Right
             ;   RightP = yes
             ),
             domain_spread(OldDom, OldSpread),
             domain_spread(Dom,    NewSpread),
             (   NewSpread   ==   OldSpread -> SpreadP = Spread
             ;   NewSpread cis_lt OldSpread -> SpreadP = no
             ;   SpreadP = yes
             ),
             LeftRightSpreadP = LeftP-RightP-SpreadP,
             update_mutable(t(LeftRightSpreadP,Dom-Sup,Ps,Q),XatsM),
             (   RightP  == yes, Right  = yes -> true
             ;   LeftP   == yes, Left   = yes -> true
             ;   SpreadP == yes, Spread = yes -> true
             ;   trigger_props(Ps, X, OldDom, Dom, Queue)
             )
          )
       )
    ).


put_terminatingD(X, Xats,XatsM, Dom, Ps, Queue) :-
    (  domain_singleton(Dom,F)  %Dom = n(F)-n(F)
    -> %queue_goal((bb_inc(unify1),F = X), Queue)
       unsafe_assign_value_q(X, F, Ps, Queue)
    %    -> queue_goal((bb_inc(unify1),F = X), Queue)

%       write(F=X),nl,
%       queue_goal(unsafe_assign_value(X,F), Queue)
    ;  Dom \== [],
       Xats = t(LeftRightSpread,OldDom0,_OldPs,Q),
       OldDom0 = OldDom-_,
       %get_mutable(t(Left,Right,Spread,OldDom,_OldPs,Q),Attr),
       (  OldDom == Dom
       -> update_mutable(t(LeftRightSpread,OldDom0,Ps,Q),XatsM)
       ;  (  LeftRightSpread == (.)
          -> %write(.),
             Bounded = yes
          ;  %write(d),
             domain_infimum( Dom, Inf),
             domain_supremum(Dom, Sup),
             (  integer(Inf), integer(Sup)     % Inf = n(_), Sup = n(_)
             -> Bounded = yes
             ;  Bounded = no
             )
          ),
          (  Bounded == yes
%          -> XDom = Dom-Sup,
          -> XDom = Dom-[],
             update_mutable(t(.,XDom,Ps,Q),XatsM),
             trigger_props_xdom(Ps, X, OldDom0, XDom, Queue)

          ;  % infinite domain; consider border and spread changes
             LeftRightSpread = Left-Right-Spread,
             domain_infimum(OldDom, OldInf),
             (   Inf == OldInf -> LeftP = Left
             ;   LeftP = yes
             ),
             xdomain_supremum(OldDom0, OldSup),
             (   Sup == OldSup -> RightP = Right
             ;   RightP = yes
             ),
             domain_spread(OldDom, OldSpread),
             domain_spread(Dom,    NewSpread),
             (   NewSpread   ==   OldSpread -> SpreadP = Spread
             ;   NewSpread cis_lt OldSpread -> SpreadP = no
             ;   SpreadP = yes
             ),
             LeftRightSpreadP = LeftP-RightP-SpreadP,
             update_mutable(t(LeftRightSpreadP,Dom-Sup,Ps,Q),XatsM),
             (   RightP  == yes, Right  = yes -> true
             ;   LeftP   == yes, Left   = yes -> true
             ;   SpreadP == yes, Spread = yes -> true
             ;   trigger_props(Ps, X, OldDom, Dom, Queue)
             )
          )
       )
    ).


% like put_terminatingD_xdom_neq/6, but Dom may be a singleton: then bind X
% (x_leq_y_plus_c left a variable with a one-element domain unbound)
put_terminatingD_xdom_q(X, Xats,XatsM, Dom, Ps, Queue) :-
    (  domain_singleton(Dom, F)
    -> unsafe_assign_value_q(X, F, Ps, Queue)
    ;  put_terminatingD_xdom_neq(X, Xats,XatsM, Dom, Ps, Queue)
    ).

put_terminatingD_xdom_neq(X, Xats,XatsM, Dom, Ps, Queue) :-
    XDom = Dom-[],
    Xats = t(LeftRightSpread,OldDom0,_,Q),

    (  LeftRightSpread == (.)
    -> update_mutable(t(.,XDom,Ps,Q),XatsM),
       trigger_props_xdom(Ps, X, OldDom0, XDom, Queue)
    ;  xdomain_infimum( XDom, Inf),
       xdomain_supremum(XDom, Sup),
       (  integer(Inf), integer(Sup)      % Inf = n(_), Sup = n(_)
       -> update_mutable(t(.,XDom,Ps,Q),XatsM),
          trigger_props_xdom(Ps, X, OldDom0, XDom, Queue)
       ;  % infinite domain; consider border and spread changes
          OldDom0 = OldDom-_,

          LeftRightSpread = Left-Right-Spread,
          domain_infimum(OldDom, OldInf),
          (   Inf == OldInf -> LeftP = Left
          ;   LeftP = yes
          ),
          xdomain_supremum(OldDom0, OldSup),
          (   Sup == OldSup -> RightP = Right
          ;   RightP = yes
          ),
          domain_spread(OldDom, OldSpread),
          domain_spread(Dom,    NewSpread),
          (   NewSpread   ==   OldSpread -> SpreadP = Spread
          ;   NewSpread cis_lt OldSpread -> SpreadP = no
          ;   SpreadP = yes
          ),
          LeftRightSpreadP = LeftP-RightP-SpreadP,
          update_mutable(t(LeftRightSpreadP,Dom-Sup,Ps,Q),XatsM),
          (   RightP  == yes, Right  = yes -> true
          ;   LeftP   == yes, Left   = yes -> true
          ;   SpreadP == yes, Spread = yes -> true
          ;   trigger_props(Ps, X, OldDom, Dom, Queue)
          )
       )
    ).

/*
put_terminatingD__dom_neq(X, Xats,XatsM, Dom, Ps, Queue) :-
    (  Dom = n(F)-n(F)
    -> %queue_goal((bb_inc(unify1),F = X), Queue)
       unsafe_assign_value_q(X, F, Ps, Queue)
    %    -> queue_goal((bb_inc(unify1),F = X), Queue)

%       write(F=X),nl,
%       queue_goal(unsafe_assign_value(X,F), Queue)
    ;  Dom \== [],
       Xats = t(LeftRightSpread,OldDom0,_OldPs,Q),
       OldDom0 = OldDom-_,
       %get_mutable(t(Left,Right,Spread,OldDom,_OldPs,Q),Attr),
%       (  OldDom == Dom
%       -> update_mutable(t(LeftRightSpread,OldDom0,Ps,Q),XatsM)
%       ;
       (  LeftRightSpread == (.)
          -> %write(.),
             Bounded = yes
          ;  %write(d),
             domain_infimum( Dom, Inf),
             domain_supremum(Dom, Sup),
             (  Inf = n(_), Sup = n(_)
             -> Bounded = yes
             ;  Bounded = no
             )
          ),
          (  Bounded == yes
%          -> XDom = Dom-Sup,
          -> XDom = Dom-[],
             update_mutable(t(.,XDom,Ps,Q),XatsM),
             trigger_props_xdom(Ps, X, OldDom0, XDom, Queue)

          ;  % infinite domain; consider border and spread changes
             LeftRightSpread = Left-Right-Spread,
             domain_infimum(OldDom, OldInf),
             (   Inf == OldInf -> LeftP = Left
             ;   LeftP = yes
             ),
             xdomain_supremum(OldDom0, OldSup),
             (   Sup == OldSup -> RightP = Right
             ;   RightP = yes
             ),
             domain_spread(OldDom, OldSpread),
             domain_spread(Dom,    NewSpread),
             (   NewSpread   ==   OldSpread -> SpreadP = Spread
             ;   NewSpread cis_lt OldSpread -> SpreadP = no
             ;   SpreadP = yes
             ),
             LeftRightSpreadP = LeftP-RightP-SpreadP,
             update_mutable(t(LeftRightSpreadP,Dom-Sup,Ps,Q),XatsM),
             (   RightP  == yes, Right  = yes -> true
             ;   LeftP   == yes, Left   = yes -> true
             ;   SpreadP == yes, Spread = yes -> true
             ;   trigger_props(Ps, X, OldDom, Dom, Queue)
             )
          )
%       )
    ).
*/



put_terminating(X, Dom, Ps, Queue) :-
    put_terminating_(X, Dom, Ps, Queue, R),
    put_terminating_r(R, X, Dom, Ps, Queue).

put_terminating_r(ok, _, _, _, _).
put_terminating_r(assign(F), X, _, Ps, Queue) :- unsafe_assign_value_q(X, F, Ps, Queue).
put_terminating_r(trig_xdom(XD0,XD), X, _, Ps, Queue) :- trigger_props_xdom(Ps, X, XD0, XD, Queue).
put_terminating_r(trig_dom(D0,D), X, _, Ps, Queue) :- trigger_props(Ps, X, D0, D, Queue).
put_terminating_r(fallback, X, Dom, Ps, Queue) :- put_terminating_pl(X, Dom, Ps, Queue).

put_terminating_pl(X, Dom, Ps, Queue) :-
    Dom \== [],
    (  domain_singleton(Dom, F)  % Dom = n(F)-n(F)
    -> %queue_goal((bb_inc(unify2),F = X), Queue)
       unsafe_assign_value_q(X,F, Ps,Queue)
%       write(F=X),nl,
%       queue_goal(unsafe_assign_value(X,F), Queue)
    ;  var(X),
       get_atts(X, clpz(Attr))
    -> get_mutable(t(LeftRightSpread,OldDom0,_OldPs,Q),Attr),
       OldDom0 = OldDom-_,
       (  OldDom == Dom
       -> update_mutable(t(LeftRightSpread,OldDom0,Ps,Q),Attr)
       ;  (  LeftRightSpread == (.)
          -> Bounded = yes
          ;  domain_infimum( Dom, Inf),
             domain_supremum(Dom, Sup),
             (  integer(Inf), integer(Sup)     % Inf = n(_), Sup = n(_)
             -> Bounded = yes
             ;  Bounded = no
             )
          ),
          (  Bounded == yes
          -> XDom = Dom-Sup,
             update_mutable(t(.,XDom,Ps,Q),Attr),
             trigger_props_xdom(Ps, X, OldDom0, XDom, Queue)
%          -> update_mutable(t(.,Dom-_,Ps,Q),Attr),
%             trigger_props(Ps, X, OldDom, Dom, Queue)
          ;  % infinite domain; consider border and spread changes
             LeftRightSpread = Left-Right-Spread,
             domain_infimum(OldDom, OldInf),
             (   Inf == OldInf -> LeftP = Left
             ;   LeftP = yes
             ),
             xdomain_supremum(OldDom0, OldSup),
             (   Sup == OldSup -> RightP = Right
             ;   RightP = yes
             ),
             domain_spread(OldDom, OldSpread),
             domain_spread(Dom,    NewSpread),
             (   NewSpread   ==   OldSpread -> SpreadP = Spread
             ;   NewSpread cis_lt OldSpread -> SpreadP = no
             ;   SpreadP = yes
             ),
             LeftRightSpreadP = LeftP-RightP-SpreadP,
             update_mutable(t(LeftRightSpreadP,Dom-Sup,Ps,Q),Attr),
             (   RightP  == yes, Right  = yes -> true
             ;   LeftP   == yes, Left   = yes -> true
             ;   SpreadP == yes, Spread = yes -> true
             ;   trigger_props(Ps, X, OldDom, Dom, Queue)
             )
          )
       )
    ;  var(X)
    -> new_queue(Q),
       create_mutable(t(no-no-no,Dom-[],Ps,Q),Attr),
       put_atts(X, clpz(Attr))
    ;  true
    ).

nu_fd_var(X) :-
    new_queue(Q),
    default_domain(Dom),
    create_mutable(t(no-no-no,Dom-[],[],Q),Attr),
    put_atts(X, clpz(Attr)).

new_queue(queue(Goals,Fast,Slow,Aux)) :-
    create_mutable([],Goals),
    create_mutable([],Fast),
    create_mutable([],Slow),
    %put_atts(Goals, +queue([],_)),
    %put_atts(Fast , +queue([],_)),
    %put_atts(Slow , +queue([],_)),
    create_mutable(enabled,Aux).

queue_goal(Goal,Q) :- insert_queue(Goal, 1, Q).
queue_fast(Prop,Q) :- insert_queue(Prop, 2, Q).
queue_slow(Prop,Q) :- insert_queue(Prop, 3, Q).

insert_queue(Element, Which, Queue) :-
    arg(Which, Queue, Arg),
    get_mutable(Elements,Arg),
    update_mutable([Element|Elements],Arg).

insert_queueX(Element, Q) :-
    push_mutable(Element, Q).

%    get_mutable(Elements,Q),
%    update_mutable([Element|Elements],Q).

%    get_atts(Arg, +queue(Head0,Tail0)),
%    (  Head0 == []
%    -> Head = [Element|Tail]
%    ;  Head = Head0,
%       Tail0 = [Element|Tail]
%    ),
%    put_atts(Arg, +queue(Head,Tail)).


domain_spread(Dom, Spread) :-
        domain_smallest_finite(Dom, S),
        domain_largest_finite(Dom, L),
        Spread cis L - S.

smallest_finite(N, _, N) :- integer(N), !.
smallest_finite(inf,  Y, Y).

domain_smallest_finite([F-T|_], S) :- smallest_finite(F, T, S).

largest_finite(N, _, N) :- integer(N), !.
largest_finite(sup, Y, Y).

domain_largest_finite([I|Is], L) :- domain_largest_finite_(Is, I, L).
domain_largest_finite_([], F-T, L) :- largest_finite(T, F, L).
domain_largest_finite_([I|Is], _, L) :- domain_largest_finite_(Is, I, L).

/* - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - -
   All relevant constraints get a propagation opportunity whenever a
   new constraint is posted.
- - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - */

reinforce(X) :-
        term_variables(X,Vs),
        maplist__reinforce_(Vs).
%        maplist(reinforce_,Vs).

maplist__reinforce_([]).
maplist__reinforce_([X|Xs]) :-
    (  fd_var(X), fd_get(X,Dom,Ps)
    -> put_full(X,Dom,Ps)
    ;  true
    ),
    maplist__reinforce_(Xs).

put_full(X, Dom, Ps) :-
    Dom \== [],
    (  Dom = [F-F]
    -> F = X
    ;  var(X),
       get_atts(X, clpz(Attr))
    -> get_mutable(t(_,OldDom0,_OldPs,Q),Attr),
       OldDom0 = OldDom-_OldSup,
       update_mutable(t(no-no-no,Dom-[],Ps,Q),Attr),
       %format("putting dom: ~w\n", [Dom]),
       (  OldDom == Dom
       -> true
       ;  new_queue(Q), % TODO: queue?
          trigger_props(Ps, X, OldDom, Dom, Q),
          do_queue(Q)
       )
    ;  var(X)
    -> new_queue(Q),
       %format('\t~w in ~w .. ~w\n',[X,L,U]),
       create_mutable(t(no-no-no,Dom-[],Ps,Q),Attr),
       put_atts(X, clpz(Attr))
    ;  true
    ).

/* - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - -
   A propagator is a term of the form propagator(C, State), where C
   represents a constraint, and State is a free variable that can be
   used to destructively change the state of the propagator via
   attributes. This can be used to avoid redundant invocation of the
   same propagator, or to disable the propagator.
- - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - */
%is_mpropagator(scalar_product_eq(_,_,_)).
%is_mpropagator(pplus(_,_,_)).
%is_mpropagator(pdifferentNU(_,_,_)).

prepare_mpropagator(pplus(X,Y,Z), pplus6(X,Xm,Y,Ym,Z,Zm)) :-
    ( nonvar(X) -> Xm = X ; fd_getD(X,Xm) ),
    ( nonvar(Y) -> Ym = Y ; fd_getD(Y,Ym) ),
    ( nonvar(Z) -> Zm = Z ; fd_getD(Z,Zm) ).
prepare_mpropagator(x_leq_y_plus_c(X,Y,C), x_leq_y_plus_c(X-Xm,Y-Ym,C)) :-
    ( nonvar(X) -> Xm = X ; fd_getD(X,Xm) ),
    ( nonvar(Y) -> Ym = Y ; fd_getD(Y,Ym) ).
prepare_mpropagator(scalar_product_eq(Cs,Vs,P), scalar_product_eq(Cs,VMs,P)) :-
    maplist(var_varstate,Vs,VMs).
prepare_mpropagator(scalar_product_leq(Cs,Vs,P), scalar_product_leq(Cs,VMs,P)) :-
    maplist(var_varstate,Vs,VMs).
prepare_mpropagator(pdifferent(Vs,X,Original_Goal), pdifferent(VMs,X,Original_Goal)) :-
%    write(prep1a),nl,flush_output,
    maplist(var_varstate,Vs,VMs).
%    write(prep1b),nl,flush_output.

make_propagator(Prop, propagatr(MProp,S)) :-
    create_mutable(free,S),
    (  prepare_mpropagator(Prop,Prop2)
    -> create_mutable(Prop2,MProp) % mutable propagator (w/additional preparation)
    ;  false, is_mpropagator(Prop)
    -> create_mutable(Prop,MProp)  % mutable propagator
    ;  Prop = MProp                % non-mutable propagator
    ).

propagator_state(propagatr(_,S),S).

% [SK] Triggering runs in OCaml (library(xclpz): trigger_props_list/2,
% trigger_props_all/2, trigger_props_ob/2, trigger_props_dom/4,
% trigger_props_xdom_/4): the same pushes in the same order, without
% Prolog.  They fail on anything unexpected; the Prolog versions
% (*_pl, kept below) then run -- triggering is idempotent.
trigger_props_xdom(Ps, X, XD0, XD, Q) :-
    (  nonvar(X)
    -> (  trigger_props_all(Ps, Q) -> true ; trigger_props_xdom_pl(Ps, X, XD0, XD, Q) )
    ;  trigger_props_xdom_(Ps, XD0, XD, Q) -> true
    ;  trigger_props_xdom_pl(Ps, X, XD0, XD, Q)
    ).

trigger_props(Ps, X, D0, D, Q) :-
    (  nonvar(X)
    -> (  trigger_props_all(Ps, Q) -> true ; trigger_props_pl(Ps, X, D0, D, Q) )
    ;  trigger_props_dom(Ps, D0, D, Q) -> true
    ;  trigger_props_pl(Ps, X, D0, D, Q)
    ).

trigger_props(Ps, X, Q) :-
    (  nonvar(X)
    -> (  trigger_props_all(Ps, Q) -> true ; trigger_props_pl(Ps, X, Q) )
    ;  trigger_props_ob(Ps, Q) -> true
    ;  trigger_props_pl(Ps, X, Q)
    ).

trigger_props(Ps, Q) :-
    (  trigger_props_all(Ps, Q) -> true ; trigger_props_pl(Ps, Q) ).

trigger_props_(Ps, Q) :-
    (  trigger_props_list(Ps, Q) -> true ; trigger_props_pl_(Ps, Q) ).

trigger_props_xdom_pl(fd_props(Gs,Bs,Os), X, XD0, XD, Q) :-
    trigger_props_pl_(Os, Q),
    (  nonvar(X)
    -> trigger_props_pl_(Bs, Q),
       trigger_props_pl_(Gs, Q)
    ;  Bs == []
    -> true
    ;  xdomain_infimum(XD0, I0),
       xdomain_infimum(XD,  I),
       (  I \== I0
       -> trigger_props_pl_(Bs, Q)
       ;  xdomain_supremum(XD0, S0),
          xdomain_supremum(XD,  S),
          (  S \== S0
          -> trigger_props_pl_(Bs, Q)
          ;  true
          )
       )
    ).


trigger_props_pl(fd_props(Gs,Bs,Os), X, D0, D, Q) :-
    trigger_props_pl_(Os, Q),
    (  nonvar(X)
    -> trigger_props_pl_(Bs, Q),
       trigger_props_pl_(Gs, Q)
    ;  Bs == []
    -> true
    ;  domain_infimum(D0, I0),
       domain_infimum(D,  I),
       I \== I0
    -> trigger_props_pl_(Bs, Q)
    ;  domain_supremum(D0, S),
       domain_supremum(D , S)
    -> true
    ;  trigger_props_pl_(Bs, Q)
    ).

trigger_props_pl(fd_props(Gs,Bs,Os), X, Q) :-
        trigger_props_pl_(Os,Q),
        trigger_props_pl_(Bs,Q),
        (  nonvar(X)
        -> trigger_props_pl_(Gs,Q)
        ;  true
        ).

trigger_props_pl(fd_props(Gs,Bs,Os), Q) :-
        trigger_props_pl_(Os,Q),
        trigger_props_pl_(Bs,Q),
        trigger_props_pl_(Gs,Q).

trigger_props_pl_([],_Q).
trigger_props_pl_([P|Ps],Q) :- trigger_prop(P,Q), trigger_props_pl_(Ps,Q).

trigger_prop(_P) :- true. % TODO: What to do?

trigger_prop(Propagator,Q) :- %% queue(_,Q_fast,Q_slow,_)) :-
    Propagator = propagatr(MProp,MState),

    get_mutable(State,MState),

    (  State \== free           % queued | dead
    -> true
    ;  % passive
       %{ format("triggering: ~w\n", [Propagator]) },
       update_mutable(queued, MState),
       (  mutable(MProp)
       -> get_mutable(Prop,MProp)
       ;  Prop = MProp
       ),
       (  global_constraint(Prop)
       -> arg(3,Q,Q_slow), push_mutable(Propagator,Q_slow)
       ;  arg(2,Q,Q_fast), push_mutable(Propagator,Q_fast)
       )
    ).

kill(MState) :- update_mutable(dead,MState).

kill(MState, Ps) :-
        kill(MState),
        maplist(kill_entailed, Ps).

kill_entailed(p(Prop)) :-
        propagator_state(Prop, MState),
        kill(MState).
% the auxiliary variables may be bound by now: del_attr/2 (as upstream)
% is a no-op for them, put_atts/2 raises an uninstantiation_error
kill_entailed(a(V)) :-
        del_clpz_attr(V).
kill_entailed(a(X,B)) :-
        (   X == B -> true
        ;   del_clpz_attr(B)
        ).
kill_entailed(a(X,Y,B)) :-
        (   X == B -> true
        ;   Y == B -> true
        ;   del_clpz_attr(B)
        ).

del_clpz_attr(V) :-
        (   var(V) -> put_atts(V,-clpz(_))
        ;   true
        ).

no_reactivation(rel_tuple(_,_)).  % currently not in use
no_reactivation(pdistinct(_)).
no_reactivation(pnvalue(_)).
no_reactivation(pgcc(_,_,_)).
no_reactivation(pgcc_single(_,_)).
%no_reactivation(scalar_product(_,_,_,_)).

:- discontiguous run_propagator/3.
:- discontiguous run_mpropagator/4.

activate_propagator(propagatr(MProp,MState),Q) :-
    (  get_mutable(dead,MState)
    -> true
    ;  maybe_get_mutable(Prop,MProp)
    ->
%    ;  mutable(MProp)
%    -> get_mutable(Prop,MProp),
       update_mutable(free,MState),
       run_mpropagator(Prop,MProp, MState,Q)     % [SK] this used to depend on no_reactivation/1
    ;  update_mutable(free,MState),
       run_propagator(MProp, MState,Q)            % this used to depend on no_reactivation/1
    ).

enable_queue  :- true. % NOP
disable_queue :- true. % NOP
do_queue.              % NOP

maplist__call([]).
maplist__call([G|Gs]) :-
    (  G = (X=Y)
    -> X = Y
    ;  call(G)
    ),
    maplist__call(Gs).

%do_queue --> print_queue, { false }.

% TBD: make queue as compound term that indicates the first non-empty queue part
% TBD: measure impact on performance

% [SK] queue_next/4 (library(xclpz)) takes the next step: the pending
% goals, or the next propagator not dead (popped, its state set to free,
% its stored propagator fetched) -- as do_queue_pl/1 and
% activate_propagator/2 below.
% [SK] do_queue/1 runs natively: library(xclpz) do_queue_n/1 is the loop
% of do_queue_q/1 in OCaml, calling the same steps.
do_queue(Q) :- do_queue_n(Q).

do_queue_q(Q) :-
    (  queue_next(Q, Kind, X, P)
    -> do_queue_(Kind, X, P, Q)
    ;  true
    ).

do_queue_(goals, Goals, _, Q) :-
    maplist__call(Goals),
    do_queue_q(Q).
do_queue_(mprop, Prop, propagatr(MProp,MState), Q) :-
    run_mpropagator(Prop, MProp, MState, Q),
    do_queue_q(Q).
do_queue_(prop, Prop, propagatr(_,MState), Q) :-
    run_propagator(Prop, MState, Q),
    do_queue_q(Q).
do_queue_(other, Propagator, _, Q) :-
    activate_propagator(Propagator, Q),
    do_queue_q(Q).
do_queue_(fallback, _, _, Q) :-
    do_queue_pl(Q).

do_queue_pl(Q) :-
%    Q = queue(Q_goals,Q_fast,Q_slow,_Q_status),
    (% get_mutable(disabled,Q_status) -> true
       arg(1,Q,Q_goals),
       get_mutable(Goals,Q_goals), Goals \== [] -> update_mutable([],Q_goals), maplist__call(Goals), do_queue_pl(Q)
%    ;  queue_get(Goal,Q_goals)        -> ( Goal = (X=Y) -> X=Y ; call(Goal) ), do_queue_pl(Q)
    ;  arg(2,Q,Q_fast),
       pop_mutable(Fast,Q_fast)                 -> activate_propagator(Fast,Q), do_queue_pl(Q)
    ;  arg(3,Q,Q_slow),
       pop_mutable(Slow,Q_slow)                 -> activate_propagator(Slow,Q), do_queue_pl(Q)
%    ;  queue_get(Fast,Q_fast)         -> activate_propagator(Fast,Q), do_queue_pl(Q)
%    ;  queue_get(Slow,Q_slow)         -> activate_propagator(Slow,Q), do_queue_pl(Q)
    ;  true
    ).

/*
print_queue -->
        state(queue(Goal,Fast,Slow,_)),
        { get_atts(Goal, +queue(GHs,_)),
          get_atts(Fast, +queue(FHs,_)),
          get_atts(Slow, +queue(SHs,_)),
          format("Current queue:~n   goal: ~q~n   fast: ~q~n   slow: ~q~n~n", [GHs,FHs,SHs]) }.
*/

queue_get(Element,Q) :-
    pop_mutable(Element,Q).
%    get_mutable([Element|Elements],Q),
%    update_mutable(Elements,Q).

%queue_get_goal(Goal,Q) :- queue_get_arg(1, Goal, Q).
%queue_get_fast(Fast,Q) :- queue_get_arg(2, Fast, Q).
%queue_get_slow(Slow,Q) :- queue_get_arg(3, Slow, Q).

%queue_get_arg(Which, Element, Q) :-
%    queue_get_arg_(Q, Which, Element).

queue_get_arg_(Queue, Which, Element) :-
    arg(Which, Queue, Arg),
    get_mutable([Element|Elements],Arg),
    update_mutable(Elements,Arg).
%    get_atts(Arg, +queue([Element|Elements],Tail)),
%    (  var(Elements)
%    -> put_atts(Arg, +queue([],_))
%    ;  put_atts(Arg, +queue(Elements,Tail))
%    ).

%queue_enabled(Q) :- Q = queue(_,_,_,Aux), \+ get_mutable(disabled,Aux).


portray_propagator(propagatr(MProp,_), F) :-
    (  mutable(MProp)
    -> get_mutable(Prop,MProp)
    ;  Prop = MProp
    ),
    functor(Prop, F, _).

init_propagator_q(V, Prop, Q) :-
    (  fd_getD_q(V, VatsM, Q), get_mutable(Vats,VatsM), Vats = t(LRS,Dom,VPs0,_)
    -> insert_propagator(Prop, VPs0, VPs),
       %new_queue(QQ),
       %put_terminatingD(V,Vats,VatsM, Dom, VPs, QQ),
       %do_queue(QQ)
       update_mutable(t(LRS,Dom,VPs,Q), VatsM)
       %       do_queue(Q)
%       fd_put(V, Dom, VPs)
    ;  true
    ).


% [SK] init_propagator/2 is native (library(xclpz)): the propagator goes into
% the class that insert_propagator/3 says.  init_propagator_pl/2 does the
% same in Prolog (testing/regr_clpz_fd_native.pl compares).  Who changes the
% classes below changes pit_class there, too.
init_propagator_pl(V, Prop) :-
    (  fd_getD(V, VatsM), get_mutable_arg(3, VatsM, VPs0)   % [SK] t(LRS,Dom,VPs0,Q)
    -> insert_propagator(Prop, VPs0, VPs),
       update_mutable_arg(3, VatsM, VPs)                     % [SK] t(LRS,Dom,VPs,Q)
    ;  true
    ).

wake_constraint_when_ground(pneq(_,_)).
wake_constraint_when_ground(x_neq_y_plus_z(_,_,_)).
wake_constraint_when_ground(absdiff_neq(_,_,_)).
wake_constraint_when_ground(pdifferent(_,_,_)).
wake_constraint_when_ground(pdifferentNU(_,_,_)).
wake_constraint_when_ground(pexclude(_,_,_)).
wake_constraint_when_ground(scalar_product_neq(_,_,_)).
wake_constraint_when_ground(x_eq_abs_plus_v(_,_)).

wake_constraint_on_bounds(x_leq_y_plus_c(_,_,_)).
wake_constraint_on_bounds(scalar_product_eq(_,_,_)).
wake_constraint_on_bounds(scalar_product_leq(_,_,_)).
wake_constraint_on_bounds(pplus6(_,_,_,_,_,_)).
wake_constraint_on_bounds(pgeq(_,_)).
wake_constraint_on_bounds(pgcc_single(_,_)).
wake_constraint_on_bounds(pgcc_check_single(_,_)).
wake_constraint_on_bounds(pcumulative(_,_)).
/*
global_constraint(pdistinct(_)).
global_constraint(pnvalue(_,_)).
global_constraint(pgcc(_,_,_)).
global_constraint(pgcc_single(_,_)).
global_constraint(pcircuit(_)).

%global_constraint(rel_tuple(_,_)).
%global_constraint(scalar_product_eq(_,_,_)).
*/

insert_propagator(Propagator, Ps0, Ps) :-
    Propagator = propagatr(MConstraint,_),
    (  mutable(MConstraint)
    -> get_mutable(Constraint, MConstraint)
    ;  Constraint = MConstraint % non-mutable propagator/constraint
    ),
    Ps0 = fd_props(Gs,Bs,Os),
    (  wake_constraint_when_ground(Constraint)
    -> Ps = fd_props([Propagator|Gs], Bs, Os)
    ;  wake_constraint_on_bounds(Constraint)
    -> Ps = fd_props(Gs, [Propagator|Bs], Os)
    ;  Ps = fd_props(Gs, Bs, [Propagator|Os])
    ).

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

%% lex_chain(+Lists)
%
% Lists are lexicographically non-decreasing.

lex_chain(Lss) :-
        must_be(list(list), lex_chain(Lss)-1, Lss),
        maplist(maplist(fd_variable), Lss),
        (   Lss == [] -> true
        ;   Lss = [First|Rest],
            make_propagator(presidual(lex_chain(Lss)), Prop),
            scanlist(lex_chain_(Prop), Rest, First, _)
        ).

lex_chain_(Prop, Ls, Prev, Ls) :-
        maplist(prop_init(Prop), Ls),
        lex_le(Prev, Ls).

lex_le([], []).
lex_le([V1|V1s], [V2|V2s]) :-
        #V1 #=< #V2,
        (   integer(V1) ->
            (   integer(V2) ->
                (   V1 =:= V2 -> lex_le(V1s, V2s) ;  true )
            ;   freeze(V2, lex_le([V1|V1s], [V2|V2s]))
            )
        ;   freeze(V1, lex_le([V1|V1s], [V2|V2s]))
        ).

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

%% tuples_in(+Tuples, +Relation).
%
% True iff all Tuples are elements of Relation. Each element of the
% list Tuples is a list of integers or finite domain variables.
% Relation is a list of lists of integers. Arbitrary finite relations,
% such as compatibility tables, can be modeled in this way. For
% example, if 1 is compatible with 2 and 5, and 4 is compatible with 0
% and 3:
%
% ==
% ?- tuples_in([[X,Y]], [[1,2],[1,5],[4,0],[4,3]]), X = 4.
% X = 4,
% Y in 0\/3.
% ==
%
% As another example, consider a train schedule represented as a list
% of quadruples, denoting departure and arrival places and times for
% each train. In the following program, Ps is a feasible journey of
% length 3 from A to D via trains that are part of the given schedule.
%
% ==
% trains([[1,2,0,1],
%         [2,3,4,5],
%         [2,3,0,1],
%         [3,4,5,6],
%         [3,4,2,3],
%         [3,4,8,9]]).
%
% threepath(A, D, Ps) :-
%         Ps = [[A,B,_T0,T1],[B,C,T2,T3],[C,D,T4,_T5]],
%         T2 #> T1,
%         T4 #> T3,
%         trains(Ts),
%         tuples_in(Ps, Ts).
% ==
%
% In this example, the unique solution is found without labeling:
%
% ==
% ?- threepath(1, 4, Ps).
% Ps = [[1, 2, 0, 1], [2, 3, 4, 5], [3, 4, 8, 9]].
% ==

tuples_in(Tuples, Relation) :-
        must_be(list(list), Tuples),
        maplist(maplist(fd_variable), Tuples),
        must_be(list(list(integer)), Relation),
        maplist(relation_tuple(Relation), Tuples),
        do_queue.

% [SK] The filtering of tuples_in/2 is tuples_prune/4 (library(xclpz)): the
% rows fitting the current domains, and per position the domain of their
% values -- in one pass, as relation_unifiable/5 and tuple_domain_q/3 below.
% The former Prolog filtering is used while the flag tuples_in_prolog/0
% holds:  ?- assertz(clpz:tuples_in_prolog).
:- dynamic(tuples_in_prolog/0).

relation_tuple(Relation, Tuple) :-
        (   tuples_in_prolog -> relation_tuple_pl(Relation, Tuple)
        ;   ground(Tuple) -> memberchk(Tuple, Relation)
        ;   maplist(tuple_position_domain, Tuple, Ds),
            tuples_prune(Ds, Relation, true, rows(Us, NDs)),
            new_queue(Q),
            tuple_put_domains(Tuple, NDs, Q),
            do_queue(Q),
            % do_queue/1 may have bound positions (a variable at several
            % positions, singleton domains): check, or run the propagator
            % once on the current state
            (   ground(Tuple) -> memberchk(Tuple, Us)
            ;   Tuple = [_,_|_] ->
                tuple_freeze(Tuple, Us, Prop),
                trigger_once(Prop)
            ;   true
            )
        ).

tuple_position_domain(T, D) :-
        (   fd_get(T, D0, _) -> D = D0
        ;   D = T
        ).

% (a variable may occur at several positions, and may become bound on
% the way: so each domain is intersected with the current one, and a bound
% position is checked)
tuple_put_domains([], [], _).
tuple_put_domains([T|Ts], [D|Ds], Q) :-
        (   fd_get(T, TDom, TPs) ->
            domains_intersection(TDom, D, TDom1),
            fd_put_q(T, TDom1, TPs, Q)
        ;   integer(D) -> T =:= D
        ;   domain_contains(D, T)
        ),
        tuple_put_domains(Ts, Ds, Q).

relation_tuple_pl(Relation, Tuple) :-
        relation_unifiable(Relation, Tuple, Us, _, _),
        (   ground(Tuple) -> memberchk(Tuple, Relation)
        ;   tuple_domain(Tuple, Us),
            (   Tuple = [_,_|_] -> tuple_freeze(Tuple, Us)
            ;   true
            )
        ).

% (was a half-converted DCG: tuple_domain/2 called tuple_domain//2 as a
% predicate, which made tuples_in/2 raise an existence error)
tuple_domain(Tuple, Relation) :-
        new_queue(Q),
        tuple_domain_q(Tuple, Relation, Q),
        do_queue(Q).

list_first_rest([L|Ls], L, Ls).

tuple_domain_q([], _, _).
tuple_domain_q([T|Ts], Relation0, Q) :-
        maplist(list_first_rest, Relation0, Firsts, Relation1),
        (   Firsts = [Unique] -> T = Unique
        ;   var(T) ->
            list_to_domain(Firsts, FDom),
            fd_get(T, TDom, TPs),
            domains_intersection(TDom, FDom, TDom1),
            fd_put_q(T, TDom1, TPs, Q)
        ;   true
        ),
        tuple_domain_q(Ts, Relation1, Q).

tuple_freeze(Tuple, Relation) :-
        tuple_freeze(Tuple, Relation, _).

tuple_freeze(Tuple, Relation, Prop) :-
        put_atts(R,clpz_relation(Relation)),
        make_propagator(rel_tuple(R,Tuple), Prop),
        tuple_freeze_(Tuple, Prop).

tuple_freeze_([], _).
tuple_freeze_([T|Ts], Prop) :-
    (  nonvar(T)
    -> true
    ;  init_propagator(T, Prop),
       trigger_prop(Prop)
    ),
    tuple_freeze_(Ts, Prop).

relation_unifiable([], _, [], Changed, Changed).
relation_unifiable([R|Rs], Tuple, Us, Changed0, Changed) :-
        (   all_in_domain(R, Tuple) ->
            Us = [R|Rest],
            relation_unifiable(Rs, Tuple, Rest, Changed0, Changed)
        ;   relation_unifiable(Rs, Tuple, Us, true, Changed)
        ).

all_in_domain([], []).
all_in_domain([A|As], [T|Ts]) :-
        (   fd_get(T, Dom, _) ->
            domain_contains(Dom, A)
        ;   T =:= A
        ),
        all_in_domain(As, Ts).

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

%:- bb_put(run_propagator__pneq__branch1,0).
%:- bb_put(run_propagator__pneq__branch2,0).
%:- bb_put(run_propagator__pneq__branch3,0).


%run_propagator(P, _MState, _Q) :- portray_clause(run_propagator(P)), false.

% trivial propagator, used only to remember pending constraints
run_propagator(presidual(_), _MState, _Q).

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%


run_propagator(pexclude(Left,Right,X), _, Q) :-
    (  ground(X)
    -> disable_queue,
       exclude_fire_q(Left, Right, X, Q),
       enable_queue
    ;  true
    ).

run_propagator(pdistinct(Ls), _MState, _Q) :-
    distinct(Ls).

run_propagator(pnvalue(N,Vars), _MState, _Q) :-
    propagate_nvalue(N, Vars).

run_propagator(check_distinct(Left,Right,X), _MState, _Q) :-
    \+ list_contains(Left,  X),
    \+ list_contains(Right, X).

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

run_propagator(pextremum(Kind,V,Xs), MState, Q) :-
    (  ground(Xs)
    -> kill(MState),
       Xs = [X|Rest],
       extremum_list(Rest, Kind, X, M),
       V = M
    ;  maplist(tuple_position_domain, Xs, Ds),
       tuple_position_domain(V, VDom0),
       (  integer(VDom0) -> VDom = [VDom0-VDom0] ; VDom = VDom0 ),
       extremum_prune(Kind, Ds, VDom, NDs-NVDom),
       tuple_put_domains(Xs, NDs, Q),
       tuple_put_domains([V], [NVDom], Q)
    ).

extremum_list([], _, M, M).
extremum_list([X|Xs], Kind, M0, M) :-
    (  Kind == max -> M1 is max(M0, X) ; M1 is min(M0, X) ),
    extremum_list(Xs, Kind, M1, M).

run_propagator(pelement(N,Is,V), MState, Q) :-
    (  \+ element_decomposition, pelement_(N, Is, V, Q, R), R \== fallback
    -> (  R == done -> true
       ;  R = puts(Pre, Puts), pp_pre(Pre, Q), pp_puts(Puts, Q)
       )
    ;  pelement_pl(N, Is, V, MState, Q)
    ).

pelement_pl(N, Is, V, MState, Q) :-
    (  fd_get(N, NDom, NPs)
    -> (  element_decomposition
       -> (  fd_get(V, VDom, VPs)
          -> integers_remaining(Is, 1, NDom, [], VDom1),
             domains_intersection(VDom, VDom1, VDom2),
             fd_put_q(V, VDom2, VPs, Q)
          ;  true
          )
       ;  (  ground(Is) -> Ds = Is ; maplist(element_domain, Is, Ds) ),
          (  fd_get(V, VDom, VPs) -> true ; VDom = [V-V] ),
          element_prune(NDom, Ds, VDom, NDom1-VDom1),
          (  N == V
          -> % one variable, one domain: both results hold for it (two puts
             % would undo each other and wake this propagator forever)
             domains_intersection(NDom1, VDom1, D1),
             fd_put_q(N, D1, NPs, Q)
          ;  fd_put_q(N, NDom1, NPs, Q),
             (  var(V) -> fd_put_q(V, VDom1, VPs, Q) ; true )
          )
       )
    ;  kill(MState), nth1(N, Is, V)
    ).

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

run_propagator(pgcc_single(Vs, Pairs), _, _Q) :- gcc_global(Vs, Pairs).

run_propagator(pgcc_check_single(Vs, Pairs), _, _Q) :- gcc_check(Vs, Pairs).

run_propagator(pgcc_check(Vs, Pairs), _, _Q) :- gcc_check(Vs, Pairs).

run_propagator(pgcc(Vs, _, Pairs), _, _Q) :- gcc_global(Vs, Pairs).

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

run_propagator(pcircuit(Vs), _MState, _Q) :-
    distinct(Vs),
    propagate_circuit(Vs).

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

% [SK] natively: library(xclpz) pgeq_/5; pgeq_pl/4 for the rest
run_propagator(pgeq(A,B), MState, Q) :-
    pgeq_(A, B, MState, Q, R),
    (  R == fallback -> pgeq_pl(A, B, MState, Q) ; pp_steps(R, Q) ).

pgeq_pl(A, B, MState, Q) :-
    (  A == B
    -> kill(MState)
    ;  nonvar(A)
    -> (  nonvar(B)
       -> kill(MState), A >= B
       ;  fd_get(B, BD, BPs),
          domain_remove_greater_than(BD, A, BD1),
          kill(MState),
          fd_put_q(B, BD1, BPs, Q)
       )
    ;  nonvar(B)
    -> fd_get(A, AD, APs),
       domain_remove_smaller_than(AD, B, AD1),
       kill(MState),
       fd_put_q(A, AD1, APs, Q)
    ;  fd_get(A, AD, AL, AU, APs),
       fd_get(B,  _, BL, BU, _),
       AU cis_geq BL,
       (  AL cis_geq BU
       -> kill(MState)
       ;  AU == BL
       -> kill(MState), A = B
       ;  NAL cis max(AL,BL),
          domains_intersection(AD, [NAL-AU], NAD),
          fd_put_q(A, NAD, APs, Q),
          (  fd_get(B, BD2, BL2, BU2, BPs2)
          -> NBU cis min(BU2, AU),
             domains_intersection(BD2, [BL2-NBU], NBD),
             fd_put_q(B, NBD, BPs2, Q)
          ;  true
          )
       )
    ).

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

% [SK] natively (library(xclpz) rel_tuple_/5, see pserial below);
% rel_tuple_pl/4 for the rest
run_propagator(rel_tuple(R,Tuple), MState, Q) :-
    (  \+ tuples_in_prolog, rel_tuple_(R, Tuple, MState, Q, Res), Res \== fallback
    -> (  Res == done -> true
       ;  Res = single(Single) -> kill(MState), Single = Tuple
       ;  Res = rel(Us, Pre, Ts, NDs),
          put_atts(R, clpz_relation(Us)),
          pp_pre(Pre, Q),
          tuple_put_domains(Ts, NDs, Q)
       )
    ;  rel_tuple_pl(R, Tuple, MState, Q)
    ).

rel_tuple_pl(R, Tuple, MState, Q) :-
    var(R),
    get_atts(R, clpz_relation(Relation)),
    (  ground(Tuple)
    -> kill(MState), memberchk(Tuple, Relation)   % was { ... } (DCG leftover)
    ;  \+ tuples_in_prolog
    -> maplist(tuple_position_domain, Tuple, Ds),
       tuples_prune(Ds, Relation, false, Res),
       (  Tuple = [First,Second], ( ground(First) ; ground(Second) )
       -> kill(MState)
       ;  true
       ),
       (  Res = rows([Single], _)
       -> kill(MState), Single = Tuple
       ;  Res = rows(Us, NDs)
       -> put_atts(R,clpz_relation(Us)),
          tuple_put_domains(Tuple, NDs, Q)
       ;  true
       )
    ;  relation_unifiable(Relation, Tuple, Us, false, Changed),
       Us = [_|_],
       (  Tuple = [First,Second], ( ground(First) ; ground(Second) )
       -> kill(MState)
       ;  true
       ),
       (  Us = [Single]
       -> kill(MState), Single = Tuple
       ;  Changed
       -> put_atts(R,clpz_relation(Us)),
          disable_queue,
          tuple_domain_q(Tuple, Us, Q),
          enable_queue
       ;  true
       )
    ).

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

% [SK] pserial and pelement run natively (library(xclpz) pserial_/5,
% pelement_/5): reading the domains, the filter, putting the results.  A
% put that the native code leaves (and all after it) is finished here, in
% order: rest(Pre, Ts, Ds) (tuple_put_domains/3), puts(Pre, [p(X,Dom,Ps)|..])
% (fd_put_q/4), Pre a triggering still to do; fallback: the Prolog version.
run_propagator(pserial(Ss,Ds,_), MState, Q) :-
    pserial_(Ss, Ds, MState, Q, R),
    (  R == done -> true
    ;  R = rest(Pre, Ts, NDs) -> pp_pre(Pre, Q), tuple_put_domains(Ts, NDs, Q)
    ;  pserial_pl(Ss, Ds, MState, Q)
    ).

pp_pre(none, _).
pp_pre(trig_all(Ps), Q) :- trigger_props(Ps, Q).
pp_pre(trig_xdom(X,Ps,XD0,XD), Q) :- trigger_props_xdom(Ps, X, XD0, XD, Q).
pp_pre(trig_dom(X,Ps,D0,D), Q) :- trigger_props(Ps, X, D0, D, Q).

pp_puts([], _).
pp_puts([P|Puts], Q) :- pp_put(P, Q), pp_puts(Puts, Q).

pp_put(p(X,Dom,Ps), Q) :- fd_put_q(X, Dom, Ps, Q).
pp_put(n(X,N), Q) :- neq_num_q(X, N, Q).

% the result of a native propagator run (library(xclpz)): done, or
% steps(Pre, Puts) still to do here
pp_steps(done, _).
pp_steps(steps(Pre, Puts), Q) :- pp_pre(Pre, Q), pp_puts(Puts, Q).

pserial_pl(Ss, Ds, MState, Q) :-
    maplist(tuple_position_domain, Ss, Doms),
    serial_prune(Doms, Ds, NDoms),
    % killed only once all starts were fixed on entry (serial_prune/3 has
    % then checked them): putting the domains may bind a start, and the run
    % that this triggers must still check it
    (  ground(Ss) -> kill(MState)
    ;  tuple_put_domains(Ss, NDoms, Q)
    ).

run_propagator(pserialized(S_I,D_I,S_J,D_J,_), MState, Q) :-
    (  nonvar(S_I), nonvar(S_J)
    -> ( S_I + D_I =< S_J -> true ; S_J + D_J =< S_I ),
       kill(MState)
    ;  serialize_lower_upper_q(S_I, D_I, S_J, D_J, MState, Q),
       serialize_lower_upper_q(S_J, D_J, S_I, D_I, MState, Q)
    ).

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% X #\= Y
% [SK] pneq, absdiff_neq, x_leq_y_plus_c and scalar_product_eq (general
% case) run natively: library(xclpz) pneq_/5, absdiff_neq_/6, xlyc_/6,
% spe_/7; the Prolog versions (*_pl) for the rest
run_propagator(pneq(A,B), MState, Q) :-
    pneq_(A, B, MState, Q, R),
    (  R == fallback -> pneq_pl(A, B, MState, Q) ; pp_steps(R, Q) ).

pneq_pl(A, B, MState, Q) :-
    (  nonvar(A)
    -> (  nonvar(B)
       -> A =\= B
       ;  fd_get(B, BD0, BExp0),
          domain_removeX(BD0, A, BD1)
       -> fd_put_q(B, BD1, BExp0, Q)  % domain changed: propagate
       ;  true % domain unchanged: no propagation
       ),
       kill(MState)
    ;  nonvar(B)
    -> (  fd_get(A, AD0, AExp0),
          domain_removeX(AD0, B, AD1)
       -> fd_put_q(A, AD1, AExp0, Q)  % domain changed: propagate
       ;  true  % domain unchanged: no propagation
       ),
       kill(MState)
    ;  A \== B, % different variables
       fd_get(A, _, AI, AS, _),
       fd_get(B, _, BI, BS, _),
       (  AS cis_lt BI -> kill(MState) % entailed
       ;  AI cis_gt BS -> kill(MState) % entailed
       ;  true % no propagation
       )
    ).

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% Y = abs(X)
run_propagator(pabs(X,Y), MState, Q) :-
    (   nonvar(X) -> kill(MState), Y is abs(X)
    ;   nonvar(Y) ->
        kill(MState),
        Y >= 0,
        YN is -Y,
        X in YN \/ Y
    ;   X == Y -> kill(MState)
    ;   fd_get(X, XD, XPs),
        fd_get(Y, YD, _),
        domain_negate(YD, YDNegative),
        domains_union(YD, YDNegative, XD1),
        domains_intersection(XD, XD1, XD2),
        fd_put_q(X, XD2, XPs, Q),
        (  fd_get(Y, YD1, YPs1)
        -> domain_negate(XD2, XD2Neg),
           domains_union(XD2, XD2Neg, YD2),
           domain_remove_smaller_than(YD2, 0, YD3),
           domains_intersection(YD1, YD3, YD4),
           fd_put_q(Y, YD4, YPs1, Q)
        ;  true
        )
    ).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% abs(X-Y) #\= C
run_propagator(absdiff_neq(X,Y,C), MState, Q) :-
    absdiff_neq_(X, Y, C, MState, Q, R),
    (  R == fallback -> absdiff_neq_pl(X, Y, C, MState, Q) ; pp_steps(R, Q) ).

absdiff_neq_pl(X, Y, C, MState, Q) :-
    (  C < 0
    -> kill(MState)
    ;  nonvar(X)
    -> kill(MState),
       (  nonvar(Y)
       -> abs(X - Y) =\= C
       ;  V1 is X - C, neq_num_q(Y, V1, Q),    % [SK] use neq_num_q/3
          V2 is C + X, neq_num_q(Y, V2, Q)
       )
    ;  nonvar(Y)
    -> kill(MState),
       V1 is C + Y, neq_num_q(X, V1, Q),
       V2 is Y - C, neq_num_q(X, V2, Q)
    ;  true
    ).


% X #= abs(X) + V
run_propagator(x_eq_abs_plus_v(X,V), MState, _Q) :-
    (  nonvar(V)
    -> (  V = 0  -> kill(MState), X in 0..sup
       ;  V < 0,    kill(MState), X #= V / 2
       )
    ;  nonvar(X) -> kill(MState), V #= X - abs(X)
    ;  true
    ).

% X #\= Y + Z
run_propagator(x_neq_y_plus_z(X,Y,Z), MState, Q) :-
    (  nonvar(X)
    -> (  nonvar(Y)
       -> kill(MState),
          (  nonvar(Z)
          -> X =\= Y + Z
          ;  XY is X - Y, neq_num_q(Z, XY, Q)
          )
       ;  nonvar(Z)
       -> kill(MState), XZ is X - Z, neq_num_q(Y, XZ, Q)
       ;  true
       )
    ;  nonvar(Y)
    -> (  nonvar(Z)
       -> kill(MState), YZ is Y + Z, neq_num_q(X, YZ, Q)
       ;  Y = 0
       -> kill(MState), clpz_neq(X, Z)
%       -> kill(MState), neq(X, Z, Q)
       ;  true
       )
    ;  Z == 0      % was Z = 0: bound a free Z to 0
    -> kill(MState), clpz_neq(X, Y)
%    -> kill(MState), neq(X, Y, Q)
    ;  true
    ).

% X #=< Y + C
run_mpropagator(x_leq_y_plus_c(XXm,YYm,C), MProp, MState, Q) :-
    xlyc_(XXm, YYm, C, MState, Q, R),
    (  R == fallback -> x_leq_y_plus_c_pl(XXm, YYm, C, MProp, MState, Q) ; pp_steps(R, Q) ).

x_leq_y_plus_c_pl(X-Xm, Y-Ym, C, _MProp, MState, Q) :-
%    write(run_mpropagator(x_leq_y_plus_c(X,Y,C))),nl,
    (  X == Y
    -> %write(0),
       C >= 0, kill(MState)
    ;  nonvar(X)
    -> %write(1),
       kill(MState),
       (  nonvar(Y)
       -> X =< Y + C
       ;  R is X - C,
          fd_get(Y, YD, YPs),
          domain_remove_smaller_than(YD, R, YD1),
          fd_put_q(Y, YD1, YPs, Q)
       )
    ;  nonvar(Y)
    -> %write(2),

       kill(MState),
       R is Y + C,
       fd_get(X, XD, XPs),
       domain_remove_greater_than(XD, R, XD1),
       fd_put_q(X, XD1, XPs, Q)

    ;  %write(3),
       get_mutable(Yats,Ym), Yats = t(_,YDom,YPs1,_), YDom = YD-_,
       get_mutable(Xats,Xm), Xats = t(_,XDom,XPs ,_), XDom = XD-_,

       xdomain_supremum(YDom, YSup0),
       (  YSup0 = YSup,
          integer(YSup)
       -> YS1 is YSup + C,
          (  domain_remove_greater_thanX(XD, YS1, XD1)
          -> %bb_inc(case1a),
             put_terminatingD_xdom_q(X,Xats,Xm, XD1, XPs, Q),
             Changed = yes
          ;  XD1 = XD
%             bb_inc(case1b)
          )
%          fd_put_q(X, XD1, XPs, Q)
       ;  XD = XD1
       ),
       xdomain_infimum(XDom, XInf0),
       (  XInf0 = XInf,
          integer(XInf)
       -> XI1 is XInf - C,
          (  domain_remove_smaller_thanX(YD, XI1, YD2)
          -> %bb_inc(case2a),
             put_terminatingD_xdom_q(Y,Yats,Ym, YD2, YPs1, Q),
             Changed = yes

          ;  YD2 = YD
             %bb_inc(case2b)
          ),
          (  Changed == yes,
             domain_infimum(YD2, YInf),
             integer(YInf),
             domain_supremum(XD1, XSup),
             integer(XSup),
             XSup =< YInf + C
          -> kill(MState)
          ;  true
          )

%              fd_put_q(Y, YD2, YPs1, Q)
       ;  true
       )
    ).


run_propagator(scalar_product_neq(Cs0,Vs0,P0), MState, Q) :-
    coeffs_variables_const(Cs0, Vs0, Cs, Vs, 0, I),
    P is P0 - I,
    (  Vs = [] -> kill(MState), P =\= 0
    ;  Vs = [V], Cs = [C]
    -> kill(MState),
       (   C =:= 1 -> neq_num_q(V, P, Q)
       ;   C*V #\= P
       )
    ;  Cs == [1,-1] -> kill(MState), Vs = [A,B], x_neq_y_plus_z(A, B, P)
    ;  Cs == [-1,1] -> kill(MState), Vs = [A,B], x_neq_y_plus_z(B, A, P)
    ;  P =:= 0, Cs = [1,1,-1] -> kill(MState), Vs = [A,B,C], x_neq_y_plus_z(C, A, B)
    ;  P =:= 0, Cs = [1,-1,1] -> kill(MState), Vs = [A,B,C], x_neq_y_plus_z(B, A, C)
    ;  P =:= 0, Cs = [-1,1,1] -> kill(MState), Vs = [A,B,C], x_neq_y_plus_z(A, B, C)
    ;  true
    ).

% a mutable propagator like scalar_product_eq: VMs = [V-M, ...]; the sums
% and the new domains are computed in library(xclpz)
run_mpropagator(scalar_product_leq(Cs0,VMs0,P0), MProp, MState, _Q) :-
    coeffs_variables_const_vm(Cs0, VMs0, Cs-VMs, I),
    P is P0 - I,
    (   VMs = [] -> kill(MState), P >= 0
    ;   sum_finite_domains_vm(Cs, VMs, Inf-Sup, Infs-Sups),
        D1 is P - Inf,
        disable_queue,
        (   Infs == [], Sups == [] ->
            Inf =< P,
            (   Sup =< P -> kill(MState)
            ;   remove_dist_upper_leq_vm(Cs, VMs, D1)
            )
        ;   Infs == [] -> Inf =< P, remove_dist_upper(Sups, D1)
        ;   Infs = [_] -> remove_upper(Infs, D1)
        ;   true
        ),
        enable_queue,
        (  I =:= 0
        -> true
        ;  update_mutable(scalar_product_leq(Cs,VMs,P),MProp)
        )
    ).

remove_dist_upper_leq_vm([], _, _).
remove_dist_upper_leq_vm([C|Cs], [V-M|VMs], D1) :-
    (  var(V)
    -> xdist_upper_leq(C, M, D1, VD1),
       (  VD1 == none
       -> true
       ;  get_mutable_arg(3, M, VPs),
          fd_put(V, VD1, VPs)
       )
    ;  true
    ),
    remove_dist_upper_leq_vm(Cs, VMs, D1).
/*
clpz_pplus(X,Y,Z) :-
    x,
    make_propagator(pplus(X,Y,Z), Prop),
    init_propagator(X, Prop),
    init_propagator(Y, Prop),
    init_propagator(Z, Prop),
    trigger_once(Prop).
%    X + Y #= Z.
*/


%clpz_pplus_q(X,Y,Z, Q) :-
%    make_propagator(pplus(X,Y,Z), Prop),
%    init_propagator_q(X, Prop, Q),
%    init_propagator_q(Y, Prop, Q),
%    init_propagator_q(Z, Prop, Q),
%    trigger_prop(Prop,Q).

%    make_propagator(pdifferentNU(V,M,I,MIState,OrigGoal), Prop),

all_neq3_vm_q([]             ,_X,_Q).
all_neq3_vm_q([t(V,M,_I)|VMs], X, Q) :-
    neq_num_vm_q(V,M,X,Q),
    all_neq3_vm_q(VMs,X,Q).

all_neq2_vm_q([T|VMs], Vars, X, J, Q) :-
    (  T = t(V,M,I), I =\= J
    -> neq_num_vm_q(V,M, X, Q),
       Vars = [T|Vars0],        % include this node
       all_neq2_vm_q(VMs, Vars0, X, J, Q)
    ;  Vars = VMs,              % skip this node
       all_neq3_vm_q(VMs,X,Q)
    ).

triple_to_var(t(V,_,_), V).

% [SK] natively: library(xclpz) pdiffnu_/6; pdiffnu_pl/5 for the rest
run_propagator(pdifferentNU(V,I,MVars), MState, Q) :-
    pdiffnu_(V, I, MVars, MState, Q, R),
    (  R == fallback -> pdiffnu_pl(V, I, MVars, MState, Q) ; pp_steps(R, Q) ).

pdiffnu_pl(V, I, MVars, MState, Q) :-
    (  nonvar(V)
    -> get_mutable(Vars0,MVars),
       all_neq2_vm_q(Vars0,Vars, V,I, Q),
       update_mutable(Vars,MVars),
       kill(MState)  % NuState = dead
    ;  true % update_mutable(free,MState) % .NuState = free
    ).

%       kill(MState)                                           %
%    ;  update_mutable(free,MState)                            %
%    ).

run_mpropagator(pdifferent(LeftRight,X,_), _MProp, MState, Q) :-
    (  ground(X)
    -> kill(MState),
%       write(all_neq_vm_q__a),nl,flush_output,
       all_neq_vm_q(LeftRight,X, Q)
%       -> write(all_neq_vm_q__z),nl,flush_output
%       ;  write(all_neq_vm_q__z),nl,flush_output, fail
%       )
    ;  true
    ).


% X + Y = Z

%run_mpropagator(pplus(X,Y,Z), MProp, MState, Q) :-    % Z = X + Y
% [SK] the usual runs (narrowing only) natively: library(xclpz) pplus_/6;
% pplus6_pl/9 for the rest
run_mpropagator(pplus6(X,XatsM,Y,YatsM,Z,ZatsM), MProp, MState, Q) :-    % Z = X + Y
    pplus_(X, Y, Z, MState, Q, R),
    (  R == fallback -> pplus6_pl(X,XatsM,Y,YatsM,Z,ZatsM, MProp, MState, Q) ; pp_steps(R, Q) ).

pplus6_pl(X,XatsM,Y,YatsM,Z,ZatsM, MProp, MState, Q) :-
%    write(+),
    (  nonvar(X)
    -> (  nonvar(Z) -> kill(MState),
                       Value is Z - X,
                       (  nonvar(Y)
                       -> Value = Y
                       ;  %assign_value_q(Y,Value,Q)
                          assign_value_vm_q(Y-YatsM,Value,Q)
                       )

       ;  nonvar(Y) -> kill(MState), Z is X + Y
       ;  X == 0 -> kill(MState), Y = Z
       ;  Y == Z -> X =:= 0, kill(MState)

       ;  % write(o),
          fd_get(Z, ZD, ZPs),
          fd_get(Y, YD, YPs),
          domain_shift(YD, X, Shifted_YD),
          domains_intersection(ZD, Shifted_YD, ZD1),
          fd_put_q(Z, ZD1, ZPs, Q),
          O is -X,
          domain_shift(ZD1, O, YD2),
          domains_intersection(YD, YD2, YD3),
          fd_put_q(Y, YD3, YPs, Q)
       )
    ;  nonvar(Y)
    -> run_mpropagator(pplus6(Y,YatsM,X,XatsM,Z,ZatsM), MProp, MState, Q)
    ;  nonvar(Z)
    -> (  X == Y
       -> even(Z), kill(MState), X is Z // 2
       ;


% X + Y = Z

       %          bb_inc(pplus),
          get_mutable(Xats,XatsM), Xats = t(_,XDom,XPs,_),
          get_mutable(Yats,YatsM), Yats = t(_,YDom,YPs,_),
          XDom = XD-_XSup,
          YDom = YD-_YSup,

%          xdomain_infimum( XDom,_),
%          xdomain_supremum(XDom,_),
%          xdomain_infimum( YDom,_),
%          xdomain_supremum(YDom,_),


%          (  nonvar(XInf), nonvar(XSup),
%             nonvar(YInf), nonvar(YSup),
%             Y_LB cis n(Z) - XSup,
%             Y_UB cis n(Z) - XInf,
%             Y_LB cis_lt YInf,
%             Y_UB cis_gt YSup
%          -> bb_inc(case1)
%          ;  bb_inc(case2)
%          ),
          %%          X in Z-YSup..Z-YInf,
          domain_negate_and_shift(XD, Z, YD1),
%          xdomain_infimum( XDom,XInf),
%          xdomain_supremum(XDom,XSup),
%          Y_LB cis n(Z) - XSup,
%          Y_UB cis n(Z) - XInf,
%          YD1 = Y_LB-Y_UB,
%          write(yd1b(YD1b)),nl,
          domains_intersection(YD, YD1, YD2),
          put_terminatingD(Y,Yats,YatsM, YD2, YPs, Q),

          domain_negate_and_shift(YD2, Z, XD2),
          domains_intersection(XD, XD2, XD3),
          put_terminatingD(X,Xats,XatsM, XD3, XPs, Q)
       )
    ;  (  X == Y -> kill(MState), 2*X #= Z
       ;  X == Z -> kill(MState), Y = 0
       ;  Y == Z -> kill(MState), X = 0
       ;  fd_get(X, XD, XL, XU, XPs),
          fd_get(Y, _, YL, YU, _),
          fd_get(Z, _, ZL, ZU, _),
          NXL cis max(XL, ZL-YU),
          NXU cis min(XU, ZU-YL),
          update_bounds_q(X, XD, XPs, XL, XU, NXL, NXU, Q),
          (  fd_get(Y, YD2, YL2, YU2, YPs2)                    % !!! [SK]
          -> NYL cis max(YL2, ZL-NXU),
             NYU cis min(YU2, ZU-NXL),
             update_bounds_q(Y, YD2, YPs2, YL2, YU2, NYL, NYU, Q)
          ;  NYL = Y, NYU = Y
          ),
          (  fd_get(Z, ZD2, ZL2, ZU2, ZPs2)                   % !!! [SK]
          -> NZL cis max(ZL2,NXL+NYL),
             NZU cis min(ZU2,NXU+NYU),
             update_bounds_q(Z, ZD2, ZPs2, ZL2, ZU2, NZL, NZU, Q)
          ;  true
          )
       )
    ).


% coeffs_variables_const_vm/4, sum_finite_domains_vm/4 and the domain
% computation of remove_dist_upper_lower_q/4 (xdist_upper_lower/4) are in
% library(xclpz).
remove_dist_upper_lower_q([], _VMs, _D12, _Q).
remove_dist_upper_lower_q([C|Cs], [V-M|VMs], D12, Q) :-
    xdist_upper_lower(C, M, D12, XDom2),
    (  XDom2 == none
    -> true
    ;  get_mutable(Vats, M),
       Vats = t(_,_,VPs,_),
       put_terminatingD_xdom(V, Vats, M, XDom2, VPs, Q)
    ),
    remove_dist_upper_lower_q(Cs, VMs, D12, Q).

run_mpropagator(scalar_product_eq(Cs0,VMs0,P0), MProp, MState, Q) :-
    spe_(Cs0, VMs0, P0, MProp, MState, Q, R),
    (  R == done -> true
    ;  R = dsteps(Pre, Ds, D12)
    -> pp_pre(Pre, Q), spe_ds(Ds, Cs, VMs), remove_dist_upper_lower_q(Cs, VMs, D12, Q)
    ;  scalar_product_eq_pl(Cs0, VMs0, P0, MProp, MState, Q)
    ).

% the dsteps result of spe_/7 (scalar_product_eq), for do_queue_n/1
spe_finish(dsteps(Pre, Ds, D12), Q) :-
    pp_pre(Pre, Q), spe_ds(Ds, Cs, VMs), remove_dist_upper_lower_q(Cs, VMs, D12, Q).

spe_ds([], [], []).
spe_ds([d(C,VM)|Ds], [C|Cs], [VM|VMs]) :- spe_ds(Ds, Cs, VMs).

scalar_product_eq_pl(Cs0, VMs0, P0, MProp, MState, Q) :-
    coeffs_variables_const_vm(Cs0, VMs0, Cs-VMs, I),      % library(xclpz)
    P is P0 - I,
    (   VMs = [] -> P =:= 0, kill(MState)
    ;   VMs = [V-M], Cs = [C] -> %write(.),
                                 P mod C =:= 0,
                                 kill(MState),
                                 Value is P // C,
%                                 assign_value_q(V,Value,Q)
                                 assign_value_vm_q(V-M,Value,Q)

    %                              V is P // C
%    ;   Cs == [ 1, 1] -> kill(MState), Vs = [A,B], clpz_pplus_q(A,B,P, Q)
    ;   Cs == [1,1] -> VMs = [A-Am,B-Bm],
                       NuProp = pplus6(A,Am,B,Bm,P,P),
                       update_mutable(NuProp,MProp),
                       run_mpropagator(NuProp,MProp,MState,Q)

%                         A + B #= P
    ;   Cs == [ 1,-1] -> kill(MState), VMs = [A-_,B-_], A #= P + B
    ;   Cs == [-1, 1] -> kill(MState), VMs = [A-_,B-_], B #= P + A
    ;   Cs == [-1,-1] -> kill(MState), VMs = [A-_,B-_], P1 is -P, A + B #= P1
    ;   P =:= 0, Cs == [ 1, 1,-1] -> kill(MState), VMs = [A-_,B-_,C-_], A + B #= C
    ;   P =:= 0, Cs == [ 1,-1, 1] -> kill(MState), VMs = [A-_,B-_,C-_], A + C #= B
    ;   P =:= 0, Cs == [-1, 1, 1] -> kill(MState), VMs = [A-_,B-_,C-_], B + C #= A
    ;   sum_finite_domains_vm(Cs, VMs, Inf-Sup, Infs-Sups),  % library(xclpz)
        D1 is P - Inf,
        D2 is Sup - P,
%        disable_queue,
        %write(scalar_product_eqX(d1=D1,d2=D2,infs=Infs,sups=Sups)),nl,
        (  Infs == [], Sups == []
        -> Inf =< P, P =< Sup,
           %            write({Inf-Sup-P}),between(Inf, Sup, P),
           remove_dist_upper_lower_q(Cs, VMs, D1-D2, Q)
        ;  Sups = [] -> P =< Sup, remove_dist_lower(Infs, D2)
        ;  Infs = [] -> Inf =< P, remove_dist_upper(Sups, D1)
        ;  ( Sups = [_] -> remove_lower(Sups, D2) ; true ),
           ( Infs = [_] -> remove_upper(Infs, D1) ; true )
        ),

        (  I =:= 0
        -> true
        ;  update_mutable(scalar_product_eq(Cs,VMs,P),MProp)
        )
    ).

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

% [SK] the runs that only narrow domains natively: library(xclpz) ptimes_/6;
% ptimes_pl/5 for the rest
run_propagator(ptimes(X,Y,Z), MState, Q) :-
    ptimes_(X, Y, Z, MState, Q, R),
    (  R == fallback -> ptimes_pl(X, Y, Z, MState, Q) ; pp_steps(R, Q) ).

ptimes_pl(X, Y, Z, MState, Q) :-
    (  nonvar(X)
    -> (  nonvar(Y) -> kill(MState), Z is X * Y
       ;  X =:= 0   -> kill(MState), Z = 0
       ;  X =:= 1   -> kill(MState), Z = Y
       ;  nonvar(Z) -> kill(MState), 0 =:= Z mod X, Y is Z // X
       ;  (  Y == Z -> kill(MState), Y = 0
          ;  fd_get(Y, YD, _),
             fd_get(Z, ZD, ZPs),
             domain_expand(YD, X, Scaled_YD),
             domains_intersection(ZD, Scaled_YD, ZD1),
             fd_put_q(Z, ZD1, ZPs, Q),
             (  fd_get(Y, YDom2, YPs2)
             -> domain_contract(ZD1, X, Contract),
                domains_intersection(YDom2, Contract, NYDom),
                fd_put_q(Y, NYDom, YPs2, Q)
             ;  kill(MState), Z is X * Y
             )
          )
       )
    ;  nonvar(Y) -> ptimes_pl(Y, X, Z, MState, Q)
    ;  nonvar(Z) ->
       (  X == Y
       -> kill(MState),
          integer_kth_root(Z, 2, R),
          NR is -R,
          X in NR \/ R
       ;  fd_get(X, XD, XL, XU, XPs),
          fd_get(Y, YD, YL, YU, _),
          min_max_factor(Z, Z, YL, YU, XL, XU, NXL, NXU),
          update_bounds_q(X, XD, XPs, XL, XU, NXL, NXU, Q),
          (  fd_get(Y, YD2, YL2, YU2, YPs2)
          -> min_max_factor(Z, Z, NXL, NXU, YL2, YU2, NYL, NYU),
             update_bounds_q(Y, YD2, YPs2, YL2, YU2, NYL, NYU, Q)
          ;  (   Y =\= 0 -> 0 =:= Z mod Y, kill(MState), X is Z // Y
             ;   kill(MState), Z = 0
             )
          ),
          (  Z =:= 0
          -> (  \+ domain_contains(XD, 0) -> kill(MState), Y = 0
             ;  \+ domain_contains(YD, 0) -> kill(MState), X = 0
             ;  true
             )
          ;  neq_num_q(X, 0, Q), neq_num_q(Y, 0, Q)
          )
       )
    ;  (  X == Y -> kill(MState), X^2 #= Z
       ;  fd_get(X, XD, XL, XU, XPs),
          fd_get(Y, _, YL, YU, _),
          fd_get(Z, ZD, ZL, ZU, _),
          (  Y == Z, \+ domain_contains(ZD, 0) -> kill(MState), X = 1
          ;  X == Z, \+ domain_contains(ZD, 0) -> kill(MState), Y = 1
          ;  min_max_factor(ZL, ZU, YL, YU, XL, XU, NXL, NXU),
             update_bounds_q(X, XD, XPs, XL, XU, NXL, NXU, Q),
             (  fd_get(Y, YD2, YL2, YU2, YPs2)
             -> min_max_factor(ZL, ZU, NXL, NXU, YL2, YU2, NYL, NYU),
                update_bounds_q(Y, YD2, YPs2, YL2, YU2, NYL, NYU, Q)
             ;  NYL = Y, NYU = Y
             ),
             (  fd_get(Z, ZD2, ZL2, ZU2, ZPs2)
             -> min_product(NXL, NXU, NYL, NYU, NZL),
                max_product(NXL, NXU, NYL, NYU, NZU),
                (  NZL cis_leq ZL2, NZU cis_geq ZU2
                -> ZD3 = ZD2
                ;  domains_intersection(ZD2, [NZL-NZU], ZD3),
                   fd_put_q(Z, ZD3, ZPs2, Q)
                ),
                (  domain_contains(ZD3, 0)
                -> true
                ;  neq_num_q(X, 0, Q), neq_num_q(Y, 0, Q)
                )
             ;  true
             )
          )
       )
    ).

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

% X div Y = Z
run_propagator(pdiv(X,Y,Z), MState, _Q) :-
    kill(MState),
    Z #= (X-(X mod Y)) // Y.

% X rdiv Y = Z
run_propagator(prdiv(X,Y,Z), MState, _Q) :-
    kill(MState),
    Z*Y #= X.

% X // Y = Z (round towards zero)
run_propagator(ptzdiv(X,Y,Z), MState, Q) :-
    (  nonvar(X)
    -> (  nonvar(Y) -> kill(MState), Y =\= 0, Z is X // Y
       ;  fd_get(Y, YD, YL, YU, YPs),
          (  nonvar(Z)
          -> (  Z =:= 0
             -> NYL is -abs(X) - 1,
                NYU is  abs(X) + 1,
                domains_intersection(YD, [inf-NYL, NYU-sup], NYD),
                fd_put_q(Y, NYD, YPs, Q)
             ;  (  sign(X) =:= sign(Z)
                -> NYL cis max(X // (Z+sign(Z)) + 1, YL),
                   NYU cis min(X //  Z, YU)
                ;  NYL cis max(X //  Z, YL),
                   NYU cis min(X // (Z+sign(Z)) - 1, YU)
                ),
                update_bounds_q(Y, YD, YPs, YL, YU, NYL, NYU, Q)
             )
          ;  fd_get(Z, ZD, ZL, ZU, ZPs),
             (  X >= 0, ( YL cis_gt 0 ; YU cis_lt 0 )
             -> NZL cis max(X//YU, ZL),
                NZU cis min(X//YL, ZU)
             ;  X < 0, ( YL cis_gt 0 ; YU cis_lt 0 )
             -> NZL cis max(X//YL, ZL),
                NZU cis min(X//YU, ZU)
             ;  % TODO: more stringent bounds, cover Y
                NZL cis max(-abs(X), ZL),
                NZU cis min(abs(X), ZU)
             ),
             update_bounds_q(Z, ZD, ZPs, ZL, ZU, NZL, NZU, Q),
             (  X >= 0, NZL cis_gt 0, fd_get(Y, YD1, YPs1)
             -> NYL cis X // (NZU + 1) + 1,
                NYU cis X // NZL,
                domains_intersection(YD1, [NYL-NYU], NYD1),
                fd_put_q(Y, NYD1, YPs1, Q)
             ;  true
             )
          )
       )
    ;  nonvar(Y)
    -> Y =\= 0,
       (   Y =:=  1 -> kill(MState), X = Z
       ;   Y =:= -1 -> kill(MState), Z #= -X
       ;   fd_get(X, XD, XL, XU, XPs),
           (  nonvar(Z)
           -> kill(MState),
              (  sign(Z) =:= sign(Y)
              -> NXL cis max(Z*Y, XL),
                 NXU cis min((abs(Z)+1)*abs(Y)-1, XU)
              ;  Z =:= 0
              -> NXL cis max(-abs(Y) + 1, XL),
                 NXU cis min(abs(Y) - 1, XU)
              ;  NXL cis max((Z+sign(Z))*Y+1, XL),
                 NXU cis min(Z*Y, XU)
              ),
              update_bounds_q(X, XD, XPs, XL, XU, NXL, NXU, Q)
           ;  fd_get(Z, ZD, ZPs),
              domain_contract_less(XD, Y, Contracted),
              domains_intersection(ZD, Contracted, NZD),
              fd_put_q(Z, NZD, ZPs, Q),
              (  fd_get(X, XD2, XPs2)
              -> domain_expand_more(NZD, Y, Expanded),
                 domains_intersection(XD2, Expanded, NXD2),
                 fd_put_q(X, NXD2, XPs2, Q)
              ;  true
              )
           )
       )
    ;  nonvar(Z)
    -> fd_get(X, XD, XL, XU, XPs),
       fd_get(Y, _, YL, YU, _),
       (  YL cis_geq 0, XL cis_geq 0
       -> NXL cis max(YL*Z, XL),
          NXU cis min(YU*(Z+1)-1, XU)
       ;  %TODO: cover more cases
          NXL = XL, NXU = XU
       ),
       update_bounds_q(X, XD, XPs, XL, XU, NXL, NXU, Q)
    ;  (  X == Y
       -> kill(MState), Z = 1
       ;  fd_get(X, _, XL, XU, _),
          fd_get(Y, _, YL, _, _),
          fd_get(Z, ZD, ZPs),
          NZU cis max(abs(XL), XU),
          NZL cis -NZU,
          domains_intersection(ZD, [NZL-NZU], NZD0),
          (  XL cis_geq 0, YL cis_geq 0
          -> domain_remove_smaller_than(NZD0, 0, NZD1)
          ;  % TODO: cover more cases
             NZD1 = NZD0
          ),
          fd_put_q(Z, NZD1, ZPs, Q)
       )
    ).


/* - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - -
   Z = X mod Y and Z = X rem Y, Y an integer: the bounds of X move to the
   next numbers with a residue in the domain ZD of Z, in one step.  [SK] The
   original removes one number after the other from X unless Y > 0 (rem: and
   X > 0): endless for large numbers.
- - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - */

residue_bounds(X, Op, Y, ZD, Q) :-
    (  fd_get(X, XD, XPs)
    -> domain_infimum(XD, Min),
       domain_supremum(XD, Max),
       (  integer(Min)
       -> residue_next(ZD, Op, Y, Min, Next),
          domain_remove_smaller_than(XD, Next, XD1)
       ;  XD1 = XD
       ),
       (  integer(Max)
       -> residue_prev(ZD, Op, Y, Max, Prev),
          domain_remove_greater_than(XD1, Prev, XD2)
       ;  XD2 = XD1
       ),
       fd_put_q(X, XD2, XPs, Q)
    ;  true
    ).

% Next: the smallest X >= Min such that X Op Y is in the domain
residue_next([L-H|ZD], Op, Y, Min, Next) :-
    (  residue_up(Op, Y, L, H, Min, N1)
    -> (  N1 =:= Min -> Next = N1
       ;  residue_next(ZD, Op, Y, Min, N2) -> Next is min(N1, N2)
       ;  Next = N1
       )
    ;  residue_next(ZD, Op, Y, Min, Next)
    ).

residue_prev([L-H|ZD], Op, Y, Max, Prev) :-
    (  residue_down(Op, Y, L, H, Max, N1)
    -> (  N1 =:= Max -> Prev = N1
       ;  residue_prev(ZD, Op, Y, Max, N2) -> Prev is max(N1, N2)
       ;  Prev = N1
       )
    ;  residue_prev(ZD, Op, Y, Max, Prev)
    ).

% the same for the residues L..H
residue_up(mod, Y, L, H, Min, Next) :-
    (  Y > 0
    -> modulo_up(Min, Y, L, H, Next)
    ;  Y1 is -Y, L1 is -H, H1 is -L, Max1 is -Min,
       modulo_down(Max1, Y1, L1, H1, Prev1),
       Next is -Prev1
    ).
residue_up(rem, Y, L, H, Min, Next) :-
    A is abs(Y),
    (  Min < 0,
       L1 is max(-H, 0), H1 is -L, L1 =< H1,
       Max1 is -Min,
       modulo_down(Max1, A, L1, H1, Prev1),
       Prev1 > 0
    -> Next is -Prev1
    ;  Min1 is max(Min, 0),
       L2 is max(L, 0), L2 =< H,
       modulo_up(Min1, A, L2, H, Next)
    ).

residue_down(Op, Y, L, H, Max, Prev) :-         % (-X) rem Y =:= -(X rem Y)
    (  Op == (mod), Y > 0
    -> modulo_down(Max, Y, L, H, Prev)
    ;  Op == (mod)
    -> Y1 is -Y, L1 is -H, H1 is -L, Min1 is -Max,
       modulo_up(Min1, Y1, L1, H1, Next1),
       Prev is -Next1
    ;  L1 is -H, H1 is -L, Min1 is -Max,
       residue_up(rem, Y, L1, H1, Min1, Next1),
       Prev is -Next1
    ).

% the smallest N >= Min (greatest N =< Max) with N mod M in L..H; 0 =< L =< H < M
modulo_up(Min, M, L, H, N) :-
    R is Min mod M,
    (  R >= L, R =< H -> N = Min
    ;  N is ((Min - L + M - 1) div M)*M + L
    ).

modulo_down(Max, M, L, H, N) :-
    R is Max mod M,
    (  R >= L, R =< H -> N = Max
    ;  N is ((Max - L) div M)*M + H
    ).

%% %%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%% % Z = X mod Y

run_propagator(pmod(X,Y,Z), MState, Q) :-
    (   nonvar(X) ->
            (   nonvar(Y) -> kill(MState), Y =\= 0, Z is X mod Y
            ;   true
            )
        ;   nonvar(Y) ->
            Y =\= 0,
            (   abs(Y) =:= 1 -> kill(MState), Z = 0
            ;   var(Z) ->
                YP is abs(Y) - 1,
                (   Y > 0, fd_get(X, _, XL, XU, _), integer(XL), integer(XU) ->
                    (   XL >= 0, XU < Y ->
                        kill(MState), Z = X, ZL = XL, ZU = XU
                    ;   ZL = 0, ZU = YP
                    )
                ;   Y > 0 -> ZL = 0, ZU = YP
                ;   YN is -YP, ZL = YN, ZU = 0
                ),
                (  fd_get(Z, ZD, ZPs)
                -> domains_intersection(ZD, [ZL-ZU], ZD1),
                   fd_put_q(Z, ZD1, ZPs, Q)
                ;  ZD1 = [Z-Z]
                ),
                residue_bounds(X, mod, Y, ZD1, Q)
            ;   % if possible, propagate at the boundaries
                abs(Z) < abs(Y),
                residue_bounds(X, mod, Y, [Z-Z], Q)
            )
        ;   X == Y -> kill(MState), Z = 0
        ;   fd_get(Y, YD, _),
            fd_get(Z, ZD, ZPs) ->   % Z may be an integer already
            % Y > 0: Z in 0..Y-1;  Y < 0: Z in Y+1..0  (was: -(YMax-1)..YMax-1,
            % which lost e.g. -2 mod -4 = -2 for Y in -4..2)
            (   domain_supremum(YD, YMax), integer(YMax) ->
                (   YMax > 0 -> ZMax is YMax - 1 ; ZMax = 0 ),
                domain_remove_greater_than(ZD, ZMax, ZD1)
            ;   ZD1 = ZD
            ),
            (   domain_infimum(YD, YMin), integer(YMin) ->
                (   YMin < 0 -> ZMin is YMin + 1 ; ZMin = 0 ),
                domain_remove_smaller_than(ZD1, ZMin, ZD3)
            ;   ZD3 = ZD1
            ),
            fd_put_q(Z, ZD3, ZPs, Q)
            % TODO: propagate more
        ;   true
        ).

%% %%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%% % Z = X rem Y

run_propagator(prem(X,Y,Z), MState, Q) :-
    (  nonvar(X)
    -> (  nonvar(Y)
       -> kill(MState), Y =\= 0, Z is X rem Y
       ;  U is abs(X),
          fd_get(Y, YD, _),
          (  X >= 0, domain_infimum(YD, Min), integer(Min), Min >= 0
          -> L = 0
          ;  L is -U
          ),
          Z in L..U
       )
    ;  nonvar(Y)
    -> Y =\= 0,
       (  abs(Y) =:= 1
       -> kill(MState), Z = 0
       ;  var(Z)
       -> YP is abs(Y) - 1,
          YN is -YP,
          (  Y > 0, fd_get(X, _, XL, XU, _), integer(XL), integer(XU)
          -> (  abs(XL) < Y, XU < Y -> kill(MState), Z = X, ZL = XL
             ;  XL < 0, abs(XL) < Y -> ZL = XL
             ;  XL >= 0 -> ZL = 0
             ;  ZL = YN
             ),
             (  XU > 0, XU < Y -> ZU = XU
             ;  XU < 0 -> ZU = 0
             ;  ZU = YP
             )
          ;  ZL = YN, ZU = YP
          ),
          (  fd_get(Z, ZD, ZPs)
          -> domains_intersection(ZD, [ZL-ZU], ZD1),
             fd_put_q(Z, ZD1, ZPs, Q)
          ;  ZD1 = [Z-Z]
          ),
          residue_bounds(X, rem, Y, ZD1, Q)
       ;  % if possible, propagate at the boundaries
          abs(Z) < abs(Y),
          residue_bounds(X, rem, Y, [Z-Z], Q)
       )
    ;  X == Y -> kill(MState), Z = 0
    ;  fd_get(Z, ZD, ZPs)
    -> fd_get(Y, _, YInf, YSup, _),
       fd_get(X, _, XInf, XSup, _),
       M cis max(abs(YInf),YSup),
       ( XInf cis_geq 0 -> Inf0 = 0 ; Inf0 = XInf ),
       ( XSup cis_leq 0 -> Sup0 = 0 ; Sup0 = XSup ),
       NInf cis max(max(Inf0, -M + 1), min(XInf,-XSup)),
       NSup cis min(min(Sup0,  M - 1), max(abs(XInf),XSup)),
       domains_intersection(ZD, [NInf-NSup], ZD1),
       fd_put_q(Z, ZD1, ZPs, Q)
    ;  true % TODO: propagate more
    ).

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% Z = max(X,Y)

% [SK] the runs that at most narrow Z natively: library(xclpz) pmax_/6;
% pmax_pl/5 for the rest
run_propagator(pmax(X,Y,Z), MState, Q) :-
    pmax_(X, Y, Z, MState, Q, R),
    (  R == fallback -> pmax_pl(X, Y, Z, MState, Q) ; pp_steps(R, Q) ).

pmax_pl(X, Y, Z, MState, Q) :-
    (  nonvar(X)
    -> (  nonvar(Y) -> kill(MState), Max is max(X,Y), queue_goal(Z = Max, Q)
       ;  nonvar(Z) -> (  Z =:= X -> kill(MState), queue_goal(X #>= Y, Q)
                       ;  Z > X,     queue_goal(Z = Y, Q)
                       )
       ;  fd_get(Y, _, YInf, YSup, _),
          (  YInf cis_gt X -> queue_goal(Z = Y, Q)
          ;  YSup cis_lt X -> queue_goal(Z = X, Q)
          ;  YSup = M, integer(M)
          -> fd_get(Z, ZD, ZPs),
             domain_remove_greater_than(ZD, M, ZD1),
             fd_put_q(Z, ZD1, ZPs, Q)
          ;  true
          )
       )
    ;  nonvar(Y) -> pmax_pl(Y, X, Z, MState, Q)
    ;  fd_get(Z, ZD, ZPs)
    -> fd_get(X, _, XInf, XSup, _),
       fd_get(Y, _, YInf, YSup, _),
       (  YInf cis_gt YSup -> kill(MState), queue_goal(Z = Y, Q)
       ;  YSup cis_lt XInf -> kill(MState), queue_goal(Z = X, Q)
       ;  M cis max(XSup, YSup), integer(M)   % original: n(M) cis ...
       -> domain_remove_greater_than(ZD, M, ZD1),
          fd_put_q(Z, ZD1, ZPs, Q)
       ;  true
       )
    ;  true
    ).

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% Z = min(X,Y)

run_propagator(pmin(X,Y,Z), MState, Q) :-
    (  nonvar(X)
    -> (  nonvar(Y) -> kill(MState), Z is min(X,Y)
       ;  nonvar(Z) -> (  Z =:= X -> kill(MState), X #=< Y
                       ;  Z  <  X,   Z = Y
                       )
       ;  fd_get(Y, _, YInf, YSup, _),
          (  YSup cis_lt X -> Z = Y
          ;  YInf cis_gt X -> Z = X
          ;  YInf = M, integer(M)
          -> fd_get(Z, ZD, ZPs),
             domain_remove_smaller_than(ZD, M, ZD1),
             fd_put_q(Z, ZD1, ZPs, Q)
          ;  true
          )
       )
    ;  nonvar(Y) -> run_propagator(pmin(Y,X,Z), MState, Q)
    ;  fd_get(Z, ZD, ZPs)
    -> fd_get(X, _, XInf, XSup, _),
       fd_get(Y, _, YInf, YSup, _),
       (  YSup cis_lt YInf -> kill(MState), Z = Y
       ;  YInf cis_gt XSup -> kill(MState), Z = X
       ;  M cis min(XInf, YInf), integer(M)   % original: n(M) cis ...
       -> domain_remove_smaller_than(ZD, M, ZD1),
          fd_put_q(Z, ZD1, ZPs, Q)
       ;  true
       )
    ;  true
    ).

%% %%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%% % Z = X ^ Y

run_propagator(pexp(X,Y,Z), MState, Q) :-
    (  X == 1 -> kill(MState), Z = 1
    ;  X == 0 -> kill(MState), queue_goal((Z in 0..1, Y #>= 0, Z #<==> Y #= 0), Q)
    ;  Y == 0 -> kill(MState), Z = 1
    ;  Y == 1 -> kill(MState), Z = X
    ;  nonvar(X)
    -> (  nonvar(Y)
       -> ( Y >= 0 -> true ; X =:= -1 ),
          kill(MState),
          Z is X^Y
       ;  nonvar(Z)
       -> (  Z > 1
          -> abs(X) > 1,
             kill(MState),
             integer_log_b(Z, X, 1, Y)
          ;  true
          )
       ;  fd_get(Y, _, YL, YU, _),
          fd_get(Z, ZD, ZPs),
          (  X > 0, YL cis_geq 0
          -> NZL cis X^YL,
             NZU cis X^YU,
             domains_intersection(ZD, [NZL-NZU], NZD),
             fd_put_q(Z, NZD, ZPs, Q)
          ;  true
          ),
          (  X > 0, fd_get(Z, _, _, ZMax, _), integer(ZMax), ZMax > 0
          -> floor_integer_log_b(ZMax, X, 1, YCeil),
             queue_goal(Y in inf..YCeil, Q)
          ;  true
          )
       )
    ;  nonvar(Z)
    -> (  nonvar(Y)
       -> integer_kth_root(Z, Y, R),
          kill(MState),
          (  even(Y) -> N is -R, X in N \/ R
          ;  X = R
          )
       ;  fd_get(X, _, NXL, _, _), integer(NXL), NXL > 1
       -> (  Z > 1, between(NXL, Z, Exp), NXL^Exp > Z
          -> Exp1 is Exp - 1,
             fd_get(Y, YD, YPs),
             domains_intersection(YD, [1-Exp1], YD1),
             fd_put_q(Y, YD1, YPs, Q),
             (  fd_get(X, XD, XPs)
             -> domain_infimum(YD1, YL), integer(YL),
                integer_kth_root_leq(Z, YL, RU),
                domains_intersection(XD, [NXL-RU], XD1),
                fd_put_q(X, XD1, XPs, Q)
             ;  true
             )
          ;  true
          )
       ;  true
       )
    ;  nonvar(Y), Y > 0
    -> ( even(Y) -> geq(Z, 0) ; true ),
       (  fd_get(X, XD, XL, XU, _), fd_get(Z, ZD, ZL, ZU, ZPs)
       -> ( domain_contains(ZD, 0) -> XD1 = XD ; domain_remove(XD, 0, XD1) ),
          ( domain_contains(XD, 0) -> ZD1 = ZD ; domain_remove(ZD, 0, ZD1) ),
          (  even(Y)
          -> (  XL cis_geq 0 -> NZL cis XL^Y
             ;  XU cis_leq 0 -> NZL cis XU^Y
             ;                  NZL = 0
             ),
             NZU cis max(abs(XL),abs(XU))^Y,
             domains_intersection(ZD1, [NZL-NZU], ZD2)
          ;  finite(XL)
          -> NZL cis XL^Y,
             NZU cis XU^Y,
             domains_intersection(ZD1, [NZL-NZU], ZD2)
          ;  ZD2 = ZD1
          ),
          fd_put_q(Z, ZD2, ZPs, Q),
          (  even(Y), ZU = Num, integer(Num)
          -> integer_kth_root_leq(Num, Y, RU),
             (  XL cis_geq 0, ZL = Num1, integer(ZL)
             -> integer_kth_root_leq(Num1, Y, RL0),
                (   RL0^Y < Num1 -> RL is RL0 + 1
                ;   RL = RL0
                )
             ;  RL is -RU
             ),
             RL =< RU,
             NXD = [RL-RU]
          ;  odd(Y), ZL cis_geq 0, ZU = Num, integer(ZU)
          -> integer_kth_root_leq(Num, Y, RU),
             ZL = Num1,
             integer(ZL),
             integer_kth_root_leq(Num1, Y, RL0),
             (   RL0^Y < Num1 -> RL is RL0 + 1
             ;   RL = RL0
             ),
             RL =< RU,
             NXD = [RL-RU]
          ;  NXD = XD1   % TODO: propagate more
          ),
          (  fd_get(X, XD2, XPs)
          -> domains_intersection(XD2, XD1, XD3),
             domains_intersection(XD3, NXD, XD4),
             fd_put_q(X, XD4, XPs, Q)
          ;  true
          )
       ;  true
       )
    ;  fd_get(X, _, XL, _, _), XL cis_gt 0,
       fd_get(Y, _, YL, _, _), YL cis_gt 0,
       fd_get(Z, ZD, ZPs)
    -> NZL cis XL^YL,
       domain_remove_smaller_than(ZD, NZL, ZD1),
       fd_put_q(Z, ZD1, ZPs, Q)
    ;  true
    ).

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
run_propagator(pzcompare(Order, A, B), MState, _Q) :-
    (  A == B
    -> kill(MState), Order = (=)
    ;  (  nonvar(A)
       -> (  nonvar(B)
          -> kill(MState),
             ( A > B -> Order = (>) ; Order = (<) )
          ;  fd_get(B, _, BL, BU, _),
             (  BL cis_gt A -> kill(MState), Order = (<)
             ;  BU cis_lt A -> kill(MState), Order = (>)
             ;  true
             )
          )
       ;  nonvar(B)
       -> fd_get(A, _, AL, AU, _),
          (   AL cis_gt B -> kill(MState), Order = (>)
          ;   AU cis_lt B -> kill(MState), Order = (<)
          ;   true
          )
       ;  fd_get(A, _, AL, AU, _),
          fd_get(B, _, BL, BU, _),
          (  AL cis_gt BU -> kill(MState), Order = (>)
          ;  AU cis_lt BL -> kill(MState), Order = (<)
          ;  true
          )
       )
    ).

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

% reified constraints

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

run_propagator(reified_in(V,Dom,B), MState, _Q) :-
    (  integer(V)
    -> kill(MState),
       ( domain_contains(Dom, V) -> B = 1 ; B = 0 )
    ;  B == 1 -> kill(MState), domain(V, Dom)
    ;  B == 0 -> kill(MState), domain_complement(Dom, C), domain(V, C)
    ;  fd_get(V, VD, _),
       (  domains_intersection(VD, Dom, I)
       -> (  I == VD -> kill(MState), B = 1
          ;  true
          )
       ;  kill(MState), B = 0
       )
    ).

run_propagator(reified_tuple_in(Tuple, R, B), MState, _Q) :-
    var(R),
    get_atts(R,clpz_relation(Relation)),
    (  B == 1
    -> kill(MState), tuples_in([Tuple], Relation)
    ;  (  ground(Tuple)
       -> kill(MState),
          ( memberchk(Tuple, Relation) -> B = 1 ; B = 0 )
       ;  relation_unifiable(Relation, Tuple, Us, _, _),
          (  Us = [] -> kill(MState), B = 0
          ;  true
          )
       )
    ).

run_propagator(tuples_not_in(Tuples,Relation,B), MState, _Q) :-
    (  B == 0
    -> kill(MState),
       tuples_in_conjunction(Tuples, Relation, Conj),
       #\ Conj
    ;  true
    ).

run_propagator(kill_reified_tuples(B, Ps, Bs), _, _Q) :-
    (  B == 0
    -> maplist(kill_entailed, Ps),
       phrase(as(Bs), As),
       maplist(kill_entailed, As)
    ;  true
    ).

run_propagator(reified_fd(V,B), MState, _Q) :-
    (  fd_inf(V, I), I \== inf, fd_sup(V, S), S \== sup
    -> kill(MState),
       B = 1
    ;  B == 0
    -> ( fd_inf(V, inf) -> true ; fd_sup(V, sup) )
    ;  true
    ).

% The result of X/Y, X mod Y, and X rem Y is undefined iff Y is 0.

run_propagator(pskeleton(X,Y,D,Skel,Z,_), MState, Q) :-
    (  Y == 0 -> kill(MState), D = 0
    ;  D == 1 -> kill(MState), neq_num_q(Y, 0, Q), skeleton([X,Y,Z], Skel)
    ;  integer(Y), Y =\= 0
    -> kill(MState), D = 1, skeleton([X,Y,Z], Skel)
    ;  fd_get(Y, YD, _), \+ domain_contains(YD, 0)
    -> kill(MState), D = 1, skeleton([X,Y,Z], Skel)
    ;  true
    ).

% D is 1 iff X^Y is defined, i.e., Y >= 0 or X is 1 or -1, and then Z is X^Y
run_propagator(preified_exp(X,Y,D,Skel,Z), MState, Q) :-
    (  D == 1
    -> kill(MState), skeleton([X,Y,Z], Skel),
       (  integer(Y), Y >= 0 -> true
       ;  integer(X), abs(X) =:= 1 -> true
       ;  integer(Y) -> queue_goal(X in -1\/1, Q)
       ;  integer(X) -> queue_goal(#Y #>= 0, Q)
       ;  true                          % pexp fails as soon as both are known
       )
    ;  D == 0
    -> kill(MState), queue_goal((#Y #< 0, #X #\= 1, #X #\= -1), Q)
    ;  domain_inf_from(Y, 0)
    -> kill(MState), D = 1, skeleton([X,Y,Z], Skel)
    ;  integer(X), abs(X) =:= 1
    -> kill(MState), D = 1, skeleton([X,Y,Z], Skel)
    ;  integer(Y), Y < 0, (  integer(X) -> true
                          ;  fd_get(X, XD, _), \+ domain_contains(XD, 1), \+ domain_contains(XD, -1) )
    -> kill(MState), D = 0
    ;  true
    ).

domain_inf_from(Y, Min) :-
    (  integer(Y) -> Y >= Min
    ;  fd_get(Y, _, YL, _, _), YL cis_geq Min
    ).

/* - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - -
   Propagators for arithmetic functions that only propagate
   functionally. These are currently the bitwise operations.
- - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - */

run_propagator(pfunction(Op,A,B,R), MState, _Q) :-
    (  integer(A), integer(B)
    -> kill(MState),
       Expr =.. [Op,A,B],
       R is Expr
    ;  true
    ).
run_propagator(pfunction(Op,A,R), MState, _Q) :-
    (  integer(A)
    -> kill(MState),
       Expr =.. [Op,A],
       R is Expr
    ;  true
    ).
% reified: D is 1 iff Op(A) is defined, i.e., A >= Min, and then R is Op(A)
run_propagator(pfunction_from(Op,Min,A,D,R), MState, Q) :-
    (  integer(A)
    -> kill(MState),
       (  A >= Min
       -> D = 1,
          Expr =.. [Op,A],
          R is Expr
       ;  D = 0
       )
    ;  D == 0
    -> kill(MState),
       queue_goal(#A #< Min, Q)
    ;  fd_get(A, _, AL, AU, _),
       (  AL cis_geq Min -> D = 1
       ;  AU cis_geq Min -> ( D == 1 -> queue_goal(#A #>= Min, Q) ; true )
       ;  kill(MState),
          D = 0
       )
    ).

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

run_propagator(reified_geq(DX,X,DY,Y,Ps,B), MState, _Q) :-
    (   DX == 0 -> kill(MState, Ps), B = 0
    ;   DY == 0 -> kill(MState, Ps), B = 0
    ;   B  == 1 -> kill(MState), DX = 1, DY = 1, geq(X, Y)
    ;   DX == 1, DY == 1 ->
        (  var(B)
        -> (   nonvar(X) ->
               (   nonvar(Y) ->
                   kill(MState),
                   (   X >= Y -> B = 1 ; B = 0 )
               ;   fd_get(Y, _, YL, YU, _),
                   (   X cis_geq YU -> kill(MState, Ps), B = 1
                   ;   X cis_lt YL  -> kill(MState, Ps), B = 0
                   ;   true
                   )
               )
           ;   nonvar(Y) ->
               fd_get(X, _, XL, XU, _),
               (  XL cis_geq Y -> kill(MState, Ps), B = 1
               ;  XU cis_lt  Y -> kill(MState, Ps), B = 0
               ;  true
               )
           ;   X == Y -> kill(MState, Ps), B = 1
           ;   fd_get(X, _, XL, XU, _),
               fd_get(Y, _, YL, YU, _),
               (  XL cis_geq YU -> kill(MState, Ps), B = 1
               ;  XU cis_lt  YL -> kill(MState, Ps), B = 0
               ;  true
               )
           )
        ;  B =:= 0
        -> kill(MState), X #< Y
        ;  true
        )
    ;   true
    ).

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% [SK] the runs that change nothing natively: library(xclpz) reified_eq_/9;
% reified_eq_pl/8 for the rest
run_propagator(reified_eq(DX,X,DY,Y,Ps,B), MState, Q) :-
    reified_eq_(DX, X, DY, Y, B, MState, Q, R),
    (  R == fallback -> reified_eq_pl(DX, X, DY, Y, Ps, B, MState, Q) ; pp_steps(R, Q) ).

reified_eq_pl(DX, X, DY, Y, Ps, B, MState, Q) :-
    (   DX == 0 -> kill(MState, Ps), B = 0
    ;   DY == 0 -> kill(MState, Ps), B = 0
    ;   B  == 1 -> kill(MState), DX = 1, DY = 1, X = Y
    ;   DX == 1, DY == 1 ->
        (   var(B) ->
            (   nonvar(X) ->
                (   nonvar(Y) ->
                    kill(MState),
                    (   X =:= Y -> B = 1 ; B = 0 )
                ;   fd_get(Y, YD, _),
                    (   domain_contains(YD, X) -> true
                    ;   kill(MState, Ps), B = 0
                    )
                )
            ;   nonvar(Y) ->
                reified_eq_pl(DY, Y, DX, X, Ps, B, MState, Q)
            ;   X == Y -> kill(MState), B = 1
            ;   fd_get(X, _, XL, XU, _),
                fd_get(Y, _, YL, YU, _),
                (   XL cis_gt YU -> kill(MState, Ps), B = 0
                ;   YL cis_gt XU -> kill(MState, Ps), B = 0
                ;   true
                )
            )
        ;   B =:= 0 -> kill(MState), X #\= Y
        ;   true
        )
    ;   true
    ).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
run_propagator(reified_neq(DX,X,DY,Y,Ps,B), MState, Q) :-
    (   DX == 0 -> kill(MState, Ps), B = 0
    ;   DY == 0 -> kill(MState, Ps), B = 0
    ;   B  == 1 -> kill(MState), DX = 1, DY = 1, X #\= Y
    ;   DX == 1, DY == 1 ->
        (   var(B) ->
            (   nonvar(X) ->
                (   nonvar(Y) ->
                    kill(MState),
                    (   X =\= Y -> B = 1 ; B = 0)
                ;   fd_get(Y, YD, _),
                    (   domain_contains(YD, X) -> true
                    ;   kill(MState, Ps), B = 1
                    )
                )
            ;   nonvar(Y) ->
                run_propagator(reified_neq(DY,Y,DX,X,Ps,B), MState, Q)
            ;   X == Y -> kill(MState), B = 0
            ;   fd_get(X, _, XL, XU, _),
                fd_get(Y, _, YL, YU, _),
                (   XL cis_gt YU -> kill(MState, Ps), B = 1
                ;   YL cis_gt XU -> kill(MState, Ps), B = 1
                ;   true
                )
            )
        ;   B =:= 0 -> kill(MState), X = Y
        ;   true
        )
    ;   true
    ).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
run_propagator(reified_and(X,Ps1,Y,Ps2,B), MState, Q) :-
    (  nonvar(X)
    -> kill(MState),
       (  X =:= 0 -> maplist(kill_entailed, Ps2), B = 0
       ;  B = Y
       )
    ;  nonvar(Y)
    -> run_propagator(reified_and(Y,Ps2,X,Ps1,B), MState, Q)
    ;  B == 1
    -> kill(MState), X = 1, Y = 1
    ;  true
    ).

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
run_propagator(reified_or(X,Ps1,Y,Ps2,B), MState, Q) :-
    (  nonvar(X)
    -> kill(MState),
       (  X =:= 1 -> maplist(kill_entailed, Ps2), B = 1
       ;  B = Y
       )
    ;  nonvar(Y) -> run_propagator(reified_or(Y,Ps2,X,Ps1,B), MState, Q)
    ;  B == 0 -> kill(MState), X = 0, Y = 0
    ;  true
    ).

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
run_propagator(reified_not(X,Y), MState, _Q) :-
    (   X == 0 -> kill(MState), Y = 1
    ;   X == 1 -> kill(MState), Y = 0
    ;   Y == 0 -> kill(MState), X = 1
    ;   Y == 1 -> kill(MState), X = 0
    ;   true
    ).

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
run_propagator(pimpl(X,Y,Ps), MState, _Q) :-
    (  nonvar(X) -> kill(MState), ( X =:= 1 -> Y = 1 ; maplist(kill_entailed, Ps) )
    ;  nonvar(Y) -> kill(MState), ( Y =:= 0 -> X = 0 ; maplist(kill_entailed, Ps) )
    ;  true
    ).

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

run_propagator(preified_slash(X, Y, D, R), MState, Q) :-
    (  Y == 0
    -> kill(MState),
       D = 0
    ;  nonvar(X), nonvar(Y)
    -> kill(MState),
       (  X mod Y =:= 0
       -> D = 1,
          R is X // Y
       ;  D = 0
       )
    ;  D == 1
    -> kill(MState),
       queue_goal(X/Y #= R, Q)
    ;  true
    ).


%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

update_bounds_q(X, XD, XPs, XL, XU, NXL, NXU, Q) :-
   (  NXL == XL, NXU == XU
   -> true
   ;  domains_intersection(XD, [NXL-NXU], NXD),
      fd_put_q(X, NXD, XPs, Q)
   ).

%update_bounds(X, XD, XPs, XL, XU, NXL, NXU) -->
%        (   NXL == XL, NXU == XU -> []
%        ;   { domains_intersection(XD, [NXL-NXU], NXD) },
%            fd_put(X, NXD, XPs)
%        ).

min_product(L1, U1, L2, U2, Min) :-
        Min cis min(min(L1*L2,L1*U2),min(U1*L2,U1*U2)).
max_product(L1, U1, L2, U2, Max) :-
        Max cis max(max(L1*L2,L1*U2),max(U1*L2,U1*U2)).

finite(N) :- integer(N).

in_(L, U, X) :-
        fd_get(X, XD, XPs),
        domains_intersection(XD, [L-U], NXD),
        fd_put(X, NXD, XPs).

min_max_factor(L1, U1, L2, U2, L3, U3, Min, Max) :-
        (   U1 cis_lt 0,
            L2 cis_lt 0, U2 cis_gt 0,
            L3 cis_lt 0, U3 cis_gt 0 ->
            in_(L1,U1,Z1),
            in_(L1,U1,Z2),
%            maplist(in_(L1,U1), [Z1,Z2]), [SK]
            in_(L2, -1, X1), in_(1, U3, Y1),
            (   X1*Y1 #= Z1 ->
                (   fd_get(Y1, _, Inf1, Sup1, _) -> true
                ;   Inf1 = Y1, Sup1 = Y1
                )
            ;   Inf1 = inf, Sup1 = -1
            ),
            in_(1, U2, X2), in_(L3, -1, Y2),
            (   X2*Y2 #= Z2 ->
                (   fd_get(Y2, _, Inf2, Sup2, _) -> true
                ;   Inf2 = Y2, Sup2 = Y2
                )
            ;   Inf2 = 1, Sup2 = sup
            ),
            Min cis max(min(Inf1,Inf2), L3),
            Max cis min(max(Sup1,Sup2), U3)
        ;   L1 cis_gt 0,
            L2 cis_lt 0, U2 cis_gt 0,
            L3 cis_lt 0, U3 cis_gt 0 ->
            in_(L1,U1,Z1),
            in_(L1,U1,Z2),
%            maplist(in_(L1,U1), [Z1,Z2]), [SK]
            in_(L2, -1, X1), in_(L3, -1, Y1),
            (   X1*Y1 #= Z1 ->
                (   fd_get(Y1, _, Inf1, Sup1, _) -> true
                ;   Inf1 = Y1, Sup1 = Y1
                )
            ;   Inf1 = 1, Sup1 = sup
            ),
            in_(1, U2, X2), in_(1, U3, Y2),
            (   X2*Y2 #= Z2 ->
                (   fd_get(Y2, _, Inf2, Sup2, _) -> true
                ;   Inf2 = Y2, Sup2 = Y2
                )
            ;   Inf2 = inf, Sup2 = -1
            ),
            Min cis max(min(Inf1,Inf2), L3),
            Max cis min(max(Sup1,Sup2), U3)
        ;   min_factor(L1, U1, L2, U2, Min0),
            Min cis max(L3,Min0),
            max_factor(L1, U1, L2, U2, Max0),
            Max cis min(U3,Max0)
        ).

min_factor(L1, U1, L2, U2, Min) :-
        (   L1 cis_geq 0, L2 cis_gt 0, finite(U2) ->
            Min cis div(L1+U2-1,U2)
        ;   L1 cis_gt 0, U2 cis_lt 0 -> Min cis div(U1,U2)
        ;   L1 cis_gt 0, L2 cis_geq 0 -> Min = 1
        ;   L1 cis_gt 0 -> Min cis -U1
        ;   U1 cis_lt 0, U2 cis_leq 0 ->
            (   finite(L2) -> Min cis div(U1+L2+1,L2)
            ;   Min = 1
            )
        ;   U1 cis_lt 0, L2 cis_geq 0 -> Min cis div(L1,L2)
        ;   U1 cis_lt 0 -> Min = L1
        ;   L2 cis_leq 0, U2 cis_geq 0 -> Min = inf
        ;   Min cis min(min(div(L1,L2),div(L1,U2)),min(div(U1,L2),div(U1,U2)))
        ).
max_factor(L1, U1, L2, U2, Max) :-
        (   L1 cis_geq 0, L2 cis_geq 0 -> Max cis div(U1,L2)
        ;   L1 cis_gt  0, U2 cis_leq 0 ->
            (   finite(L2) -> Max cis div(L1-L2-1,L2)
            ;   Max = -1
            )
        ;   L1 cis_gt 0 -> Max = U1
        ;   U1 cis_lt 0, U2 cis_lt 0 -> Max cis div(L1,U2)
        ;   U1 cis_lt 0, L2 cis_geq 0 ->
            (   finite(U2) -> Max cis div(U1-U2+1,U2)
            ;   Max = -1
            )
        ;   U1 cis_lt 0 -> Max cis -L1
        ;   L2 cis_leq 0, U2 cis_geq 0 -> Max = sup
        ;   Max cis max(max(div(L1,L2),div(L1,U2)),max(div(U1,L2),div(U1,U2)))
        ).

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
/* - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - -
   J-C. Régin: "A filtering algorithm for constraints of difference in
   CSPs", AAAI-94, Seattle, WA, USA, pp 362--367, 1994
- - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - */

distinct_attach([], _, _).
distinct_attach([X|Xs], Prop, Right) :-
    (  nonvar(X)
    -> exclude_fire(Xs, Right, X)
    ;  init_propagator(X, Prop),
       make_propagator(pexclude(Xs,Right,X), P1),
       init_propagator(X, P1),
       trigger_prop(P1)
    ),
    distinct_attach(Xs, Prop, [X|Right]).

/* - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - -
   For each integer of the union of domains, an attributed variable is
   introduced, to benefit from constant-time access. Attributes are:

   value ... integer corresponding to the node
   free  ... whether this (right) node is still free
   edges ... [flow_from(F,From)] and [flow_to(F,To)] where F has an
             attribute "flow" that is either 0 or 1 and an attribute "used"
             if it is part of a maximum matching
   parent ... used in breadth-first search
   g0_edges ... [flow_to(F,To)] as above
   visited ... true if node was visited in DFS
   index, in_stack, lowlink ... used in Tarjan's SCC algorithm
- - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - */
/*
naive impl of library(assoc)
---
*/
/*
empty_assoc([]).

assoc_to_list(KVs,Xs) :-
    sort(KVs,Xs).

get_assoc(K,KVs,V) :-
    member(K-V,KVs).

put_assoc(K,KVs0,V,KVs) :-
    (  select(K-_,KVs0,KVs1)
    -> KVs = [K-V|KVs1]
    ;  KVs = [K-V|KVs0]
    ).
*/

difference_arcs(Vars, FreeLeft, FreeRight) :-
    empty_assoc(E),
    difference_arcs__s0_s(Vars, FreeLeft, E, NumVar),
    % phrase(difference_arcs(Vars, FreeLeft), [E], [NumVar]), [SK]
    assoc_to_list(NumVar, LsNumVar),
    pairs_values(LsNumVar, FreeRight).

domain_to_list(Domain, List) :-
%    phrase(domain_to_list(Domain), List),
    domain_to_listX(Domain, [], List).
%    (  List == ListX
%    -> true
%    ;  xxx_sk_domain_to_list(Domain,List,ListX)
%    ).

%domain_to_list(empty)        --> [].
%domain_to_list(n(F)-n(T))    --> { numlist(F, T, Ns) }, list(Ns).


domain_to_listX([], Xs, Xs).
domain_to_listX([F-T|Is], Xs0, Xs) :-   % fails for infinite domains, as
        integer(F), integer(T),         % the original's n(F)-n(T) does
        domain_to_listX(Is, Xs0, Xs1),
        numlist(F, T, Ns), append(Ns, Xs1, Xs).


difference_arcs__s0_s([], [], S, S).
difference_arcs__s0_s([V|Vs], FL0, S0, S) :-
    (  fd_get(V, Dom, _), domain_to_list(Dom, Ns)
    -> FL0 = [V|FL],
       enumerate__s0_s(Ns, V, S0, S1),
       difference_arcs__s0_s(Vs, FL, S1, S)
    ;  difference_arcs__s0_s(Vs, FL0, S0, S)
    ).

%writeln(T) :- write(T), nl.

%must_succeed(G) :-
%    (G -> true
%     ;write(failed-G), halt
%    ).

enumerate__s0_s([], _, S, S).
enumerate__s0_s([N|Ns], V, NumVar0, NumVar) :-
    (  get_assoc(N, NumVar0, Y)
    -> NumVar0 = NumVar1
    ;  put_assoc(N, NumVar0, Y, NumVar1),
       put_atts(Y,value(N))
    ),
    put_atts(F,flow(0)),
    (  append_edge_to_edges(Y, flow_from(F,V))
    -> true
    ;  write(failed-append_edge_to_edges(Y, flow_from(F,V))),nl,halt
    ),
    (  append_edge_to_edges(V, flow_to(F,Y))
    -> true
    ;  write(failed-append_edge_to_edges(V, flow_to(F,Y))),nl,halt
    ),
    % must_succeed(append_edge(Y, edges, flow_from(F,V))), [SK]
    % must_succeed(append_edge(V, edges, flow_to(F,Y))) },
    enumerate__s0_s(Ns, V, NumVar1, NumVar).

%append_edge(V, Attr, E) :-
%        (   get_attr_(Attr, V, Es) ->
%            put_attr_(Attr, V, [E|Es])
%        ;   put_attr_(Attr, V, [E])
%        ).

append_edge_to_edges(V, E) :-
        (   get_atts(V, edges(Es)) ->
            put_atts(V, edges([E|Es]))
        ;   put_atts(V, edges([E]))
        ).

append_edge_to_g0_edges(V, E) :-
        (   get_atts(V, g0_edges(Es)) ->
            put_atts(V, g0_edges([E|Es]))
        ;   put_atts(V, g0_edges([E]))
        ).

%get_attr_(edges, V, Es) :- var(V), get_atts(V,edges(Es)).
%get_attr_(g0_edges, V, Es) :- var(V), get_atts(V,+g0_edges(Es)).

%put_attr_(edges, V, E) :- put_atts(V,edges(E)).
%put_attr_(g0_edges, V, E) :- put_atts(V,g0_edges(E)).

/* - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - -
   Strategy: Breadth-first search until we find a free right vertex in
   the value graph, then find an augmenting path in reverse.
- - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - */

%clear_parent(V) :-
%    put_atts(V,-parent(_)).

clear_parents([]).
clear_parents([V|Vs]) :-
    put_atts(V,-parent(_)),    %    clear_parent(V),
    clear_parents(Vs).

clear_parentss([]).
clear_parentss([Vs|Vss]) :-
    clear_parents(Vs),         %    maplist(clear_parent, Vs), [SK]
    clear_parentss(Vss).

maximum_matching([]).
maximum_matching([FL|FLs]) :-
    augmenting_path_to([[FL]], Levels, To),
    augmenting_path(FL, To, Path),           %    phrase(augmenting_path(FL, To), Path), [SK]
    clear_parentss(Levels),                  %    maplist(maplist(clear_parent), Levels),  [SK]
    put_atts(To,-free(_)),
    adjust_alternate_1(Path),
    maximum_matching(FLs).

reachables([]) --> [].
reachables([V|Vs]) -->
        { var(V), get_atts(V,edges(Es)) },
        reachables_(Es, V),
        reachables(Vs).

reachables_([], _) --> [].
reachables_([E|Es], V) -->
        edge_reachable(E, V),
        reachables_(Es, V).

edge_reachable(flow_to(F,To), V) -->
    (  { var(F), get_atts(F,flow(0)),
         \+ (var(To), get_atts(To,parent(_))) }
    -> { put_atts(To,parent(V-F)) },
       [To]
    ;  []
    ).
edge_reachable(flow_from(F,From), V) -->
    (  { var(F),
         get_atts(F,flow(1)),
         \+ (var(From), get_atts(From,parent(_))) }
    -> { put_atts(From,parent(V-F)) },
       [From]
    ;  []
    ).

augmenting_path_to(Levels0, Levels, Right) :-
    Levels0 = [Vs|_],
    Levels1 = [Tos|Levels0],
    reachables(Vs, Tos, []),        % phrase(reachables(Vs), Tos), [SK]
    Tos = [_|_],
    (  member(Right, Tos),
       var(Right),
       get_atts(Right, free(true))
    -> Levels = Levels1
    ;  augmenting_path_to(Levels1, Levels, Right)
    ).

augmenting_path(S, V, Xs) :-
    (  V == S
    -> Xs = []
    ;  var(V),
       get_atts(V,parent(V1-Augment)),
%       { prolog:var_id(S,S_Id) },
%       { prolog:var_id(V,V_Id) },
%       { prolog:var_id(V1,V1_Id) },
%       { write(augmenting_path(var_ids=[s=S_Id,v=V_Id,v1=V1_Id])),nl },
       Xs = [Augment|Xs0],
       augmenting_path(S, V1, Xs0)
    ).

%augmenting_path(S, V) -->
%    (  { V == S }
%    -> []
%    ;  { var(V), get_atts(V,parent(V1-Augment)) },
%%       { prolog:var_id(S,S_Id) },
%%       { prolog:var_id(V,V_Id) },
%%       { prolog:var_id(V1,V1_Id) },
%%       { write(augmenting_path(var_ids=[s=S_Id,v=V_Id,v1=V1_Id])),nl },
%       [Augment],
%       augmenting_path(S, V1)
%    ).


adjust_alternate_1([A|Arcs]) :-
    put_atts(A,flow(1)),
    adjust_alternate_0(Arcs).

adjust_alternate_0([]).
adjust_alternate_0([A|Arcs]) :-
    put_atts(A,flow(0)),
    adjust_alternate_1(Arcs).

% Instead of applying Berge's property directly, we can translate the
% problem in such a way, that we have to search for the
% strongly connected components of the graph.

maplist__g_g0([]).
maplist__g_g0([V|Vs]) :-
    g_g0(V),
    maplist__g_g0(Vs).

g_g0(V) :-
    var(V),
    get_atts(V,edges(Es)),
    maplist__g_g0_(Es,V).             % maplist(g_g0_(V), Es).

maplist__g_g0_([], _).
maplist__g_g0_([flow_to(F,To)|Es], V) :-
    (  var(F), get_atts(F,flow(1))
    -> append_edge_to_g0_edges(V,  flow_to(F,To))
    ;  append_edge_to_g0_edges(To, flow_to(F,V))
    ),
    maplist__g_g0_(Es, V).

%g_g0_(V, flow_to(F,To)) :-
%    (  var(F), get_atts(F,flow(1))
%    -> append_edge_to_g0_edges(V,  flow_to(F,To))
%    ;  append_edge_to_g0_edges(To, flow_to(F,V))
%    ).


%flow_to__to(flow_to(_,To), To).

flow_tos__tos([],[]).
flow_tos__tos([flow_to(_,To)|Xs], [To|Ys]) :-
    flow_tos__tos(Xs,Ys).

g0_successors(V, Tos) :-
    (  var(V), get_atts(V,g0_edges(Tos0))
    -> %maplist(arg(2), Tos0, Tos)
       flow_tos__tos(Tos0,Tos)
    ;  Tos = []
    ).

put_free(F) :- put_atts(F,free(true)).

maplist__put_free([]).
maplist__put_free([X|Xs]) :-
    put_free(X),
    maplist__put_free(Xs).
%maplist__put_free(Xs) :- maplist(put_free,Xs). [SK]

free_node(F) :- var(F), get_atts(F,free(true)).

%del_vars_attr(Vars, Attrib) :- maplist(del_attr(Attrib), Vars).

%del_attr_(Attrib, Var) :- put_atts(Var,-Attrib(_)).

/* - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - -
  This needs to be spelt out.
- - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - */

% del_attr_(edges, Var)    :- put_atts(Var,-edges(_)).
% del_attr_(parent, Var)   :- put_atts(Var,-parent(_)).
% del_attr_(g0_edges, Var) :- put_atts(Var,-g0_edges(_)).
% del_attr_(index, Var)    :- put_atts(Var,-index(_)).
% del_attr_(visited, Var)  :- put_atts(Var,-visited(_)).

% [SK] make variant that loops over `Vars`
% [SK] put_atts(Var, [-clpz(_),-clpz_aux(_),...])
del_all_attrs(Var) :-
    (  var(Var)
    -> put_atts(Var, [-clpz(_),
                      -clpz_aux(_),
                      -clpz_relation(_),
                      -edges(_),
                      -flow(_),
                      -parent(_),
                      -free(_),
                      -g0_edges(_),
                      -used(_),
                      -lowlink(_),
                      -value(_),
                      -visited(_),
                      -index(_),
                      -in_stack(_),
                      -clpz_gcc_vs(_),
                      -clpz_gcc_num(_),
                      -clpz_gcc_occurred(_)])
    ;  true
    ).

maplist__del_all_attrs([]).
maplist__del_all_attrs([V|Vs]) :-
    del_all_attrs(V),
    maplist__del_all_attrs(Vs).

aux__with_local_attributes(Vars, Goal, Result) :-
    call(Goal),
    maplist__del_all_attrs(Vars),
%    maplist(del_all_attrs, Vars), % [SK]
    % reset all attributes, only the result matters
    throw(local_attributes(Result,Vars)).


with_local_attributes(Vars, Goal, Result) :-
    catch(aux__with_local_attributes(Vars,Goal,Result),
          local_attributes(Result,Vars),
          true).

%    catch((Goal,
%           del_all_attrs__in_vars(Vars),
%           % maplist(del_all_attrs, Vars), [SK]
%           % reset all attributes, only the result matters
%           throw(local_attributes(Result,Vars))),
%          local_attributes(Result,Vars),
%          true).



include__free_node([],[]).
include__free_node([X|Xs], Ys) :-
    (  free_node(X)
    -> Ys = [X|Ys0]
    ;  Ys =    Ys0
    ),
    include__free_node(Xs,Ys0).

aux__distinct(Vars, Gs) :-
    difference_arcs(Vars, FreeLeft, FreeRight0),
    length(FreeLeft,   LFL),
    length(FreeRight0, LFR),
    LFL =< LFR,
    maplist__put_free(FreeRight0),
    maximum_matching(FreeLeft),
    include__free_node(FreeRight0, FreeRight),   % include(free_node, FreeRight0, FreeRight), [SK]
    maplist__g_g0(FreeLeft),                     % maplist(g_g0, FreeLeft), [SK]
    scc(FreeLeft, g0_successors),
    maplist__dfs_used(FreeRight),
    distinct_goals(FreeLeft, Gs, []).    % phrase(distinct_goals(FreeLeft),Gs) [SK]


aux__distinct_with_local_attributes_2(Vars, Result) :-
    aux__distinct(Vars,Result),            %    call(Goal),
    maplist__del_all_attrs(Vars),          %    maplist(del_all_attrs, Vars), % [SK]
    % reset all attributes, only the result matters
    throw(local_attributes(Result,Vars)).

aux__distinct_with_local_attributes(Vars, Result) :-
    catch(aux__distinct_with_local_attributes_2(Vars,Result),
          local_attributes(Result,Vars),
          true).

% [SK] Régin's filtering is done natively by distinct_prune/2
% (library(xclpz)); the Prolog version below remains as distinct_pl/1 and
% aux__distinct_with_local_attributes/2 for testing/clpz_distinct_diff.pl.
distinct(Vars) :-
    distinct_prune(Vars, Gs),
    disable_queue,
    new_queue(Q),
    neq_pairs__q(Gs, Q),
    do_queue(Q),
    enable_queue.

neq_pairs__q([], _Q).
neq_pairs__q([V-N|Gs], Q) :-
    neq_num_q(V, N, Q),
    neq_pairs__q(Gs, Q).

distinct_pl(Vars) :-
    aux__distinct_with_local_attributes(Vars, Gs),

    %    with_local_attributes(Vars,
%                          aux__distinct(Vars,Gs),
%                          Gs),
%
%                          (   difference_arcs(Vars, FreeLeft, FreeRight0),
%                              length(FreeLeft, LFL),
%                              length(FreeRight0, LFR),
%                              LFL =< LFR,
%                              maplist__put_free(FreeRight0),
%                              maximum_matching(FreeLeft),
%                              include(free_node, FreeRight0, FreeRight),
%                              maplist(g_g0, FreeLeft),
%                              scc(FreeLeft, g0_successors),
%                              maplist(dfs_used, FreeRight),
%                              distinct_goals(FreeLeft, Gs, [])), Gs),
%%                              phrase(distinct_goals(FreeLeft), Gs)), Gs),
    disable_queue,
    new_queue(Q),
    neq_num_goals__q(Gs,Q),
    do_queue(Q),
%    maplist(call, Gs),
    enable_queue.

neq_num_goals__q([],_Q).
neq_num_goals__q([neq_num(V,N)|Gs], Q) :-
    neq_num_q(V, N, Q),
    neq_num_goals__q(Gs,Q).


distinct_goals([]) --> [].
distinct_goals([V|Vs]) -->
        { var(V), get_atts(V,edges(Es)) },
        distinct_goals_(Es, V),
        distinct_goals(Vs).

distinct_goals_([], _) --> [].
distinct_goals_([flow_to(F,To)|Es], V) -->
    (  { var(F),
%         var(V),
         var(To),
         get_atts(F,flow(0)),
         \+ get_atts(F,used(true)),
         get_atts(V,  lowlink(L1)),
         get_atts(To, lowlink(L2)),
         L1 =\= L2 }
    -> { get_atts(To, value(N)) },
       [neq_num(V, N)]
    ;  []
    ),
    distinct_goals_(Es, V).

/* - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - -
   Mark used edges.
- - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - */

dfs_used(V) :-
    (  var(V),
       get_atts(V, visited(true))
    -> true
    ;  put_atts(V, visited(true)),
       (  get_atts(V, g0_edges(Es))
       -> dfs_used_edges(Es)
       ;  true
       )
    ).

maplist__dfs_used([]).               %maplist__dfs_used(Vs) :- maplist(dfs_used,Vs). [SK]
maplist__dfs_used([V|Vs]) :-
    dfs_used(V),
    maplist__dfs_used(Vs).

dfs_used_edges([]).
dfs_used_edges([flow_to(F,To)|Es]) :-
    put_atts(F, used(true)),
    dfs_used(To),
    dfs_used_edges(Es).

/* - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - -
   Tarjan's strongly connected components algorithm.

   DCGs are used to implicitly pass around the global index, stack
   and the predicate relating a vertex to its successors.

   For more information about this technique, see:

                 https://www.metalevel.at/prolog/dcg
                 ===================================

   A Prolog implementation of this algorithm is also available as a
   standalone library from:

                   https://www.metalevel.at/scc.pl
- - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - */

scc(Vs, Succ) :- scc(Vs, [s(0,[],Succ)], _).   % phrase(scc(Vs), [s(0,[],Succ)], _). [SK]

scc([])     --> [].
scc([V|Vs]) --> (  { vindex_defined(V) }
                -> scc(Vs)
                ;  scc_(V), scc(Vs)
                ).

vindex_defined(V) :- var(V), get_atts(V,index(_)).

vlowlink_min_lowlink(V, VP) :-  % [SK] TODO //2 => /2
    var(V),
    var(VP),
    get_atts(V, lowlink(VL)),
    get_atts(VP,lowlink(VPL)),
    VL1 is min(VL, VPL),
    put_atts(V, lowlink(VL1)).

call_successor(g0_successors     ,V,Tos) :- g0_successors(V,Tos).
call_successor(circuit_successors,V,Tos) :- circuit_successors(V,Tos).
call_successor(gcc_successors    ,V,Tos) :- gcc_successors(V,Tos).   % was missing: gcc failed
%call_successor(Succ,V,Tos) :- throw(call_successor(Succ,V,Tos)).

scc_(V) -->
    state(s(Index,Stack,Succ), s(Index1,[V|Stack],Succ)),
    { put_atts(V,[index(Index),         % vindex_is_index(V),
                  lowlink(Index),       % vlowlink_is_index(V),
                  in_stack(true)]),     % s_push(V)
      Index1 is Index + 1,              % index_plus_one,
      call_successor(Succ, V, Tos) },   % successors(V, Tos),
    each_edge(Tos, V),
    (  { var(V), get_atts(V,[index(VI),lowlink(VI)]) }
    -> state(s(Index2,Stack1,_), s(Index2,Stack2,Succ)),
       { pop_stack_to__s0_s(V,VI,Stack1,Stack2) }
    ;  []
    ).

/*
scc_(V) -->
    state(s(Index,Stack,Succ), s(Index1,[V|Stack],Succ)),
    { put_atts(V,[index(Index),         % vindex_is_index(V),
                  lowlink(Index),       % vlowlink_is_index(V),
                  in_stack(true)]),     % s_push(V)
      Index1 is Index + 1,              % index_plus_one,
      call_successor(Succ, V, Tos) },   % successors(V, Tos),
    each_edge(Tos, V),
    (  { var(V), get_atts(V,[index(VI),lowlink(VI)]) }
    -> pop_stack_to(V, VI)
    ;  []
    ).

pop_stack_to(V, N) -->
    state(s(I,Stack0,Succ), s(I,Stack,Succ)),
    { pop_stack_to__s0_s(V,N,Stack0,Stack) }.
*/

pop_stack_to__s0_s(V, N, [First|Stack0],Stack) :-
    (  First == V
    -> Stack0 = Stack,
       put_atts(First, -in_stack(_))
    ;  put_atts(First,[-in_stack(_),lowlink(N)]),
       pop_stack_to__s0_s(V, N, Stack0, Stack)
    ).

each_edge([], _) --> [].
each_edge([VP|VPs], V) -->
    (  { vindex_defined(VP) }
    -> { (  var(VP), get_atts(VP,in_stack(true))    %  v_in_stack(VP)
         -> vlowlink_min_lowlink(V, VP)
         ;  true
         ) }
    ;  scc_(VP),
       { vlowlink_min_lowlink(V, VP) }
    ),
    each_edge(VPs, V).

state(S0,S1,[S0|Xs],[S1|Xs]).   % state//2
state(S,    [S |Xs],[S |Xs]).   % state//1

% v_in_stack(V) :- var(V), get_atts(V,in_stack(true)).

/* - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - -
   scc_num/3: SCC + number of components
- - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - */

all_identical_to([],_).
all_identical_to([X|Xs],Y) :-
    X == Y,
    all_identical_to(Xs,Y).

scc_num_eq_1(Vs, Succ) :-
    scc(Vs, Succ),                    % phrase(scc(Vs), [s(0,[],Succ)], _),  [SK]
    maplist__node_lowlink(Vs, Ls0),   % maplist(node_lowlink, Vs, Ls0), [SK]
    Ls0 = [L|Ls],
    all_identical_to(Ls,L).

scc_num(Vs, Succ, N) :-
    scc(Vs, Succ),                    % phrase(scc(Vs), [s(0,[],Succ)], _),  [SK]
    maplist__node_lowlink(Vs, Ls0),   % maplist(node_lowlink, Vs, Ls0), [SK]
    sort(Ls0, Ls),
    length(Ls, N).



node_lowlink(V, L) :- var(V), get_atts(V,lowlink(L)).

maplist__node_lowlink([],[]).
maplist__node_lowlink([X|Xs],[Y|Ys]) :-
    node_lowlink(X,Y),
    maplist__node_lowlink(Xs,Ys).

/* - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - -
   nvalue/2: A relaxed version of all_distinct/1.
- - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - */

maximal_matching([], []).
maximal_matching([FL|FLs], Xs) :-
    (  augmenting_path_to([[FL]], Levels, To)
    -> augmenting_path(FL, To, Path),     % phrase(augmenting_path(FL, To), Path), [SK]
       clear_parentss(Levels),            % maplist(maplist(clear_parent), Levels), [SK]
       put_atts(To,-free(_)),
       adjust_alternate_1(Path),
       Xs = [FL|Xs0]
    ;  Xs = Xs0
    ),
    maximal_matching(FLs, Xs0).

propagate_nvalue(N, Vars0) :-
        sort(Vars0, Vars),
        include(integer, Vars, Ints),
        length(Ints, Distinct),
        vars_num_infinite(Vars, NumInfinite),
        % [SK] the maximum matching: nvalue_matching/2 (library(xclpz));
        % the former one on attributed auxiliary variables while the flag
        % nvalue_prolog/0 holds
        (   nvalue_prolog ->
            with_local_attributes(Vars,
               (   difference_arcs(Vars, FreeLeft, FreeRight0),
                   maplist__put_free(FreeRight0),
                   maximal_matching(FreeLeft, MatchedLeft),
                   length(MatchedLeft, MaxFurther) ),
                MaxFurther)
        ;   nvalue_matching(Vars, MaxFurther)
        ),
        % only now: this may bind variables of Vars, also N may be one
        N #>= Distinct,
        N #=< NumInfinite + Distinct + MaxFurther.

:- dynamic(nvalue_prolog/0).

vars_num_infinite(Vars, Num) :-
    scanlist(num_infinite, Vars, 0, Num).

num_infinite(Var, N0, N) :-
    (  integer(Var)
    -> N = N0
    ;  fd_get(Var, Dom, _),
       domain_infimum(Dom, Inf),
       integer(Inf),
       domain_supremum(Dom, Sup),
       integer(Sup)
    -> N = N0
    ;  N is N0 + 1
    ).

%num_infinite(Var, N0, N) :-
%        (   integer(Var) -> N = N0
%        ;   fd_get(Var, Dom, _),
%            (   domain_infimum(Dom, n(_)),
%                domain_supremum(Dom, n(_)) -> N = N0
%            ;   N #= N0 + 1
%            )
%        ).


/* - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - -
   Weak arc consistent constraint of difference, currently only
   available internally. Candidate for all_different/2 option.

   See Neng-Fa Zhou: "Programming Finite-Domain Constraint Propagators
   in Action Rules", Theory and Practice of Logic Programming, Vol.6,
   No.5, pp 483-508, 2006
- - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - */

weak_arc_all_distinct(Ls) :-
        must_be(list, Ls),
        Orig = original_goal(_, weak_arc_all_distinct(Ls)),
        all_distinct(Ls, [], Orig),
        do_queue.

all_distinct([], _, _).
all_distinct([X|Right], Left, Orig) :-
    %\+ list_contains(Right, X),
    (  nonvar(X)
    -> exclude_fire(Left, Right, X)
    ;  make_propagator(weak_distinct(Left,Right,X,Orig), Prop),
       init_propagator(X, Prop),
       trigger_prop(Prop)
    %  make_propagator(check_distinct(Left,Right,X), Prop2),
    %  init_propagator(X, Prop2),
    %  trigger_prop(Prop2)
    ),
    outof_reducer(Left, Right, X),
    all_distinct(Right, [X|Left], Orig).

exclude_fire(Left, Right, E) :-
        all_neq(Left, E),
        all_neq(Right, E).

exclude_fire_q(Left, Right, E, Q) :-
        all_neq_q(Left,  E, Q),
        all_neq_q(Right, E, Q).


list_contains([X|Xs], Y) :-
        (   X == Y -> true
        ;   list_contains(Xs, Y)
        ).

kill_if_isolated(Left, Right, X, MState) :-
        append(Left, Right, Others),
        fd_get(X, XDom, _),
        (   all_empty_intersection(Others, XDom) -> kill(MState)
        ;   true
        ).

all_empty_intersection([], _).
all_empty_intersection([V|Vs], XDom) :-
        (   fd_get(V, VDom, _) ->
            domains_intersection_(VDom, XDom, []),
            all_empty_intersection(Vs, XDom)
        ;   all_empty_intersection(Vs, XDom)
        ).

outof_reducer(Left, Right, Var) :-
    (  fd_get(Var, Dom, _)
    -> append(Left, Right, Others),
       domain_num_elements(Dom, N),
       num_subsets(Others, Dom, 0, Num, NonSubs),
       (  Num cis_geq N -> false
       ;  Num cis N - 1 -> reduce_from_others(NonSubs, Dom)
       ;  true
       )
    ;  %\+ list_contains(Right, Var),
       %\+ list_contains(Left, Var)
       true
    ).

reduce_from_others([], _).
reduce_from_others([X|Xs], Dom) :-
        (   fd_get(X, XDom, XPs) ->
            domain_subtract(XDom, Dom, NXDom),
            fd_put(X, NXDom, XPs)
        ;   true
        ),
        reduce_from_others(Xs, Dom).

num_subsets([], _Dom, Num, Num, []).
num_subsets([S|Ss], Dom, Num0, Num, NonSubs) :-
        (   fd_get(S, SDom, _) ->
            (   domain_subdomain(Dom, SDom) ->
                Num1 is Num0 + 1,
                num_subsets(Ss, Dom, Num1, Num, NonSubs)
            ;   NonSubs = [S|Rest],
                num_subsets(Ss, Dom, Num0, Num, Rest)
            )
        ;   num_subsets(Ss, Dom, Num0, Num, NonSubs)
        ).

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

%%  serialized(+Starts, +Durations)
%
%   Describes a set of non-overlapping tasks.
%   Starts = [S_1,...,S_n], is a list of variables or integers,
%   Durations = [D_1,...,D_n] is a list of non-negative integers.
%   Constrains Starts and Durations to denote a set of
%   non-overlapping tasks, i.e.: S_i + D_i =< S_j or S_j + D_j =<
%   S_i for all 1 =< i < j =< n. Example:
%
%   ==
%   ?- length(Vs, 3),
%      Vs ins 0..3,
%      serialized(Vs, [1,2,3]),
%      label(Vs).
%   ?- length(Vs, 3), Vs ins 0..3, serialized(Vs, [1,2,3]), label(Vs).

%   Vs = [0, 1, 3] ;
%   Vs = [2, 0, 3] ;
%   false.
%   ==
%
%  @see Dorndorf et al. 2000, "Constraint Propagation Techniques for the
%       Disjunctive Scheduling Problem"

% [SK] One propagator, pserial/3, for all tasks: serial_prune/3
% (library(xclpz)) computes the fixpoint of the pairwise rules of
% pserialized/5 below -- the same pruning, without O(n^2) propagators.
% The pairwise decomposition is used while the flag
% serialized_decomposition/0 holds.
:- dynamic(serialized_decomposition/0).

serialized(Starts, Durations) :-
        must_be(list(integer), Durations),
        pairs_keys_values(SDs, Starts, Durations),
        Orig = original_goal(_, serialized(Starts, Durations)),
        (   serialized_decomposition -> serialize(SDs, Orig)
        ;   maplist(non_negative, Durations),
            maplist(fd_variable, Starts),
            propagator_init_trigger(Starts, pserial(Starts, Durations, Orig))
        ).

non_negative(D) :- D >= 0.

serialize([], _).
serialize([S-D|SDs], Orig) :-
        D >= 0,
        serialize(SDs, S, D, Orig),
        serialize(SDs, Orig).

serialize([], _, _, _).
serialize([S-D|Rest], S0, D0, Orig) :-
        D >= 0,
        propagator_init_trigger([S0,S], pserialized(S,D,S0,D0,Orig)),
        serialize(Rest, S0, D0, Orig).

% consistency check / propagation
% Currently implements 2-b-consistency

% Both fail for an infinite bound, like the original's n(EST) / n(LST);
% serialized/2 compared inf/sup arithmetically otherwise.
earliest_start_time(Start, EST) :-
        (   fd_get(Start, D, _) ->
            domain_infimum(D, EST), integer(EST)
        ;   EST = Start
        ).

latest_start_time(Start, LST) :-
        (   fd_get(Start, D, _) ->
            domain_supremum(D, LST), integer(LST)
        ;   LST = Start
        ).

serialize_lower_upper_q(S_I, D_I, S_J, D_J, MState, Q) :-
    (  nonvar(S_I)
    -> true
    ;  serialize_lower_bound_q(S_I, D_I, S_J, D_J, MState, Q),
       (  nonvar(S_I)
       -> true
       ;  serialize_upper_bound_q(S_I, D_I, S_J, D_J, MState, Q)
       )
    ).

serialize_lower_bound_q(I, D_I, J, D_J, MState, Q) :-
    fd_get(I, DomI, Ps),
    (  domain_infimum(DomI, EST_I), integer(EST_I),
       latest_start_time(J, LST_J),
       EST_I + D_I > LST_J,
       earliest_start_time(J, EST_J)
    -> (  nonvar(J)
       -> kill(MState)
       ;  true
       ),
       EST is EST_J+D_J,
       domain_remove_smaller_than(DomI, EST, DomI1),
       fd_put_q(I, DomI1, Ps, Q)
    ;  true
    ).

serialize_upper_bound_q(I, D_I, J, D_J, MState, Q) :-
    fd_get(I, DomI, Ps),
    (  domain_supremum(DomI, LST_I), integer(LST_I),
       earliest_start_time(J, EST_J),
       EST_J + D_J > LST_I,
       latest_start_time(J, LST_J)
    -> (  nonvar(J)
       -> kill(MState)
       ;  true
       ),
       LST is LST_J-D_I,
       domain_remove_greater_than(DomI, LST, DomI1),
       fd_put_q(I, DomI1, Ps, Q)
    ;  true
    ).

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

%%    element(?N, +Vs, ?V)
%
%     The N-th element of the list of finite domain variables Vs is V.
%     Analogous to nth1/3.

% [SK] maximum(V, Xs), minimum(V, Xs) (as in SICStus): V is the largest
% (smallest) element of the non-empty list Xs.  One propagator,
% pextremum(Kind, V, Xs), triggered by V and the Xs; the pruning is
% extremum_prune/4 (library(xclpz)): V within the bounds the Xs allow and
% among their values, every X at most (at least) V, and the one X that can
% still meet V's domain within it.
maximum(V, Xs) :- extremum(max, V, Xs, maximum(V, Xs)).
minimum(V, Xs) :- extremum(min, V, Xs, minimum(V, Xs)).

extremum(Kind, V, Xs, Goal) :-
        must_be(list, Goal-2, Xs),
        Xs = [_|_],
        maplist(fd_variable, [V|Xs]),
        propagator_init_trigger([V|Xs], pextremum(Kind, V, Xs)).

% [SK] element/3: one propagator, pelement/3, prunes both N and V (see
% run_propagator/3: element_prune/4 in library(xclpz)).  The former
% decomposition -- pelement/3 for V only, plus #I #\= #V #==> #N #\= K for
% every K -- is used while the flag element_decomposition/0 holds:
% ?- assertz(clpz:element_decomposition).
:- dynamic(element_decomposition/0).

element(N, Is, V) :-
        must_be(list, Is),
        length(Is, L),
        N in 1..L,
        (   element_decomposition ->
            element_(Is, 1, N, V),
            propagator_init_trigger([N|Is], pelement(N,Is,V))
        ;   propagator_init_trigger([N,V|Is], pelement(N,Is,V))
        ).

element_domain(V, VD) :-
        (   fd_get(V, VD, _) -> true
        ;   VD = [V-V]
        ).

element_([], _, _, _).
element_([I|Is], N0, N, V) :-
        #I #\= #V #==> #N #\= N0,
        N1 is N0 + 1,
        element_(Is, N1, N, V).

integers_remaining([], _, _, D, D).
integers_remaining([V|Vs], N0, Dom, D0, D) :-
        (   domain_contains(Dom, N0) ->
            element_domain(V, VD),
            domains_union(D0, VD, D1)
        ;   D1 = D0
        ),
        N1 is N0 + 1,
        integers_remaining(Vs, N1, Dom, D1, D).

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

%%    global_cardinality(+Vs, +Pairs)
%
%     Global      Cardinality      constraint.        Equivalent      to
%     global_cardinality(Vs, Pairs, []). Example:
%
%     ==
%     ?- Vs = [_,_,_], global_cardinality(Vs, [1-2,3-_]), label(Vs).
%     Vs = [1, 1, 3] ;
%     Vs = [1, 3, 1] ;
%     Vs = [3, 1, 1].
%     ==

global_cardinality(Xs, Pairs) :- global_cardinality(Xs, Pairs, []).

%%    global_cardinality(+Vs, +Pairs, +Options)
%
%     Global Cardinality constraint. Vs  is  a   list  of  finite domain
%     variables, Pairs is a list  of  Key-Num   pairs,  where  Key is an
%     integer and Num is a finite  domain variable. The constraint holds
%     iff each V in Vs is equal to   some key, and for each Key-Num pair
%     in Pairs, the number of occurrences of   Key in Vs is Num. Options
%     is a list of options. Supported options are:
%
%     * consistency(value)
%     A weaker form of consistency is used.
%
%     * cost(Cost, Matrix)
%     Matrix is a list of rows, one for each variable, in the order
%     they occur in Vs. Each of these rows is a list of integers, one
%     for each key, in the order these keys occur in Pairs. When
%     variable v_i is assigned the value of key k_j, then the
%     associated cost is Matrix_{ij}. Cost is the sum of all costs.

global_cardinality(Xs, Pairs, Options) :-
        must_be(list(list), [Xs,Pairs,Options]),
        maplist(fd_variable, Xs),
        maplist(gcc_pair, Pairs),
        pairs_keys_values(Pairs, Keys, Nums),
        (   sort(Keys, Keys1), same_length(Keys, Keys1) -> true
        ;   domain_error(gcc_unique_key_pairs, Pairs)
        ),
        length(Xs, L),
        Nums ins 0..L,
        list_to_drep(Keys, Drep),
        Xs ins Drep,
        gcc_pairs(Pairs, Xs, Pairs1),
        % pgcc_check must be installed before triggering other
        % propagators
        propagator_init_trigger(Xs, pgcc_check(Xs, Pairs1)),
        propagator_init_trigger(Nums, pgcc_check_single(Xs, Pairs1)),
        (   member(OD, Options), OD == consistency(value) ->
            % the propagators above project to no goal, pgcc does
            propagator_init_trigger(Xs, presidual(global_cardinality(Xs,Pairs,[OD])))
        ;   propagator_init_trigger(Nums, pgcc_single(Xs, Pairs1)),
            propagator_init_trigger(Xs, pgcc(Xs, Pairs, Pairs1))
        ),
        (   member(OC, Options), functor(OC, cost, 2) ->
            OC = cost(Cost, Matrix),
            must_be(list(list(integer)), Matrix),
            maplist(keys_costs(Keys), Xs, Matrix, Costs),
            sum(Costs, #=, Cost)
        ;   true
        ).

keys_costs(Keys, X, Row, C) :-
        element(N, Keys, X),
        element(N, Row, C).

gcc_pair(Pair) :-
        (   Pair = Key-Val ->
            must_be(integer, Key),
            fd_variable(Val)
        ;   domain_error(gcc_pair, Pair)
        ).

/* - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - -
   For each Key-Num0 pair, we introduce an auxiliary variable Num and
   attach the following attributes to it:

   clpz_gcc_num: equal Num0, the user-visible counter variable
   clpz_gcc_vs: the remaining variables in the constraint that can be
   equal Key.
   clpz_gcc_occurred: stores how often Key already occurred in vs.
- - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - */

gcc_pairs([], _, []).
gcc_pairs([Key-Num0|KNs], Vs, [Key-Num|Rest]) :-
        put_atts(Num, clpz_gcc_num(Num0)),
        put_atts(Num, clpz_gcc_vs(Vs)),
        put_atts(Num, clpz_gcc_occurred(0)),
        gcc_pairs(KNs, Vs, Rest).

/* - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - -
    J.-C. Régin: "Generalized Arc Consistency for Global Cardinality
    Constraint", AAAI-96 Portland, OR, USA, pp 209--215, 1996
- - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - */

% [SK] The network, the flows and the strongly connected components are
% gcc_prune/3 (library(xclpz)): it returns the pairs V-Key to remove.  The
% former construction with attributed auxiliary variables (below) is used
% while the flag gcc_global_prolog/0 holds.
:- dynamic(gcc_global_prolog/0).

gcc_global(Vs, KNs) :-
        (   gcc_global_prolog -> gcc_global_pl(Vs, KNs)
        ;   gcc_check(Vs, KNs),
            do_queue,
            % [SK] gcc_global_prune/3: gcc_infos/2 + gcc_prune/3 natively
            gcc_global_prune(Vs, KNs, Rs0),
            (   Rs0 == fallback
            ->  gcc_infos(KNs, Infos),
                gcc_prune(Vs, Infos, Rs)
            ;   Rs = Rs0
            ),
            disable_queue,
            gcc_remove(Rs),
            enable_queue
        ).

% per key still open: k(Key, L, U, KVs), as gcc_arcs/3 computes them
gcc_infos([], []).
gcc_infos([Key-Num0|KNs], Infos) :-
    (  var(Num0),
       get_atts(Num0, clpz_gcc_vs(KVs))
    -> get_atts(Num0, clpz_gcc_num(Num)),
       get_atts(Num0, clpz_gcc_occurred(Occ)),
       (  nonvar(Num)
       -> U is Num - Occ, U = L
       ;  fd_get(Num, _, L0, U0, _),
          integer(L0),
          integer(U0),
          L is L0 - Occ, U is U0 - Occ
       ),
       Infos = [k(Key,L,U,KVs)|Rest]
    ;  Infos = Rest
    ),
    gcc_infos(KNs, Rest).

gcc_remove([]).
gcc_remove([V-Key|Rs]) :- neq_num(V, Key), gcc_remove(Rs).

gcc_global_pl(Vs, KNs) :-
        gcc_check(Vs, KNs),
        % reach fix-point: all elements of clpz_gcc_vs must be variables
        do_queue,
        with_local_attributes(Vs,
              (gcc_arcs(KNs, S, Vals),
               variables_with_num_occurrences(Vs, VNs),
               maplist(target_to_v(T), VNs),
               (  var(S),
                  get_atts(S,edges(Es))
               -> put_atts(S,parent(none)), % Mark S as seen to avoid going back to S.
                  feasible_flow(Es, S, T), % First construct a feasible flow (if any)
                  maximum_flow(S, T),      % only then, maximize it.
                  gcc_consistent(T),
                  scc(Vals, gcc_successors),
                  phrase(gcc_goals(Vals), Gs)
               ;  Gs = [] )), Gs),
        disable_queue,
        maplist(call, Gs),
        enable_queue.

gcc_consistent(T) :-
    var(T),
    get_atts(T,edges(Es)),
    maplist(saturated_arc, Es).

saturated_arc(arc_from(_,U,_,Flow)) :- var(Flow), get_atts(Flow,flow(U)).

gcc_goals([]) --> [].
gcc_goals([Val|Vals]) -->
    { var(Val),
      get_atts(Val,edges(Es)) },
    gcc_edges_goals(Es, Val),
    gcc_goals(Vals).

gcc_edges_goals([], _) --> [].
gcc_edges_goals([E|Es], Val) -->
        gcc_edge_goal(E, Val),
        gcc_edges_goals(Es, Val).

gcc_edge_goal(arc_from(_,_,_,_), _) --> [].
gcc_edge_goal(arc_to(_,_,V,F), Val) -->
    (  { var(F),
         var(V),
         var(Val),
         get_atts(F, flow(0)),
         get_atts(V, lowlink(L1)),
         get_atts(Val, lowlink(L2)),
         L1 =\= L2,
         get_atts(Val, value(Value)) }
    -> [neq_num(V, Value)]
    ;  []
    ).

/* - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - -
   Like in all_distinct/1, first use breadth-first search, then
   construct an augmenting path in reverse.
- - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - */

maximum_flow(S, T) :-
        (   gcc_augmenting_path([[S]], Levels, T) ->
            augmenting_path(S, T, Path),
%            phrase(augmenting_path(S, T), Path), [SK]
            Path = [augment(_,First,_)|Rest],
            path_minimum(Rest, First, Min),
            maplist(gcc_augment(Min), Path),
            clear_parentss(Levels),
%            maplist(maplist(clear_parent), Levels), [SK]
            maximum_flow(S, T)
        ;   true
        ).

feasible_flow([], _, _).
feasible_flow([A|As], S, T) :-
        make_arc_feasible(A, S, T),
        feasible_flow(As, S, T).

make_arc_feasible(A, S, T) :-
    A = arc_to(L,_,V,F),
    var(F),
    get_atts(F, flow(Flow)),
    (  Flow >= L
    -> true
    ;  Diff is L - Flow,
       put_atts(V, parent(S-augment(F,Diff,+))),
       gcc_augmenting_path([[V]], Levels, T),
       augmenting_path(S, T, Path),
%       phrase(augmenting_path(S, T), Path), [SK]
       path_minimum(Path, Diff, Min),
       maplist(gcc_augment(Min), Path),
%       maplist(maplist(clear_parent), Levels),  [SK]
       clear_parentss(Levels),
       make_arc_feasible(A, S, T)
    ).

gcc_augmenting_path(Levels0, Levels, T) :-
        Levels0 = [Vs|_],
        Levels1 = [Tos|Levels0],
        phrase(gcc_reachables(Vs), Tos),
        Tos = [_|_],
        (   member(To, Tos), To == T -> Levels = Levels1
        ;   gcc_augmenting_path(Levels1, Levels, T)
        ).

gcc_reachables([])     --> [].
gcc_reachables([V|Vs]) -->
    { var(V),
      get_atts(V, edges(Es)) },
    gcc_reachables_(Es, V),
    gcc_reachables(Vs).

gcc_reachables_([], _)     --> [].
gcc_reachables_([E|Es], V) -->
        gcc_reachable(E, V),
        gcc_reachables_(Es, V).

gcc_reachable(arc_from(_,_,V,F), P) -->
    (   { \+ (var(V), get_atts(V, parent(_))),
          var(F),
          get_atts(F, flow(Flow)),
          Flow > 0 }
    -> { put_atts(V, parent(P-augment(F,Flow,-))) },
       [V]
    ;  []
    ).
gcc_reachable(arc_to(_L,U,V,F), P) -->
        (   { \+ (var(V), get_atts(V, parent(_))),
              var(F),
              get_atts(F, flow(Flow)),
              Flow < U } ->
            { Diff is U - Flow,
              put_atts(V, parent(P-augment(F,Diff,+))) },
            [V]
        ;   []
        ).


path_minimum([], Min, Min).
path_minimum([augment(_,A,_)|As], Min0, Min) :-
        Min1 is min(Min0,A),
        path_minimum(As, Min1, Min).

gcc_augment(Min, augment(F,_,Sign)) :-
    var(F),
    get_atts(F, flow(Flow0)),
    gcc_flow_(Sign, Flow0, Min, Flow),
    put_atts(F, flow(Flow)).

gcc_flow_(+, F0, A, F) :- F is F0 + A.
gcc_flow_(-, F0, A, F) :- F is F0 - A.

/* - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - -
   Build value network for global cardinality constraint.
- - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - */

gcc_arcs([], _, []).
gcc_arcs([Key-Num0|KNs], S, Vals) :-
    (  var(Num0),
       get_atts(Num0, clpz_gcc_vs(Vs))
    -> get_atts(Num0, clpz_gcc_num(Num)),
       get_atts(Num0, clpz_gcc_occurred(Occ)),
       (  nonvar(Num)
       -> U is Num - Occ, U = L
       ;  fd_get(Num, _, L0, U0, _),
          integer(L0),
          integer(U0),
          L is L0 - Occ, U is U0 - Occ
       ),
       put_atts(Val, value(Key)),
       Vals = [Val|Rest],
       put_atts(F, flow(0)),
       append_edge_to_edges(S, arc_to(L, U, Val, F)),
       put_atts(Val, edges([arc_from(L, U, S, F)])),
       variables_with_num_occurrences(Vs, VNs),
       maplist(val_to_v(Val), VNs)
    ;  Vals = Rest
    ),
    gcc_arcs(KNs, S, Rest).

variables_with_num_occurrences(Vs0, VNs) :-
        include(var, Vs0, Vs1),
        samsort(Vs1, Vs),
        (   Vs == [] -> VNs = []
        ;   Vs = [V|Rest],
            variables_with_num_occurrences(Rest, V, 1, VNs)
        ).

variables_with_num_occurrences([], Prev, Count, [Prev-Count]).
variables_with_num_occurrences([V|Vs], Prev, Count0, VNs) :-
        (   V == Prev ->
            Count1 is Count0 + 1,
            variables_with_num_occurrences(Vs, Prev, Count1, VNs)
        ;   VNs = [Prev-Count0|Rest],
            variables_with_num_occurrences(Vs, V, 1, Rest)
        ).


target_to_v(T, V-Count) :-
        put_atts(F, flow(0)),
        append_edge_to_edges(V, arc_to(0, Count, T, F)),
        append_edge_to_edges(T, arc_from(0, Count, V, F)).

val_to_v(Val, V-Count) :-
        put_atts(F, flow(0)),
        append_edge_to_edges(V, arc_from(0, Count, Val, F)),
        append_edge_to_edges(Val, arc_to(0, Count, V, F)).


gcc_successors(V, Tos) :-
    var(V),
    get_atts(V, edges(Tos0)),
    phrase(gcc_successors_(Tos0), Tos).

gcc_successors_([])     --> [].
gcc_successors_([E|Es]) --> gcc_succ_edge(E), gcc_successors_(Es).

gcc_succ_edge(arc_to(_,U,V,F)) -->
    (  { var(F),
         get_atts(F, flow(Flow)),
         Flow < U }
    -> [V]
    ;  []
    ).
gcc_succ_edge(arc_from(_,_,V,F)) -->
    (  { var(F),
         get_atts(F, flow(Flow)),
         Flow > 0 }
    -> [V]
    ;  []
    ).

/* - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - -
   Simple consistency check, run before global propagation.
   Importantly, it removes all ground values from clpz_gcc_vs.

   The pgcc_check/1 propagator in itself suffices to ensure
   consistency.
- - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - */

% [SK] natively (gcc_next_/8, library(xclpz)) the keys are skipped that
% gcc_check_/1 would leave as they are (the steady state: all).  Vs: the
% variables of the constraint
gcc_check(Vs, Pairs) :-
        disable_queue,
        (  gcc_check_prolog -> gcc_check_(Pairs) ; gcc_check_n(Pairs, Vs) ),
        enable_queue.

gcc_done(Num) :-
        put_atts(Num, -clpz_gcc_vs(_)),
        put_atts(Num, -clpz_gcc_num(_)),
        put_atts(Num, -clpz_gcc_occurred(_)).

:- dynamic(gcc_check_prolog/0).

gcc_check_([]).
gcc_check_([Key-Num0|KNs]) :-
    (  var(Num0),
       get_atts(Num0, clpz_gcc_vs(Vs))
    -> % [SK] gcc_vs_scan/4 (library(xclpz)): vs_key_min_others/5 in
       % one pass; Os == Vs if nothing changed (the attributes stay).
       % The Prolog version while the flag gcc_check_prolog/0 holds.
       (  gcc_check_prolog
       -> vs_key_min_others(Vs, Key, 0, Min, Os)
       ;  gcc_vs_scan(Vs, Key, Min, Os)
       ),
       gcc_check_key(Key, Num0, Vs, Min, Os)
    ;  true
    ),
    gcc_check_(KNs).

% [SK] gcc_next_/8: the next key with work, scanned already (fails: none;
% with fd_native off it fails at once: then gcc_check_/1)
gcc_check_n(Pairs, AllVs) :-
    (  gcc_next_(AllVs, Pairs, Key, Num0, Vs, Min, Os, Rest)
    -> gcc_check_key(Key, Num0, Vs, Min, Os),
       gcc_check_n(Rest, AllVs)
    ;  clpz:fd_native(N, N), N == false
    -> gcc_check_(Pairs)
    ;  true
    ).

gcc_check_key(Key, Num0, Vs, Min, Os) :-
       get_atts(Num0, clpz_gcc_num(Num)),
       get_atts(Num0, clpz_gcc_occurred(Occ0)),
       (  Os == Vs
       -> Occ1 = Occ0
       ;  put_atts(Num0, clpz_gcc_vs(Os)),
          put_atts(Num0, clpz_gcc_occurred(Occ1)),
          Occ1 is Occ0 + Min
       ),
       geq(Num, Occ1),
       % The queue is disabled for efficiency here in any case.
       % If it were enabled, make sure to retain the invariant
       % that gcc_global is never triggered during an
       % inconsistent state (after gcc_done/1 but before all
       % relevant constraints are posted).
       (  Occ1 == Num
       -> all_neq(Os, Key), gcc_done(Num0)
       ;  Os == []
       -> gcc_done(Num0), Num = Occ1
       ;  length(Os, L),
          Max is Occ1 + L,
          geq(Max, Num),
          (  nonvar(Num)
          -> Diff is Num - Occ1
          ;  fd_get(Num, ND, _),
             domain_infimum(ND, NInf),
             integer(NInf),
             Diff is NInf - Occ1
          ),
          L >= Diff,
          (  L =:= Diff
          -> Num is Occ1 + Diff,
             maplist(=(Key), Os),
             gcc_done(Num0)
          ;  true
          )
       ).

vs_key_min_others([], _, Min, Min, []).
vs_key_min_others([V|Vs], Key, Min0, Min, Others) :-
        (   fd_get(V, VD, _) ->
            (   domain_contains(VD, Key) ->
                Others = [V|Rest],
                vs_key_min_others(Vs, Key, Min0, Min, Rest)
            ;   vs_key_min_others(Vs, Key, Min0, Min, Others)
            )
        ;   (   V =:= Key ->
                Min1 is Min0 + 1,
                vs_key_min_others(Vs, Key, Min1, Min, Others)
            ;   vs_key_min_others(Vs, Key, Min0, Min, Others)
            )
        ).

%all_neq(Xs, C) :- maplist(num_neq(C), Xs).

all_neq([], _).
all_neq([X|Xs], C) :-
        neq_num(X, C),
        all_neq(Xs, C).

all_neq_q([], _, _Q).
all_neq_q([X|Xs], C, Q) :-
        neq_num_q(X, C, Q),
        all_neq_q(Xs, C, Q).

all_neq_vm_q([], _, _Q).
all_neq_vm_q([VM|VMs], C, Q) :-
        neq_num_vm_q(VM, C, Q),
        all_neq_vm_q(VMs, C, Q).



%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

%%    circuit(+Vs)
%
%     True iff the list Vs of finite domain variables induces a
%     Hamiltonian circuit. The k-th element of Vs denotes the
%     successor of node k. Node indexing starts with 1. Examples:
%
%     ==
%     ?- length(Vs, _), circuit(Vs), label(Vs).
%     Vs = [] ;
%     Vs = [1] ;
%     Vs = [2, 1] ;
%     Vs = [2, 3, 1] ;
%     Vs = [3, 1, 2] ;
%     Vs = [2, 3, 4, 1] .
%     ==

circuit(Vs) :-
        must_be(list, Vs),
        maplist(fd_variable, Vs),
        (  Vs == []                     % [SK] circuit([]) holds, as in SWI clpfd
        -> true
        ;  Vs = [V]
        -> V = 1
        ;  length(Vs, L),
           Vs ins 1..L,
           neq_index(Vs, 1),
           make_propagator(pcircuit(Vs), Prop),
           distinct_attach(Vs, Prop, []),
           trigger_once(Prop)
        ).

%        must_be(list, Vs),
%        maplist(fd_variable, Vs),
%        length(Vs, L),
%        Vs ins 1..L,
%        (   L =:= 1 -> true
%        ;   neq_index(Vs, 1),
%            make_propagator(pcircuit(Vs), Prop),
%            distinct_attach(Vs, Prop, []),
%            trigger_once(Prop)
%        ).


neq_index([], _).
neq_index([X|Xs], N) :-
        neq_num(X, N),
        N1 is N + 1,
        neq_index(Xs, N1).

/* - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - -
   Necessary condition for existence of a Hamiltonian circuit: The
   graph has a single strongly connected component. If the list is
   ground, the condition is also sufficient.

   Ts are used as temporary variables to attach attributes:

   lowlink, index: used for SCC
   [arc_to(V)]: possible successors
- - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - */

% circuit/1 indexes a term of successor vars via arg/3 (O(1)); the earlier
% experimental library(mutarray) variant is retired as that library is absent.

aux__propagate_circuit(Vs) :-
    same_length(Vs, Ts),
    TsM =.. [f|Ts],                         % was: list_to_mutarray(Ts, TsM) [SK]
    circuit_graph(Vs, TsM, Ts),
    scc_num_eq_1(Ts, circuit_successors).   % scc_num(Ts, circuit_successors, 1).


% [SK] the successor graph must be strongly connected: checked by
% circuit_scc1/1 (library(xclpz)) on the successors' domains.  The former
% check (temporary variables with edges/lowlink/... attributes, scc/2)
% remains as propagate_circuit_pl/1 for testing/clpz_circuit_diff.pl.
propagate_circuit(Vs) :-
    circuit_scc1(Vs).

propagate_circuit_pl(Vs) :-
    (  ( aux__propagate_circuit(Vs) -> false ; true )
    -> false
    ;  true
    ).

%    with_local_attributes([], aux__propagate_circuit(Vs), _).
%%    \+ \+ aux__propagate_circuit(Vs).

%    with_local_attributes([],
%                          ( same_length(Vs, Ts),
%                            list_to_mutarray(Ts, TsM), % [SK]
%                            circuit_graph(Vs, TsM, Ts),
%                            scc_num(Ts, circuit_successors, 1)
%                          ),
%                          _).


circuit_graph([], _, _).
circuit_graph([V|Vs], Ts0, [T|Ts]) :-
    (  nonvar(V)
    -> Ns = [V]
    ;  fd_get(V, Dom, _),
       domain_to_list(Dom, Ns)
    ),
    circuit_edges(Ns, Ts0, Es),     % phrase(circuit_edges(Ns, Ts0), Es), [SK]
    put_atts(T, edges(Es)),
    circuit_graph(Vs, Ts0, Ts).

circuit_edges([], _, []). % --> [].
circuit_edges([N|Ns], Ts, [arc_to(T)|Es]) :- % -->
%    nth1(N, Ts, T),
    % nth1(?N, ?List, ?Element)
    arg(N, Ts, T),          % O(1) index into the f(...) successor term [SK]

%    [arc_to(T)],
    circuit_edges(Ns, Ts, Es).

edges_raw([],[]).
edges_raw([arc_to(X)|Es],[X|Xs]) :-
    edges_raw(Es,Xs).

circuit_successors(V, Tos) :-
    var(V),
    get_atts(V, edges(Tos0)),
    edges_raw(Tos0,Tos).
%,
%    maplist(arg(1), Tos0, Tos),
%    (  Tos1 == Tos -> true ; xxx_sk(Tos0,Tos1,Tos) ).   % [SK] pairs_keys/2?

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

%% cumulative(+Tasks)
%
%  Equivalent to cumulative(Tasks, [limit(1)]).

cumulative(Tasks) :- cumulative(Tasks, [limit(1)]).

%% cumulative(+Tasks, +Options)
%
%  Schedule with a limited resource. Tasks is a list of tasks, each of
%  the form task(S_i, D_i, E_i, C_i, T_i). S_i denotes the start time,
%  D_i the positive duration, E_i the end time, C_i the non-negative
%  resource consumption, and T_i the task identifier. Each of these
%  arguments must be a finite domain variable with bounded domain, or
%  an integer. The constraint holds iff at each time slot during the
%  start and end of each task, the total resource consumption of all
%  tasks running at that time does not exceed the global resource
%  limit. Options is a list of options. Currently, the only supported
%  option is:
%
%    * limit(L)
%      The integer L is the global resource limit. Default is 1.
%
%  For example, given the following predicate that relates three tasks
%  of durations 2 and 3 to a list containing their starting times:
%
%  ==
%  tasks_starts(Tasks, [S1,S2,S3]) :-
%          Tasks = [task(S1,3,_,1,_),
%                   task(S2,2,_,1,_),
%                   task(S3,2,_,1,_)].
%  ==
%
%  We can use cumulative/2 as follows, and obtain a schedule:
%
%  ==
%  ?- tasks_starts(Tasks, Starts), Starts ins 0..10,
%     cumulative(Tasks, [limit(2)]), label(Starts).
%  Tasks = [task(0, 3, 3, 1, _G36), task(0, 2, 2, 1, _G45), ...],
%  Starts = [0, 0, 2] .
%  ==

cumulative(Tasks, Options) :-
        must_be(list(list), [Tasks,Options]),
        (   Options = [] -> L = 1
        ;   Options = [limit(L)] ->
            (   var(L), \+ cumulative_decomposition -> true
            ;   must_be(integer, L)
            )
        ;   domain_error(cumulative_options_empty_or_limit, Options)
        ),
        (   Tasks = [] -> true
        ;   \+ cumulative_decomposition
        ->  (   integer(L) -> fully_elastic_relaxation(Tasks, L) ; true ),
            maplist(task_init, Tasks),
            foldl(task_vars, Tasks, Vs0, []),
            (   var(L) -> Vs = [L|Vs0] ; Vs = Vs0 ),
            propagator_init_trigger(Vs, pcumulative(Tasks, L))
        ;
%            write(c1),nl,
            fully_elastic_relaxation(Tasks, L),
%            write(c2),nl,
            maplist(task_bs, Tasks, Bss),
%            write(c3),nl,
            maplist(arg(1), Tasks, Starts),
%            write(c4),nl,
            maplist(fd_inf, Starts, MinStarts),
%            write(c5),nl,
            maplist(arg(3), Tasks, Ends),
%            write(c6),nl,
            maplist(fd_sup, Ends, MaxEnds),
%            write(c7),nl,
            min_member(Start, MinStarts),
%            write(c8),nl,
            max_member(End, MaxEnds),
%            write(c9),nl,
            resource_limit(Start, End, Tasks, Bss, L)
%            write(c10),nl
        ).

/* - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - -
   [SK] cumulative/2 is one propagator, pcumulative(Tasks, L), filtering
   with the compulsory parts of the tasks (time-table, cumulative_tt/3 in
   library(xclpz)).  It needs no finite horizon: starts, durations and
   ends may have unbounded domains (only D #> 0, E #= S + D, C #>= 0 are
   posted), and the limit L may be a variable (constrained to at least
   the peak of the compulsory parts and each task's minimal consumption).
   The former decomposition (a reified Boolean per task and time slot, a
   sum per time slot; finite domains and an integer limit required) is
   used instead while the flag cumulative_decomposition/0 holds:
   ?- assertz(clpz:cumulative_decomposition).
- - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - */

:- dynamic(cumulative_decomposition/0).

task_init(task(S,D,E,C,_)) :-
        #D #> 0,
        #E #= #S + #D,
        #C #>= 0.

task_vars(task(S,D,E,C,_)) -->
        (  { var(S) } -> [S] ; [] ),
        (  { var(D) } -> [D] ; [] ),
        (  { var(E) } -> [E] ; [] ),
        (  { var(C) } -> [C] ; [] ).

run_propagator(pcumulative(Tasks, L), MState, Q) :-
        maplist(task_bounds, Tasks, Bs),
        fd_inf(L, LL), fd_sup(L, LU),
        cumulative_tt(Bs, LL-LU, Us-NLL),
        (  ground(Tasks), nonvar(L) -> kill(MState) ; true ),
        (  fd_get(L, LD, LL1, LU1, LPs)
        -> update_bounds_q(L, LD, LPs, LL1, LU1, NLL, LU1, Q)
        ;  NLL =< L
        ),
        cumulative_update(Tasks, Us, Q).

task_bounds(task(S,D,E,C,_), b(SL,SU,DL,EL,CL,CU)) :-
        fd_inf(S, SL), fd_sup(S, SU), fd_inf(D, DL), fd_inf(E, EL),
        fd_inf(C, CL), fd_sup(C, CU).

cumulative_update([], [], _).
cumulative_update([task(S,_,_,C,_)|Ts], [u(NSL,NSU,NCU)|Us], Q) :-
        (  fd_get(S, SD, SL, SU, SPs)
        -> update_bounds_q(S, SD, SPs, SL, SU, NSL, NSU, Q)
        ;  NSL cis_leq S, S cis_leq NSU
        ),
        (  fd_get(C, CD, CL, CU, CPs)
        -> update_bounds_q(C, CD, CPs, CL, CU, CL, NCU, Q)
        ;  C cis_leq NCU
        ),
        cumulative_update(Ts, Us, Q).

/* - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - -
   Trivial lower and upper bounds, assuming no gaps and not necessarily
   retaining the rectangular shape of each task.
- - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - */

fully_elastic_relaxation(Tasks, Limit) :-
        maplist(task_duration_consumption, Tasks, Ds, Cs),
        maplist(area, Ds, Cs, As),
        sum(As, #=, #Area),
        #MinTime #= (Area + Limit - 1) // Limit,
        tasks_minstart_maxend(Tasks, MinStart, MaxEnd),
        MaxEnd #>= MinStart + MinTime.

task_duration_consumption(task(_,D,_,C,_), D, C).

area(X, Y, Area) :- #Area #= #X * #Y.

tasks_minstart_maxend(Tasks, Start, End) :-
        maplist(task_start_end, Tasks, [Start0|Starts], [End0|Ends]),
        scanlist(min_, Starts, Start0, Start),
        scanlist(max_, Ends, End0, End).

max_(E, M0, M) :- #M #= max(E, M0).

min_(E, M0, M) :- #M #= min(E, M0).

task_start_end(task(Start,_,End,_,_), #Start, #End).

/* - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - -
   All time slots must respect the resource limit.
- - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - */

resource_limit(T, T, _, _, _) :- !.
resource_limit(T0, T, Tasks, Bss, L) :-
%    write(r1),nl,
        maplist(contribution_at(T0), Tasks, Bss, Cs),
%    write(r2),nl,
        sum(Cs, #=<, L),
%    write(r3),nl,
        T1 is T0 + 1,
%    write(r4),nl,
        resource_limit(T1, T, Tasks, Bss, L).

task_bs(Task, InfStart-Bs) :-
        Task = task(Start,D,End,_,_Id),
        #D #> 0,
        #End #= #Start + #D,
        maplist(finite_domain, [End,Start,D]),
        fd_inf(Start, InfStart),
        fd_sup(End, SupEnd),
        L is SupEnd - InfStart,
        length(Bs, L),
        task_running(Bs, Start, End, InfStart).

task_running([], _, _, _).
task_running([B|Bs], Start, End, T) :-
        ((T #>= Start) #/\ (T #< End)) #<==> #B,
        T1 is T + 1,
        task_running(Bs, Start, End, T1).

contribution_at(T, Task, Offset-Bs, Contribution) :-
%    write(co1),nl,
        Task = task(Start,_,End,C,_),
%    write(co2),nl,
        #C #>= 0,
%    write(co3),nl,
        fd_inf(Start, InfStart),
%    write(co4),nl,
        fd_sup(End, SupEnd),
%    write(co5),nl,
    (   T < InfStart ->
%        write(co5a),nl,
        Contribution = 0
    ;   T >= SupEnd ->
%        write(co5b),nl,
        Contribution = 0
    ; %  write(co5c),nl,
    Index is T - Offset,
            nth0(Index, Bs, B),
            #Contribution #= B*C
        ).
%        write(co6),nl.

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

%% disjoint2(+Rectangles)
%
%  True iff Rectangles are not overlapping. Rectangles is a list of
%  terms of the form F(X_i, W_i, Y_i, H_i), where F is any functor,
%  and the arguments are finite domain variables or integers that
%  denote, respectively, the X coordinate, width, Y coordinate and
%  height of each rectangle.

disjoint2(Rs0) :-
        must_be(list, Rs0),
        maplist(=.., Rs0, Rs),
        non_overlapping(Rs).

non_overlapping([]).
non_overlapping([R|Rs]) :-
        maplist(non_overlapping_(R), Rs),
        non_overlapping(Rs).

non_overlapping_(A, B) :-
        a_not_in_b(A, B),
        a_not_in_b(B, A).

a_not_in_b([_,AX,AW,AY,AH], [_,BX,BW,BY,BH]) :-
        #AX #=< #BX #/\ #BX #< #AX + #AW #==>
                   #AY + #AH #=< #BY #\/ #BY + #BH #=< #AY,
        #AY #=< #BY #/\ #BY #< #AY + #AH #==>
                   #AX + #AW #=< #BX #\/ #BX + #BW #=< #AX.

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

%% automaton(+Vs, +Nodes, +Arcs)
%
%  Describes a list of finite domain variables with a finite
%  automaton. Equivalent to automaton(Vs, _, Vs, Nodes, Arcs,
%  [], [], _), a common use case of automaton/8. In the following
%  example, a list of binary finite domain variables is constrained to
%  contain at least two consecutive ones:
%
%  ==
%  two_consecutive_ones(Vs) :-
%          automaton(Vs, [source(a),sink(c)],
%                    [arc(a,0,a), arc(a,1,b),
%                     arc(b,0,a), arc(b,1,c),
%                     arc(c,0,c), arc(c,1,c)]).
%  ==
%
%  Example query:
%
%  ==
%  ?- length(Vs, 3), two_consecutive_ones(Vs), label(Vs).
%  Vs = [0, 1, 1] ;
%  Vs = [1, 1, 0] ;
%  Vs = [1, 1, 1].
%  ==

automaton(Sigs, Ns, As) :- automaton(_, _, Sigs, Ns, As, [], [], _).


%% automaton(+Sequence, ?Template, +Signature, +Nodes, +Arcs, +Counters, +Initials, ?Finals)
%
%  Describes a list of finite domain variables with a finite
%  automaton. True iff the finite automaton induced by Nodes and Arcs
%  (extended with Counters) accepts Signature. Sequence is a list of
%  terms, all of the same shape. Additional constraints must link
%  Sequence to Signature, if necessary. Nodes is a list of
%  source(Node) and sink(Node) terms. Arcs is a list of
%  arc(Node,Integer,Node) and arc(Node,Integer,Node,Exprs) terms that
%  denote the automaton's transitions. Each node is represented by an
%  arbitrary term. Transitions that are not mentioned go to an
%  implicit failure node. `Exprs` is a list of arithmetic expressions,
%  of the same length as Counters. In each expression, variables
%  occurring in Counters symbolically refer to previous counter
%  values, and variables occurring in Template refer to the current
%  element of Sequence. When a transition containing arithmetic
%  expressions is taken, each counter is updated according to the
%  result of the corresponding expression. When a transition without
%  arithmetic expressions is taken, all counters remain unchanged.
%  Counters is a list of variables. Initials is a list of finite
%  domain variables or integers denoting, in the same order, the
%  initial value of each counter. These values are related to Finals
%  according to the arithmetic expressions of the taken transitions.
%
%  The following example is taken from Beldiceanu, Carlsson, Debruyne
%  and Petit: "Reformulation of Global Constraints Based on
%  Constraints Checkers", Constraints 10(4), pp 339-362 (2005). It
%  relates a sequence of integers and finite domain variables to its
%  number of inflexions, which are switches between strictly ascending
%  and strictly descending subsequences:
%
%  ==
%  sequence_inflexions(Vs, N) :-
%          variables_signature(Vs, Sigs),
%          automaton(Sigs, _, Sigs,
%                    [source(s),sink(i),sink(j),sink(s)],
%                    [arc(s,0,s), arc(s,1,j), arc(s,2,i),
%                     arc(i,0,i), arc(i,1,j,[C+1]), arc(i,2,i),
%                     arc(j,0,j), arc(j,1,j),
%                     arc(j,2,i,[C+1])],
%                    [C], [0], [N]).
%
%  variables_signature([], []).
%  variables_signature([V|Vs], Sigs) :-
%          variables_signature_(Vs, V, Sigs).
%
%  variables_signature_([], _, []).
%  variables_signature_([V|Vs], Prev, [S|Sigs]) :-
%          V #= Prev #<==> S #= 0,
%          Prev #< V #<==> S #= 1,
%          Prev #> V #<==> S #= 2,
%          variables_signature_(Vs, V, Sigs).
%  ==
%
%  Example queries:
%
%  ==
%  ?- sequence_inflexions([1,2,3,3,2,1,3,0], N).
%  N = 3.
%
%  ?- length(Ls, 5), Ls ins 0..1,
%     sequence_inflexions(Ls, 3), label(Ls).
%  Ls = [0, 1, 0, 1, 0] ;
%  Ls = [1, 0, 1, 0, 1].
%  ==

template_var_path(V, Var, []) :- var(V), !, V == Var.
template_var_path(T, Var, [N|Ns]) :-
        nonvar(T),
        functor(T, _, A),
        between(1, A, N),       % arg/3 does not enumerate
        arg(N, T, Arg),
        template_var_path(Arg, Var, Ns).

path_term_variable([], V, V).
path_term_variable([P|Ps], T, V) :-
        arg(P, T, Arg),
        path_term_variable(Ps, Arg, V).

initial_expr(_, []-1).

automaton(Seqs, Template, Sigs, Ns, As0, Cs, Is, Fs) :-
        must_be(list(list), [Sigs,Ns,As0,Cs,Is]),
        (   var(Seqs) ->
            (   monotonic ->
                instantiation_error(Seqs)
            ;   Seqs = Sigs
            )
        ;   must_be(list, Seqs)
        ),
        maplist(monotonic, Cs, CsM),
        maplist(arc_normalized(CsM), As0, As),
        include_args1(sink, Ns, Sinks),
        include_args1(source, Ns, Sources),
        maplist(initial_expr, Cs, Exprs0),
        phrase((arcs_relation(As, Relation),
                nodes_nums(Sinks, SinkNums0),
                nodes_nums(Sources, SourceNums0)),
               [s([]-0, Exprs0)], [s(_,Exprs1)]),
        maplist(expr0_expr, Exprs1, Exprs),
        phrase(transitions(Seqs, Template, Sigs, Start, End, Exprs, Cs, Is, Fs), Tuples),
        list_to_drep(SourceNums0, SourceDrep),
        Start in SourceDrep,
        list_to_drep(SinkNums0, SinkDrep),
        End in SinkDrep,
        tuples_in(Tuples, Relation).

expr0_expr(Es0-_, Es) :-
        pairs_keys(Es0, Es1),
        reverse(Es1, Es).

transitions([], _, [], S, S, _, _, Cs, Cs) --> [].
transitions([Seq|Seqs], Template, [Sig|Sigs], S0, S, Exprs, Counters, Cs0, Cs) -->
        [[S0,Sig,S1|Is]],
        { phrase(exprs_next(Exprs, Is, Cs1), [s(Seq,Template,Counters,Cs0)], _) },
        transitions(Seqs, Template, Sigs, S1, S, Exprs, Counters, Cs1, Cs).

exprs_next([], [], []) --> [].
exprs_next([Es|Ess], [I|Is], [C|Cs]) -->
        exprs_values(Es, Vs),
        { element(I, Vs, C) },
        exprs_next(Ess, Is, Cs).

exprs_values([], []) --> [].
exprs_values([E0|Es], [V|Vs]) -->
        { term_variables(E0, EVs0),
          copy_term_nat(E0, E),
          term_variables(E, EVs),
          #V #= E },
        match_variables(EVs0, EVs),
        exprs_values(Es, Vs).

match_variables([], _) --> [].
match_variables([V0|Vs0], [V|Vs]) -->
        state(s(Seq,Template,Counters,Cs0)),
        { (   template_var_path(Template, V0, Ps) ->
              path_term_variable(Ps, Seq, V)
          ;   template_var_path(Counters, V0, Ps) ->
              path_term_variable(Ps, Cs0, V)
          ;   domain_error(variable_from_template_or_counters, V0)
          ) },
        match_variables(Vs0, Vs).

nodes_nums([], []) --> [].
nodes_nums([Node|Nodes], [Num|Nums]) -->
        node_num(Node, Num),
        nodes_nums(Nodes, Nums).

arcs_relation([], []) --> [].
arcs_relation([arc(S0,L,S1,Es)|As], [[From,L,To|Ns]|Rs]) -->
        node_num(S0, From),
        node_num(S1, To),
        state(s(Nodes, Exprs0), s(Nodes, Exprs)),
        { exprs_nums(Es, Ns, Exprs0, Exprs) },
        arcs_relation(As, Rs).

exprs_nums([], [], [], []).
exprs_nums([E|Es], [N|Ns], [Ex0-C0|Exs0], [Ex-C|Exs]) :-
        (   member(Exp-N, Ex0), Exp == E -> C = C0, Ex = Ex0
        ;   N = C0, C is C0 + 1, Ex = [E-C0|Ex0]
        ),
        exprs_nums(Es, Ns, Exs0, Exs).

node_num(Node, Num) -->
        state(s(Nodes0-C0, Exprs), s(Nodes-C, Exprs)),
        { (   member(N-Num, Nodes0), N == Node -> C = C0, Nodes = Nodes0
          ;   Num = C0, C is C0 + 1, Nodes = [Node-C0|Nodes0]
          )
        }.

include_args1(Goal, Ls0, As) :-
        include(Goal, Ls0, Ls),
        maplist(arg(1), Ls, As).

source(source(_)).

sink(sink(_)).

monotonic(Var, #Var).

arc_normalized(Cs, Arc0, Arc) :- arc_normalized_(Arc0, Cs, Arc).

arc_normalized_(arc(S0,L,S,Cs), _, arc(S0,L,S,Cs)).
arc_normalized_(arc(S0,L,S), Cs, arc(S0,L,S,Cs)).

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

%% zcompare(?Order, ?A, ?B)
%
% Analogous to compare/3, with finite domain variables A and B.
%
% This predicate allows you to make several predicates over integers
% deterministic while preserving their generality and completeness.
% For example:
%
% ==
% n_factorial(N, F) :-
%         zcompare(C, N, 0),
%         n_factorial_(C, N, F).
%
% n_factorial_(=, _, 1).
% n_factorial_(>, N, F) :-
%         F #= F0*N, N1 #= N - 1,
%         n_factorial(N1, F0).
% ==
%
% This version is deterministic if the first argument is instantiated,
% because first argument indexing can distinguish the two different
% clauses:
%
% ==
% ?- n_factorial(30, F).
% F = 265252859812191058636308480000000.
% ==
%
% The predicate can still be used in all directions, including the
% most general query:
%
% ==
% ?- n_factorial(N, F).
% N = 0,
% F = 1 ;
% N = F, F = 1 ;
% N = F, F = 2 .
% ==

zcompare(Order, A, B) :-
    (  nonvar(Order)
    -> zcompare_(Order, A, B)
    ;  integer(A), integer(B)
    -> compare(Order, A, B)
    ;  freeze(Order, zcompare_(Order, A, B)),
       fd_variable(A),
       fd_variable(B),
       propagator_init_trigger([A,B], pzcompare(Order, A, B))
    ).

zcompare_(=, A, B) :- #A #= #B.
zcompare_(<, A, B) :- #A #< #B.
zcompare_(>, A, B) :- #A #> #B.

%% chain(+Relation, +Zs)
%
% Zs form a chain with respect to Relation. Zs is a list of finite
% domain variables that are a chain with respect to the partial order
% Relation, in the order they appear in the list. Relation must be #=,
% #=<, #>=, #< or #>. For example:
%
% ==
% ?- chain(#>=, [X,Y,Z]).
% X#>=Y,
% Y#>=Z.
% ==

chain(Relation, Zs) :-
        must_be(list, Zs),
        maplist(fd_variable, Zs),
        must_be(ground, Relation),
        (   chain_relation(Relation) -> true
        ;   domain_error(chain_relation, Relation)
        ),
        chain_(Zs, Relation).

chain_([], _).
chain_([X|Xs], Relation) :- scanlist(chain(Relation), Xs, X, _).

chain_relation(#=).
chain_relation(#<).
chain_relation(#=<).
chain_relation(#>).
chain_relation(#>=).

chain(Relation, X, Prev, X) :- call(Relation, #Prev, #X).

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
/* - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - -
   Reflection predicates
- - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - */

% as fd_get/3, but X does not become a finite domain variable
fd_peek(X, Dom, Ps) :-
        var(X),
        (   fd_var(X) -> fd_get(X, Dom, Ps)
        ;   default_domain(Dom),
            Ps = fd_props([],[],[])
        ).

%% fd_var(+Var)
%
%  True iff Var is a CLP(Z) variable.

% fd_var/1: library(xclpz)

%% fd_inf(+Var, -Inf)
%
%  Inf is the infimum of the current domain of Var.

fd_inf(X, Inf) :-
        (   fd_peek(X, XD, _) ->
            domain_infimum(XD, Inf0),
            bound_portray(Inf0, Inf)
        ;   must_be(integer, X),
            Inf = X
        ).

%% fd_sup(+Var, -Sup)
%
%  Sup is the supremum of the current domain of Var.

fd_sup(X, Sup) :-
        (   fd_peek(X, XD, _) ->
            domain_supremum(XD, Sup0),
            bound_portray(Sup0, Sup)
        ;   must_be(integer, X),
            Sup = X
        ).

%% fd_size(+Var, -Size)
%
%  Size is the number of elements of the current domain of Var, or the
%  atom *sup* if the domain is unbounded.

fd_size(X, S) :-
        (   fd_peek(X, XD, _) ->
            domain_num_elements(XD, S0),
            bound_portray(S0, S)
        ;   must_be(integer, X),
            S = 1
        ).

%% fd_degree(+Var, -Degree)
%
%  Degree is the number of constraints that are attached to Var (0..n)

fd_degree(Var, Degree) :-
    (  fd_peek(Var, _, Ps),
       Ps = fd_props(Gs,Bs,Os)
    -> append([Gs,Bs,Os], GBOs),
       length(GBOs, Degree)
    ;  Degree = 0
    ).


%% fd_dom(+Var, -Dom)
%
%  Dom is the current domain (see in/2) of Var. This predicate is
%  useful if you want to reason about domains. It is _not_ needed if
%  you only want to display remaining domains; instead, separate your
%  model from the search part and let the toplevel display this
%  information via residual goals.
%
%  For example, to implement a custom labeling strategy, you may need
%  to inspect the current domain of a finite domain variable. With the
%  following code, you can convert a _finite_ domain to a list of
%  integers:
%
%  ==
%  dom_integers(D, Is) :- phrase(dom_integers_(D), Is).
%
%  dom_integers_(I)      --> { integer(I) }, [I].
%  dom_integers_(L..U)   --> { numlist(L, U, Is) }, Is.
%  dom_integers_(D1\/D2) --> dom_integers_(D1), dom_integers_(D2).
%  ==
%
%  Example:
%
%  ==
%  ?- X in 1..5, X #\= 4, fd_dom(X, D), dom_integers(D, Is).
%  D = 1..3\/5,
%  Is = [1,2,3,5],
%  X in 1..3\/5.
%  ==

fd_dom(X, Drep) :-
        (   fd_peek(X, XD, _) ->
            domain_to_drep(XD, Drep)
        ;   must_be(integer, X),
            Drep = X..X
        ).

/* - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - -
   Entailment detection. Subject to change.

   Currently, Goals entail E if posting ({#\ E} U Goals), then
   labeling all variables, fails. E must be reifiable. Examples:

   %?- clpz:goals_entail([X#>2], X #> 3).
   %@ false.

   %?- clpz:goals_entail([X#>1, X#<3], X #= 2).
   %@ true.

   %?- clpz:goals_entail([X#=Y+1], X #= Y+1).
   %@ ERROR: Arguments are not sufficiently instantiated
   %@    Exception: (15) throw(error(instantiation_error, _G2680)) ?

   %?- clpz:goals_entail([[X,Y] ins 0..10, X#=Y+1], X #= Y+1).
   %@ true.

- - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - */

goals_entail(Goals, E) :-
        must_be(list, Goals),
        \+ (   maplist(call, Goals), #\ E,
               term_variables(Goals-E, Vs),
               label(Vs)
           ).

/* - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - -
   Unification hook and constraint projection
- - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - */

verify_attributes(Var, Other, Gs) :-
%    write(verify_attributes),nl,
    % portray_clause(Var = Other),
    (  var(Var),
       get_atts(Var, clpz(Attr))
    -> get_mutable(t(_,Dom-_,Ps,Q),Attr),
       (  nonvar(Other)
       -> (  integer(Other)
          -> true
          ;  type_error(integer, Other)
          ),
          domain_contains(Dom, Other),
          trigger_props(Ps,Q),
          Gs = [do_queue(Q)]

       ;  fd_get(Other, OD, OPs),
          domains_intersection(OD, Dom, Dom1),
          append_propagators(Ps, OPs, Ps1),
          variables_same_queue([Var,Other], Q0),
          fd_put_q(Other,Dom1,Ps1,Q0),
          trigger_props(Ps1,Q0),
          % runs after Var = Other (MI verifies before binding)
          Gs = [refresh_cached_attrs(Ps1), do_queue(Q0)]
       )
    ;  Gs = []
    ).

% Mutable propagators cache the attribute mutable of each variable (V-M
% pairs, prepare_mpropagator/2), all_different/1 caches it in its t(V,M,I)
% triples.  After Var = Other the cached M of Var is stale: binding through it
% (assign_value_vm_q/3, unsafe_assign_value_q/4) checked the wrong domain and
% removed Other's attribute, e.g.  M #= 7 mod A, Z #= A div M, Z #> 5, A = 3
% gave Z = 3.  Re-read the mutables of all propagators of the merged variable.
refresh_cached_attrs(fd_props(Gs,Bs,Os)) :-
    refresh_props(Gs), refresh_props(Bs), refresh_props(Os).

refresh_props([]).
refresh_props([P|Ps]) :- refresh_prop(P), refresh_props(Ps).

refresh_prop(propagatr(MProp,_)) :-
    (  mutable(MProp)
    -> get_mutable(P0, MProp),
       (  refresh_mprop(P0, P) -> update_mutable(P, MProp) ; true )
    ;  MProp = pdifferentNU(_,_,MVars)
    -> get_mutable(Ts0, MVars),
       refresh_triples(Ts0, Ts),
       update_mutable(Ts, MVars)
    ;  true
    ).

refresh_mprop(pplus6(X,_,Y,_,Z,_), pplus6(X,Xm,Y,Ym,Z,Zm)) :-
    vm_state(X, Xm), vm_state(Y, Ym), vm_state(Z, Zm).
refresh_mprop(x_leq_y_plus_c(X-_,Y-_,C), x_leq_y_plus_c(X-Xm,Y-Ym,C)) :-
    vm_state(X, Xm), vm_state(Y, Ym).
refresh_mprop(scalar_product_eq(Cs,VMs0,P), scalar_product_eq(Cs,VMs,P)) :-
    refresh_vms(VMs0, VMs).
refresh_mprop(scalar_product_leq(Cs,VMs0,P), scalar_product_leq(Cs,VMs,P)) :-
    refresh_vms(VMs0, VMs).
refresh_mprop(pdifferent(VMs0,X,O), pdifferent(VMs,X,O)) :-
    refresh_vms(VMs0, VMs).

refresh_vms([], []).
refresh_vms([V-_|VMs0], [V-M|VMs]) :- vm_state(V, M), refresh_vms(VMs0, VMs).

refresh_triples([], []).
refresh_triples([t(V,_,I)|Ts0], [t(V,M,I)|Ts]) :- vm_state(V, M), refresh_triples(Ts0, Ts).

vm_state(V, M) :- ( var(V) -> fd_getD(V, M) ; M = V ).

append_propagators(fd_props(Gs0,Bs0,Os0), fd_props(Gs1,Bs1,Os1), fd_props(Gs,Bs,Os)) :-
    append(Gs0,Gs1,Gs),
    append(Bs0,Bs1,Bs),
    append(Os0,Os1,Os).

bound_portray(N, N) :- integer(N), !.
bound_portray(inf, inf).
bound_portray(sup, sup).

list_to_drep(List, Drep) :-
        list_to_domain(List, Dom),
        domain_to_drep(Dom, Drep).

domain_to_drep(Dom, Drep) :-
%    write(domain_to_drep__1(Dom)),nl,
        domain_intervals(Dom, [A0-B0|Rest]),
%    write(domain_to_drep__2),nl,
        bound_portray(A0, A),
%    write(domain_to_drep__3),nl,
        bound_portray(B0, B),
%    write(domain_to_drep__4),nl,
        (   A == B -> Drep0 = A
        ;   Drep0 = A..B
        ),
%    write(domain_to_drep__5),nl,
        intervals_to_drep(Rest, Drep0, Drep).

intervals_to_drep([], Drep, Drep).
intervals_to_drep([A0-B0|Rest], Drep0, Drep) :-
        bound_portray(A0, A),
        bound_portray(B0, B),
        (   A == B -> D1 = A
        ;   D1 = A..B
        ),
        intervals_to_drep(Rest, Drep0 \/ D1, Drep).

attribute_goals(X) -->
    % { var(X), get_atts(X,clpz(Attr)), format("A: ~w\n", [Attr]) },
    { var(X),
%      write(attribute_goals__0),nl,
      get_atts(X, clpz(Attr)),
%      write(attribute_goals__1(Attr)),nl,
      get_mutable(t(_,Dom-_,fd_props(Gs,Bs,Os),_),Attr),
%      write(attribute_goals__2(Dom,Gs,Bs,Os)),nl,
      append(Gs, Bs, Ps0),
%      write(attribute_goals__3),nl,
      append(Ps0, Os, Ps),
%      write(attribute_goals__4),nl,
      domain_to_drep(Dom, Drep),
      true
%      write(attribute_goals__5),nl
    },
    (   { full_answer } ->
        (   { default_domain(Dom), \+ all_dead_(Ps) } -> []   % , { write(attribute_goals__6a),nl }
        ;   [clpz:(X in Drep)]    % , { write(attribute_goals__6b),nl }
        ),
%       {  write(attribute_goals__7),nl },
        attributes_goals(Ps)
    ;   % [SK] only the domain, as SICStus without clpfd:full_answer
        (   { default_domain(Dom) } -> []
        ;   [clpz:(X in Drep)]
        )
    ).

%%    full_answer
%
%     [SK] Hook, as SICStus' clpfd:full_answer/0, but on by default: while
%     clpz:full_answer succeeds, residual goals (toplevel answers,
%     copy_term/3) show every constraint on a variable; otherwise only
%     its domain (X in Dom), nothing for inf..sup.
%
%     ==
%     ?- retract(clpz:full_answer).      % domains only
%     ?- assertz(clpz:full_answer).      % all constraints again
%     ==

:- dynamic(full_answer/0).

full_answer.

%%    project_attributes(+QueryVars, +AttrVars)
%
%     [SK] Called by the toplevel before it prints an answer.  Without
%     full_answer only the domains of the query variables are shown (as
%     SICStus): the clpz attribute of every other variable is removed
%     (undone on backtracking), so it contributes no X in Dom.

project_attributes(QueryVars, AttrVars) :-
        (   full_answer -> true
        ;   term_variables(QueryVars, QVs),
            project_drop_(AttrVars, QVs)
        ).

project_drop_([], _).
project_drop_([V|Vs], QVs) :-
        (   var(V), \+ project_memberchk_(QVs, V), get_atts(V, clpz(_)) ->
            put_atts(V, -clpz(_))
        ;   true
        ),
        project_drop_(Vs, QVs).

project_memberchk_([Q|Qs], V) :-
        (   Q == V -> true
        ;   project_memberchk_(Qs, V)
        ).

/*
clpz_aux:attribute_goals(_) --> [].

clpz_gcc_vs:attribute_goals(_) --> [].

clpz_gcc_num:attribute_goals(_) --> [].

clpz_gcc_occurred:attribute_goals(_) --> [].

clpz_relation:attribute_goals(_) --> [].
*/

attribute_goal(Var, Goal) :-
%    write(attribute_goal__start),nl,
%    write(attribute_goal(Var,Goal)),nl,
    phrase(attribute_goals(Var), Goals),
%    write(attribute_goal__mid),nl,
    list_goal(Goals, Goal).
%    write(attribute_goal__end),nl.

attributes_goals([]) --> [].
attributes_goals([propagatr(MProp,MState)|As]) -->
    (  { get_mutable(dead,MState) }
    -> []
    ;  { (  mutable(MProp)
         -> get_mutable(Prop,MProp)
         ;  Prop = MProp   % non-mutable propagator [SK]
         ) },
       (  { phrase(attribute_goal_(Prop), Gs) }
       -> { (  monotonic
            -> maplist(unwrap_with(bare_integer), Gs, Gs1)
            ;   maplist(unwrap_with(=), Gs, Gs1)
            ),
            maplist(with_clpz, Gs1, Gs2) },
          list(Gs2)
       ;  [Prop] % possibly user-defined constraint   % [SK] (how) does that work?
       )
    ),
    attributes_goals(As).

/*
    ;  { Prop = MProp,
         Prop = propagatr(P,MState) },
       (  { get_mutable(dead,MState) }
       -> []
       ;  { phrase(attribute_goal_(P), Gs) }
       -> { (  monotonic
            -> maplist(unwrap_with(bare_integer), Gs, Gs1)
            ;   maplist(unwrap_with(=), Gs, Gs1)
            ),
            maplist(with_clpz, Gs1, Gs2) },
          list(Gs2)
       ;  [P] % possibly user-defined constraint   % [SK] (how) does that work?
       )
    ),
    attributes_goals(As).
*/


with_clpz(G, clpz:G).

unwrap_with(_, V, V)           :- var(V), !.
unwrap_with(Goal, #V0, V)      :- !, call(Goal, V0, V).
unwrap_with(Goal, Term0, Term) :-
        Term0 =.. [F|Args0],
        maplist(unwrap_with(Goal), Args0, Args),
        Term =.. [F|Args].

bare_integer(V0, V) :- ( integer(V0) -> V = V0 ; V = #V0 ).

attribute_goal_(presidual(Goal))       --> [Goal].
attribute_goal_(pgeq(A,B))             --> [#A #>= #B].
attribute_goal_(pplus6(X,_,Y,_,Z,_))          --> [#X + #Y #= #Z].
attribute_goal_(pneq(A,B))             --> [#A #\= #B].
attribute_goal_(ptimes(X,Y,Z))         --> [#X * #Y #= #Z].
attribute_goal_(absdiff_neq(X,Y,C))    --> [abs(#X - #Y) #\= C].
attribute_goal_(x_eq_abs_plus_v(X,V))  --> [#X #= abs(#X) + #V].
attribute_goal_(x_neq_y_plus_z(X,Y,Z)) --> [#X #\= #Y + #Z].
attribute_goal_(x_leq_y_plus_c(X-_,Y-_,-1)) --> !, [#Y #> #X].
attribute_goal_(x_leq_y_plus_c(X-_,Y-_,C)) --> [#X #=< #Y + C].
attribute_goal_(ptzdiv(X,Y,Z))         --> [#X // #Y #= #Z].
attribute_goal_(pdiv(X,Y,Z))           --> [#X div #Y #= #Z].
attribute_goal_(prdiv(X,Y,Z))          --> [#X / #Y #= #Z].
attribute_goal_(pexp(X,Y,Z))           --> [#X ^ #Y #= #Z].
attribute_goal_(pabs(X,Y))             --> [#Y #= abs(#X)].
attribute_goal_(pmod(X,M,K))           --> [#X mod #M #= #K].
attribute_goal_(prem(X,Y,Z))           --> [#X rem #Y #= #Z].
attribute_goal_(pmax(X,Y,Z))           --> [#Z #= max(#X,#Y)].
attribute_goal_(pmin(X,Y,Z))           --> [#Z #= min(#X,#Y)].
attribute_goal_(scalar_product_neq(Cs,Vs,C)) -->
        [Left #\= Right],
        { scalar_product_left_right([-1|Cs], [C|Vs], Left, Right) }.
attribute_goal_(scalar_product_eq(Cs,VMs,C)) -->
    { pairs_keys(VMs,Vs) },
    [Left #= Right],
    { scalar_product_left_right([-1|Cs], [C|Vs], Left, Right) }.
attribute_goal_(scalar_product_leq(Cs,VMs,C)) -->
        { pairs_keys(VMs,Vs) },
        [Left #=< Right],
        { scalar_product_left_right([-1|Cs], [C|Vs], Left, Right) }.
attribute_goal_(pdifferent(_,_,O))      --> original_goal(O).
attribute_goal_(pdifferentNU(_,_,MVars)) -->
    (  { get_mutable(Vars,MVars),
         maplist(triple_to_var,Vars,Vs),
         Vs \= [_] }
    -> [all_different(Vs)]
    ;  []
    ).
attribute_goal_(weak_distinct(_,_,_,O)) --> original_goal(O).
attribute_goal_(pdistinct(Vs))          --> [all_distinct(Vs)].
attribute_goal_(pnvalue(N, Vs))         --> [nvalue(N, Vs)].
attribute_goal_(pexclude(_,_,_))        --> [].
attribute_goal_(pelement(N,Is,V))       --> [element(N, Is, V)].
attribute_goal_(pextremum(max,V,Xs))    --> [maximum(V, Xs)].
attribute_goal_(pextremum(min,V,Xs))    --> [minimum(V, Xs)].
attribute_goal_(pgcc(Vs, Pairs, _))     --> [global_cardinality(Vs, Pairs)].
attribute_goal_(pgcc_single(_,_))       --> [].
attribute_goal_(pgcc_check_single(_,_)) --> [].
attribute_goal_(pgcc_check(_,_))        --> [].
attribute_goal_(pcircuit(Vs))           --> [circuit(Vs)].
attribute_goal_(pcumulative(Ts,L))      --> [cumulative(Ts,[limit(L)])].
attribute_goal_(pserialized(_,_,_,_,O)) --> original_goal(O).
attribute_goal_(pserial(_,_,O))         --> original_goal(O).
attribute_goal_(rel_tuple(R, Tuple)) -->
        { var(R), get_atts(R,clpz_relation(Rel)) },
        [tuples_in([Tuple], Rel)].
attribute_goal_(pzcompare(O,A,B)) --> [zcompare(O,A,B)].
% reified constraints
attribute_goal_(reified_in(V, D, B)) -->
        [V in Drep #<==> #B],
        { domain_to_drep(D, Drep) }.
attribute_goal_(reified_tuple_in(Tuple, R, B)) -->
        { var(R), get_atts(R,clpz_relation(Rel)) },
        [tuples_in([Tuple], Rel) #<==> #B].
attribute_goal_(kill_reified_tuples(_,_,_)) --> [].
attribute_goal_(tuples_not_in(_,_,_)) --> [].
attribute_goal_(reified_fd(V,B)) --> [finite_domain(V) #<==> #B].
attribute_goal_(pskeleton(X,Y,D,_,Z,F)) -->
        { Prop =.. [F,X,Y,Z],
          phrase(attribute_goal_(Prop), Goals), list_goal(Goals, Goal) },
        [#D #= 1 #==> Goal, #Y #\= 0 #==> #D #= 1].
attribute_goal_(preified_exp(X,Y,D,_,Z)) -->
        [#D #= 1 #==> #X ^ #Y #= #Z, (#Y #>= 0 #\/ #X #= 1 #\/ #X #= -1) #<==> #D].
attribute_goal_(reified_neq(DX,X,DY,Y,_,B)) -->
        conjunction(DX, DY, #X #\= #Y, B).
attribute_goal_(reified_eq(DX,X,DY,Y,_,B))  -->
        conjunction(DX, DY, #X #= #Y, B).
attribute_goal_(reified_geq(DX,X,DY,Y,_,B)) -->
        conjunction(DX, DY, #X #>= #Y, B).
attribute_goal_(reified_and(X,_,Y,_,B))     --> [#X #/\ #Y #<==> #B].
attribute_goal_(reified_or(X, _, Y, _, B))  --> [#X #\/ #Y #<==> #B].
attribute_goal_(reified_not(X, Y))          --> [#\ #X #<==> #Y].
attribute_goal_(preified_slash(X, Y, D, R)) -->         % D: Y divides X
        [#D #= 1 #==> #X/ #Y #= #R, #X mod #Y #= 0 #<==> #D].
attribute_goal_(pimpl(X, Y, _))             --> [#X #==> #Y].
attribute_goal_(pfunction(Op, A, B, R)) -->
        { Expr =.. [Op,#A,#B] },
        [#R #= Expr].
attribute_goal_(pfunction(Op, A, R)) -->
        { Expr =.. [Op,#A] },
        [#R #= Expr].
attribute_goal_(pfunction_from(Op, Min, A, D, R)) -->
        { Expr =.. [Op,#A] },
        [#D #= 1 #==> #R #= Expr, #A #>= Min #<==> #D].

conjunction(A, B, G, D) -->
        (   { A == 1, B == 1 } -> [G #<==> #D]
        ;   { A == 1 } -> [(#B #/\ G) #<==> #D]
        ;   { B == 1 } -> [(#A #/\ G) #<==> #D]
        ;   [(#A #/\ #B #/\ G) #<==> #D]
        ).

original_goal(original_goal(State, Goal)) -->
        (   { var(State) } ->
%            { State = processed },
            [Goal]
        ;   []
        ).

/* - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - -
   Projection of scalar product.
- - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - */

neg_coeff0(Coeff-_) :- Coeff < 0.

pos_coeff0(Coeff-_) :- Coeff > 0.

scalar_product_left_right(Cs, Vs, Left, Right) :-
%    write(scalar_product_left_right(Cs, Vs, Left, Right)),nl,
        pairs_keys_values(Pairs0, Cs, Vs),
%        partition(ground, Pairs0, Grounds, Pairs),
        include(ground, Pairs0, Grounds),
        exclude(ground, Pairs0, Pairs),
        maplist(pair_product, Grounds, Prods),
        sumlist(Prods, Const),
        NConst is -Const,
        include(neg_coeff0, Pairs, Negatives),
        include(pos_coeff0, Pairs, Positives),
%        partition(compare_coeff0, Pairs, Negatives, _, Positives),
        maplist(negate_coeff, Negatives, Rights),
        scalar_plusterm(Rights, Right0),
        scalar_plusterm(Positives, Left0),
        (   Const =:= 0 -> Left = Left0,       Right = Right0
        ;   Right0 == 0 -> Left = Left0,       Right = NConst
        ;   Left0  == 0 -> Left = Const,       Right = Right0
        ;   Const   < 0 -> Left = Left0,       Right = Right0+NConst
        ;                  Left = Left0+Const, Right = Right0
        ).

negate_coeff(A0-B, A-B) :- A is -A0.

pair_product(A-B, Prod) :- Prod is A*B.

%compare_coeff0(Coeff-_, Compare) :- compare(Compare, Coeff, 0).

scalar_plusterm([], 0).
scalar_plusterm([CV|CVs], T) :-
        coeff_var_term(CV, T0),
        scanlist(plusterm_, CVs, T0, T).

plusterm_(CV, T0, T0+T) :- coeff_var_term(CV, T).

coeff_var_term(C-V, T) :- ( C =:= 1 -> T = #V ; T = C * #V ).


:- use_module(library(pairs)).
vars_reordered_by_dom_size(Vs0,Vs) :-
    map_values_to_pairs(fd_size, Vs0, Ps0),
    keysort(Ps0,Ps1),
    pairs_to_values(Ps1,Vs).


/* - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - -
   Generated predicates
- - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - */

clause_straightened((A:-B0),  (A:-B))  :- !, goal_straightened(B0, B).
clause_straightened((A-->B0), (A-->B)) :- !, goal_straightened(B0, B).
clause_straightened(C, C).

list_to_goalCommas([], true).
list_to_goalCommas([G0], G) :- !, G = G0.
list_to_goalCommas([G|Gs], (G,R)) :- list_to_goalCommas(Gs, R).

goalCommas_to_list((A,B)) --> !, goalCommas_to_list(A), goalCommas_to_list(B).
goalCommas_to_list(true)  --> !, [].
goalCommas_to_list(G)     --> [G].

goal_straightened(G0,G) :-
    var(G0),
    !,
    G = call(G0).
goal_straightened(\+ G0, \+ G) :-
    !,
    goal_straightened(G0,G).
goal_straightened((G0,G1),G) :-
    !,
    phrase(goalCommas_to_list((G0,G1)),G2),
    list_to_goalCommas(G2,G).
goal_straightened((A0;B0),(A;B)) :-
    !,
    goal_straightened(A0,A),
    goal_straightened(B0,B).
goal_straightened((A0->B0),(A->B)) :-
    !,
    goal_straightened(A0,A),
    goal_straightened(B0,B).
goal_straightened(G, G).

%%%

generated_clauses(SCs) :-
        make_parse_clpz(Cs1),
        make_parse_reified(Cs2),
        make_matches(Cs3),
        append([Cs1,Cs2,Cs3], Cs),
	maplist(clause_straightened,Cs,SCs).


% The generated clauses are made at load time, in memory: term_expansion/2
% replaces the fact make_generated_clauses by them (as in Scryer).
% For now they are also written to $TMPDIR/mi_prolog_clpz_generated.pl
% (/tmp without TMPDIR), to look at them; that file is not read.  A
% failure to write it does not stop loading.
:- generated_clauses(Cs),
   ( environ('TMPDIR', D) -> true ; D = '/tmp' ),
   atom_concat(D, '/mi_prolog_clpz_generated.pl', F),
   catch(( open(F,write,S),
           maplist(portray_clause(S),Cs),
           close(S) ), _, true).

term_expansion(make_generated_clauses, Cs) :- generated_clauses(Cs).

make_generated_clauses.
