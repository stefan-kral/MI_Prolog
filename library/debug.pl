/** Declarative debugging (from Scryer Prolog, src/lib/debug.pl).

  This library provides three predicates with associated operators.
  The operators can be placed in front of goals to debug Prolog
  programs.

  Of these predicates, the most frequently used is `(*)/1`, with
  associated prefix operator `*` (star). Placing `*` in front of a
  goal means to _generalize away_ the goal. `* Goal` acts as if `Goal`
  did not appear at all in the source code. It is declaratively
  equivalent to _commenting out_ the goal, and easier to write,
  because `*` can also be placed in front of the last goal in a clause
  without any additional changes.

  Source: [https://stackoverflow.com/a/30791637](https://stackoverflow.com/a/30791637)

  Scryer Prolog is BSD-3-Clause licensed (Copyright (c) 2016, Mark
  Thom); see https://github.com/mthom/scryer-prolog/blob/master/LICENSE.
  MI: portray_clause/1 is a built-in (Scryer: library(format)).
*/

:- module(debug, [
    op(900, fx, $),
    op(900, fx, $-),
    op(950, fy, *),
    (*)/1,
    ($)/1,
    ($-)/1
]).

:- meta_predicate(*(0)).
:- meta_predicate($(0)).
:- meta_predicate($-(0)).

%% $-(Goal)
%
%  Portray exceptions thrown by Goal.

$-(G_0) :-
   catch(G_0, Ex, ( portray_clause(exception:Ex:G_0), throw(Ex) ) ).

%% $(Goal)
%
%  Provide a _trace_ for calls of Goal.

% $(G_0) :-
%    portray_clause(call:G_0),
%    $-G_0,
%    portray_clause(exit:G_0).

$(G_0) :-
   (  portray_clause(call:G_0)
   ;  portray_clause(fail:G_0), fail
   ),
   catch(setup_call_cleanup(true, G_0, Det = true),
         Ex,
         ( portray_clause(exception:Ex:G_0), throw(Ex) )),
   (  Det == true
   -> !
   ;  true
   ;  portray_clause(redo:G_0), fail
   ),
   portray_clause(exit:G_0).


%% *(Goal)
%
%  Generalize away Goal.

*(_).
