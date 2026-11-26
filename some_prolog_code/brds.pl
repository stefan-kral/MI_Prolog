:- module(brds,[brds/2, point_neighbor/2, path/4, bipath/4, dif/2, list_nonmember/2, non_member/2, country_borders/2]).  % -*- prolog -*-


brds(afghanistan,china).
brds(afghanistan,iran).
brds(afghanistan,pakistan).
brds(afghanistan,soviet_union).
brds(albania,greece).
brds(albania,yugoslavia).
brds(algeria,libya).
brds(algeria,mali).
brds(algeria,mauritania).
brds(algeria,morocco).
brds(algeria,niger).
brds(algeria,tunisia).
brds(andorra,france).
brds(andorra,spain).
brds(angola,congo).
brds(angola,south_africa).
brds(angola,zaire).
brds(angola,zambia).
brds(austria,czechoslovakia).
brds(austria,hungary).
brds(austria,italy).
brds(austria,liechtenstein).
brds(austria,switzerland).
brds(austria,west_germany).
brds(austria,yugoslavia).
brds(bangladesh,burma).
brds(bangladesh,india).
brds(belgium,france).
brds(belgium,luxembourg).
brds(belgium,netherlands).
brds(belgium,west_germany).
brds(bhutan,china).
brds(bhutan,india).
brds(botswana,south_africa).
brds(botswana,zimbabwe).
brds(bulgaria,greece).
brds(bulgaria,romania).
brds(bulgaria,turkey).
brds(bulgaria,yugoslavia).
brds(burma,bangladesh).
brds(burma,china).
brds(burma,india).
brds(burma,laos).
brds(burma,thailand).
brds(burundi,rwanda).
brds(burundi,tanzania).
brds(burundi,zaire).
brds(cambodia,laos).
brds(cambodia,thailand).
brds(cambodia,vietnam).
brds(cameroon,central_african_republic).
brds(cameroon,chad).
brds(cameroon,congo).
brds(cameroon,equatorial_guinea).
brds(cameroon,gabon).
brds(cameroon,nigeria).
brds(central_african_republic,cameroon).
brds(central_african_republic,chad).
brds(central_african_republic,congo).
brds(central_african_republic,sudan).
brds(central_african_republic,zaire).
brds(chad,cameroon).
brds(chad,central_african_republic).
brds(chad,libya).
brds(chad,niger).
brds(chad,nigeria).
brds(chad,sudan).
brds(china,afghanistan).
brds(china,bhutan).
brds(china,burma).
brds(china,india).
brds(china,laos).
brds(china,mongolia).
brds(china,nepal).
brds(china,north_korea).
brds(china,pakistan).
brds(china,soviet_union).
brds(china,vietnam).
brds(congo,angola).
brds(congo,cameroon).
brds(congo,central_african_republic).
brds(congo,gabon).
brds(congo,zaire).
brds(czechoslovakia,austria).
brds(czechoslovakia,east_germany).
brds(czechoslovakia,hungary).
brds(czechoslovakia,poland).
brds(czechoslovakia,soviet_union).
brds(czechoslovakia,west_germany).
brds(dahomey,niger).
brds(dahomey,nigeria).
brds(dahomey,togo).
brds(dahomey,upper_volta).
brds(denmark,west_germany).
brds(djibouti,ethiopia).
brds(djibouti,somalia).
brds(east_germany,czechoslovakia).
brds(east_germany,poland).
brds(east_germany,west_germany).
brds(egypt,israel).
brds(egypt,libya).
brds(egypt,sudan).
brds(equatorial_guinea,cameroon).
brds(equatorial_guinea,gabon).
brds(ethiopia,djibouti).
brds(ethiopia,kenya).
brds(ethiopia,somalia).
brds(ethiopia,sudan).
brds(finland,norway).
brds(finland,soviet_union).
brds(finland,sweden).
brds(france,andorra).
brds(france,belgium).
brds(france,italy).
brds(france,luxembourg).
brds(france,monaco).
brds(france,spain).
brds(france,switzerland).
brds(france,west_germany).
brds(gabon,cameroon).
brds(gabon,congo).
brds(gabon,equatorial_guinea).
brds(gambia,senegal).
brds(ghana,ivory_coast).
brds(ghana,togo).
brds(ghana,upper_volta).
brds(greece,albania).
brds(greece,bulgaria).
brds(greece,turkey).
brds(greece,yugoslavia).
brds(guinea,guinea_bissau).
brds(guinea,ivory_coast).
brds(guinea,liberia).
brds(guinea,mali).
brds(guinea,senegal).
brds(guinea,sierra_leone).
brds(guinea_bissau,guinea).
brds(guinea_bissau,senegal).
brds(hungary,austria).
brds(hungary,czechoslovakia).
brds(hungary,romania).
brds(hungary,soviet_union).
brds(hungary,yugoslavia).
brds(india,bangladesh).
brds(india,bhutan).
brds(india,burma).
brds(india,china).
brds(india,nepal).
brds(india,pakistan).
brds(indonesia,malaysia).
brds(indonesia,papua_new_guinea).
brds(iran,afghanistan).
brds(iran,iraq).
brds(iran,pakistan).
brds(iran,soviet_union).
brds(iran,turkey).
brds(iraq,iran).
brds(iraq,jordan).
brds(iraq,kuwait).
brds(iraq,saudi_arabia).
brds(iraq,syria).
brds(iraq,turkey).
brds(israel,egypt).
brds(israel,jordan).
brds(israel,lebanon).
brds(israel,syria).
brds(italy,austria).
brds(italy,france).
brds(italy,san_marino).
brds(italy,switzerland).
brds(italy,yugoslavia).
brds(ivory_coast,ghana).
brds(ivory_coast,guinea).
brds(ivory_coast,liberia).
brds(ivory_coast,mali).
brds(ivory_coast,upper_volta).
brds(jordan,iraq).
brds(jordan,israel).
brds(jordan,saudi_arabia).
brds(jordan,syria).
brds(kenya,ethiopia).
brds(kenya,somalia).
brds(kenya,sudan).
brds(kenya,tanzania).
brds(kenya,uganda).
brds(kuwait,iraq).
brds(kuwait,saudi_arabia).
brds(laos,burma).
brds(laos,cambodia).
brds(laos,china).
brds(laos,thailand).
brds(laos,vietnam).
brds(lebanon,israel).
brds(lebanon,syria).
brds(lesotho,south_africa).
brds(liberia,ivory_coast).
brds(liberia,guinea).
brds(liberia,sierra_leone).
brds(libya,algeria).
brds(libya,chad).
brds(libya,egypt).
brds(libya,niger).
brds(libya,sudan).
brds(libya,tunisia).
brds(liechtenstein,austria).
brds(liechtenstein,switzerland).
brds(luxembourg,belgium).
brds(luxembourg,france).
brds(luxembourg,west_germany).
brds(malawi,mozambique).
brds(malawi,tanzania).
brds(malawi,zambia).
brds(malaysia,indonesia).
brds(malaysia,singapore).
brds(malaysia,thailand).
brds(mali,algeria).
brds(mali,guinea).
brds(mali,ivory_coast).
brds(mali,mauritania).
brds(mali,niger).
brds(mali,senegal).
brds(mali,upper_volta).
brds(mauritania,algeria).
brds(mauritania,mali).
brds(mauritania,morocco).
brds(mauritania,senegal).
brds(monaco,france).
brds(mongolia,china).
brds(mongolia,soviet_union).
brds(morocco,algeria).
brds(morocco,mauritania).
brds(mozambique,malawi).
brds(mozambique,south_africa).
brds(mozambique,swaziland).
brds(mozambique,tanzania).
brds(mozambique,zambia).
brds(mozambique,zimbabwe).
brds(nepal,china).
brds(nepal,india).
brds(netherlands,belgium).
brds(netherlands,west_germany).
brds(niger,algeria).
brds(niger,chad).
brds(niger,dahomey).
brds(niger,libya).
brds(niger,mali).
brds(niger,nigeria).
brds(niger,upper_volta).
brds(nigeria,cameroon).
brds(nigeria,chad).
brds(nigeria,dahomey).
brds(nigeria,niger).
brds(north_korea,china).
brds(north_korea,south_korea).
brds(north_korea,soviet_union).
brds(norway,finland).
brds(norway,sweden).
brds(norway,soviet_union).
brds(oman,saudi_arabia).
brds(oman,united_arab_emirates).
brds(oman,south_yemen).
brds(pakistan,afghanistan).
brds(pakistan,china).
brds(pakistan,india).
brds(pakistan,iran).
brds(papua_new_guinea,indonesia).
brds(poland,czechoslovakia).
brds(poland,east_germany).
brds(poland,soviet_union).
brds(portugal,spain).
brds(qatar,saudi_arabia).
brds(qatar,united_arab_emirates).
brds(romania,bulgaria).
brds(romania,hungary).
brds(romania,soviet_union).
brds(romania,yugoslavia).
brds(rwanda,burundi).
brds(rwanda,tanzania).
brds(rwanda,uganda).
brds(rwanda,zaire).
brds(san_marino,italy).
brds(saudi_arabia,iraq).
brds(saudi_arabia,jordan).
brds(saudi_arabia,kuwait).
brds(saudi_arabia,oman).
brds(saudi_arabia,qatar).
brds(saudi_arabia,south_yemen).
brds(saudi_arabia,united_arab_emirates).
brds(saudi_arabia,yemen).
brds(senegal,gambia).
brds(senegal,guinea).
brds(senegal,guinea_bissau).
brds(senegal,mali).
brds(senegal,mauritania).
brds(sierra_leone,guinea).
brds(sierra_leone,liberia).
brds(singapore,malaysia).
brds(somalia,djibouti).
brds(somalia,ethiopia).
brds(somalia,kenya).
brds(south_africa,angola).
brds(south_africa,botswana).
brds(south_africa,lesotho).
brds(south_africa,mozambique).
brds(south_africa,swaziland).
brds(south_africa,zambia).
brds(south_africa,zimbabwe).
brds(south_korea,north_korea).
brds(south_yemen,oman).
brds(south_yemen,saudi_arabia).
brds(south_yemen,yemen).
brds(soviet_union,afghanistan).
brds(soviet_union,china).
brds(soviet_union,czechoslovakia).
brds(soviet_union,finland).
brds(soviet_union,hungary).
brds(soviet_union,iran).
brds(soviet_union,mongolia).
brds(soviet_union,north_korea).
brds(soviet_union,norway).
brds(soviet_union,poland).
brds(soviet_union,romania).
brds(soviet_union,turkey).
brds(spain,andorra).
brds(spain,france).
brds(spain,portugal).
brds(sudan,chad).
brds(sudan,central_african_republic).
brds(sudan,egypt).
brds(sudan,ethiopia).
brds(sudan,kenya).
brds(sudan,libya).
brds(sudan,uganda).
brds(sudan,zaire).
brds(swaziland,mozambique).
brds(swaziland,south_africa).
brds(sweden,finland).
brds(sweden,norway).
brds(switzerland,austria).
brds(switzerland,france).
brds(switzerland,italy).
brds(switzerland,liechtenstein).
brds(switzerland,west_germany).
brds(syria,iraq).
brds(syria,israel).
brds(syria,jordan).
brds(syria,lebanon).
brds(syria,turkey).
brds(tanzania,burundi).
brds(tanzania,kenya).
brds(tanzania,malawi).
brds(tanzania,mozambique).
brds(tanzania,rwanda).
brds(tanzania,uganda).
brds(tanzania,zaire).
brds(tanzania,zambia).
brds(thailand,burma).
brds(thailand,cambodia).
brds(thailand,laos).
brds(thailand,malaysia).
brds(togo,dahomey).
brds(togo,ghana).
brds(togo,upper_volta).
brds(tunisia,algeria).
brds(tunisia,libya).
brds(turkey,bulgaria).
brds(turkey,greece).
brds(turkey,iran).
brds(turkey,iraq).
brds(turkey,soviet_union).
brds(turkey,syria).
brds(uganda,kenya).
brds(uganda,rwanda).
brds(uganda,sudan).
brds(uganda,tanzania).
brds(uganda,zaire).
brds(united_arab_emirates,oman).
brds(united_arab_emirates,qatar).
brds(united_arab_emirates,saudi_arabia).
brds(upper_volta,dahomey).
brds(upper_volta,ghana).
brds(upper_volta,ivory_coast).
brds(upper_volta,mali).
brds(upper_volta,niger).
brds(upper_volta,togo).
brds(vietnam,cambodia).
brds(vietnam,china).
brds(vietnam,laos).
brds(west_germany,austria).
brds(west_germany,belgium).
brds(west_germany,czechoslovakia).
brds(west_germany,denmark).
brds(west_germany,east_germany).
brds(west_germany,france).
brds(west_germany,luxembourg).
brds(west_germany,netherlands).
brds(west_germany,switzerland).
brds(yemen,south_yemen).
brds(yemen,saudi_arabia).
brds(yugoslavia,albania).
brds(yugoslavia,austria).
brds(yugoslavia,bulgaria).
brds(yugoslavia,greece).
brds(yugoslavia,hungary).
brds(yugoslavia,italy).
brds(yugoslavia,romania).
brds(zaire,angola).
brds(zaire,burundi).
brds(zaire,central_african_republic).
brds(zaire,congo).
brds(zaire,rwanda).
brds(zaire,sudan).
brds(zaire,tanzania).
brds(zaire,uganda).
brds(zaire,zambia).
brds(zambia,angola).
brds(zambia,malawi).
brds(zambia,mozambique).
brds(zambia,south_africa).
brds(zambia,tanzania).
brds(zambia,zaire).
brds(zambia,zimbabwe).
brds(zimbabwe,botswana).
brds(zimbabwe,mozambique).
brds(zimbabwe,south_africa).
brds(zimbabwe,zambia).

