time(G) :-
    statistics(runtime,_),
    G,
    statistics(runtime,[_,RT]),
    write(rt=RT),nl.


bool --> "0".
bool --> "1".

bools --> "".
bools --> bool, bools.
