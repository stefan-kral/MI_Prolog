:- module(myfreeze, [myfreeze/2]).   % -*- prolog -*-

:- use_module(library(atts)).
%    ,[get_atts/2,put_atts/2]).

%:- meta_predicate myfreeze(*, 0).

:- attribute frozen/1.

verify_attributes(Var, Other, Goals) :-
    (  get_atts(Var, frozen(Fa))
    -> (   var(Other) ->                        % must be attributed then
           (  get_atts(Other, frozen(Fb))      % has a pending goal?
           -> Att = (Fa,Fb)
           ;  Att = Fa
           ),
           put_atts(Other,frozen(Att)),
           Goals = []
       ;   Goals = [Fa]                         % wake our frozen goal
       )
    ;  Goals = []
    ).

/*
verify_attributes(Var, Other, Goals) :-
    (  get_atts(Var, frozen(Fa))
    -> (   var(Other) ->                        % must be attributed then
           (   get_atts(Other, frozen(Fb))      % has a pending goal?
           ->
               put_atts(Other, frozen((Fa,Fb)))    % rescue conjunction
           ;   put_atts(Other, frozen(Fa)), true   % rescue the pending goal
           ), %                             ^^^^
           %                                 ||
           %                                 ++--------- why do we need THIS?!?!
           %
           %                                 (some error in compile_det? or in if-then-else?)
           Goals = []
       ;   Goals = [Fa]                         % wake our frozen goal
       )
    ;  Goals = []
    ).
*/
/*
verify_attributes(Var, Other, Goals) :-
    (  get_atts(Var, frozen(Fa))
    -> (   var(Other) ->                        % must be attributed then
           (  get_atts(Other, frozen(Fb))      % has a pending goal?
           -> Att = (Fa,Fb)
           ;  Att = Fa
           ),
           put_atts(Other,frozen(Att)),
           Goals = []
       ;   Goals = [Fa]                         % wake our frozen goal
       )
    ;  Goals = []
    ).
*/
/* YOY!

verify_attributes(Var, Other, Goals) :-
    (  get_atts(Var, frozen(Fa))
    -> (   var(Other) ->                        % must be attributed then
           (   get_atts(Other, frozen(Fb))      % has a pending goal?
           ->
               put_atts(Other, frozen((Fa,Fb)))    % rescue conjunction
           ;   put_atts(Other, frozen(Fa)), true   % rescue the pending goal
           ), %                             ^^^^
           %                                 ||
           %                                 ++--------- why do we need THIS?!?!
           %
           %                                 (some error in compile_det? or in if-then-else?)
           Goals = []
       ;   Goals = [Fa]                         % wake our frozen goal
       )
    ;  Goals = []
    ).
*/
    /*
verify_attributes(Var, Other, Goals) :-
       get_atts(Var, frozen(Fa)), !,            % are we involved?
       (   var(Other) ->                        % must be attributed then
           (   get_atts(Other, frozen(Fb))      % has a pending goal?
           ->
               put_atts(Other, frozen((Fa,Fb))) % rescue conjunction
           ;   put_atts(Other, frozen(Fa))      % rescue the pending goal
           ),
           Goals = []
       ;   Goals = [Fa]                         % wake our frozen goal
       ).
verify_attributes(_, _, []).
*/
attribute_goal(Var, myfreeze(Var,Goal)) :- % interpretation as goal
       get_atts(Var, frozen(Goal)).

myfreeze(X, Goal) :-
       put_atts(Fresh, frozen(Goal)),
       Fresh = X.