point_neighbor(X-Y,X-s(Y)).
point_neighbor(X-Y,s(X)-Y).
point_neighbor(s(X)-Y,X-Y).
point_neighbor(X-s(Y),X-Y).

%dif(X,Y) :- (  X == Y -> false
%	    ;  X \= Y -> true
%	    ;  throw(error(instantiation_error,dif/2))
%	    ).
dif(X,Y) :- X \== Y, ( X \= Y -> true ; throw(error(instantiation_error,dif/2))).

:- use_module(library(susi)).

%list_nonmember([],_).
%list_nonmember([X|Xs],E) :-
%   dif(E,X),
%   list_nonmember(Xs,E).
%
%list_nonmember_si(Xs,E) :- list_nonmember(Xs,E).

non_member(_E, []).
non_member( E, [X|Xs]) :-
   dif(E,X),
   non_member(E, Xs).


path(R_2, [X0|Ys], X0,X) :-
   path(Ys, X0,X, [X0], R_2).

path([], X,X, _, _R_2).
path([X1|Ys], X0,X, Xs, R_2) :-
    call(R_2, X0,X1),
%    brds(X0,X1),
   list_nonmember_si(Xs, X1),
   path(Ys, X1,X, [X1|Xs], R_2).

:- use_module(library(lists)).

