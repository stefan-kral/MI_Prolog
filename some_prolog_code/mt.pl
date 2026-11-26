loop2(M) :-
    get_mutable(I,M),
    (  eq_int0(I)
    -> write(done),nl
    ;  z_dec(I,I0),
       update_mutable(I0,M),
       loop2(M)
    ).

loop(I) :-
    statistics(runtime,_),
    create_mutable(I,M),
    loop2(M),
    statistics(runtime,[_,RT]),
    write(loop_rt(I,RT)),nl.

