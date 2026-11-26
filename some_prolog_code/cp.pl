src_copied(Src,Dst) :-
    open(Src,read,S,[type(binary)]),
    open(Dst,write,D,[type(binary)]),
    set_input(S),
    set_output(D),
    repeat,
    get_byte(B),
    (  B == -1
    -> !
    ;  put_byte(B),
       fail
    ),
    close(S),
    close(D).
			 
