:- module(domain, [domain/2]).

:- use_module(library(atts)).
:- use_module(library(lists)).

:- attribute dom/1.

verify_attributes(Var, Other, Goals) :-
%    write(domain__verify_atts),nl,
   (  get_atts(Var, dom(Da))          % are we involved?
   -> (  var(Other)                    % must be attributed then
      -> (  get_atts(Other, dom(Db))  %   has a domain?
         -> findall(I,(member(I,Da),member(I,Db)),Dc), %ord_intersection(Da, Db, Dc),
            Dc = [El|Els],              % at least one element
            (  Els = []             % exactly one element
            -> put_atts(Other,-dom(_)),
               Goals = [Other=El]      % implied binding
            ;  Goals = [],
               put_atts(Other, dom(Dc))% rescue intersection
            )
         ;  Goals = [],
            put_atts(Other, dom(Da))    % rescue the domain
         )
      ;  Goals = [],
         memberchk(Other,Da) % ord_intersect([Other], Da)     % value in domain?
      )
   ;  Goals = []
   ).
%verify_attributes(_, _, []).                % unification triggered
                                            % because of attributes
                                            % in other modules

attribute_goal(Var, domain(Var,Dom)) :-     % interpretation as goal
        get_atts(Var, dom(Dom)).

domain(X, Dom) :-
        var(Dom), !,
        get_atts(X, dom(Dom)).
domain(X, List) :-
        sort(List,Set), % list_to_ord_set(List, Set),
        Set = [El|Els],                     % at least one element
        (   Els = [] ->                     % exactly one element
            X = El                          % implied binding
        ;   put_atts(Fresh, dom(Set)),
            X = Fresh                       % may call
                                            % verify_attributes/3
        ).
