% European land borders (unidirectional facts)
border(albania, greece).
border(albania, kosovo).
border(albania, montenegro).
border(albania, north_macedonia).

border(andorra, france).
border(andorra, spain).

border(austria, czech_republic).
border(austria, germany).
border(austria, hungary).
border(austria, italy).
border(austria, liechtenstein).
border(austria, slovakia).
border(austria, slovenia).
border(austria, switzerland).

border(belarus, latvia).
border(belarus, lithuania).
border(belarus, poland).
border(belarus, russia).
border(belarus, ukraine).

border(belgium, france).
border(belgium, germany).
border(belgium, luxembourg).
border(belgium, netherlands).

border(bosnia_and_herzegovina, croatia).
border(bosnia_and_herzegovina, montenegro).
border(bosnia_and_herzegovina, serbia).

border(bulgaria, greece).
border(bulgaria, north_macedonia).
border(bulgaria, romania).
border(bulgaria, serbia).
border(bulgaria, turkey).

border(croatia, bosnia_and_herzegovina).
border(croatia, hungary).
border(croatia, montenegro).
border(croatia, serbia).
border(croatia, slovenia).

border(czech_republic, austria).
border(czech_republic, germany).
border(czech_republic, poland).
border(czech_republic, slovakia).

border(denmark, germany).

border(estonia, latvia).
border(estonia, russia).

border(finland, norway).
border(finland, russia).
border(finland, sweden).

border(france, andorra).
border(france, belgium).
border(france, germany).
border(france, italy).
border(france, luxembourg).
border(france, monaco).
border(france, spain).
border(france, switzerland).

border(germany, austria).
border(germany, belgium).
border(germany, czech_republic).
border(germany, denmark).
border(germany, france).
border(germany, luxembourg).
border(germany, netherlands).
border(germany, poland).
border(germany, switzerland).

border(greece, albania).
border(greece, bulgaria).
border(greece, north_macedonia).
border(greece, turkey).

border(hungary, austria).
border(hungary, croatia).
border(hungary, romania).
border(hungary, serbia).
border(hungary, slovakia).
border(hungary, slovenia).
border(hungary, ukraine).

border(ireland, united_kingdom).

border(italy, austria).
border(italy, france).
border(italy, san_marino).
border(italy, slovenia).
border(italy, switzerland).
border(italy, vatican_city).

border(kosovo, albania).
border(kosovo, montenegro).
border(kosovo, north_macedonia).
border(kosovo, serbia).

border(latvia, belarus).
border(latvia, estonia).
border(latvia, lithuania).
border(latvia, russia).

border(liechtenstein, austria).
border(liechtenstein, switzerland).

border(lithuania, belarus).
border(lithuania, latvia).
border(lithuania, poland).
border(lithuania, russia).

border(luxembourg, belgium).
border(luxembourg, france).
border(luxembourg, germany).

border(moldova, romania).
border(moldova, ukraine).

border(monaco, france).

border(montenegro, albania).
border(montenegro, bosnia_and_herzegovina).
border(montenegro, croatia).
border(montenegro, kosovo).
border(montenegro, serbia).

border(netherlands, belgium).
border(netherlands, germany).

border(north_macedonia, albania).
border(north_macedonia, bulgaria).
border(north_macedonia, greece).
border(north_macedonia, kosovo).
border(north_macedonia, serbia).

border(norway, finland).
border(norway, russia).
border(norway, sweden).

border(poland, belarus).
border(poland, czech_republic).
border(poland, germany).
border(poland, lithuania).
border(poland, russia).
border(poland, slovakia).
border(poland, ukraine).

border(portugal, spain).

border(romania, bulgaria).
border(romania, hungary).
border(romania, moldova).
border(romania, serbia).
border(romania, ukraine).

border(russia, belarus).
border(russia, estonia).
border(russia, finland).
border(russia, latvia).
border(russia, lithuania).
border(russia, norway).
border(russia, poland).
border(russia, ukraine).

border(san_marino, italy).

border(serbia, bosnia_and_herzegovina).
border(serbia, bulgaria).
border(serbia, croatia).
border(serbia, hungary).
border(serbia, kosovo).
border(serbia, montenegro).
border(serbia, north_macedonia).
border(serbia, romania).

border(slovakia, austria).
border(slovakia, czech_republic).
border(slovakia, hungary).
border(slovakia, poland).
border(slovakia, ukraine).

border(slovenia, austria).
border(slovenia, croatia).
border(slovenia, hungary).
border(slovenia, italy).

border(spain, andorra).
border(spain, france).
border(spain, portugal).

border(sweden, finland).
border(sweden, norway).

border(switzerland, austria).
border(switzerland, france).
border(switzerland, germany).
border(switzerland, italy).
border(switzerland, liechtenstein).

border(turkey, bulgaria).
border(turkey, greece).

border(ukraine, belarus).
border(ukraine, hungary).
border(ukraine, moldova).
border(ukraine, poland).
border(ukraine, romania).
border(ukraine, russia).
border(ukraine, slovakia).

border(united_kingdom, ireland).

border(vatican_city, italy).

% Symmetric helper rule
neighbor(A, B) :-
    border(A, B) ; border(B, A).

