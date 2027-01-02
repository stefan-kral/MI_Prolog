
e_x_steps(E_X,X,N_Steps) :-
    e_x_steps_accSum_accXpow_accFac(E_X,X,1,N_Steps,1+X,X,1).

e_x_steps_accSum_accXpow_accFac(E_X,X,N0,N,AccSum0,AccXpow0,AccFac0) :-
    (  N0 >= N
    -> E_X = AccSum0
    ;  N1 is N0+1,
       AccXpow1 is AccXpow0 * X,
       AccFac1  is AccFac0 * N1,
       AccSum1   = AccSum0 + (AccXpow1 rdiv AccFac1),
       e_x_steps_accSum_accXpow_accFac(E_X,X,N1,N,AccSum1,AccXpow1,AccFac1)
    ).


