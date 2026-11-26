bench1(N) :-
    (  repeat(N),
       meta_nop(=(1),_),
       false
    ;  true
    ).

bench2(N) :- repeat(N),true,false;true.
      
bench3(N) :- repeat(N),meta_nop(=(1),_),flush_module_caches,false;true.