bipath(R_2, Xs, X0,X) :-
   Y0 = X,
   X0 = Y,
   Xs = [X0|Xs0],
   Ys = [Y0|Ys0],
   same_length(Xs0, Ys0),
   reverse(Xs, Ys),
%   length(Xs,N),
%   N_half is N // 2,
%   length(Cs,N_half),
   bipath(Xs0,X0,X,[X0],
	  Ys0,Y0,Y,[Y0], R_2).
%   bipathFB(Xs0,X0,X,[X0],	    Ys0,Y0,Y,[Y0], R_2).
/*
bipathFB([],_,_,_, _,_,_,_, _R_2).
bipathFB([X1|Xs],X0,X,XVs,
	 [Y1|Ys],Y0,Y,YVs, R_2) :-
    call(R_2,X0,X1),
    list_nonmember_si(XVs,X1), %non_member(X1, XVs),
    call(R_2,Y1,Y0),
    list_nonmember_si(YVs,Y1), %non_member(Y1, YVs),
    bipathBF(Xs,X1,X,[X1|XVs],
	     Ys,Y1,Y,[Y1|YVs], R_2).

bipathBF([],_,_,_, _,_,_,_, _R_2).
bipathBF([X1|Xs],X0,X,XVs,
	 [Y1|Ys],Y0,Y,YVs, R_2) :-
    call(R_2,Y1,Y0),
    list_nonmember_si(YVs,Y1), %non_member(Y1, YVs),
    call(R_2,X0,X1),
    list_nonmember_si(XVs,X1), %non_member(X1, XVs),
    bipathFB(Xs,X1,X,[X1|XVs],
	     Ys,Y1,Y,[Y1|YVs], R_2).

*/


bipath([],_,_,_, _,_,_,_, _R_2).
bipath([X1|Xs],X0,X,XVs,
       [Y1|Ys],Y0,Y,YVs, R_2) :-
    call(R_2,X0,X1),
    list_nonmember_si(XVs,X1), %non_member(X1, XVs),
    call(R_2,Y1,Y0),
    list_nonmember_si(YVs,Y1), %non_member(Y1, YVs),
    bipath(Xs,X1,X,[X1|XVs],
	   Ys,Y1,Y,[Y1|YVs], R_2).

%   bipath(Ys,Y1,Y,[Y1|YVs], % two in succession... is that any better?
%          Xs,X1,X,[X1|XVs],
%          R_2).


country_borders(X,Y) :-
    borders(X,Y),
    country(X),
    country(Y).


